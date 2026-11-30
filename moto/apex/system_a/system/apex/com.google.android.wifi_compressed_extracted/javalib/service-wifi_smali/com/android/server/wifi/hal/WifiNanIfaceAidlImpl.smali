.class public Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;
.super Ljava/lang/Object;
.source "WifiNanIfaceAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiNanIface;


# instance fields
.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

.field private final mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;

.field private mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)V
    .registers 3

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    .line 87
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    .line 88
    new-instance p1, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;-><init>(Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;

    return-void
.end method

.method private checkIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 1212
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    if-nez p0, :cond_1e

    .line 1213
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because iface is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static copyArray([B)[B
    .registers 2

    const/4 v0, 0x0

    .line 1204
    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static copyArray([BI)[B
    .registers 3

    if-eqz p0, :cond_c

    .line 1208
    array-length v0, p0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    :cond_c
    new-array p0, p1, [B

    return-object p0
.end method

.method private static createAidlPairingConfig(Landroid/net/wifi/aware/AwarePairingConfig;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;
    .registers 3

    .line 1001
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 1005
    :cond_8
    invoke-virtual {p0}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingCacheEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingCache:Z

    .line 1006
    invoke-virtual {p0}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingSetupEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingSetup:Z

    .line 1007
    invoke-virtual {p0}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingVerificationEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->enablePairingVerification:Z

    .line 1008
    invoke-virtual {p0}, Landroid/net/wifi/aware/AwarePairingConfig;->getBootstrappingMethods()I

    move-result p0

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->supportedBootstrappingMethods:I

    return-object v0
.end method

.method private static createNanBandSpecificConfigs(Landroid/net/wifi/aware/ConfigRequest;)[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;
    .registers 11

    .line 640
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;-><init>()V

    const/16 v1, 0x3c

    .line 641
    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    const/16 v2, 0x46

    .line 642
    iput-byte v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    .line 643
    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    const/16 v2, 0xc8

    .line 644
    iput-char v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    const/16 v3, 0x14

    .line 645
    iput-char v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    .line 646
    iget-object v4, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    const/4 v6, 0x1

    const/4 v7, -0x1

    if-ne v4, v7, :cond_23

    .line 648
    iput-boolean v5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_2c

    .line 650
    :cond_23
    iput-boolean v6, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 651
    iget-object v4, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v4, v4, v5

    int-to-byte v4, v4

    iput-byte v4, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 655
    :goto_2c
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;-><init>()V

    .line 656
    iput-byte v1, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    const/16 v8, 0x4b

    .line 657
    iput-byte v8, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    .line 658
    iput-byte v1, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 659
    iput-char v2, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    .line 660
    iput-char v3, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    .line 661
    iget-object v9, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v9, v9, v6

    if-ne v9, v7, :cond_46

    .line 663
    iput-boolean v5, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_4f

    .line 665
    :cond_46
    iput-boolean v6, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 666
    iget-object v9, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget v9, v9, v6

    int-to-byte v9, v9

    iput-byte v9, v4, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 670
    :goto_4f
    new-instance v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    invoke-direct {v9}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;-><init>()V

    .line 671
    iput-byte v1, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    .line 672
    iput-byte v8, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    .line 673
    iput-byte v1, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 674
    iput-char v2, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    .line 675
    iput-char v3, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    .line 676
    iget-object v1, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    if-ne v1, v7, :cond_68

    .line 678
    iput-boolean v5, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    goto :goto_71

    .line 680
    :cond_68
    iput-boolean v6, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 681
    iget-object p0, p0, Landroid/net/wifi/aware/ConfigRequest;->mDiscoveryWindowInterval:[I

    aget p0, p0, v2

    int-to-byte p0, p0

    iput-byte p0, v9, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    .line 685
    :goto_71
    filled-new-array {v0, v4, v9}, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    move-result-object p0

    return-object p0
.end method

.method private static createNanBootstrappingRequest(ILandroid/net/MacAddress;I[BBZ[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;
    .registers 9

    .line 609
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;-><init>()V

    .line 610
    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->peerId:I

    .line 611
    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->peerDiscMacAddr:[B

    .line 612
    iput p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->requestBootstrappingMethod:I

    .line 613
    invoke-static {p3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->cookie:[B

    .line 614
    iput-byte p4, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->discoverySessionId:B

    .line 615
    iput-boolean p5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->isComeback:Z

    if-eqz p6, :cond_22

    .line 617
    invoke-static {p7, p6}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->serviceSpecificInfo:[B

    return-object v0

    :cond_22
    const/4 p0, 0x0

    .line 619
    new-array p0, p0, [B

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;->serviceSpecificInfo:[B

    return-object v0
.end method

.method private static createNanBootstrappingResponse(IZBI)Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;
    .registers 5

    .line 598
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;-><init>()V

    .line 599
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;->acceptRequest:Z

    .line 600
    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;->bootstrappingInstanceId:I

    .line 601
    iput-byte p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;->discoverySessionId:B

    .line 602
    iput p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;->responseBootstrappingMethod:I

    return-object v0
.end method

.method private static createNanConfigRequest(Landroid/net/wifi/aware/ConfigRequest;ZLcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;ILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;
    .registers 9

    .line 755
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;-><init>()V

    .line 757
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanBandSpecificConfigs(Landroid/net/wifi/aware/ConfigRequest;)[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    move-result-object v1

    .line 759
    iget v2, p0, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v2, v2

    iput-byte v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->masterPref:B

    xor-int/lit8 v2, p1, 0x1

    .line 760
    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v2, p1, 0x1

    .line 761
    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableStartedClusterIndication:Z

    const/4 v2, 0x1

    xor-int/2addr p1, v2

    .line 762
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 763
    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    const/4 p1, 0x0

    .line 764
    iput-byte p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 765
    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 766
    iput-byte p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    const/16 v3, 0x8

    .line 767
    iput-char v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->rssiWindowSize:C

    .line 768
    iput p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    const/4 p3, 0x3

    .line 770
    new-array p3, p3, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    iput-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    .line 771
    aget-object v3, v1, p1

    aput-object v3, p3, p1

    .line 772
    aget-object p1, v1, v2

    aput-object p1, p3, v2

    const/4 p1, 0x2

    .line 773
    aget-object v1, v1, p1

    aput-object v1, p3, p1

    .line 774
    invoke-static {v0, p2, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    .line 775
    invoke-static {v0, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateConfigRequestVendorData(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Landroid/net/wifi/aware/ConfigRequest;)V

    return-object v0
.end method

.method private static createNanConfigRequestSupplemental(ZZII)Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;
    .registers 6

    .line 627
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;-><init>()V

    const/4 v1, 0x0

    .line 628
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 629
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 630
    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    .line 631
    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->enableRanging:Z

    .line 632
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    .line 633
    iput p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->instantModeChannel:I

    .line 634
    iput p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->clusterId:I

    return-object v0
.end method

.method private static createNanEnableRequest(Landroid/net/wifi/aware/ConfigRequest;ZLcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;ILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;
    .registers 13

    .line 692
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;-><init>()V

    .line 694
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanBandSpecificConfigs(Landroid/net/wifi/aware/ConfigRequest;)[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    move-result-object v1

    const/4 v2, 0x3

    .line 696
    new-array v3, v2, [Z

    iput-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->operateInBand:[Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 697
    aput-boolean v5, v3, v4

    .line 698
    iget-boolean v6, p0, Landroid/net/wifi/aware/ConfigRequest;->mSupport5gBand:Z

    aput-boolean v6, v3, v5

    .line 699
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->operateInBand:[Z

    iget-boolean v6, p0, Landroid/net/wifi/aware/ConfigRequest;->mSupport6gBand:Z

    const/4 v7, 0x2

    aput-boolean v6, v3, v7

    .line 700
    iput-byte v7, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->hopCountMax:B

    .line 701
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;-><init>()V

    iput-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    .line 702
    iget v6, p0, Landroid/net/wifi/aware/ConfigRequest;->mMasterPreference:I

    int-to-byte v6, v6

    iput-byte v6, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->masterPref:B

    .line 703
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    xor-int/lit8 v6, p1, 0x1

    iput-boolean v6, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableDiscoveryAddressChangeIndication:Z

    xor-int/lit8 v6, p1, 0x1

    .line 704
    iput-boolean v6, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableStartedClusterIndication:Z

    xor-int/2addr p1, v5

    .line 705
    iput-boolean p1, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->disableJoinedClusterIndication:Z

    .line 706
    iput-boolean v5, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includePublishServiceIdsInBeacon:Z

    .line 707
    iput-byte v4, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfPublishServiceIdsInBeacon:B

    .line 708
    iput-boolean v5, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->includeSubscribeServiceIdsInBeacon:Z

    .line 709
    iput-byte v4, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->numberOfSubscribeServiceIdsInBeacon:B

    const/16 p1, 0x8

    .line 710
    iput-char p1, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->rssiWindowSize:C

    .line 711
    iput p3, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->macAddressRandomizationIntervalSec:I

    .line 713
    new-array p1, v2, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    iput-object p1, v3, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    .line 714
    aget-object p3, v1, v4

    aput-object p3, p1, v4

    .line 716
    aget-object p3, v1, v5

    aput-object p3, p1, v5

    .line 717
    aget-object p3, v1, v7

    aput-object p3, p1, v7

    .line 719
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;-><init>()V

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    .line 720
    iput-boolean v5, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validClusterIdVals:Z

    .line 721
    iget p3, p0, Landroid/net/wifi/aware/ConfigRequest;->mClusterHigh:I

    int-to-char p3, p3

    iput-char p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdTopRangeVal:C

    .line 722
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    iget p3, p0, Landroid/net/wifi/aware/ConfigRequest;->mClusterLow:I

    int-to-char p3, p3

    iput-char p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdBottomRangeVal:C

    .line 723
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;

    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validIntfAddrVal:Z

    const/4 p3, 0x6

    .line 724
    new-array p3, p3, [B

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->intfAddrVal:[B

    .line 725
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validOuiVal:Z

    .line 726
    iput v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->ouiVal:I

    .line 727
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 728
    iput-byte v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->randomFactorForceVal:B

    .line 729
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validHopCountForceVal:Z

    .line 730
    iput-byte v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->hopCountForceVal:B

    .line 731
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 732
    new-array p3, v2, [I

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->discoveryChannelMhzVal:[I

    .line 733
    aput v4, p3, v4

    .line 734
    aput v4, p3, v5

    .line 735
    aput v4, p3, v7

    .line 736
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 737
    new-array p3, v2, [Z

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useBeaconsInBandVal:[Z

    .line 738
    aput-boolean v5, p3, v4

    .line 739
    aput-boolean v5, p3, v5

    .line 740
    aput-boolean v5, p3, v7

    .line 741
    iput-boolean v4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 742
    new-array p3, v2, [Z

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useSdfInBandVal:[Z

    .line 743
    aput-boolean v5, p3, v4

    .line 744
    aput-boolean v5, p3, v5

    .line 745
    aput-boolean v5, p3, v7

    .line 746
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-static {p1, p2, p4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    .line 747
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    invoke-static {p1, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateConfigRequestVendorData(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Landroid/net/wifi/aware/ConfigRequest;)V

    return-object v0
.end method

.method private static createNanInitiateDataPathRequest(IIILandroid/net/MacAddress;Ljava/lang/String;Z[BLandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;
    .registers 11

    .line 1036
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;-><init>()V

    .line 1037
    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->peerId:I

    .line 1038
    invoke-virtual {p3}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    .line 1039
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIface$NanDataPathChannelCfg;->toAidl(I)I

    move-result p0

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->channelRequestType:I

    const/4 p0, 0x0

    .line 1040
    new-array p1, p0, [B

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->serviceNameOutOfBand:[B

    .line 1041
    iput p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->channel:I

    .line 1042
    iput-object p4, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    .line 1043
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;-><init>()V

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/16 p2, 0x20

    .line 1044
    new-array p3, p2, [B

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 1045
    new-array p3, p0, [B

    iput-object p3, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    const/16 p3, 0x10

    .line 1046
    new-array p4, p3, [B

    iput-object p4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 1047
    iput p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    if-eqz p7, :cond_94

    .line 1049
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result p4

    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result p4

    iput p4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 1050
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p1

    if-eqz p1, :cond_63

    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p1

    array-length p1, p1

    if-eqz p1, :cond_63

    .line 1051
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/4 p4, 0x1

    iput p4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 1052
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p4

    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p4

    iput-object p4, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 1053
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    new-array p0, p0, [B

    iput-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    .line 1055
    :cond_63
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_88

    .line 1056
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_88

    .line 1057
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/4 p1, 0x2

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 1058
    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    .line 1059
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    new-array p1, p2, [B

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 1061
    :cond_88
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-virtual {p7}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p1

    invoke-static {p1, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 1064
    :cond_94
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    if-eqz p0, :cond_a6

    if-eqz p5, :cond_a6

    .line 1065
    const-string p0, "Wi-Fi Aware Data Path"

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1066
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->serviceNameOutOfBand:[B

    .line 1068
    :cond_a6
    invoke-static {p6}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->appInfo:[B

    .line 1069
    iput-byte p8, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->discoverySessionId:B

    if-eqz p9, :cond_b5

    .line 1071
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->enableFrameProtection(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;)V

    :cond_b5
    return-object v0
.end method

.method private static createNanPairingRequest(ILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;
    .registers 10

    .line 1079
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;-><init>()V

    .line 1080
    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerId:I

    .line 1081
    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerDiscMacAddr:[B

    const/16 p0, 0x10

    .line 1082
    invoke-static {p2, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->pairingIdentityKey:[B

    .line 1083
    iput-boolean p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->enablePairingCache:Z

    const/4 p0, 0x1

    const/4 p1, 0x0

    if-nez p4, :cond_1d

    move p2, p1

    goto :goto_1e

    :cond_1d
    move p2, p0

    .line 1086
    :goto_1e
    iput p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->requestType:I

    .line 1087
    new-instance p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-direct {p2}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;-><init>()V

    iput-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    const/16 p3, 0x20

    .line 1088
    new-array p3, p3, [B

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->pmk:[B

    .line 1089
    invoke-static {p8}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result p3

    iput p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->cipherType:I

    .line 1090
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    new-array p3, p1, [B

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->passphrase:[B

    if-eqz p5, :cond_4e

    .line 1091
    array-length p3, p5

    if-eqz p3, :cond_4e

    .line 1092
    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1093
    invoke-static {p5}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p3

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->pmk:[B

    .line 1094
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    if-nez p7, :cond_4b

    move p0, p1

    .line 1095
    :cond_4b
    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0

    :cond_4e
    if-eqz p6, :cond_66

    .line 1096
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_66

    .line 1097
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    const/4 p2, 0x2

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1098
    invoke-virtual {p6}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    iput-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->passphrase:[B

    .line 1099
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0

    .line 1101
    :cond_66
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1102
    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0
.end method

.method private static createNanPublishRequest(BLandroid/net/wifi/aware/PublishConfig;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;
    .registers 11

    .line 818
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;-><init>()V

    .line 819
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;-><init>()V

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    .line 820
    iput-byte p0, v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->sessionId:B

    .line 821
    iget p0, p1, Landroid/net/wifi/aware/PublishConfig;->mTtlSec:I

    int-to-char p0, p0

    iput-char p0, v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->ttlSec:C

    .line 822
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    const/4 v1, 0x1

    iput-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryWindowPeriod:C

    const/4 v2, 0x0

    .line 823
    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 824
    iget-object v3, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceName:[B

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceName:[B

    .line 825
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    const/4 v3, 0x2

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 826
    iget-object p0, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    if-eqz p0, :cond_44

    iget-object p0, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    array-length p0, p0

    const/16 v4, 0xff

    if-le p0, v4, :cond_44

    .line 828
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v4, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    .line 829
    invoke-static {p3, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object v4

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 830
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    goto :goto_54

    .line 832
    :cond_44
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v4, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object v4

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    .line 833
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 835
    :goto_54
    iget p0, p1, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    .line 839
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    if-nez p0, :cond_69

    .line 836
    iget-object p0, p1, Landroid/net/wifi/aware/PublishConfig;->mMatchFilter:[B

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v4, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    .line 837
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    goto :goto_77

    .line 839
    :cond_69
    iget-object p0, p1, Landroid/net/wifi/aware/PublishConfig;->mMatchFilter:[B

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v4, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    .line 840
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v4, v2, [B

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    .line 842
    :goto_77
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 843
    iget-boolean v4, p1, Landroid/net/wifi/aware/PublishConfig;->mEnableTerminateNotification:Z

    xor-int/2addr v4, v1

    iput-boolean v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 845
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 846
    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 848
    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->autoAcceptDataPathRequests:Z

    .line 850
    iget-boolean v4, p1, Landroid/net/wifi/aware/PublishConfig;->mEnableRanging:Z

    iput-boolean v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 852
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;-><init>()V

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 853
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/16 v4, 0x20

    new-array v5, v4, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 854
    new-array v4, v4, [B

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    const/16 v4, 0x10

    .line 855
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 856
    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 857
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p0

    if-eqz p0, :cond_117

    .line 859
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 860
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v6

    .line 859
    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result v6

    iput v6, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 861
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v5

    if-eqz v5, :cond_dc

    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v5

    array-length v5, v5

    if-eqz v5, :cond_dc

    .line 862
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput v1, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 863
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object v6

    iput-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 865
    :cond_dc
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_fc

    .line 866
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_fc

    .line 867
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput v3, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 869
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    iput-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    .line 871
    :cond_fc
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v5

    if-eqz v5, :cond_117

    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object v5

    array-length v5, v5

    if-eqz v5, :cond_117

    .line 872
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v5, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 876
    :cond_117
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v5

    if-eqz v5, :cond_126

    .line 877
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->isSuspendable()Z

    move-result v5

    if-eqz v5, :cond_126

    goto :goto_127

    :cond_126
    move v1, v2

    :goto_127
    iput-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->enableSessionSuspendability:Z

    .line 879
    iget-boolean p0, p1, Landroid/net/wifi/aware/PublishConfig;->mEnablePeriodicRangingResults:Z

    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->rangingResultsRequired:Z

    .line 880
    iget p0, p1, Landroid/net/wifi/aware/PublishConfig;->mPublishType:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->publishType:I

    .line 881
    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->txType:I

    .line 882
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createAidlPairingConfig(Landroid/net/wifi/aware/AwarePairingConfig;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    .line 883
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p0

    if-eqz p0, :cond_16c

    .line 884
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 886
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/aware/AwarePairingConfig;->getSupportedCipherSuites()I

    move-result v1

    .line 885
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result v1

    iput v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 887
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->enableFrameProtection(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;)V

    .line 888
    iget-object p0, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    if-eqz p0, :cond_16c

    .line 890
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v1, p1, Landroid/net/wifi/aware/PublishConfig;->mServiceSpecificInfo:[B

    .line 891
    invoke-static {p3, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object p3

    iput-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 894
    :cond_16c
    invoke-static {p2, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->identityKey:[B

    .line 896
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_18c

    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_18c

    .line 898
    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    :cond_18c
    return-object v0
.end method

.method private static createNanRespondToDataPathIndicationRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;
    .registers 10

    .line 1144
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;-><init>()V

    .line 1145
    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->acceptRequest:Z

    .line 1146
    iput p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ndpInstanceId:I

    .line 1147
    iput-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->ifaceName:Ljava/lang/String;

    const/4 p0, 0x0

    .line 1148
    new-array p1, p0, [B

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:[B

    .line 1149
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;-><init>()V

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/16 p2, 0x20

    .line 1150
    new-array p2, p2, [B

    iput-object p2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 1151
    new-array p2, p0, [B

    iput-object p2, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    const/16 p2, 0x10

    .line 1152
    new-array v1, p2, [B

    iput-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 1153
    iput p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    if-eqz p5, :cond_7c

    .line 1155
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result p0

    iput p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 1156
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p0

    if-eqz p0, :cond_51

    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_51

    .line 1157
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/4 p1, 0x1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 1158
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmk()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 1160
    :cond_51
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_70

    .line 1161
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_70

    .line 1162
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    const/4 p1, 0x2

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    .line 1163
    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPskPassphrase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    .line 1165
    :cond_70
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-virtual {p5}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getPmkId()[B

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 1168
    :cond_7c
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    if-eqz p0, :cond_8e

    if-eqz p4, :cond_8e

    .line 1169
    const-string p0, "Wi-Fi Aware Data Path"

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1170
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->serviceNameOutOfBand:[B

    .line 1172
    :cond_8e
    invoke-static {p3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->appInfo:[B

    .line 1173
    iput-byte p6, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->discoverySessionId:B

    if-eqz p7, :cond_9d

    .line 1175
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->enableFrameProtection(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;)V

    :cond_9d
    return-object v0
.end method

.method private static createNanSubscribeRequest(BLandroid/net/wifi/aware/SubscribeConfig;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;
    .registers 10

    .line 906
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;-><init>()V

    .line 907
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;-><init>()V

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    .line 908
    iput-byte p0, v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->sessionId:B

    .line 909
    iget p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mTtlSec:I

    int-to-char p0, p0

    iput-char p0, v1, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->ttlSec:C

    .line 910
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    const/4 v1, 0x1

    iput-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryWindowPeriod:C

    const/4 v2, 0x0

    .line 911
    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 912
    iget-object v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceName:[B

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceName:[B

    .line 913
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 914
    iget-object p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    if-eqz p0, :cond_43

    iget-object p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    array-length p0, p0

    const/16 v3, 0xff

    if-le p0, v3, :cond_43

    .line 916
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    invoke-static {p3, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 918
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    goto :goto_53

    .line 920
    :cond_43
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    .line 921
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 923
    :goto_53
    iget p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mSubscribeType:I

    .line 927
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    if-ne p0, v1, :cond_68

    .line 924
    iget-object p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mMatchFilter:[B

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    .line 925
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    goto :goto_76

    .line 927
    :cond_68
    iget-object p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mMatchFilter:[B

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    iput-object p0, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    .line 928
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    .line 930
    :goto_76
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 931
    iget-boolean v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mEnableTerminateNotification:Z

    xor-int/2addr v3, v1

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 933
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 934
    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 936
    iget-boolean v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    if-nez v3, :cond_94

    iget-boolean v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-nez v3, :cond_94

    iget-boolean v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mPeriodicRangingEnabled:Z

    if-eqz v3, :cond_92

    goto :goto_94

    :cond_92
    move v3, v2

    goto :goto_95

    :cond_94
    :goto_94
    move v3, v1

    :goto_95
    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 939
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 940
    iget-boolean p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMmSet:Z

    const/16 v3, 0x7fff

    if-eqz p0, :cond_b6

    .line 941
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget v4, p1, Landroid/net/wifi/aware/SubscribeConfig;->mEgressDistanceMm:I

    div-int/lit8 v4, v4, 0xa

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-char v4, v4

    iput-char v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceEgressCm:C

    .line 943
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    or-int/lit8 v4, v4, 0x4

    iput v4, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 945
    :cond_b6
    iget-boolean p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMmSet:Z

    if-eqz p0, :cond_cf

    .line 946
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget v4, p1, Landroid/net/wifi/aware/SubscribeConfig;->mIngressDistanceMm:I

    div-int/lit8 v4, v4, 0xa

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-char v3, v3

    iput-char v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceIngressCm:C

    .line 948
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    or-int/lit8 v3, v3, 0x2

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 952
    :cond_cf
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;-><init>()V

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 953
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput v2, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->securityType:I

    const/16 v4, 0x20

    .line 954
    new-array v4, v4, [B

    iput-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->pmk:[B

    .line 955
    new-array v4, v2, [B

    iput-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->passphrase:[B

    const/16 v4, 0x10

    .line 956
    new-array v5, v4, [B

    iput-object v5, v3, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->scid:[B

    .line 958
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v3

    if-eqz v3, :cond_fc

    .line 959
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->isSuspendable()Z

    move-result v3

    if-eqz v3, :cond_fc

    move v3, v1

    goto :goto_fd

    :cond_fc
    move v3, v2

    :goto_fd
    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->enableSessionSuspendability:Z

    .line 961
    iget p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mSubscribeType:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->subscribeType:I

    .line 962
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createAidlPairingConfig(Landroid/net/wifi/aware/AwarePairingConfig;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    .line 963
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p0

    if-eqz p0, :cond_13a

    .line 964
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 965
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/aware/AwarePairingConfig;->getSupportedCipherSuites()I

    move-result v3

    .line 964
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->cipherType:I

    .line 966
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->enableFrameProtection(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;)V

    .line 967
    iget-object p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    if-eqz p0, :cond_13a

    .line 969
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object v3, p1, Landroid/net/wifi/aware/SubscribeConfig;->mServiceSpecificInfo:[B

    invoke-static {p3, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object p3

    iput-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 973
    :cond_13a
    invoke-static {p2, v4}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->identityKey:[B

    .line 974
    new-array p0, v2, [Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->intfAddr:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    .line 976
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_15e

    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_15e

    .line 978
    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 981
    :cond_15e
    iget-boolean p0, p1, Landroid/net/wifi/aware/SubscribeConfig;->mPeriodicRangingEnabled:Z

    if-eqz p0, :cond_1aa

    .line 982
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    or-int/2addr p2, v1

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 984
    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mPeriodicRangingInterval:I

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingIntervalMs:I

    .line 985
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mRttBurstSize:I

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rttBurstSize:I

    .line 986
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mPreamble:I

    .line 987
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalResponderPreamble(I)I

    move-result p2

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->preamble:I

    .line 988
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    new-instance p2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-direct {p2}, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;-><init>()V

    iput-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    .line 989
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mChannelWidth:I

    .line 990
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->frameworkToHalChannelWidth(I)I

    move-result p2

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->width:I

    .line 991
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mFrequencyMhz:I

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq:I

    .line 992
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget p2, p1, Landroid/net/wifi/aware/SubscribeConfig;->mCenterFrequency0Mhz:I

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq0:I

    .line 993
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iget p1, p1, Landroid/net/wifi/aware/SubscribeConfig;->mCenterFrequency1Mhz:I

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->centerFreq1:I

    :cond_1aa
    return-object v0
.end method

.method private static createNanTransmitFollowupRequest(BILandroid/net/MacAddress;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;
    .registers 6

    .line 1015
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;-><init>()V

    .line 1016
    iput-byte p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->discoverySessionId:B

    .line 1017
    iput p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->peerId:I

    .line 1018
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->addr:[B

    const/4 p0, 0x0

    .line 1019
    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->isHighPriority:Z

    const/4 p1, 0x1

    .line 1020
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    if-eqz p3, :cond_27

    .line 1021
    array-length p1, p3

    const/16 p2, 0xff

    if-le p1, p2, :cond_27

    .line 1022
    invoke-static {p4, p3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->joinByteArrays([B[B)[B

    move-result-object p1

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:[B

    .line 1023
    new-array p1, p0, [B

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->serviceSpecificInfo:[B

    goto :goto_31

    .line 1025
    :cond_27
    invoke-static {p3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p1

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->serviceSpecificInfo:[B

    .line 1026
    new-array p1, p0, [B

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:[B

    .line 1028
    :goto_31
    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    return-object v0
.end method

.method private static createRespondToPairingIndicationRequest(IZ[BZI[BLjava/lang/String;II)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;
    .registers 10

    .line 1111
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;-><init>()V

    .line 1112
    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingInstanceId:I

    .line 1113
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->acceptRequest:Z

    const/16 p0, 0x10

    .line 1114
    invoke-static {p2, p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([BI)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingIdentityKey:[B

    .line 1115
    iput-boolean p3, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->enablePairingCache:Z

    const/4 p0, 0x1

    const/4 p1, 0x0

    if-nez p4, :cond_19

    move p2, p1

    goto :goto_1a

    :cond_19
    move p2, p0

    .line 1118
    :goto_1a
    iput p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->requestType:I

    .line 1119
    new-instance p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-direct {p2}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;-><init>()V

    iput-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    const/16 p3, 0x20

    .line 1120
    new-array p3, p3, [B

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->pmk:[B

    .line 1121
    new-array p3, p1, [B

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->passphrase:[B

    .line 1122
    invoke-static {p8}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->getHalCipherSuites(I)I

    move-result p3

    iput p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->cipherType:I

    if-eqz p5, :cond_4a

    .line 1123
    array-length p2, p5

    if-eqz p2, :cond_4a

    .line 1124
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1125
    invoke-static {p5}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p3

    iput-object p3, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->pmk:[B

    .line 1126
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    if-nez p7, :cond_47

    move p0, p1

    .line 1127
    :cond_47
    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0

    :cond_4a
    if-eqz p6, :cond_62

    .line 1128
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_62

    .line 1129
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    const/4 p2, 0x2

    iput p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1130
    invoke-virtual {p6}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    iput-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->passphrase:[B

    .line 1131
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0

    .line 1133
    :cond_62
    iget-object p2, v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput p1, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->securityType:I

    .line 1134
    iput p0, p2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->akm:I

    return-object v0
.end method

.method private static enableFrameProtection(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;)V
    .registers 2

    const/4 v0, 0x1

    .line 1230
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->requiresEnhancedFrameProtection:Z

    .line 1231
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportBigtksa:Z

    .line 1232
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->supportGtkAndIgtk:Z

    return-void
.end method

.method private static getHalCipherSuites(I)I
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

    or-int/lit8 v0, v0, 0x40

    :cond_1f
    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_26

    or-int/lit16 p0, v0, 0x80

    return p0

    :cond_26
    return v0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 1220
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    .line 1221
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1222
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 1226
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIfaceAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static joinByteArrays([B[B)[B
    .registers 5

    if-nez p0, :cond_7

    .line 1237
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    return-object p0

    :cond_7
    if-nez p1, :cond_e

    .line 1240
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->copyArray([B)[B

    move-result-object p0

    return-object p0

    .line 1242
    :cond_e
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1243
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static updateConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V
    .registers 5

    .line 785
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget v1, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow5Ghz:I

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;I)V

    .line 787
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v1, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow24Ghz:I

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;I)V

    .line 789
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->bandSpecificConfig:[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    const/4 v0, 0x2

    aget-object p0, p0, v0

    iget v0, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryWindow6Ghz:I

    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;I)V

    .line 792
    iget p0, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->discoveryBeaconIntervalMs:I

    iput p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 793
    iget p0, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->numberOfSpatialStreamsInDiscovery:I

    iput p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 795
    iget-boolean p0, p2, Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;->enableDiscoveryWindowEarlyTermination:Z

    iput-boolean p0, p1, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    return-void
.end method

.method private static updateConfigRequestVendorData(Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Landroid/net/wifi/aware/ConfigRequest;)V
    .registers 3

    .line 809
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 810
    invoke-virtual {p1}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    .line 812
    invoke-virtual {p1}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    :cond_21
    return-void
.end method

.method private static updateSingleConfigForPowerSettings(Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;I)V
    .registers 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_9

    const/4 v0, 0x1

    .line 802
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    int-to-byte p1, p1

    .line 803
    iput-byte p1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    :cond_9
    return-void
.end method


# virtual methods
.method public createAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 6

    .line 347
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 349
    :try_start_4
    const-string v2, "createAwareNetworkInterface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 350
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->createDataInterfaceRequest(CLjava/lang/String;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 351
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 355
    :goto_1d
    const-string p2, "createAwareNetworkInterface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 353
    :goto_23
    const-string p2, "createAwareNetworkInterface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 357
    :goto_28
    monitor-exit v0

    return v1

    .line 358
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public deleteAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 6

    .line 367
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 369
    :try_start_4
    const-string v2, "deleteAwareNetworkInterface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 370
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->deleteDataInterfaceRequest(CLjava/lang/String;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 371
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 375
    :goto_1d
    const-string p2, "deleteAwareNetworkInterface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 373
    :goto_23
    const-string p2, "deleteAwareNetworkInterface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 377
    :goto_28
    monitor-exit v0

    return v1

    .line 378
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public disable(S)Z
    .registers 5

    .line 218
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 220
    :try_start_4
    const-string v2, "disable"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 221
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->disableRequest(C)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 222
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 226
    :goto_1d
    const-string v2, "disable"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 224
    :goto_23
    const-string v2, "disable"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 228
    :goto_28
    monitor-exit v0

    return v1

    .line 229
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z
    .registers 14

    .line 187
    const-string v0, "enableAndConfigure"

    const/4 v1, 0x0

    .line 189
    :try_start_3
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    return v1

    .line 190
    :cond_a
    invoke-static {p5, p6, p7, p8}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanConfigRequestSupplemental(ZZII)Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;

    move-result-object p5

    if-eqz p4, :cond_1f

    .line 193
    invoke-static {p2, p3, p5, p9, p10}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanEnableRequest(Landroid/net/wifi/aware/ConfigRequest;ZLcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;ILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Lcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;

    move-result-object p2

    .line 196
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2, p5}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->enableRequest(CLcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;)V

    goto :goto_29

    :catch_1b
    move-exception p1

    goto :goto_2b

    :catch_1d
    move-exception p1

    goto :goto_2f

    .line 198
    :cond_1f
    invoke-static {p2, p3, p5, p9, p10}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanConfigRequest(Landroid/net/wifi/aware/ConfigRequest;ZLcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;ILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;

    move-result-object p2

    .line 201
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2, p5}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->configRequest(CLcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_29} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_29} :catch_1b

    :goto_29
    const/4 p0, 0x1

    return p0

    .line 207
    :goto_2b
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 205
    :goto_2f
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_32
    return v1
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 97
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;

    if-eqz p0, :cond_d

    .line 98
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;->enableVerboseLogging(Z)V

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 100
    :cond_d
    :goto_d
    monitor-exit v0

    return-void

    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_b

    throw p0
.end method

.method public endDataPath(SI)Z
    .registers 6

    .line 443
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 445
    :try_start_4
    const-string v2, "endDataPath"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 446
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->terminateDataPathRequest(CI)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 447
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 451
    :goto_1d
    const-string p2, "endDataPath"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 449
    :goto_23
    const-string p2, "endDataPath"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 453
    :goto_28
    monitor-exit v0

    return v1

    .line 454
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public endPairing(SI)Z
    .registers 7

    .line 503
    const-string v0, "endPairing"

    .line 504
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 506
    :try_start_6
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_a} :catch_19
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    if-nez v3, :cond_10

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 507
    :cond_10
    :try_start_10
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->terminatePairingRequest(CI)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 508
    :try_start_17
    monitor-exit v1

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_21

    .line 512
    :goto_1d
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_24

    .line 510
    :goto_21
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 514
    :goto_24
    monitor-exit v1

    return v2

    .line 515
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_e

    throw p0
.end method

.method public getCapabilities(S)Z
    .registers 5

    .line 164
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 166
    :try_start_4
    const-string v2, "getCapabilities"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 167
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->getCapabilitiesRequest(C)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 168
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 172
    :goto_1d
    const-string v2, "getCapabilities"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 170
    :goto_23
    const-string v2, "getCapabilities"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 174
    :goto_28
    monitor-exit v0

    return v1

    .line 175
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method protected getFrameworkCallback()Lcom/android/server/wifi/hal/WifiNanIface$Callback;
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 5

    .line 143
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 144
    :try_start_3
    const-string v1, "getName"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 145
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v1, :cond_16

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    return-object v1

    .line 147
    :cond_16
    :try_start_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mIfaceName:Ljava/lang/String;
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1e} :catch_20
    .catchall {:try_start_16 .. :try_end_1e} :catchall_e

    .line 148
    :try_start_1e
    monitor-exit v0

    return-object v1

    :catch_20
    move-exception v1

    goto :goto_24

    :catch_22
    move-exception v1

    goto :goto_2a

    .line 152
    :goto_24
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 150
    :goto_2a
    const-string v3, "getName"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 154
    :goto_2f
    monitor-exit v0

    return-object v2

    .line 155
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method

.method public initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 26

    .line 392
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 394
    :try_start_4
    const-string v0, "initiateDataPath"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_34
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_31
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v0, :cond_11

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception v0

    move-object p0, v0

    goto :goto_44

    :cond_11
    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    .line 395
    :try_start_24
    invoke-static/range {v3 .. v12}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanInitiateDataPathRequest(IIILandroid/net/MacAddress;Ljava/lang/String;Z[BLandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    move-result-object p2

    .line 398
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->initiateDataPathRequest(CLcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2e} :catch_34
    .catch Landroid/os/ServiceSpecificException; {:try_start_24 .. :try_end_2e} :catch_31
    .catchall {:try_start_24 .. :try_end_2e} :catchall_e

    const/4 p0, 0x1

    .line 399
    :try_start_2f
    monitor-exit v1

    return p0

    :catch_31
    move-exception v0

    move-object p1, v0

    goto :goto_37

    :catch_34
    move-exception v0

    move-object p1, v0

    goto :goto_3d

    .line 403
    :goto_37
    const-string p2, "initiateDataPath"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_42

    .line 401
    :goto_3d
    const-string p2, "initiateDataPath"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 405
    :goto_42
    monitor-exit v1

    return v2

    .line 406
    :goto_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_2f .. :try_end_45} :catchall_e

    throw p0
.end method

.method public initiateNanBootstrappingRequest(SILandroid/net/MacAddress;I[BBZ[B[B)Z
    .registers 12

    .line 522
    const-string v1, "initiateNanBootstrappingRequest"

    .line 523
    invoke-static/range {p2 .. p9}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanBootstrappingRequest(ILandroid/net/MacAddress;I[BBZ[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;

    move-result-object p2

    .line 525
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p3

    const/4 p4, 0x0

    .line 527
    :try_start_a
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result p5
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_e} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_e} :catch_1e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    if-nez p5, :cond_15

    :try_start_10
    monitor-exit p3
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return p4

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 528
    :cond_15
    :try_start_15
    iget-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p5, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->initiateBootstrappingRequest(CLcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_1b} :catch_1e
    .catchall {:try_start_15 .. :try_end_1b} :catchall_12

    const/4 p0, 0x1

    .line 529
    :try_start_1c
    monitor-exit p3

    return p0

    :catch_1e
    move-exception v0

    move-object p1, v0

    goto :goto_24

    :catch_21
    move-exception v0

    move-object p1, v0

    goto :goto_28

    .line 533
    :goto_24
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 531
    :goto_28
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 535
    :goto_2b
    monitor-exit p3

    return p4

    .line 536
    :goto_2d
    monitor-exit p3
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_12

    throw p0
.end method

.method public initiateNanPairingRequest(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z
    .registers 13

    .line 483
    const-string v1, "initiateNanPairingRequest"

    .line 484
    invoke-static/range {p2 .. p10}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanPairingRequest(ILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    move-result-object p2

    .line 487
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p3

    const/4 p4, 0x0

    .line 489
    :try_start_a
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result p5
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_e} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_e} :catch_1e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    if-nez p5, :cond_15

    :try_start_10
    monitor-exit p3
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return p4

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 490
    :cond_15
    :try_start_15
    iget-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p5, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->initiatePairingRequest(CLcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_1b} :catch_1e
    .catchall {:try_start_15 .. :try_end_1b} :catchall_12

    const/4 p0, 0x1

    .line 491
    :try_start_1c
    monitor-exit p3

    return p0

    :catch_1e
    move-exception v0

    move-object p1, v0

    goto :goto_24

    :catch_21
    move-exception v0

    move-object p1, v0

    goto :goto_28

    .line 495
    :goto_24
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 493
    :goto_28
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 497
    :goto_2b
    monitor-exit p3

    return p4

    .line 498
    :goto_2d
    monitor-exit p3
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_12

    throw p0
.end method

.method public publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z
    .registers 9

    .line 239
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 241
    :try_start_4
    const-string v2, "publish"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 242
    :cond_10
    :try_start_10
    invoke-static {p2, p3, p4, p5}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanPublishRequest(BLandroid/net/wifi/aware/PublishConfig;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    move-result-object p2

    .line 244
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->startPublishRequest(CLcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1d
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    const/4 p0, 0x1

    .line 245
    :try_start_1b
    monitor-exit v0

    return p0

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 249
    :goto_21
    const-string p2, "publish"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 247
    :goto_27
    const-string p2, "publish"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 251
    :goto_2c
    monitor-exit v0

    return v1

    .line 252
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z
    .registers 6

    .line 113
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 114
    :try_start_3
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_45

    .line 115
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;

    if-eqz v1, :cond_1d

    .line 116
    const-string p0, "WifiNanIfaceAidlImpl"

    const-string p1, "Framework callback is already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    monitor-exit v0

    return v2

    :cond_1d
    if-nez p1, :cond_28

    .line 119
    const-string p0, "WifiNanIfaceAidlImpl"

    const-string p1, "Cannot register a null framework callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    return v2

    .line 124
    :cond_28
    :try_start_28
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mHalCallback:Lcom/android/server/wifi/hal/WifiNanIfaceCallbackAidlImpl;

    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;)V

    .line 125
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiNanIface$Callback;
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_31} :catch_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_28 .. :try_end_31} :catch_34
    .catchall {:try_start_28 .. :try_end_31} :catchall_e

    const/4 p0, 0x1

    .line 126
    :try_start_32
    monitor-exit v0

    return p0

    :catch_34
    move-exception p1

    goto :goto_38

    :catch_36
    move-exception p1

    goto :goto_3e

    .line 130
    :goto_38
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_43

    .line 128
    :goto_3e
    const-string v1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 132
    :goto_43
    monitor-exit v0

    return v2

    .line 133
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_32 .. :try_end_46} :catchall_e

    throw p0
.end method

.method public respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 22

    .line 419
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 421
    :try_start_4
    const-string v0, "respondToDataPathRequest"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_2b
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v0, :cond_11

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception v0

    move-object p0, v0

    goto :goto_3e

    :cond_11
    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    .line 423
    :try_start_1e
    invoke-static/range {v3 .. v10}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanRespondToDataPathIndicationRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    move-result-object p2

    .line 426
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->respondToDataPathIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_28} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_1e .. :try_end_28} :catch_2b
    .catchall {:try_start_1e .. :try_end_28} :catchall_e

    const/4 p0, 0x1

    .line 427
    :try_start_29
    monitor-exit v1

    return p0

    :catch_2b
    move-exception v0

    move-object p1, v0

    goto :goto_31

    :catch_2e
    move-exception v0

    move-object p1, v0

    goto :goto_37

    .line 431
    :goto_31
    const-string p2, "respondToDataPathRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3c

    .line 429
    :goto_37
    const-string p2, "respondToDataPathRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 433
    :goto_3c
    monitor-exit v1

    return v2

    .line 434
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_29 .. :try_end_3f} :catchall_e

    throw p0
.end method

.method public respondToNanBootstrappingRequest(SIZBI)Z
    .registers 7

    .line 542
    const-string v0, "respondToNanBootstrappingRequest"

    .line 543
    invoke-static {p2, p3, p4, p5}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanBootstrappingResponse(IZBI)Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;

    move-result-object p2

    .line 545
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p3

    const/4 p4, 0x0

    .line 547
    :try_start_a
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result p5
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_e} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_e} :catch_1d
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    if-nez p5, :cond_14

    :try_start_10
    monitor-exit p3
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return p4

    :catchall_12
    move-exception p0

    goto :goto_2a

    .line 548
    :cond_14
    :try_start_14
    iget-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p5, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->respondToBootstrappingIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_1a} :catch_1d
    .catchall {:try_start_14 .. :try_end_1a} :catchall_12

    const/4 p0, 0x1

    .line 550
    :try_start_1b
    monitor-exit p3

    return p0

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_25

    .line 554
    :goto_21
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 552
    :goto_25
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 556
    :goto_28
    monitor-exit p3

    return p4

    .line 557
    :goto_2a
    monitor-exit p3
    :try_end_2b
    .catchall {:try_start_1b .. :try_end_2b} :catchall_12

    throw p0
.end method

.method public respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z
    .registers 13

    .line 461
    const-string v1, "respondToPairingRequest"

    .line 462
    invoke-static/range {p2 .. p10}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createRespondToPairingIndicationRequest(IZ[BZI[BLjava/lang/String;II)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;

    move-result-object p2

    .line 465
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p3

    const/4 p4, 0x0

    .line 467
    :try_start_a
    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result p5
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_e} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_e} :catch_1e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    if-nez p5, :cond_15

    :try_start_10
    monitor-exit p3
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    return p4

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 468
    :cond_15
    :try_start_15
    iget-object p5, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p5, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->respondToPairingIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_1b} :catch_1e
    .catchall {:try_start_15 .. :try_end_1b} :catchall_12

    const/4 p0, 0x1

    .line 469
    :try_start_1c
    monitor-exit p3

    return p0

    :catch_1e
    move-exception v0

    move-object p1, v0

    goto :goto_24

    :catch_21
    move-exception v0

    move-object p1, v0

    goto :goto_28

    .line 473
    :goto_24
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 471
    :goto_28
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 475
    :goto_2b
    monitor-exit p3

    return p4

    .line 476
    :goto_2d
    monitor-exit p3
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_12

    throw p0
.end method

.method public resume(SB)Z
    .registers 7

    .line 579
    const-string v0, "resume"

    .line 580
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 582
    :try_start_6
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_a} :catch_19
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    if-nez v3, :cond_10

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 583
    :cond_10
    :try_start_10
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->resumeRequest(CB)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 584
    :try_start_17
    monitor-exit v1

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_21

    .line 588
    :goto_1d
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_24

    .line 586
    :goto_21
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 590
    :goto_24
    monitor-exit v1

    return v2

    .line 591
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_e

    throw p0
.end method

.method public sendMessage(SBILandroid/net/MacAddress;[B[B)Z
    .registers 10

    .line 285
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 287
    :try_start_4
    const-string v2, "sendMessage"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 288
    :cond_10
    :try_start_10
    invoke-static {p2, p3, p4, p5, p6}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanTransmitFollowupRequest(BILandroid/net/MacAddress;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;

    move-result-object p2

    .line 290
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->transmitFollowupRequest(CLcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1d
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    const/4 p0, 0x1

    .line 291
    :try_start_1b
    monitor-exit v0

    return p0

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 295
    :goto_21
    const-string p2, "sendMessage"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 293
    :goto_27
    const-string p2, "sendMessage"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 297
    :goto_2c
    monitor-exit v0

    return v1

    .line 298
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public stopPublish(SB)Z
    .registers 6

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 309
    :try_start_4
    const-string v2, "stopPublish"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 310
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->stopPublishRequest(CB)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 311
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 315
    :goto_1d
    const-string p2, "stopPublish"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 313
    :goto_23
    const-string p2, "stopPublish"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 317
    :goto_28
    monitor-exit v0

    return v1

    .line 318
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public stopSubscribe(SB)Z
    .registers 6

    .line 327
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 329
    :try_start_4
    const-string v2, "stopSubscribe"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_19
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 330
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->stopSubscribeRequest(CB)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 331
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    .line 335
    :goto_1d
    const-string p2, "stopSubscribe"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_28

    .line 333
    :goto_23
    const-string p2, "stopSubscribe"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 337
    :goto_28
    monitor-exit v0

    return v1

    .line 338
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_e

    throw p0
.end method

.method public subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z
    .registers 9

    .line 262
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 264
    :try_start_4
    const-string v2, "subscribe"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_1d
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2e

    .line 265
    :cond_10
    :try_start_10
    invoke-static {p2, p3, p4, p5}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->createNanSubscribeRequest(BLandroid/net/wifi/aware/SubscribeConfig;[B[B)Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;

    move-result-object p2

    .line 267
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {p3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->startSubscribeRequest(CLcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1f
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1d
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    const/4 p0, 0x1

    .line 268
    :try_start_1b
    monitor-exit v0

    return p0

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_27

    .line 272
    :goto_21
    const-string p2, "subscribe"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2c

    .line 270
    :goto_27
    const-string p2, "subscribe"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 274
    :goto_2c
    monitor-exit v0

    return v1

    .line 275
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_e

    throw p0
.end method

.method public suspend(SB)Z
    .registers 7

    .line 562
    const-string v0, "suspend"

    .line 563
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 565
    :try_start_6
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->checkIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_a} :catch_19
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    if-nez v3, :cond_10

    :try_start_c
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 566
    :cond_10
    :try_start_10
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->mWifiNanIface:Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;

    int-to-char p1, p1

    invoke-interface {v3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->suspendRequest(CB)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_19
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 p0, 0x1

    .line 567
    :try_start_17
    monitor-exit v1

    return p0

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_21

    .line 571
    :goto_1d
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_24

    .line 569
    :goto_21
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 573
    :goto_24
    monitor-exit v1

    return v2

    .line 574
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_e

    throw p0
.end method
