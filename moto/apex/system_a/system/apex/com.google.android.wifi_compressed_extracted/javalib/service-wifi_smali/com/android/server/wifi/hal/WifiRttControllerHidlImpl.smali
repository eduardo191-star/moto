.class public Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;
.super Ljava/lang/Object;
.source "WifiRttControllerHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiRttController;


# instance fields
.field private mRangingResultsCallbacks:Ljava/util/Set;

.field private mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

.field private mVerboseLoggingEnabled:Z

.field private mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

.field private mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

.field private mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

.field private final mWifiRttControllerEventCallback:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback;

.field private final mWifiRttControllerEventCallback14:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback14;

.field private final mWifiRttControllerEventCallback16:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;


# direct methods
.method public static synthetic $r8$lambda$0yAmeqpamn98ae3rD6PkR8HBuBs(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$updateRttCapabilities$6(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5doMVBD_IGO47nUZuathivpZK7k(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILjava/util/List;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$rangeCancel$3(ILjava/util/List;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$97wFqwhBHfZxxpytNjpK7mtuxy8(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$updateRttCapabilities$7(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FuMC6Mh_o-XnTyqtx0x82JNy3Ds(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$validate$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Wwo98R1TTi1wGE6Wa9djrJ2w1WY(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$setup$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$m0_MzR9OFoAa2NuqjewCVWjpDPQ(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$updateRttCapabilities$5(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q_dx-S-HGFDom-ScSdrx7GbZ3R4(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$rangeRequest$2(ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uzbLj_glYXp5ZbgBSfvws7WkBI8(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->lambda$validateInternal$4(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mconvertHalResultsRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalResultsRangingResults(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconvertHalResultsRangingResults14(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalResultsRangingResults14(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconvertHalResultsRangingResults16(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalResultsRangingResults16(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdispatchOnRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V
    .registers 3

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    .line 65
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    .line 70
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    .line 72
    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    .line 73
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    .line 74
    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    .line 75
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback;

    .line 76
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback14;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback14;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback14:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback14;

    .line 77
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback16:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;

    return-void
.end method

.method private convertHalResultsRangingResults(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 15

    .line 377
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 378
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v2, :cond_ca

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;

    .line 379
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 380
    iget-object v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v7, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v7

    const/4 v8, 0x0

    .line 383
    :try_start_28
    new-instance v9, Landroid/net/wifi/rtt/ResponderLocation;

    invoke-direct {v9, v6, v7}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    .line 384
    invoke-virtual {v9}, Landroid/net/wifi/rtt/ResponderLocation;->isValid()Z

    move-result v10
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_31} :catch_36

    if-nez v10, :cond_34

    goto :goto_48

    :cond_34
    move-object v8, v9

    goto :goto_48

    :catch_36
    move-exception v9

    .line 389
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ResponderLocation: lci/lcr parser failed exception -- "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :goto_48
    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->successNumber:I

    const/4 v10, 0x1

    if-gt v9, v10, :cond_68

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->distanceSdInMm:I

    if-eqz v9, :cond_68

    .line 393
    iget-boolean v9, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v9, :cond_66

    .line 394
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "postProcessResults: non-zero distance stdev with 0||1 num samples!? result="

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    :cond_66
    iput v3, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->distanceSdInMm:I

    .line 399
    :cond_68
    new-instance v9, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v9}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->status:I

    .line 400
    invoke-direct {p0, v11}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalStatusToFrameworkStatus(I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-object v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->addr:[B

    .line 401
    invoke-static {v11}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->distanceInMm:I

    .line 402
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->distanceSdInMm:I

    .line 403
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->rssi:I

    div-int/lit8 v11, v11, -0x2

    .line 404
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-byte v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->numberPerBurstPeer:B

    .line 405
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->successNumber:I

    .line 406
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    .line 407
    invoke-virtual {v9, v6}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 408
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 409
    invoke-virtual {v6, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-wide v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->timeStampInUs:J

    const-wide/16 v11, 0x3e8

    div-long/2addr v7, v11

    .line 410
    invoke-virtual {v6, v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttResult;->type:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_bc

    goto :goto_bd

    :cond_bc
    move v10, v3

    .line 412
    :goto_bd
    invoke-virtual {v6, v10}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v5

    .line 413
    invoke-virtual {v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v5

    .line 399
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_ca
    return-object v1
.end method

.method private convertHalResultsRangingResults14(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 15

    .line 420
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 421
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v2, :cond_ca

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;

    .line 422
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 423
    iget-object v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v7, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v7

    const/4 v8, 0x0

    .line 426
    :try_start_28
    new-instance v9, Landroid/net/wifi/rtt/ResponderLocation;

    invoke-direct {v9, v6, v7}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    .line 427
    invoke-virtual {v9}, Landroid/net/wifi/rtt/ResponderLocation;->isValid()Z

    move-result v10
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_31} :catch_36

    if-nez v10, :cond_34

    goto :goto_48

    :cond_34
    move-object v8, v9

    goto :goto_48

    :catch_36
    move-exception v9

    .line 432
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ResponderLocation: lci/lcr parser failed exception -- "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    :goto_48
    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->successNumber:I

    const/4 v10, 0x1

    if-gt v9, v10, :cond_68

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->distanceSdInMm:I

    if-eqz v9, :cond_68

    .line 436
    iget-boolean v9, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v9, :cond_66

    .line 437
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "postProcessResults: non-zero distance stdev with 0||1 num samples!? result="

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    :cond_66
    iput v3, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->distanceSdInMm:I

    .line 442
    :cond_68
    new-instance v9, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v9}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->status:I

    .line 443
    invoke-direct {p0, v11}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalStatusToFrameworkStatus(I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-object v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->addr:[B

    .line 444
    invoke-static {v11}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->distanceInMm:I

    .line 445
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->distanceSdInMm:I

    .line 446
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->rssi:I

    div-int/lit8 v11, v11, -0x2

    .line 447
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-byte v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->numberPerBurstPeer:B

    .line 448
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->successNumber:I

    .line 449
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    .line 450
    invoke-virtual {v9, v6}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 451
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 452
    invoke-virtual {v6, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-wide v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->timeStampInUs:J

    const-wide/16 v11, 0x3e8

    div-long/2addr v7, v11

    .line 453
    invoke-virtual {v6, v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttResult;->type:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_bc

    goto :goto_bd

    :cond_bc
    move v10, v3

    .line 455
    :goto_bd
    invoke-virtual {v6, v10}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v5

    .line 456
    invoke-virtual {v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v5

    .line 442
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_ca
    return-object v1
.end method

.method private convertHalResultsRangingResults16(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 15

    .line 463
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 464
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v2, :cond_ca

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;

    .line 465
    iget-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 466
    iget-object v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;

    iget-object v7, v7, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiInformationElement;->data:Ljava/util/ArrayList;

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v7

    const/4 v8, 0x0

    .line 469
    :try_start_28
    new-instance v9, Landroid/net/wifi/rtt/ResponderLocation;

    invoke-direct {v9, v6, v7}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    .line 470
    invoke-virtual {v9}, Landroid/net/wifi/rtt/ResponderLocation;->isValid()Z

    move-result v10
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_31} :catch_36

    if-nez v10, :cond_34

    goto :goto_48

    :cond_34
    move-object v8, v9

    goto :goto_48

    :catch_36
    move-exception v9

    .line 475
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ResponderLocation: lci/lcr parser failed exception -- "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    :goto_48
    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->successNumber:I

    const/4 v10, 0x1

    if-gt v9, v10, :cond_68

    iget v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->distanceSdInMm:I

    if-eqz v9, :cond_68

    .line 479
    iget-boolean v9, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v9, :cond_66

    .line 480
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "postProcessResults: non-zero distance stdev with 0||1 num samples!? result="

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    :cond_66
    iput v3, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->distanceSdInMm:I

    .line 485
    :cond_68
    new-instance v9, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v9}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->status:I

    .line 486
    invoke-direct {p0, v11}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertHalStatusToFrameworkStatus(I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-object v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->addr:[B

    .line 487
    invoke-static {v11}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->distanceInMm:I

    .line 488
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->distanceSdInMm:I

    .line 489
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->rssi:I

    div-int/lit8 v11, v11, -0x2

    .line 490
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget-byte v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->numberPerBurstPeer:B

    .line 491
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    iget v11, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->successNumber:I

    .line 492
    invoke-virtual {v9, v11}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v9

    .line 493
    invoke-virtual {v9, v6}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 494
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    .line 495
    invoke-virtual {v6, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget-wide v7, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->timeStampInUs:J

    const-wide/16 v11, 0x3e8

    div-long/2addr v7, v11

    .line 496
    invoke-virtual {v6, v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v6

    iget v5, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttResult;->type:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_bc

    goto :goto_bd

    :cond_bc
    move v10, v3

    .line 498
    :goto_bd
    invoke-virtual {v6, v10}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v5

    .line 499
    invoke-virtual {v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v5

    .line 485
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_ca
    return-object v1
.end method

.method private convertHalStatusToFrameworkStatus(I)I
    .registers 3

    packed-switch p1, :pswitch_data_40

    .line 540
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized RttStatus: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerHidl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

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

.method private static convertRangingRequestToRttConfigs(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;
    .registers 12

    .line 609
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 613
    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_106

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/rtt/ResponderConfig;

    .line 614
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;-><init>()V

    .line 616
    iget-object v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->addr:[B

    array-length v7, v6

    const/4 v8, 0x0

    invoke-static {v5, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 620
    :try_start_31
    iget-boolean v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_39

    move v5, v6

    goto :goto_3a

    :cond_39
    move v5, v7

    :goto_3a
    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->type:I

    if-ne v5, v7, :cond_4d

    if-eqz p1, :cond_4d

    .line 621
    iget-boolean v5, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    if-nez v5, :cond_4d

    .line 622
    const-string v3, "Device does not support one-sided RTT"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    :catch_4a
    move-exception v3

    goto/16 :goto_ef

    .line 626
    :cond_4d
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPeerTypeFromResponderType(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->peer:I

    .line 627
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halChannelWidthFromResponderChannelWidth(I)I

    move-result v9

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->width:I

    .line 629
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq:I

    .line 630
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq0:I

    .line 631
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq1:I

    .line 632
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthFromResponderChannelWidth(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->bw:I

    .line 633
    iget v3, v3, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreambleFromResponderPreamble(I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->preamble:I

    .line 634
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->bw:I

    invoke-static {v5, v3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateBwAndPreambleCombination(II)V

    .line 636
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->peer:I

    const/4 v5, 0x5

    const/4 v9, 0x3

    if-ne v3, v5, :cond_a1

    .line 637
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLci:Z

    .line 638
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLcr:Z

    .line 639
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->burstPeriod:I

    .line 640
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numBurst:I

    .line 641
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numFramesPerBurst:I

    .line 642
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numRetriesPerRttFrame:I

    .line 643
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numRetriesPerFtmr:I

    .line 644
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiRttController;->getOptimumBurstDuration(I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->burstDuration:I

    goto :goto_ea

    .line 647
    :cond_a1
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLci:Z

    .line 648
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLcr:Z

    .line 649
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->burstPeriod:I

    .line 650
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numBurst:I

    .line 651
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numFramesPerBurst:I

    .line 652
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->type:I

    if-ne v3, v6, :cond_b3

    move v3, v8

    goto :goto_b4

    :cond_b3
    move v3, v9

    :goto_b4
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numRetriesPerRttFrame:I

    .line 653
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->numRetriesPerFtmr:I

    .line 654
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiRttController;->getOptimumBurstDuration(I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->burstDuration:I

    if-eqz p1, :cond_ea

    .line 658
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLci:Z

    if-eqz v3, :cond_cc

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    if-eqz v3, :cond_cc

    move v3, v7

    goto :goto_cd

    :cond_cc
    move v3, v8

    :goto_cd
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLci:Z

    .line 659
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLcr:Z

    if-eqz v3, :cond_d8

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    if-eqz v3, :cond_d8

    move v8, v7

    :cond_d8
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->mustRequestLcr:Z

    .line 660
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->bw:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->bw:I

    .line 661
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->preamble:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttConfig;->preamble:I
    :try_end_ea
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_ea} :catch_4a

    .line 669
    :cond_ea
    :goto_ea
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 665
    :goto_ef
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid configuration: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13

    :cond_106
    return-object v1
.end method

.method private static convertRangingRequestToRttConfigs14(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;
    .registers 13

    .line 695
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    .line 696
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 700
    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/rtt/ResponderConfig;

    .line 701
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;-><init>()V

    .line 703
    iget-object v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->addr:[B

    array-length v7, v6

    const/4 v8, 0x0

    invoke-static {v5, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 707
    :try_start_31
    iget-boolean v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_39

    move v5, v6

    goto :goto_3a

    :cond_39
    move v5, v7

    :goto_3a
    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->type:I

    if-ne v5, v7, :cond_4d

    if-eqz p1, :cond_4d

    .line 708
    iget-boolean v5, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    if-nez v5, :cond_4d

    .line 709
    const-string v3, "Device does not support one-sided RTT"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    :catch_4a
    move-exception v3

    goto/16 :goto_e0

    .line 713
    :cond_4d
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPeerTypeFromResponderType(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->peer:I

    .line 714
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halChannelWidthFromResponderChannelWidth(I)I

    move-result v9

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->width:I

    .line 716
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq:I

    .line 717
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq0:I

    .line 718
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq1:I

    .line 719
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthFromResponderChannelWidth(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->bw:I

    .line 720
    iget v3, v3, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreamble14FromResponderPreamble(I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->preamble:I

    .line 722
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->peer:I

    const/4 v5, 0x5

    const/16 v9, 0x9

    const/4 v10, 0x3

    if-ne v3, v5, :cond_98

    .line 723
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLci:Z

    .line 724
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLcr:Z

    .line 725
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->burstPeriod:I

    .line 726
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numBurst:I

    .line 727
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numFramesPerBurst:I

    .line 728
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numRetriesPerRttFrame:I

    .line 729
    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numRetriesPerFtmr:I

    .line 730
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->burstDuration:I

    goto :goto_db

    .line 732
    :cond_98
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLci:Z

    .line 733
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLcr:Z

    .line 734
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->burstPeriod:I

    .line 735
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numBurst:I

    .line 736
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numFramesPerBurst:I

    .line 737
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->type:I

    if-ne v3, v6, :cond_aa

    move v3, v8

    goto :goto_ab

    :cond_aa
    move v3, v10

    :goto_ab
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numRetriesPerRttFrame:I

    .line 738
    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->numRetriesPerFtmr:I

    .line 739
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->burstDuration:I

    if-eqz p1, :cond_db

    .line 742
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLci:Z

    if-eqz v3, :cond_bd

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    if-eqz v3, :cond_bd

    move v3, v7

    goto :goto_be

    :cond_bd
    move v3, v8

    :goto_be
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLci:Z

    .line 743
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLcr:Z

    if-eqz v3, :cond_c9

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    if-eqz v3, :cond_c9

    move v8, v7

    :cond_c9
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->mustRequestLcr:Z

    .line 744
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->bw:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->bw:I

    .line 745
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->preamble:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttConfig;->preamble:I
    :try_end_db
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_db} :catch_4a

    .line 753
    :cond_db
    :goto_db
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 749
    :goto_e0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid configuration: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13

    :cond_f7
    return-object v1
.end method

.method private static convertRangingRequestToRttConfigs16(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;
    .registers 13

    .line 762
    const-string v0, "WifiRttControllerHidl"

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    .line 763
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 767
    iget-object v2, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/rtt/ResponderConfig;

    .line 768
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;-><init>()V

    .line 770
    iget-object v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->addr:[B

    array-length v7, v6

    const/4 v8, 0x0

    invoke-static {v5, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 774
    :try_start_31
    iget-boolean v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_39

    move v5, v6

    goto :goto_3a

    :cond_39
    move v5, v7

    :goto_3a
    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->type:I

    if-ne v5, v7, :cond_4d

    if-eqz p1, :cond_4d

    .line 775
    iget-boolean v5, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    if-nez v5, :cond_4d

    .line 776
    const-string v3, "Device does not support one-sided RTT"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    :catch_4a
    move-exception v3

    goto/16 :goto_e0

    .line 780
    :cond_4d
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPeerTypeFromResponderType(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->peer:I

    .line 781
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v9}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halChannelWidthFromResponderChannelWidth(I)I

    move-result v9

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->width:I

    .line 783
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    .line 784
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq0:I

    .line 785
    iget v9, v3, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iput v9, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq1:I

    .line 786
    iget v5, v3, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthFromResponderChannelWidth(I)I

    move-result v5

    iput v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->bw:I

    .line 787
    iget v3, v3, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreamble14FromResponderPreamble(I)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->preamble:I

    .line 789
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->peer:I

    const/4 v5, 0x5

    const/16 v9, 0x9

    const/4 v10, 0x3

    if-ne v3, v5, :cond_98

    .line 790
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLci:Z

    .line 791
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLcr:Z

    .line 792
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->burstPeriod:I

    .line 793
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numBurst:I

    .line 794
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numFramesPerBurst:I

    .line 795
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numRetriesPerRttFrame:I

    .line 796
    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numRetriesPerFtmr:I

    .line 797
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->burstDuration:I

    goto :goto_db

    .line 799
    :cond_98
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLci:Z

    .line 800
    iput-boolean v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLcr:Z

    .line 801
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->burstPeriod:I

    .line 802
    iput v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numBurst:I

    .line 803
    iget v3, p0, Landroid/net/wifi/rtt/RangingRequest;->mRttBurstSize:I

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numFramesPerBurst:I

    .line 804
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->type:I

    if-ne v3, v6, :cond_aa

    move v3, v8

    goto :goto_ab

    :cond_aa
    move v3, v10

    :goto_ab
    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numRetriesPerRttFrame:I

    .line 805
    iput v10, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->numRetriesPerFtmr:I

    .line 806
    iput v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->burstDuration:I

    if-eqz p1, :cond_db

    .line 809
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLci:Z

    if-eqz v3, :cond_bd

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    if-eqz v3, :cond_bd

    move v3, v7

    goto :goto_be

    :cond_bd
    move v3, v8

    :goto_be
    iput-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLci:Z

    .line 810
    iget-boolean v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLcr:Z

    if-eqz v3, :cond_c9

    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    if-eqz v3, :cond_c9

    move v8, v7

    :cond_c9
    iput-boolean v8, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->mustRequestLcr:Z

    .line 811
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->bw:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->bw:I

    .line 812
    iget v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->preamble:I

    invoke-static {v3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I

    move-result v3

    iput v3, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttConfig;->preamble:I
    :try_end_db
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_db} :catch_4a

    .line 820
    :cond_db
    :goto_db
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 816
    :goto_e0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid configuration: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13

    :cond_f7
    return-object v1
.end method

.method private dispatchOnRangingResults(ILjava/util/List;)V
    .registers 4

    .line 967
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

    .line 968
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;->onRangingResults(ILjava/util/List;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private static halChannelWidthFromResponderChannelWidth(I)I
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

    .line 859
    :cond_13
    const-string v0, "halChannelWidthFromResponderChannelWidth: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static halRttChannelBandwidthCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I
    .registers 4

    move v0, p0

    :goto_1
    if-eqz v0, :cond_b

    .line 928
    iget v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    and-int/2addr v1, v0

    if-nez v1, :cond_b

    shr-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    if-eqz v0, :cond_e

    return v0

    .line 936
    :cond_e
    const-string v0, "RTT BW="

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static halRttChannelBandwidthFromResponderChannelWidth(I)I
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

    .line 878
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

.method private static halRttPeerTypeFromResponderType(I)I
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

    .line 839
    :cond_10
    const-string v0, "halRttPeerTypeFromResponderType: bad "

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

.method private static halRttPreamble14FromResponderPreamble(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    if-eq p0, v0, :cond_17

    if-eq p0, v1, :cond_15

    const/4 v0, 0x3

    if-ne p0, v0, :cond_e

    const/16 p0, 0x8

    return p0

    .line 912
    :cond_e
    const-string v0, "halRttPreamble14FromResponderPreamble: bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_15
    const/4 p0, 0x4

    return p0

    :cond_17
    return v1

    :cond_18
    return v0
.end method

.method private static halRttPreambleCapabilityLimiter(ILcom/android/server/wifi/hal/WifiRttController$Capabilities;)I
    .registers 4

    move v0, p0

    :goto_1
    if-eqz v0, :cond_b

    .line 952
    iget v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    and-int/2addr v1, v0

    if-nez v1, :cond_b

    shr-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    if-eqz v0, :cond_e

    return v0

    .line 960
    :cond_e
    const-string v0, "RTT Preamble="

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static halRttPreambleFromResponderPreamble(I)I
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

    .line 896
    :cond_11
    const-string v0, "halRttPreambleFromResponderPreamble: bad "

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

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiRttControllerHidl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 980
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    return-void
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 973
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 974
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerHidl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$rangeCancel$3(ILjava/util/List;)Ljava/lang/Boolean;
    .registers 4

    .line 139
    const-string v0, "rangeCancel"

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->rangeCancelInternal(Ljava/lang/String;ILjava/util/List;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$rangeRequest$2(ILandroid/net/wifi/rtt/RangingRequest;)Ljava/lang/Boolean;
    .registers 4

    .line 130
    const-string v0, "rangeRequest"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->rangeRequestInternal(Ljava/lang/String;ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setup$0()Ljava/lang/Boolean;
    .registers 2

    .line 86
    const-string v0, "setup"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->setupInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$updateRttCapabilities$5(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V
    .registers 5

    .line 553
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    const-string v1, "WifiRttControllerHidl"

    if-eqz v0, :cond_1a

    .line 554
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "updateRttCapabilities: error requesting capabilities -- code="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 559
    :cond_1a
    iget-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2f

    .line 560
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "updateRttCapabilities: RTT capabilities="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    :cond_2f
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-void
.end method

.method private synthetic lambda$updateRttCapabilities$6(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;)V
    .registers 5

    .line 568
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    const-string v1, "WifiRttControllerHidl"

    if-eqz v0, :cond_1a

    .line 569
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "updateRttCapabilities: error requesting capabilities -- code="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 574
    :cond_1a
    iget-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2f

    .line 575
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "updateRttCapabilities: RTT capabilities="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :cond_2f
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-void
.end method

.method private synthetic lambda$updateRttCapabilities$7(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;)V
    .registers 5

    .line 583
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    const-string v1, "WifiRttControllerHidl"

    if-eqz v0, :cond_1a

    .line 584
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "updateRttCapabilities: error requesting capabilities -- code="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 589
    :cond_1a
    iget-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2f

    .line 590
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "updateRttCapabilities: RTT capabilities="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    :cond_2f
    new-instance p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-void
.end method

.method private synthetic lambda$validate$1()Ljava/lang/Boolean;
    .registers 2

    .line 113
    const-string v0, "validate"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$validateInternal$4(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;)V
    .registers 5

    .line 176
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 177
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_a
    return-void
.end method

.method private rangeRequestInternal(Ljava/lang/String;ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 5

    .line 187
    iget-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2d

    .line 188
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "rangeRequest: cmdId="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", # of requests="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p3, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    .line 189
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", request="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 188
    const-string v0, "WifiRttControllerHidl"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_2d
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->updateRttCapabilities()V

    .line 193
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    if-eqz p1, :cond_39

    .line 194
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->sendRangeRequest16(ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result p0

    return p0

    .line 195
    :cond_39
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    if-eqz p1, :cond_42

    .line 196
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->sendRangeRequest14(ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result p0

    return p0

    .line 198
    :cond_42
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->sendRangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result p0

    return p0
.end method

.method private sendRangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 7

    .line 203
    const-string v0, "sendRangeRequest"

    .line 204
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    .line 205
    invoke-static {p2, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertRangingRequestToRttConfigs(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 v1, 0x0

    .line 206
    const-string v2, "WifiRttControllerHidl"

    if-nez p2, :cond_13

    .line 207
    const-string p0, "sendRangeRequest: invalid request parameters"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 210
    :cond_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_28

    .line 211
    const-string p2, "sendRangeRequest: all requests invalidated"

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V

    const/4 p0, 0x1

    return p0

    .line 217
    :cond_28
    :try_start_28
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->rangeRequest(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p1

    .line 218
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_32} :catch_33

    return p0

    :catch_33
    move-exception p1

    .line 220
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method private sendRangeRequest14(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 7

    .line 226
    const-string v0, "sendRangeRequest14"

    .line 227
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    .line 228
    invoke-static {p2, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertRangingRequestToRttConfigs14(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 v1, 0x0

    .line 229
    const-string v2, "WifiRttControllerHidl"

    if-nez p2, :cond_13

    .line 230
    const-string p0, "sendRangeRequest14: invalid request parameters"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 233
    :cond_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_28

    .line 234
    const-string p2, "sendRangeRequest14: all requests invalidated"

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V

    const/4 p0, 0x1

    return p0

    .line 240
    :cond_28
    :try_start_28
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;->rangeRequest_1_4(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p1

    .line 241
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_32} :catch_33

    return p0

    :catch_33
    move-exception p1

    .line 243
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method private sendRangeRequest16(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 7

    .line 249
    const-string v0, "sendRangeRequest16"

    .line 250
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    .line 251
    invoke-static {p2, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->convertRangingRequestToRttConfigs16(Landroid/net/wifi/rtt/RangingRequest;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 v1, 0x0

    .line 252
    const-string v2, "WifiRttControllerHidl"

    if-nez p2, :cond_13

    .line 253
    const-string p0, "sendRangeRequest16: invalid request parameters"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 256
    :cond_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_28

    .line 257
    const-string p2, "sendRangeRequest16: all requests invalidated"

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->dispatchOnRangingResults(ILjava/util/List;)V

    const/4 p0, 0x1

    return p0

    .line 263
    :cond_28
    :try_start_28
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;->rangeRequest_1_6(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p1

    .line 264
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_32} :catch_33

    return p0

    :catch_33
    move-exception p1

    .line 266
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method private setupInternal(Ljava/lang/String;)Z
    .registers 4

    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    if-eqz v0, :cond_c

    .line 157
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback16:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;->registerEventCallback_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    goto :goto_1d

    :catch_a
    move-exception v0

    goto :goto_22

    .line 158
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    if-eqz v0, :cond_16

    .line 159
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback14:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback14;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;->registerEventCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttControllerEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    goto :goto_1d

    .line 161
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttControllerEventCallback:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttControllerEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1d} :catch_a

    .line 167
    :goto_1d
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->updateRttCapabilities()V

    const/4 p0, 0x1

    return p0

    .line 164
    :goto_22
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private updateRttCapabilities()V
    .registers 5

    .line 546
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    if-eqz v0, :cond_5

    goto :goto_47

    .line 547
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    const-string v1, "updateRttCapabilities"

    const-string v2, "WifiRttControllerHidl"

    if-eqz v0, :cond_10

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController16:Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;

    if-eqz v0, :cond_1f

    .line 551
    new-instance v3, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    invoke-interface {v0, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;->getCapabilities_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController$getCapabilities_1_6Callback;)V

    goto :goto_3a

    :catch_1d
    move-exception v0

    goto :goto_37

    .line 565
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;

    if-eqz v0, :cond_2c

    .line 566
    new-instance v3, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    invoke-interface {v0, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;->getCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController$getCapabilities_1_4Callback;)V

    goto :goto_3a

    .line 581
    :cond_2c
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    new-instance v3, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    invoke-interface {v0, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController$getCapabilitiesCallback;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_36} :catch_1d

    goto :goto_3a

    .line 598
    :goto_37
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 601
    :goto_3a
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    if-eqz p0, :cond_47

    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    if-nez p0, :cond_47

    .line 602
    const-string p0, "Firmware indicates RTT is not supported - but device supports RTT - ignored!?"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    :goto_47
    return-void
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 984
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    if-nez p0, :cond_1d

    .line 985
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiRttController is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiRttControllerHidl"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 988
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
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

    .line 688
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

.method private validateInternal(Ljava/lang/String;)Z
    .registers 5

    .line 172
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 174
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    new-instance v2, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->getBoundIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController$getBoundIfaceCallback;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception v1

    .line 181
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 183
    :goto_16
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 146
    const-string v0, "WifiRttController:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mIWifiRttController: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mRttCapabilities: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 93
    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRttCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-object p0
.end method

.method public rangeCancel(ILjava/util/List;)Z
    .registers 5

    .line 138
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILjava/util/List;)V

    const-string p1, "rangeCancel"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method rangeCancelInternal(Ljava/lang/String;ILjava/util/List;)Z
    .registers 6

    .line 272
    iget-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rangeCancel: cmdId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiRttControllerHidl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    :cond_17
    :try_start_17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_20
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/MacAddress;

    .line 276
    invoke-virtual {v1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :catch_34
    move-exception p2

    goto :goto_41

    .line 278
    :cond_36
    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mWifiRttController:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;

    invoke-interface {p3, p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;->rangeCancel(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 279
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_40} :catch_34

    return p0

    .line 281
    :goto_41
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z
    .registers 5

    .line 129
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILandroid/net/wifi/rtt/RangingRequest;)V

    const-string p1, "rangeRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V
    .registers 2

    .line 102
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->mRangingResultsCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    .line 103
    const-string p0, "WifiRttControllerHidl"

    const-string p1, "Ranging results callback was already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method

.method public setup()Z
    .registers 4

    .line 85
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    const-string v2, "setup"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public validate()Z
    .registers 4

    .line 112
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    const-string v2, "validate"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
