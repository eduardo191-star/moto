.class public Lcom/android/internal/telephony/RILUtils;
.super Ljava/lang/Object;
.source "RILUtils.java"


# static fields
.field public static final blacklist CDMA_BROADCAST_SMS_NO_OF_SERVICE_CATEGORIES:I = 0x1f

.field public static final blacklist CDMA_BSI_NO_OF_INTS_STRUCT:I = 0x3

.field public static final blacklist RADIO_POWER_FAILURE_BUGREPORT_UUID:Ljava/lang/String; = "316f3801-fa21-4954-a42f-0041eada3b31"

.field public static final blacklist RADIO_POWER_FAILURE_NO_RF_CALIBRATION_UUID:Ljava/lang/String; = "316f3801-fa21-4954-a42f-0041eada3b33"

.field public static final blacklist RADIO_POWER_FAILURE_RF_HARDWARE_ISSUE_UUID:Ljava/lang/String; = "316f3801-fa21-4954-a42f-0041eada3b32"

.field private static final blacklist WRAPPER_CLASSES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$EiZv5dUB6WBuB3zEzhy1t9df3TM(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->accessNetworkTypeToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$GUTKvErD4I1WFow2UTwnumSYxNg(Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;)Landroid/telephony/data/RouteSelectionDescriptor;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->lambda$convertHalSlicingConfig$3(Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;)Landroid/telephony/data/RouteSelectionDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$MT-2XX3MvGTYa2Jdb1l8oNH5h0k(Landroid/hardware/radio/V1_6/UrspRule;)Landroid/telephony/data/UrspRule;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->lambda$convertHalSlicingConfig$4(Landroid/hardware/radio/V1_6/UrspRule;)Landroid/telephony/data/UrspRule;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$P096LQC0s39VamjJFG9j66WXKWc(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->lambda$convertHalSlicingConfig$2(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$kvVOXGcw27TVyHyV3iGor3sDPls(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->lambda$convertHalDataCallResult$1(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$oPd9vSCr2k4yfqTS0cvlBeeKtZ8(Landroid/hardware/radio/V1_6/QosSession;)Landroid/telephony/data/QosBearerSession;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBearerSession(Landroid/hardware/radio/V1_6/QosSession;)Landroid/telephony/data/QosBearerSession;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$qxlg4AB1nuab5AHG8WOkH-kPL8Y(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->lambda$convertHalDataCallResult$0(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$rAoIMhzEu9pXh4S_BumdDRhSnaE(Landroid/hardware/radio/V1_6/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceInfo(Landroid/hardware/radio/V1_6/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 441
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/lang/Boolean;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-class v3, Ljava/lang/Character;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-class v3, Ljava/lang/Byte;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-class v3, Ljava/lang/Short;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-class v3, Ljava/lang/Integer;

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-class v3, Ljava/lang/Long;

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-class v3, Ljava/lang/Float;

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-class v3, Ljava/lang/Double;

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/android/internal/telephony/RILUtils;->WRAPPER_CLASSES:Ljava/util/Set;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist accessNetworkTypeToString(I)Ljava/lang/String;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    packed-switch p0, :pswitch_data_1e

    .line 4634
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4633
    :pswitch_8
    const-string p0, "NGRAN"

    return-object p0

    .line 4632
    :pswitch_b
    const-string p0, "IWLAN"

    return-object p0

    .line 4631
    :pswitch_e
    const-string p0, "CDMA2000"

    return-object p0

    .line 4630
    :pswitch_11
    const-string p0, "EUTRAN"

    return-object p0

    .line 4629
    :pswitch_14
    const-string p0, "UTRAN"

    return-object p0

    .line 4628
    :pswitch_17
    const-string p0, "GERAN"

    return-object p0

    .line 4627
    :pswitch_1a
    const-string p0, "UNKNOWN"

    return-object p0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method public static blacklist accessNetworkTypesToString([I)Ljava/lang/String;
    .registers 4
    .param p0    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4613
    array-length v0, p0

    .line 4614
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-lez v0, :cond_26

    .line 4616
    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda4;-><init>()V

    .line 4617
    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, ","

    .line 4618
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 4616
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4620
    :cond_26
    const-string p0, "}"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4621
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist appendPrimitiveArrayToArrayList([BLjava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 4745
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_10

    aget-byte v2, p0, v1

    .line 4746
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    return-void
.end method

.method public static blacklist arrayListToPrimitiveArray(Ljava/util/ArrayList;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)[B"
        }
    .end annotation

    .line 4775
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_18

    .line 4777
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Byte;

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_18
    return-object v1
.end method

.method public static blacklist convertAidlCarrierInfoList([Landroid/hardware/radio/sim/CarrierInfo;)Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/sim/CarrierInfo;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/CarrierInfo;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 4080
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_f

    .line 4082
    const-string v0, "convertAidlCarrierInfoList received NULL carrierInfos"

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    return-object v1

    :cond_f
    const/4 v3, 0x0

    .line 4085
    :goto_10
    array-length v4, v0

    if-ge v3, v4, :cond_76

    .line 4086
    aget-object v4, v0, v3

    iget-object v6, v4, Landroid/hardware/radio/sim/CarrierInfo;->mcc:Ljava/lang/String;

    .line 4087
    iget-object v7, v4, Landroid/hardware/radio/sim/CarrierInfo;->mnc:Ljava/lang/String;

    .line 4088
    iget-object v8, v4, Landroid/hardware/radio/sim/CarrierInfo;->spn:Ljava/lang/String;

    .line 4089
    iget-object v9, v4, Landroid/hardware/radio/sim/CarrierInfo;->gid1:Ljava/lang/String;

    .line 4090
    iget-object v10, v4, Landroid/hardware/radio/sim/CarrierInfo;->gid2:Ljava/lang/String;

    .line 4091
    iget-object v11, v4, Landroid/hardware/radio/sim/CarrierInfo;->imsiPrefix:Ljava/lang/String;

    .line 4092
    iget-object v12, v4, Landroid/hardware/radio/sim/CarrierInfo;->iccid:Ljava/lang/String;

    .line 4093
    iget-object v13, v4, Landroid/hardware/radio/sim/CarrierInfo;->impi:Ljava/lang/String;

    .line 4094
    iget-object v4, v4, Landroid/hardware/radio/sim/CarrierInfo;->ehplmn:Ljava/util/List;

    .line 4095
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    if-eqz v4, :cond_63

    const/4 v5, 0x0

    .line 4097
    :goto_2f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v15

    if-ge v5, v15, :cond_68

    .line 4098
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/hardware/radio/sim/Plmn;

    iget-object v15, v15, Landroid/hardware/radio/sim/Plmn;->mcc:Ljava/lang/String;

    .line 4099
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Landroid/hardware/radio/sim/Plmn;

    iget-object v2, v2, Landroid/hardware/radio/sim/Plmn;->mnc:Ljava/lang/String;

    .line 4100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ","

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    goto :goto_2f

    .line 4103
    :cond_63
    const-string v0, "convertAidlCarrierInfoList ehplmList is NULL"

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    .line 4105
    :cond_68
    new-instance v0, Landroid/telephony/CarrierInfo;

    move-object v5, v0

    invoke-direct/range {v5 .. v14}, Landroid/telephony/CarrierInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 4107
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    goto :goto_10

    :cond_76
    return-object v1
.end method

.method public static blacklist convertAidlSimLockMultiSimPolicy(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_16

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0x8

    return p0

    :pswitch_8
    const/4 p0, 0x7

    return p0

    :pswitch_a
    const/4 p0, 0x6

    return p0

    :pswitch_c
    const/4 p0, 0x5

    return p0

    :pswitch_e
    const/4 p0, 0x4

    return p0

    :pswitch_10
    const/4 p0, 0x3

    return p0

    :pswitch_12
    const/4 p0, 0x2

    return p0

    :pswitch_14
    const/4 p0, 0x1

    return p0

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_e
        :pswitch_c
        :pswitch_a
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist convertCallState(Lcom/android/internal/telephony/Call$State;)I
    .registers 4

    .line 5638
    sget-object v0, Lcom/android/internal/telephony/RILUtils$1;->$SwitchMap$com$android$internal$telephony$Call$State:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2e

    .line 5646
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_22
    const/4 p0, 0x5

    return p0

    :pswitch_24
    const/4 p0, 0x4

    return p0

    :pswitch_26
    const/4 p0, 0x3

    return p0

    :pswitch_28
    const/4 p0, 0x2

    return p0

    :pswitch_2a
    const/4 p0, 0x1

    return p0

    :pswitch_2c
    const/4 p0, 0x0

    return p0

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_2a
        :pswitch_28
        :pswitch_26
        :pswitch_24
        :pswitch_22
    .end packed-switch
.end method

.method public static blacklist convertCellularIdentifierDisclosure(Landroid/hardware/radio/network/CellularIdentifierDisclosure;)Landroid/telephony/CellularIdentifierDisclosure;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 5838
    :cond_4
    new-instance v0, Landroid/telephony/CellularIdentifierDisclosure;

    iget v1, p0, Landroid/hardware/radio/network/CellularIdentifierDisclosure;->protocolMessage:I

    iget v2, p0, Landroid/hardware/radio/network/CellularIdentifierDisclosure;->identifier:I

    iget-object v3, p0, Landroid/hardware/radio/network/CellularIdentifierDisclosure;->plmn:Ljava/lang/String;

    iget-boolean p0, p0, Landroid/hardware/radio/network/CellularIdentifierDisclosure;->isEmergency:Z

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/telephony/CellularIdentifierDisclosure;-><init>(IILjava/lang/String;Z)V

    return-object v0
.end method

.method public static blacklist convertEmergencyNetworkScanTrigger([II)Landroid/hardware/radio/network/EmergencyNetworkScanTrigger;
    .registers 5
    .param p0    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4538
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 4539
    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_12

    .line 4540
    aget v2, p0, v1

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetworkAidl(I)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 4543
    :cond_12
    new-instance p0, Landroid/hardware/radio/network/EmergencyNetworkScanTrigger;

    invoke-direct {p0}, Landroid/hardware/radio/network/EmergencyNetworkScanTrigger;-><init>()V

    .line 4546
    iput-object v0, p0, Landroid/hardware/radio/network/EmergencyNetworkScanTrigger;->accessNetwork:[I

    .line 4547
    invoke-static {p1}, Lcom/android/internal/telephony/RILUtils;->convertEmergencyScanType(I)I

    move-result p1

    iput p1, p0, Landroid/hardware/radio/network/EmergencyNetworkScanTrigger;->scanType:I

    return-object p0
.end method

.method public static blacklist convertEmergencyScanType(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0
.end method

.method public static blacklist convertHalBarringInfoList(Ljava/util/List;)Landroid/util/SparseArray;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/radio/V1_5/BarringInfo;",
            ">;)",
            "Landroid/util/SparseArray<",
            "Landroid/telephony/BarringInfo$BarringServiceInfo;",
            ">;"
        }
    .end annotation

    .line 3134
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 3135
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/V1_5/BarringInfo;

    .line 3136
    iget v2, v1, Landroid/hardware/radio/V1_5/BarringInfo;->barringType:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3c

    .line 3138
    iget-object v2, v1, Landroid/hardware/radio/V1_5/BarringInfo;->barringTypeSpecificInfo:Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo;

    invoke-virtual {v2}, Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo;->getDiscriminator()B

    move-result v2

    if-eq v2, v3, :cond_23

    goto :goto_9

    .line 3146
    :cond_23
    iget-object v2, v1, Landroid/hardware/radio/V1_5/BarringInfo;->barringTypeSpecificInfo:Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo;

    .line 3147
    invoke-virtual {v2}, Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo;->conditional()Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo$Conditional;

    move-result-object v2

    .line 3148
    iget v3, v1, Landroid/hardware/radio/V1_5/BarringInfo;->serviceType:I

    new-instance v4, Landroid/telephony/BarringInfo$BarringServiceInfo;

    iget v1, v1, Landroid/hardware/radio/V1_5/BarringInfo;->barringType:I

    iget-boolean v5, v2, Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo$Conditional;->isBarred:Z

    iget v6, v2, Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo$Conditional;->factor:I

    iget v2, v2, Landroid/hardware/radio/V1_5/BarringInfo$BarringTypeSpecificInfo$Conditional;->timeSeconds:I

    invoke-direct {v4, v1, v5, v6, v2}, Landroid/telephony/BarringInfo$BarringServiceInfo;-><init>(IZII)V

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_9

    .line 3156
    :cond_3c
    iget v2, v1, Landroid/hardware/radio/V1_5/BarringInfo;->serviceType:I

    new-instance v3, Landroid/telephony/BarringInfo$BarringServiceInfo;

    iget v1, v1, Landroid/hardware/radio/V1_5/BarringInfo;->barringType:I

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4, v4, v4}, Landroid/telephony/BarringInfo$BarringServiceInfo;-><init>(IZII)V

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_9

    :cond_4a
    return-object v0
.end method

.method public static blacklist convertHalBarringInfoList([Landroid/hardware/radio/network/BarringInfo;)Landroid/util/SparseArray;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/network/BarringInfo;",
            ")",
            "Landroid/util/SparseArray<",
            "Landroid/telephony/BarringInfo$BarringServiceInfo;",
            ">;"
        }
    .end annotation

    .line 3172
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 3173
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_3a

    aget-object v4, p0, v3

    .line 3174
    iget v5, v4, Landroid/hardware/radio/network/BarringInfo;->barringType:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2b

    .line 3176
    iget-object v5, v4, Landroid/hardware/radio/network/BarringInfo;->barringTypeSpecificInfo:Landroid/hardware/radio/network/BarringTypeSpecificInfo;

    if-nez v5, :cond_16

    goto :goto_37

    .line 3181
    :cond_16
    iget v5, v4, Landroid/hardware/radio/network/BarringInfo;->serviceType:I

    new-instance v6, Landroid/telephony/BarringInfo$BarringServiceInfo;

    iget v7, v4, Landroid/hardware/radio/network/BarringInfo;->barringType:I

    iget-object v4, v4, Landroid/hardware/radio/network/BarringInfo;->barringTypeSpecificInfo:Landroid/hardware/radio/network/BarringTypeSpecificInfo;

    iget-boolean v8, v4, Landroid/hardware/radio/network/BarringTypeSpecificInfo;->isBarred:Z

    iget v9, v4, Landroid/hardware/radio/network/BarringTypeSpecificInfo;->factor:I

    iget v4, v4, Landroid/hardware/radio/network/BarringTypeSpecificInfo;->timeSeconds:I

    invoke-direct {v6, v7, v8, v9, v4}, Landroid/telephony/BarringInfo$BarringServiceInfo;-><init>(IZII)V

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_37

    .line 3189
    :cond_2b
    iget v5, v4, Landroid/hardware/radio/network/BarringInfo;->serviceType:I

    new-instance v6, Landroid/telephony/BarringInfo$BarringServiceInfo;

    iget v4, v4, Landroid/hardware/radio/network/BarringInfo;->barringType:I

    invoke-direct {v6, v4, v2, v2, v2}, Landroid/telephony/BarringInfo$BarringServiceInfo;-><init>(IZII)V

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_3a
    return-object v0
.end method

.method public static blacklist convertHalCardStatus(Landroid/hardware/radio/sim/CardStatus;)Lcom/android/internal/telephony/uicc/IccCardStatus;
    .registers 7

    .line 4237
    new-instance v0, Lcom/android/internal/telephony/uicc/IccCardStatus;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccCardStatus;-><init>()V

    .line 4238
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->cardState:I

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/IccCardStatus;->setCardState(I)V

    .line 4239
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->supportedMepMode:I

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/IccCardStatus;->setMultipleEnabledProfilesMode(I)V

    .line 4240
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->universalPinState:I

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/IccCardStatus;->setUniversalPinState(I)V

    .line 4241
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->gsmUmtsSubscriptionAppIndex:I

    iput v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mGsmUmtsSubscriptionAppIndex:I

    .line 4242
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->cdmaSubscriptionAppIndex:I

    iput v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mCdmaSubscriptionAppIndex:I

    .line 4243
    iget v1, p0, Landroid/hardware/radio/sim/CardStatus;->imsSubscriptionAppIndex:I

    iput v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mImsSubscriptionAppIndex:I

    .line 4244
    iget-object v1, p0, Landroid/hardware/radio/sim/CardStatus;->atr:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->atr:Ljava/lang/String;

    .line 4245
    iget-object v1, p0, Landroid/hardware/radio/sim/CardStatus;->iccid:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->iccid:Ljava/lang/String;

    .line 4246
    iget-object v1, p0, Landroid/hardware/radio/sim/CardStatus;->eid:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->eid:Ljava/lang/String;

    .line 4248
    iget-object v1, p0, Landroid/hardware/radio/sim/CardStatus;->applications:[Landroid/hardware/radio/sim/AppStatus;

    array-length v1, v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 4250
    new-array v2, v1, [Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    iput-object v2, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    const/4 v2, 0x0

    :goto_3a
    if-ge v2, v1, :cond_80

    .line 4252
    iget-object v3, p0, Landroid/hardware/radio/sim/CardStatus;->applications:[Landroid/hardware/radio/sim/AppStatus;

    aget-object v3, v3, v2

    .line 4253
    new-instance v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    invoke-direct {v4}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;-><init>()V

    .line 4254
    iget v5, v3, Landroid/hardware/radio/sim/AppStatus;->appType:I

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppTypeFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v5

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_type:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    .line 4255
    iget v5, v3, Landroid/hardware/radio/sim/AppStatus;->appState:I

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v5

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_state:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    .line 4256
    iget v5, v3, Landroid/hardware/radio/sim/AppStatus;->persoSubstate:I

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PersoSubstateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v5

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->perso_substate:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    .line 4258
    iget-object v5, v3, Landroid/hardware/radio/sim/AppStatus;->aidPtr:Ljava/lang/String;

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->aid:Ljava/lang/String;

    .line 4259
    iget-object v5, v3, Landroid/hardware/radio/sim/AppStatus;->appLabelPtr:Ljava/lang/String;

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_label:Ljava/lang/String;

    .line 4260
    iget-boolean v5, v3, Landroid/hardware/radio/sim/AppStatus;->pin1Replaced:Z

    iput-boolean v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1_replaced:Z

    .line 4261
    iget v5, v3, Landroid/hardware/radio/sim/AppStatus;->pin1:I

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v5

    iput-object v5, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4262
    iget v3, v3, Landroid/hardware/radio/sim/AppStatus;->pin2:I

    invoke-virtual {v4, v3}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v3

    iput-object v3, v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin2:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4263
    iget-object v3, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    .line 4265
    :cond_80
    new-instance v1, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;

    invoke-direct {v1}, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;-><init>()V

    .line 4266
    iget-object p0, p0, Landroid/hardware/radio/sim/CardStatus;->slotMap:Landroid/hardware/radio/config/SlotPortMapping;

    iget v2, p0, Landroid/hardware/radio/config/SlotPortMapping;->physicalSlotId:I

    iput v2, v1, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;->mPhysicalSlotIndex:I

    .line 4267
    iget p0, p0, Landroid/hardware/radio/config/SlotPortMapping;->portId:I

    iget-object v3, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mCardState:Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    iget-object v4, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mSupportedMepMode:Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;

    invoke-static {v2, p0, v3, v4}, Lcom/android/internal/telephony/uicc/PortUtils;->convertFromHalPortIndex(IILcom/android/internal/telephony/uicc/IccCardStatus$CardState;Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;)I

    move-result p0

    iput p0, v1, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;->mPortIndex:I

    .line 4270
    iput-object v1, v0, Lcom/android/internal/telephony/uicc/IccCardStatus;->mSlotPortMapping:Lcom/android/internal/telephony/uicc/IccSlotPortMapping;

    return-object v0
.end method

.method public static blacklist convertHalCardStatus(Ljava/lang/Object;)Lcom/android/internal/telephony/uicc/IccCardStatus;
    .registers 11

    .line 4156
    instance-of v0, p0, Landroid/hardware/radio/V1_5/CardStatus;

    if-eqz v0, :cond_d

    .line 4157
    check-cast p0, Landroid/hardware/radio/V1_5/CardStatus;

    .line 4158
    iget-object v0, p0, Landroid/hardware/radio/V1_5/CardStatus;->base:Landroid/hardware/radio/V1_4/CardStatus;

    iget-object v0, v0, Landroid/hardware/radio/V1_4/CardStatus;->base:Landroid/hardware/radio/V1_2/CardStatus;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CardStatus;->base:Landroid/hardware/radio/V1_0/CardStatus;

    goto :goto_19

    .line 4159
    :cond_d
    instance-of v0, p0, Landroid/hardware/radio/V1_0/CardStatus;

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 4161
    move-object v0, p0

    check-cast v0, Landroid/hardware/radio/V1_0/CardStatus;

    move-object p0, v1

    goto :goto_19

    :cond_17
    move-object p0, v1

    move-object v0, p0

    .line 4167
    :goto_19
    new-instance v1, Lcom/android/internal/telephony/uicc/IccCardStatus;

    invoke-direct {v1}, Lcom/android/internal/telephony/uicc/IccCardStatus;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v0, :cond_97

    .line 4169
    iget v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->cardState:I

    invoke-virtual {v1, v5}, Lcom/android/internal/telephony/uicc/IccCardStatus;->setCardState(I)V

    .line 4170
    iget v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->universalPinState:I

    invoke-virtual {v1, v5}, Lcom/android/internal/telephony/uicc/IccCardStatus;->setUniversalPinState(I)V

    .line 4171
    iget v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->gsmUmtsSubscriptionAppIndex:I

    iput v5, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mGsmUmtsSubscriptionAppIndex:I

    .line 4172
    iget v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->cdmaSubscriptionAppIndex:I

    iput v5, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mCdmaSubscriptionAppIndex:I

    .line 4173
    iget v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->imsSubscriptionAppIndex:I

    iput v5, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mImsSubscriptionAppIndex:I

    .line 4174
    iget-object v5, v0, Landroid/hardware/radio/V1_0/CardStatus;->applications:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-le v5, v4, :cond_43

    move v5, v4

    .line 4180
    :cond_43
    new-array v6, v5, [Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    iput-object v6, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    move v6, v3

    :goto_48
    if-ge v6, v5, :cond_97

    .line 4182
    iget-object v7, v0, Landroid/hardware/radio/V1_0/CardStatus;->applications:Ljava/util/ArrayList;

    .line 4183
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/radio/V1_0/AppStatus;

    .line 4184
    new-instance v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    invoke-direct {v8}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;-><init>()V

    .line 4185
    iget v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->appType:I

    invoke-virtual {v8, v9}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppTypeFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v9

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_type:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    .line 4186
    iget v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->appState:I

    invoke-virtual {v8, v9}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v9

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_state:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    .line 4187
    iget v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->persoSubstate:I

    invoke-virtual {v8, v9}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PersoSubstateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v9

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->perso_substate:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    .line 4189
    iget-object v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->aidPtr:Ljava/lang/String;

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->aid:Ljava/lang/String;

    .line 4190
    iget-object v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->appLabelPtr:Ljava/lang/String;

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_label:Ljava/lang/String;

    .line 4191
    iget v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->pin1Replaced:I

    if-eqz v9, :cond_7d

    move v9, v2

    goto :goto_7e

    :cond_7d
    move v9, v3

    :goto_7e
    iput-boolean v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1_replaced:Z

    .line 4192
    iget v9, v7, Landroid/hardware/radio/V1_0/AppStatus;->pin1:I

    invoke-virtual {v8, v9}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v9

    iput-object v9, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4193
    iget v7, v7, Landroid/hardware/radio/V1_0/AppStatus;->pin2:I

    invoke-virtual {v8, v7}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v7

    iput-object v7, v8, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin2:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4194
    iget-object v7, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    aput-object v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_48

    :cond_97
    if-eqz p0, :cond_11a

    .line 4198
    new-instance v0, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;-><init>()V

    .line 4199
    iget-object v5, p0, Landroid/hardware/radio/V1_5/CardStatus;->base:Landroid/hardware/radio/V1_4/CardStatus;

    iget-object v6, v5, Landroid/hardware/radio/V1_4/CardStatus;->base:Landroid/hardware/radio/V1_2/CardStatus;

    iget v7, v6, Landroid/hardware/radio/V1_2/CardStatus;->physicalSlotId:I

    iput v7, v0, Lcom/android/internal/telephony/uicc/IccSlotPortMapping;->mPhysicalSlotIndex:I

    .line 4200
    iput-object v0, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mSlotPortMapping:Lcom/android/internal/telephony/uicc/IccSlotPortMapping;

    .line 4201
    iget-object v0, v6, Landroid/hardware/radio/V1_2/CardStatus;->atr:Ljava/lang/String;

    iput-object v0, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->atr:Ljava/lang/String;

    .line 4202
    iget-object v0, v6, Landroid/hardware/radio/V1_2/CardStatus;->iccid:Ljava/lang/String;

    iput-object v0, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->iccid:Ljava/lang/String;

    .line 4203
    iget-object v0, v5, Landroid/hardware/radio/V1_4/CardStatus;->eid:Ljava/lang/String;

    iput-object v0, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->eid:Ljava/lang/String;

    .line 4204
    iget-object v0, p0, Landroid/hardware/radio/V1_5/CardStatus;->applications:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v4, :cond_bd

    goto :goto_be

    :cond_bd
    move v4, v0

    .line 4210
    :goto_be
    new-array v0, v4, [Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    iput-object v0, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    move v0, v3

    :goto_c3
    if-ge v0, v4, :cond_11a

    .line 4212
    iget-object v5, p0, Landroid/hardware/radio/V1_5/CardStatus;->applications:Ljava/util/ArrayList;

    .line 4213
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/radio/V1_5/AppStatus;

    .line 4214
    new-instance v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    invoke-direct {v6}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;-><init>()V

    .line 4215
    iget-object v7, v5, Landroid/hardware/radio/V1_5/AppStatus;->base:Landroid/hardware/radio/V1_0/AppStatus;

    iget v7, v7, Landroid/hardware/radio/V1_0/AppStatus;->appType:I

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppTypeFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v7

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_type:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    .line 4216
    iget-object v7, v5, Landroid/hardware/radio/V1_5/AppStatus;->base:Landroid/hardware/radio/V1_0/AppStatus;

    iget v7, v7, Landroid/hardware/radio/V1_0/AppStatus;->appState:I

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->AppStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v7

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_state:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    .line 4217
    iget v7, v5, Landroid/hardware/radio/V1_5/AppStatus;->persoSubstate:I

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PersoSubstateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v7

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->perso_substate:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    .line 4219
    iget-object v7, v5, Landroid/hardware/radio/V1_5/AppStatus;->base:Landroid/hardware/radio/V1_0/AppStatus;

    iget-object v8, v7, Landroid/hardware/radio/V1_0/AppStatus;->aidPtr:Ljava/lang/String;

    iput-object v8, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->aid:Ljava/lang/String;

    .line 4220
    iget-object v8, v7, Landroid/hardware/radio/V1_0/AppStatus;->appLabelPtr:Ljava/lang/String;

    iput-object v8, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->app_label:Ljava/lang/String;

    .line 4221
    iget v8, v7, Landroid/hardware/radio/V1_0/AppStatus;->pin1Replaced:I

    if-eqz v8, :cond_fe

    move v8, v2

    goto :goto_ff

    :cond_fe
    move v8, v3

    :goto_ff
    iput-boolean v8, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1_replaced:Z

    .line 4222
    iget v7, v7, Landroid/hardware/radio/V1_0/AppStatus;->pin1:I

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v7

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin1:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4223
    iget-object v5, v5, Landroid/hardware/radio/V1_5/AppStatus;->base:Landroid/hardware/radio/V1_0/AppStatus;

    iget v5, v5, Landroid/hardware/radio/V1_0/AppStatus;->pin2:I

    invoke-virtual {v6, v5}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->PinStateFromRILInt(I)Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object v5

    iput-object v5, v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;->pin2:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    .line 4224
    iget-object v5, v1, Lcom/android/internal/telephony/uicc/IccCardStatus;->mApplications:[Lcom/android/internal/telephony/uicc/IccCardApplicationStatus;

    aput-object v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c3

    :cond_11a
    return-object v1
.end method

.method public static blacklist convertHalCarrierList(Ljava/util/List;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/radio/V1_0/Carrier;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/service/carrier/CarrierIdentifier;",
            ">;"
        }
    .end annotation

    .line 4017
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 4018
    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_59

    .line 4019
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_0/Carrier;

    iget-object v4, v2, Landroid/hardware/radio/V1_0/Carrier;->mcc:Ljava/lang/String;

    .line 4020
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_0/Carrier;

    iget-object v5, v2, Landroid/hardware/radio/V1_0/Carrier;->mnc:Ljava/lang/String;

    .line 4022
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_0/Carrier;

    iget v2, v2, Landroid/hardware/radio/V1_0/Carrier;->matchType:I

    .line 4023
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/radio/V1_0/Carrier;

    iget-object v3, v3, Landroid/hardware/radio/V1_0/Carrier;->matchData:Ljava/lang/String;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v2, v6, :cond_34

    move-object v6, v3

    move-object v8, v7

    :goto_32
    move-object v9, v8

    goto :goto_4d

    :cond_34
    const/4 v6, 0x2

    if-ne v2, v6, :cond_3c

    move-object v6, v7

    move-object v8, v6

    move-object v9, v8

    move-object v7, v3

    goto :goto_4d

    :cond_3c
    const/4 v6, 0x3

    if-ne v2, v6, :cond_43

    move-object v8, v3

    move-object v6, v7

    move-object v9, v6

    goto :goto_4d

    :cond_43
    const/4 v6, 0x4

    if-ne v2, v6, :cond_4a

    move-object v9, v3

    move-object v6, v7

    move-object v8, v6

    goto :goto_4d

    :cond_4a
    move-object v6, v7

    move-object v8, v6

    goto :goto_32

    .line 4033
    :goto_4d
    new-instance v2, Landroid/service/carrier/CarrierIdentifier;

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Landroid/service/carrier/CarrierIdentifier;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_59
    return-object v0
.end method

.method public static blacklist convertHalCarrierList([Landroid/hardware/radio/sim/Carrier;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/sim/Carrier;",
            ")",
            "Ljava/util/List<",
            "Landroid/service/carrier/CarrierIdentifier;",
            ">;"
        }
    .end annotation

    .line 4045
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const/4 v1, 0x0

    .line 4049
    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_43

    .line 4050
    aget-object v2, p0, v1

    iget-object v4, v2, Landroid/hardware/radio/sim/Carrier;->mcc:Ljava/lang/String;

    .line 4051
    iget-object v5, v2, Landroid/hardware/radio/sim/Carrier;->mnc:Ljava/lang/String;

    .line 4053
    iget v3, v2, Landroid/hardware/radio/sim/Carrier;->matchType:I

    .line 4054
    iget-object v2, v2, Landroid/hardware/radio/sim/Carrier;->matchData:Ljava/lang/String;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v3, v6, :cond_1e

    move-object v6, v2

    move-object v8, v7

    :goto_1c
    move-object v9, v8

    goto :goto_37

    :cond_1e
    const/4 v6, 0x2

    if-ne v3, v6, :cond_26

    move-object v6, v7

    move-object v8, v6

    move-object v9, v8

    move-object v7, v2

    goto :goto_37

    :cond_26
    const/4 v6, 0x3

    if-ne v3, v6, :cond_2d

    move-object v8, v2

    move-object v6, v7

    move-object v9, v6

    goto :goto_37

    :cond_2d
    const/4 v6, 0x4

    if-ne v3, v6, :cond_34

    move-object v9, v2

    move-object v6, v7

    move-object v8, v6

    goto :goto_37

    :cond_34
    move-object v6, v7

    move-object v8, v6

    goto :goto_1c

    .line 4064
    :goto_37
    new-instance v2, Landroid/service/carrier/CarrierIdentifier;

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Landroid/service/carrier/CarrierIdentifier;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_43
    return-object v0
.end method

.method public static blacklist convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;
    .registers 9

    .line 2931
    new-instance v6, Landroid/telephony/CellSignalStrengthCdma;

    iget v0, p0, Landroid/hardware/radio/V1_0/CdmaSignalStrength;->dbm:I

    neg-int v1, v0

    iget p0, p0, Landroid/hardware/radio/V1_0/CdmaSignalStrength;->ecio:I

    neg-int v2, p0

    iget p0, p1, Landroid/hardware/radio/V1_0/EvdoSignalStrength;->dbm:I

    neg-int v3, p0

    iget p0, p1, Landroid/hardware/radio/V1_0/EvdoSignalStrength;->ecio:I

    neg-int v4, p0

    iget v5, p1, Landroid/hardware/radio/V1_0/EvdoSignalStrength;->signalNoiseRatio:I

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/telephony/CellSignalStrengthCdma;-><init>(IIIII)V

    return-object v6
.end method

.method public static blacklist convertHalCdmaSignalStrength(Landroid/hardware/radio/network/CdmaSignalStrength;Landroid/hardware/radio/network/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;
    .registers 9

    .line 2945
    new-instance v6, Landroid/telephony/CellSignalStrengthCdma;

    iget v0, p0, Landroid/hardware/radio/network/CdmaSignalStrength;->dbm:I

    neg-int v1, v0

    iget p0, p0, Landroid/hardware/radio/network/CdmaSignalStrength;->ecio:I

    neg-int v2, p0

    iget p0, p1, Landroid/hardware/radio/network/EvdoSignalStrength;->dbm:I

    neg-int v3, p0

    iget p0, p1, Landroid/hardware/radio/network/EvdoSignalStrength;->ecio:I

    neg-int v4, p0

    iget v5, p1, Landroid/hardware/radio/network/EvdoSignalStrength;->signalNoiseRatio:I

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/telephony/CellSignalStrengthCdma;-><init>(IIIII)V

    return-object v6
.end method

.method public static blacklist convertHalCdmaSmsMessage(Landroid/hardware/radio/V1_0/CdmaSmsMessage;)Lcom/android/internal/telephony/cdma/SmsMessage;
    .registers 10

    .line 741
    new-instance v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;

    invoke-direct {v0}, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;-><init>()V

    .line 742
    new-instance v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;

    invoke-direct {v1}, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;-><init>()V

    .line 743
    new-instance v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;

    invoke-direct {v2}, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;-><init>()V

    .line 750
    iget v3, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->teleserviceId:I

    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->teleService:I

    .line 752
    iget-boolean v4, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->isServicePresent:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_1c

    const/4 v3, 0x1

    .line 753
    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    goto :goto_24

    :cond_1c
    if-nez v3, :cond_22

    const/4 v3, 0x2

    .line 757
    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    goto :goto_24

    .line 759
    :cond_22
    iput v5, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    .line 762
    :goto_24
    iget v3, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->serviceCategory:I

    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->serviceCategory:I

    .line 765
    iget-object v3, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    iget v4, v3, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->digitMode:I

    and-int/lit16 v6, v4, 0xff

    int-to-byte v6, v6

    .line 766
    iput v6, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->digitMode:I

    .line 767
    iget v6, v3, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberMode:I

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    iput v6, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberMode:I

    .line 768
    iget v6, v3, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberType:I

    iput v6, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->ton:I

    .line 769
    iget v6, v3, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberPlan:I

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    iput v6, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberPlan:I

    .line 770
    iget-object v3, v3, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-byte v3, v3

    .line 771
    iput v3, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberOfDigits:I

    .line 772
    new-array v6, v3, [B

    move v7, v5

    :goto_4f
    if-ge v7, v3, :cond_6c

    .line 774
    iget-object v8, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    iget-object v8, v8, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    aput-byte v8, v6, v7

    if-nez v4, :cond_69

    .line 778
    invoke-static {v8}, Lcom/android/internal/telephony/cdma/SmsMessage;->convertDtmfToAscii(B)B

    move-result v8

    aput-byte v8, v6, v7

    :cond_69
    add-int/lit8 v7, v7, 0x1

    goto :goto_4f

    .line 782
    :cond_6c
    iput-object v6, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->origBytes:[B

    .line 784
    iget-object v3, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;

    iget v4, v3, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->subaddressType:I

    iput v4, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->type:I

    .line 785
    iget-boolean v4, v3, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->odd:Z

    int-to-byte v4, v4

    iput-byte v4, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->odd:B

    .line 786
    iget-object v3, v3, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-byte v3, v3

    if-gez v3, :cond_83

    move v3, v5

    .line 794
    :cond_83
    new-array v4, v3, [B

    move v6, v5

    :goto_86
    if-ge v6, v3, :cond_9b

    .line 797
    iget-object v7, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;

    iget-object v7, v7, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Byte;

    invoke-virtual {v7}, Ljava/lang/Byte;->byteValue()B

    move-result v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_86

    .line 800
    :cond_9b
    iput-object v4, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->origBytes:[B

    .line 810
    iget-object v3, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->bearerData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-gez v3, :cond_a6

    move v3, v5

    .line 815
    :cond_a6
    new-array v4, v3, [B

    :goto_a8
    if-ge v5, v3, :cond_bb

    .line 817
    iget-object v6, p0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->bearerData:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Byte;

    invoke-virtual {v6}, Ljava/lang/Byte;->byteValue()B

    move-result v6

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_a8

    .line 820
    :cond_bb
    iput-object v4, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->bearerData:[B

    .line 823
    iput-object v1, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->origAddress:Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;

    .line 824
    iput-object v2, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->origSubaddress:Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;

    .line 826
    new-instance p0, Lcom/android/internal/telephony/cdma/SmsMessage;

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/cdma/SmsMessage;-><init>(Lcom/android/internal/telephony/SmsAddress;Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;)V

    return-object p0
.end method

.method public static blacklist convertHalCdmaSmsMessage(Landroid/hardware/radio/messaging/CdmaSmsMessage;)Lcom/android/internal/telephony/cdma/SmsMessage;
    .registers 10

    .line 840
    new-instance v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;

    invoke-direct {v0}, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;-><init>()V

    .line 841
    new-instance v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;

    invoke-direct {v1}, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;-><init>()V

    .line 842
    new-instance v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;

    invoke-direct {v2}, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;-><init>()V

    .line 845
    iget-object v3, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    iget v4, v3, Landroid/hardware/radio/messaging/CdmaSmsAddress;->digitMode:I

    and-int/lit16 v5, v4, 0xff

    int-to-byte v5, v5

    .line 846
    iput v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->digitMode:I

    .line 847
    iget-boolean v5, v3, Landroid/hardware/radio/messaging/CdmaSmsAddress;->isNumberModeDataNetwork:Z

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    iput v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberMode:I

    .line 848
    iget v5, v3, Landroid/hardware/radio/messaging/CdmaSmsAddress;->numberType:I

    iput v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->ton:I

    .line 849
    iget v5, v3, Landroid/hardware/radio/messaging/CdmaSmsAddress;->numberPlan:I

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    iput v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberPlan:I

    .line 850
    iget-object v3, v3, Landroid/hardware/radio/messaging/CdmaSmsAddress;->digits:[B

    array-length v5, v3

    iput v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->numberOfDigits:I

    .line 851
    array-length v3, v3

    new-array v5, v3, [B

    const/4 v6, 0x0

    move v7, v6

    :goto_34
    if-ge v7, v3, :cond_49

    .line 853
    iget-object v8, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    iget-object v8, v8, Landroid/hardware/radio/messaging/CdmaSmsAddress;->digits:[B

    aget-byte v8, v8, v7

    aput-byte v8, v5, v7

    if-nez v4, :cond_46

    .line 856
    invoke-static {v8}, Lcom/android/internal/telephony/cdma/SmsMessage;->convertDtmfToAscii(B)B

    move-result v8

    aput-byte v8, v5, v7

    :cond_46
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 859
    :cond_49
    iput-object v5, v1, Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;->origBytes:[B

    .line 862
    iget-object v3, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    iget v4, v3, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->subaddressType:I

    iput v4, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->type:I

    .line 863
    iget-boolean v4, v3, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->odd:Z

    int-to-byte v4, v4

    iput-byte v4, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->odd:B

    .line 864
    iget-object v3, v3, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->digits:[B

    iput-object v3, v2, Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;->origBytes:[B

    .line 869
    iget v3, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->teleserviceId:I

    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->teleService:I

    .line 870
    iget-boolean v4, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->isServicePresent:Z

    if-eqz v4, :cond_66

    const/4 v3, 0x1

    .line 871
    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    goto :goto_6e

    :cond_66
    if-nez v3, :cond_6c

    const/4 v3, 0x2

    .line 875
    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    goto :goto_6e

    .line 877
    :cond_6c
    iput v6, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->messageType:I

    .line 880
    :goto_6e
    iget v3, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->serviceCategory:I

    iput v3, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->serviceCategory:I

    .line 883
    iget-object p0, p0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->bearerData:[B

    iput-object p0, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->bearerData:[B

    .line 886
    iput-object v1, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->origAddress:Lcom/android/internal/telephony/cdma/sms/CdmaSmsAddress;

    .line 887
    iput-object v2, v0, Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;->origSubaddress:Lcom/android/internal/telephony/cdma/sms/CdmaSmsSubaddress;

    .line 889
    new-instance p0, Lcom/android/internal/telephony/cdma/SmsMessage;

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/cdma/SmsMessage;-><init>(Lcom/android/internal/telephony/SmsAddress;Lcom/android/internal/telephony/cdma/sms/SmsEnvelope;)V

    return-object p0
.end method

.method public static blacklist convertHalCellConnectionStatus(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    return v0
.end method

.method public static blacklist convertHalCellIdentity(Landroid/hardware/radio/network/CellIdentity;)Landroid/telephony/CellIdentity;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2602
    :cond_4
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getTag()I

    move-result v1

    packed-switch v1, :pswitch_data_42

    return-object v0

    .line 2614
    :pswitch_c
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getNr()Landroid/hardware/radio/network/CellIdentityNr;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Landroid/hardware/radio/network/CellIdentityNr;)Landroid/telephony/CellIdentityNr;

    move-result-object p0

    return-object p0

    .line 2608
    :pswitch_15
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getLte()Landroid/hardware/radio/network/CellIdentityLte;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Landroid/hardware/radio/network/CellIdentityLte;)Landroid/telephony/CellIdentityLte;

    move-result-object p0

    return-object p0

    .line 2606
    :pswitch_1e
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getCdma()Landroid/hardware/radio/network/CellIdentityCdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Landroid/hardware/radio/network/CellIdentityCdma;)Landroid/telephony/CellIdentityCdma;

    move-result-object p0

    return-object p0

    .line 2612
    :pswitch_27
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getTdscdma()Landroid/hardware/radio/network/CellIdentityTdscdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Landroid/hardware/radio/network/CellIdentityTdscdma;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object p0

    return-object p0

    .line 2610
    :pswitch_30
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getWcdma()Landroid/hardware/radio/network/CellIdentityWcdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Landroid/hardware/radio/network/CellIdentityWcdma;)Landroid/telephony/CellIdentityWcdma;

    move-result-object p0

    return-object p0

    .line 2604
    :pswitch_39
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellIdentity;->getGsm()Landroid/hardware/radio/network/CellIdentityGsm;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Landroid/hardware/radio/network/CellIdentityGsm;)Landroid/telephony/CellIdentityGsm;

    move-result-object p0

    return-object p0

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_39
        :pswitch_30
        :pswitch_27
        :pswitch_1e
        :pswitch_15
        :pswitch_c
    .end packed-switch
.end method

.method public static blacklist convertHalCellIdentity(Ljava/lang/Object;)Landroid/telephony/CellIdentity;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2543
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;

    if-eqz v1, :cond_7d

    .line 2544
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentity;

    .line 2546
    iget v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellInfoType:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_6a

    const/4 v4, 0x2

    if-eq v1, v4, :cond_57

    const/4 v4, 0x3

    if-eq v1, v4, :cond_44

    const/4 v4, 0x4

    if-eq v1, v4, :cond_31

    const/4 v4, 0x5

    if-eq v1, v4, :cond_1e

    goto/16 :goto_c1

    .line 2568
    :cond_1e
    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityTdscdma:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v3, :cond_c1

    .line 2569
    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityTdscdma:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object p0

    return-object p0

    .line 2563
    :cond_31
    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityWcdma:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v3, :cond_c1

    .line 2564
    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityWcdma:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;

    move-result-object p0

    return-object p0

    .line 2558
    :cond_44
    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityLte:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v3, :cond_c1

    .line 2559
    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityLte:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;

    move-result-object p0

    return-object p0

    .line 2553
    :cond_57
    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityCdma:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v3, :cond_c1

    .line 2554
    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityCdma:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;

    move-result-object p0

    return-object p0

    .line 2548
    :cond_6a
    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityGsm:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v3, :cond_c1

    .line 2549
    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentity;->cellIdentityGsm:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;

    move-result-object p0

    return-object p0

    .line 2573
    :cond_7d
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentity;

    if-eqz v1, :cond_c1

    .line 2574
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentity;

    .line 2576
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->getDiscriminator()B

    move-result v1

    packed-switch v1, :pswitch_data_c2

    goto :goto_c1

    .line 2588
    :pswitch_8b
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->nr()Landroid/hardware/radio/V1_5/CellIdentityNr;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object p0

    return-object p0

    .line 2582
    :pswitch_94
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->lte()Landroid/hardware/radio/V1_5/CellIdentityLte;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;

    move-result-object p0

    return-object p0

    .line 2580
    :pswitch_9d
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->cdma()Landroid/hardware/radio/V1_2/CellIdentityCdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;

    move-result-object p0

    return-object p0

    .line 2586
    :pswitch_a6
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->tdscdma()Landroid/hardware/radio/V1_5/CellIdentityTdscdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object p0

    return-object p0

    .line 2584
    :pswitch_af
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->wcdma()Landroid/hardware/radio/V1_5/CellIdentityWcdma;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;

    move-result-object p0

    return-object p0

    .line 2578
    :pswitch_b8
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/CellIdentity;->gsm()Landroid/hardware/radio/V1_5/CellIdentityGsm;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;

    move-result-object p0

    return-object p0

    :cond_c1
    :goto_c1
    return-object v0

    :pswitch_data_c2
    .packed-switch 0x1
        :pswitch_b8
        :pswitch_af
        :pswitch_a6
        :pswitch_9d
        :pswitch_94
        :pswitch_8b
    .end packed-switch
.end method

.method public static blacklist convertHalCellIdentityCdma(Landroid/hardware/radio/network/CellIdentityCdma;)Landroid/telephony/CellIdentityCdma;
    .registers 10

    .line 2683
    new-instance v8, Landroid/telephony/CellIdentityCdma;

    iget v1, p0, Landroid/hardware/radio/network/CellIdentityCdma;->networkId:I

    iget v2, p0, Landroid/hardware/radio/network/CellIdentityCdma;->systemId:I

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityCdma;->baseStationId:I

    iget v4, p0, Landroid/hardware/radio/network/CellIdentityCdma;->longitude:I

    iget v5, p0, Landroid/hardware/radio/network/CellIdentityCdma;->latitude:I

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityCdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v6, p0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v7, p0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/telephony/CellIdentityCdma;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    return-object v8
.end method

.method public static blacklist convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2665
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentityCdma;

    if-eqz v1, :cond_23

    .line 2666
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentityCdma;

    .line 2668
    new-instance v8, Landroid/telephony/CellIdentityCdma;

    iget-object v0, p0, Landroid/hardware/radio/V1_2/CellIdentityCdma;->base:Landroid/hardware/radio/V1_0/CellIdentityCdma;

    iget v1, v0, Landroid/hardware/radio/V1_0/CellIdentityCdma;->networkId:I

    iget v2, v0, Landroid/hardware/radio/V1_0/CellIdentityCdma;->systemId:I

    iget v3, v0, Landroid/hardware/radio/V1_0/CellIdentityCdma;->baseStationId:I

    iget v4, v0, Landroid/hardware/radio/V1_0/CellIdentityCdma;->longitude:I

    iget v5, v0, Landroid/hardware/radio/V1_0/CellIdentityCdma;->latitude:I

    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentityCdma;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v6, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v7, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/telephony/CellIdentityCdma;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    return-object v8

    :cond_23
    return-object v0
.end method

.method public static blacklist convertHalCellIdentityGsm(Landroid/hardware/radio/network/CellIdentityGsm;)Landroid/telephony/CellIdentityGsm;
    .registers 12

    .line 2653
    new-instance v10, Landroid/telephony/CellIdentityGsm;

    iget v1, p0, Landroid/hardware/radio/network/CellIdentityGsm;->lac:I

    iget v2, p0, Landroid/hardware/radio/network/CellIdentityGsm;->cid:I

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityGsm;->arfcn:I

    .line 2654
    iget-byte v0, p0, Landroid/hardware/radio/network/CellIdentityGsm;->bsic:B

    const/4 v4, -0x1

    if-ne v0, v4, :cond_10

    const v0, 0x7fffffff

    :cond_10
    move v4, v0

    iget-object v5, p0, Landroid/hardware/radio/network/CellIdentityGsm;->mcc:Ljava/lang/String;

    iget-object v6, p0, Landroid/hardware/radio/network/CellIdentityGsm;->mnc:Ljava/lang/String;

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v7, p0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v8, p0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Landroid/telephony/CellIdentityGsm;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-object v10
.end method

.method public static blacklist convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;
    .registers 15

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2626
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentityGsm;

    const v2, 0x7fffffff

    const/4 v3, -0x1

    if-eqz v1, :cond_33

    .line 2627
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentityGsm;

    .line 2629
    new-instance v0, Landroid/telephony/CellIdentityGsm;

    iget-object v1, p0, Landroid/hardware/radio/V1_2/CellIdentityGsm;->base:Landroid/hardware/radio/V1_0/CellIdentityGsm;

    iget v5, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->lac:I

    iget v6, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->cid:I

    iget v7, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->arfcn:I

    .line 2630
    iget-byte v4, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->bsic:B

    if-ne v4, v3, :cond_1e

    move v8, v2

    goto :goto_1f

    :cond_1e
    move v8, v4

    :goto_1f
    iget-object v9, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->mcc:Ljava/lang/String;

    iget-object v10, v1, Landroid/hardware/radio/V1_0/CellIdentityGsm;->mnc:Ljava/lang/String;

    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v11, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v12, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    new-instance v13, Landroid/util/ArraySet;

    invoke-direct {v13}, Landroid/util/ArraySet;-><init>()V

    move-object v4, v0

    invoke-direct/range {v4 .. v13}, Landroid/telephony/CellIdentityGsm;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-object v0

    .line 2633
    :cond_33
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentityGsm;

    if-eqz v1, :cond_5a

    .line 2634
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentityGsm;

    .line 2636
    new-instance v0, Landroid/telephony/CellIdentityGsm;

    iget-object v1, p0, Landroid/hardware/radio/V1_5/CellIdentityGsm;->base:Landroid/hardware/radio/V1_2/CellIdentityGsm;

    iget-object v4, v1, Landroid/hardware/radio/V1_2/CellIdentityGsm;->base:Landroid/hardware/radio/V1_0/CellIdentityGsm;

    iget v5, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->lac:I

    iget v6, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->cid:I

    iget v7, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->arfcn:I

    .line 2637
    iget-byte v8, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->bsic:B

    if-ne v8, v3, :cond_4a

    move v8, v2

    .line 2638
    :cond_4a
    iget-object v9, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->mcc:Ljava/lang/String;

    iget-object v10, v4, Landroid/hardware/radio/V1_0/CellIdentityGsm;->mnc:Ljava/lang/String;

    iget-object v1, v1, Landroid/hardware/radio/V1_2/CellIdentityGsm;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v11, v1, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v12, v1, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    iget-object v13, p0, Landroid/hardware/radio/V1_5/CellIdentityGsm;->additionalPlmns:Ljava/util/ArrayList;

    move-object v4, v0

    invoke-direct/range {v4 .. v13}, Landroid/telephony/CellIdentityGsm;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    :cond_5a
    return-object v0
.end method

.method public static blacklist convertHalCellIdentityLte(Landroid/hardware/radio/network/CellIdentityLte;)Landroid/telephony/CellIdentityLte;
    .registers 15

    .line 2721
    new-instance v13, Landroid/telephony/CellIdentityLte;

    iget v1, p0, Landroid/hardware/radio/network/CellIdentityLte;->ci:I

    iget v2, p0, Landroid/hardware/radio/network/CellIdentityLte;->pci:I

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityLte;->tac:I

    iget v4, p0, Landroid/hardware/radio/network/CellIdentityLte;->earfcn:I

    iget-object v5, p0, Landroid/hardware/radio/network/CellIdentityLte;->bands:[I

    iget v6, p0, Landroid/hardware/radio/network/CellIdentityLte;->bandwidth:I

    iget-object v7, p0, Landroid/hardware/radio/network/CellIdentityLte;->mcc:Ljava/lang/String;

    iget-object v8, p0, Landroid/hardware/radio/network/CellIdentityLte;->mnc:Ljava/lang/String;

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityLte;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v10, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityLte;->additionalPlmns:[Ljava/lang/String;

    .line 2723
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v11

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityLte;->csgInfo:Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;

    .line 2724
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object v12

    move-object v0, v13

    invoke-direct/range {v0 .. v12}, Landroid/telephony/CellIdentityLte;-><init>(IIII[IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v13
.end method

.method public static blacklist convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;
    .registers 15

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2694
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentityLte;

    if-eqz v1, :cond_30

    .line 2695
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentityLte;

    .line 2697
    new-instance v13, Landroid/telephony/CellIdentityLte;

    iget-object v0, p0, Landroid/hardware/radio/V1_2/CellIdentityLte;->base:Landroid/hardware/radio/V1_0/CellIdentityLte;

    iget v1, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->ci:I

    iget v2, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->pci:I

    iget v3, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->tac:I

    iget v4, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->earfcn:I

    const/4 v5, 0x0

    new-array v5, v5, [I

    iget v6, p0, Landroid/hardware/radio/V1_2/CellIdentityLte;->bandwidth:I

    iget-object v7, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->mcc:Ljava/lang/String;

    iget-object v8, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->mnc:Ljava/lang/String;

    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentityLte;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v9, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v10, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    new-instance v11, Landroid/util/ArraySet;

    invoke-direct {v11}, Landroid/util/ArraySet;-><init>()V

    const/4 v12, 0x0

    move-object v0, v13

    invoke-direct/range {v0 .. v12}, Landroid/telephony/CellIdentityLte;-><init>(IIII[IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v13

    .line 2701
    :cond_30
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;

    if-eqz v1, :cond_7a

    .line 2702
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentityLte;

    .line 2704
    new-instance v13, Landroid/telephony/CellIdentityLte;

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;->base:Landroid/hardware/radio/V1_2/CellIdentityLte;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellIdentityLte;->base:Landroid/hardware/radio/V1_0/CellIdentityLte;

    iget v1, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->ci:I

    iget v2, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->pci:I

    iget v3, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->tac:I

    iget v4, v0, Landroid/hardware/radio/V1_0/CellIdentityLte;->earfcn:I

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;->bands:Ljava/util/ArrayList;

    .line 2705
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v5, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v5}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v5

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;->base:Landroid/hardware/radio/V1_2/CellIdentityLte;

    iget v6, v0, Landroid/hardware/radio/V1_2/CellIdentityLte;->bandwidth:I

    iget-object v7, v0, Landroid/hardware/radio/V1_2/CellIdentityLte;->base:Landroid/hardware/radio/V1_0/CellIdentityLte;

    iget-object v8, v7, Landroid/hardware/radio/V1_0/CellIdentityLte;->mcc:Ljava/lang/String;

    iget-object v9, v7, Landroid/hardware/radio/V1_0/CellIdentityLte;->mnc:Ljava/lang/String;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellIdentityLte;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v10, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v11, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    iget-object v12, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;->additionalPlmns:Ljava/util/ArrayList;

    iget-object p0, p0, Landroid/hardware/radio/V1_5/CellIdentityLte;->optionalCsgInfo:Landroid/hardware/radio/V1_5/OptionalCsgInfo;

    .line 2708
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/V1_5/OptionalCsgInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object p0

    move-object v0, v13

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, p0

    invoke-direct/range {v0 .. v12}, Landroid/telephony/CellIdentityLte;-><init>(IIII[IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v13

    :cond_7a
    return-object v0
.end method

.method public static blacklist convertHalCellIdentityNr(Landroid/hardware/radio/network/CellIdentityNr;)Landroid/telephony/CellIdentityNr;
    .registers 14

    .line 2835
    new-instance v12, Landroid/telephony/CellIdentityNr;

    iget v1, p0, Landroid/hardware/radio/network/CellIdentityNr;->pci:I

    iget v2, p0, Landroid/hardware/radio/network/CellIdentityNr;->tac:I

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityNr;->nrarfcn:I

    iget-object v4, p0, Landroid/hardware/radio/network/CellIdentityNr;->bands:[I

    iget-object v5, p0, Landroid/hardware/radio/network/CellIdentityNr;->mcc:Ljava/lang/String;

    iget-object v6, p0, Landroid/hardware/radio/network/CellIdentityNr;->mnc:Ljava/lang/String;

    iget-wide v7, p0, Landroid/hardware/radio/network/CellIdentityNr;->nci:J

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityNr;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v9, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v10, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityNr;->additionalPlmns:[Ljava/lang/String;

    .line 2837
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v11

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Landroid/telephony/CellIdentityNr;-><init>(III[ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-object v12
.end method

.method public static blacklist convertHalCellIdentityNr(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;
    .registers 14

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2810
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;

    if-eqz v1, :cond_2b

    .line 2811
    check-cast p0, Landroid/hardware/radio/V1_4/CellIdentityNr;

    .line 2813
    new-instance v12, Landroid/telephony/CellIdentityNr;

    iget v1, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->pci:I

    iget v2, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->tac:I

    iget v3, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->nrarfcn:I

    const/4 v0, 0x0

    new-array v4, v0, [I

    iget-object v5, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->mcc:Ljava/lang/String;

    iget-object v6, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->mnc:Ljava/lang/String;

    iget-wide v7, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->nci:J

    iget-object p0, p0, Landroid/hardware/radio/V1_4/CellIdentityNr;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v9, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v10, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    new-instance v11, Landroid/util/ArraySet;

    invoke-direct {v11}, Landroid/util/ArraySet;-><init>()V

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Landroid/telephony/CellIdentityNr;-><init>(III[ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-object v12

    .line 2816
    :cond_2b
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentityNr;

    if-eqz v1, :cond_63

    .line 2817
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentityNr;

    .line 2819
    new-instance v12, Landroid/telephony/CellIdentityNr;

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityNr;->base:Landroid/hardware/radio/V1_4/CellIdentityNr;

    iget v1, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->pci:I

    iget v2, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->tac:I

    iget v3, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->nrarfcn:I

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityNr;->bands:Ljava/util/ArrayList;

    .line 2820
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v4

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityNr;->base:Landroid/hardware/radio/V1_4/CellIdentityNr;

    iget-object v5, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->mcc:Ljava/lang/String;

    iget-object v6, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->mnc:Ljava/lang/String;

    iget-wide v7, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->nci:J

    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellIdentityNr;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v9, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v10, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    iget-object v11, p0, Landroid/hardware/radio/V1_5/CellIdentityNr;->additionalPlmns:Ljava/util/ArrayList;

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Landroid/telephony/CellIdentityNr;-><init>(III[ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-object v12

    :cond_63
    return-object v0
.end method

.method public static blacklist convertHalCellIdentityTdscdma(Landroid/hardware/radio/network/CellIdentityTdscdma;)Landroid/telephony/CellIdentityTdscdma;
    .registers 13

    .line 2797
    new-instance v11, Landroid/telephony/CellIdentityTdscdma;

    iget-object v1, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->mcc:Ljava/lang/String;

    iget-object v2, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->mnc:Ljava/lang/String;

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->lac:I

    iget v4, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->cid:I

    iget v5, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->cpid:I

    iget v6, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->uarfcn:I

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v7, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v8, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->additionalPlmns:[Ljava/lang/String;

    .line 2799
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityTdscdma;->csgInfo:Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;

    .line 2800
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object v10

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityTdscdma;-><init>(Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11
.end method

.method public static blacklist convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;
    .registers 13

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2772
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;

    if-eqz v1, :cond_2a

    .line 2773
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;

    .line 2775
    new-instance v11, Landroid/telephony/CellIdentityTdscdma;

    iget-object v0, p0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->base:Landroid/hardware/radio/V1_0/CellIdentityTdscdma;

    iget-object v1, v0, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->mcc:Ljava/lang/String;

    iget-object v2, v0, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->mnc:Ljava/lang/String;

    iget v3, v0, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->lac:I

    iget v4, v0, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->cid:I

    iget v5, v0, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->cpid:I

    iget v6, p0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->uarfcn:I

    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v7, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v8, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    .line 2777
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityTdscdma;-><init>(Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11

    .line 2778
    :cond_2a
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentityTdscdma;

    if-eqz v1, :cond_5f

    .line 2779
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentityTdscdma;

    .line 2781
    new-instance v11, Landroid/telephony/CellIdentityTdscdma;

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityTdscdma;->base:Landroid/hardware/radio/V1_2/CellIdentityTdscdma;

    iget-object v1, v0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->base:Landroid/hardware/radio/V1_0/CellIdentityTdscdma;

    iget-object v2, v1, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->mcc:Ljava/lang/String;

    iget-object v3, v1, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->mnc:Ljava/lang/String;

    iget v4, v1, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->lac:I

    iget v5, v1, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->cid:I

    iget v6, v1, Landroid/hardware/radio/V1_0/CellIdentityTdscdma;->cpid:I

    iget v7, v0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->uarfcn:I

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellIdentityTdscdma;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v8, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v9, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    iget-object v10, p0, Landroid/hardware/radio/V1_5/CellIdentityTdscdma;->additionalPlmns:Ljava/util/ArrayList;

    iget-object p0, p0, Landroid/hardware/radio/V1_5/CellIdentityTdscdma;->optionalCsgInfo:Landroid/hardware/radio/V1_5/OptionalCsgInfo;

    .line 2784
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/V1_5/OptionalCsgInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object p0

    move-object v0, v11

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, p0

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityTdscdma;-><init>(Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11

    :cond_5f
    return-object v0
.end method

.method public static blacklist convertHalCellIdentityWcdma(Landroid/hardware/radio/network/CellIdentityWcdma;)Landroid/telephony/CellIdentityWcdma;
    .registers 13

    .line 2759
    new-instance v11, Landroid/telephony/CellIdentityWcdma;

    iget v1, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->lac:I

    iget v2, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->cid:I

    iget v3, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->psc:I

    iget v4, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->uarfcn:I

    iget-object v5, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->mcc:Ljava/lang/String;

    iget-object v6, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->mnc:Ljava/lang/String;

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/network/OperatorInfo;

    iget-object v7, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaLong:Ljava/lang/String;

    iget-object v8, v0, Landroid/hardware/radio/network/OperatorInfo;->alphaShort:Ljava/lang/String;

    iget-object v0, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->additionalPlmns:[Ljava/lang/String;

    .line 2761
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    iget-object p0, p0, Landroid/hardware/radio/network/CellIdentityWcdma;->csgInfo:Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;

    .line 2762
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object v10

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityWcdma;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11
.end method

.method public static blacklist convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;
    .registers 13

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2734
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;

    if-eqz v1, :cond_2b

    .line 2735
    check-cast p0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;

    .line 2737
    new-instance v11, Landroid/telephony/CellIdentityWcdma;

    iget-object v0, p0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;->base:Landroid/hardware/radio/V1_0/CellIdentityWcdma;

    iget v1, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->lac:I

    iget v2, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->cid:I

    iget v3, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->psc:I

    iget v4, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->uarfcn:I

    iget-object v5, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->mcc:Ljava/lang/String;

    iget-object v6, v0, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->mnc:Ljava/lang/String;

    iget-object p0, p0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v7, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v8, p0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityWcdma;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11

    .line 2740
    :cond_2b
    instance-of v1, p0, Landroid/hardware/radio/V1_5/CellIdentityWcdma;

    if-eqz v1, :cond_60

    .line 2741
    check-cast p0, Landroid/hardware/radio/V1_5/CellIdentityWcdma;

    .line 2743
    new-instance v11, Landroid/telephony/CellIdentityWcdma;

    iget-object v0, p0, Landroid/hardware/radio/V1_5/CellIdentityWcdma;->base:Landroid/hardware/radio/V1_2/CellIdentityWcdma;

    iget-object v1, v0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;->base:Landroid/hardware/radio/V1_0/CellIdentityWcdma;

    iget v2, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->lac:I

    iget v3, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->cid:I

    iget v4, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->psc:I

    iget v5, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->uarfcn:I

    iget-object v6, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->mcc:Ljava/lang/String;

    iget-object v7, v1, Landroid/hardware/radio/V1_0/CellIdentityWcdma;->mnc:Ljava/lang/String;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellIdentityWcdma;->operatorNames:Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;

    iget-object v8, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaLong:Ljava/lang/String;

    iget-object v9, v0, Landroid/hardware/radio/V1_2/CellIdentityOperatorNames;->alphaShort:Ljava/lang/String;

    iget-object v10, p0, Landroid/hardware/radio/V1_5/CellIdentityWcdma;->additionalPlmns:Ljava/util/ArrayList;

    iget-object p0, p0, Landroid/hardware/radio/V1_5/CellIdentityWcdma;->optionalCsgInfo:Landroid/hardware/radio/V1_5/OptionalCsgInfo;

    .line 2746
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/V1_5/OptionalCsgInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;

    move-result-object p0

    move-object v0, v11

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, p0

    invoke-direct/range {v0 .. v10}, Landroid/telephony/CellIdentityWcdma;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Landroid/telephony/ClosedSubscriberGroupInfo;)V

    return-object v11

    :cond_60
    return-object v0
.end method

.method private static blacklist convertHalCellInfo(Landroid/hardware/radio/network/CellInfo;J)Landroid/telephony/CellInfo;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2494
    :cond_4
    iget v2, p0, Landroid/hardware/radio/network/CellInfo;->connectionStatus:I

    .line 2495
    iget-boolean v3, p0, Landroid/hardware/radio/network/CellInfo;->registered:Z

    .line 2496
    iget-object v1, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {v1}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getTag()I

    move-result v1

    if-eqz v1, :cond_a9

    const/4 v4, 0x1

    if-eq v1, v4, :cond_8f

    const/4 v4, 0x2

    if-eq v1, v4, :cond_75

    const/4 v4, 0x3

    if-eq v1, v4, :cond_56

    const/4 v4, 0x4

    if-eq v1, v4, :cond_3c

    const/4 v4, 0x5

    if-eq v1, v4, :cond_20

    return-object v0

    .line 2503
    :cond_20
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    .line 2504
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getCdma()Landroid/hardware/radio/network/CellInfoCdma;

    move-result-object p0

    .line 2505
    new-instance v0, Landroid/telephony/CellInfoCdma;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoCdma;->cellIdentityCdma:Landroid/hardware/radio/network/CellIdentityCdma;

    .line 2506
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Landroid/hardware/radio/network/CellIdentityCdma;)Landroid/telephony/CellIdentityCdma;

    move-result-object v6

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoCdma;->signalStrengthCdma:Landroid/hardware/radio/network/CdmaSignalStrength;

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoCdma;->signalStrengthEvdo:Landroid/hardware/radio/network/EvdoSignalStrength;

    .line 2507
    invoke-static {v1, p0}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/network/CdmaSignalStrength;Landroid/hardware/radio/network/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v7

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/telephony/CellInfoCdma;-><init>(IZJLandroid/telephony/CellIdentityCdma;Landroid/telephony/CellSignalStrengthCdma;)V

    return-object v0

    .line 2527
    :cond_3c
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getNr()Landroid/hardware/radio/network/CellInfoNr;

    move-result-object p0

    .line 2528
    new-instance v0, Landroid/telephony/CellInfoNr;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/network/CellIdentityNr;

    .line 2529
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Landroid/hardware/radio/network/CellIdentityNr;)Landroid/telephony/CellIdentityNr;

    move-result-object v6

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoNr;->signalStrengthNr:Landroid/hardware/radio/network/NrSignalStrength;

    .line 2530
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Landroid/hardware/radio/network/NrSignalStrength;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v7

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/telephony/CellInfoNr;-><init>(IZJLandroid/telephony/CellIdentityNr;Landroid/telephony/CellSignalStrengthNr;)V

    return-object v0

    .line 2510
    :cond_56
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getLte()Landroid/hardware/radio/network/CellInfoLte;

    move-result-object p0

    .line 2511
    new-instance v0, Landroid/telephony/CellInfoLte;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/network/CellIdentityLte;

    .line 2512
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Landroid/hardware/radio/network/CellIdentityLte;)Landroid/telephony/CellIdentityLte;

    move-result-object v6

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoLte;->signalStrengthLte:Landroid/hardware/radio/network/LteSignalStrength;

    .line 2513
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Landroid/hardware/radio/network/LteSignalStrength;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v7

    new-instance v8, Landroid/telephony/CellConfigLte;

    invoke-direct {v8}, Landroid/telephony/CellConfigLte;-><init>()V

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v8}, Landroid/telephony/CellInfoLte;-><init>(IZJLandroid/telephony/CellIdentityLte;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellConfigLte;)V

    return-object v0

    .line 2521
    :cond_75
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    .line 2522
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getTdscdma()Landroid/hardware/radio/network/CellInfoTdscdma;

    move-result-object p0

    .line 2523
    new-instance v0, Landroid/telephony/CellInfoTdscdma;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoTdscdma;->cellIdentityTdscdma:Landroid/hardware/radio/network/CellIdentityTdscdma;

    .line 2524
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Landroid/hardware/radio/network/CellIdentityTdscdma;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object v6

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoTdscdma;->signalStrengthTdscdma:Landroid/hardware/radio/network/TdscdmaSignalStrength;

    .line 2525
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Landroid/hardware/radio/network/TdscdmaSignalStrength;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v7

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/telephony/CellInfoTdscdma;-><init>(IZJLandroid/telephony/CellIdentityTdscdma;Landroid/telephony/CellSignalStrengthTdscdma;)V

    return-object v0

    .line 2515
    :cond_8f
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    .line 2516
    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getWcdma()Landroid/hardware/radio/network/CellInfoWcdma;

    move-result-object p0

    .line 2517
    new-instance v0, Landroid/telephony/CellInfoWcdma;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/network/CellIdentityWcdma;

    .line 2518
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Landroid/hardware/radio/network/CellIdentityWcdma;)Landroid/telephony/CellIdentityWcdma;

    move-result-object v6

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoWcdma;->signalStrengthWcdma:Landroid/hardware/radio/network/WcdmaSignalStrength;

    .line 2519
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Landroid/hardware/radio/network/WcdmaSignalStrength;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v7

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/telephony/CellInfoWcdma;-><init>(IZJLandroid/telephony/CellIdentityWcdma;Landroid/telephony/CellSignalStrengthWcdma;)V

    return-object v0

    .line 2498
    :cond_a9
    iget-object p0, p0, Landroid/hardware/radio/network/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/network/CellInfoRatSpecificInfo;

    invoke-virtual {p0}, Landroid/hardware/radio/network/CellInfoRatSpecificInfo;->getGsm()Landroid/hardware/radio/network/CellInfoGsm;

    move-result-object p0

    .line 2499
    new-instance v0, Landroid/telephony/CellInfoGsm;

    iget-object v1, p0, Landroid/hardware/radio/network/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/network/CellIdentityGsm;

    .line 2500
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Landroid/hardware/radio/network/CellIdentityGsm;)Landroid/telephony/CellIdentityGsm;

    move-result-object v6

    iget-object p0, p0, Landroid/hardware/radio/network/CellInfoGsm;->signalStrengthGsm:Landroid/hardware/radio/network/GsmSignalStrength;

    .line 2501
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/network/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v7

    move-object v1, v0

    move-wide v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/telephony/CellInfoGsm;-><init>(IZJLandroid/telephony/CellIdentityGsm;Landroid/telephony/CellSignalStrengthGsm;)V

    return-object v0
.end method

.method private static blacklist convertHalCellInfo(Ljava/lang/Object;J)Landroid/telephony/CellInfo;
    .registers 28

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 2307
    :cond_6
    instance-of v2, v0, Landroid/hardware/radio/V1_4/CellInfo;

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v2, :cond_119

    .line 2308
    check-cast v0, Landroid/hardware/radio/V1_4/CellInfo;

    .line 2310
    iget v2, v0, Landroid/hardware/radio/V1_4/CellInfo;->connectionStatus:I

    .line 2311
    iget-boolean v9, v0, Landroid/hardware/radio/V1_4/CellInfo;->isRegistered:Z

    .line 2312
    iget-object v10, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v10}, Landroid/hardware/radio/V1_4/CellInfo$Info;->getDiscriminator()B

    move-result v10

    if-eqz v10, :cond_e4

    if-eq v10, v8, :cond_c0

    if-eq v10, v7, :cond_9d

    if-eq v10, v6, :cond_7d

    if-eq v10, v5, :cond_4d

    if-eq v10, v4, :cond_29

    return-object v1

    .line 2347
    :cond_29
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->nr()Landroid/hardware/radio/V1_4/CellInfoNr;

    move-result-object v0

    .line 2348
    iget-object v4, v0, Landroid/hardware/radio/V1_4/CellInfoNr;->cellidentity:Landroid/hardware/radio/V1_4/CellIdentityNr;

    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object v4

    .line 2349
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfoNr;->signalStrength:Landroid/hardware/radio/V1_4/NrSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v0

    move-object v6, v0

    move-object v0, v1

    move-object v5, v0

    move-object v8, v5

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object/from16 v16, v14

    move v7, v3

    move-object v15, v4

    :goto_48
    move-object/from16 v3, v16

    move-object v4, v3

    goto/16 :goto_105

    .line 2328
    :cond_4d
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->lte()Landroid/hardware/radio/V1_4/CellInfoLte;

    move-result-object v0

    .line 2329
    iget-object v3, v0, Landroid/hardware/radio/V1_4/CellInfoLte;->base:Landroid/hardware/radio/V1_2/CellInfoLte;

    iget-object v3, v3, Landroid/hardware/radio/V1_2/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/V1_2/CellIdentityLte;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;

    move-result-object v3

    .line 2330
    iget-object v4, v0, Landroid/hardware/radio/V1_4/CellInfoLte;->base:Landroid/hardware/radio/V1_2/CellInfoLte;

    iget-object v4, v4, Landroid/hardware/radio/V1_2/CellInfoLte;->signalStrengthLte:Landroid/hardware/radio/V1_0/LteSignalStrength;

    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v4

    .line 2331
    new-instance v5, Landroid/telephony/CellConfigLte;

    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfoLte;->cellConfig:Landroid/hardware/radio/V1_4/CellConfigLte;

    iget-boolean v0, v0, Landroid/hardware/radio/V1_4/CellConfigLte;->isEndcAvailable:Z

    invoke-direct {v5, v0}, Landroid/telephony/CellConfigLte;-><init>(Z)V

    move-object v0, v1

    move-object v8, v0

    move-object v10, v8

    move-object v12, v10

    move-object v13, v12

    move-object v15, v13

    move-object v11, v3

    move-object v14, v4

    move-object/from16 v16, v5

    move v7, v6

    move-object v3, v15

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    goto/16 :goto_105

    .line 2341
    :cond_7d
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->tdscdma()Landroid/hardware/radio/V1_2/CellInfoTdscdma;

    move-result-object v0

    .line 2342
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoTdscdma;->cellIdentityTdscdma:Landroid/hardware/radio/V1_2/CellIdentityTdscdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object v3

    .line 2343
    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoTdscdma;->signalStrengthTdscdma:Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v0

    move-object v5, v0

    move-object v0, v1

    move-object v6, v0

    move-object v8, v6

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v14, v12

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v13, v3

    move v7, v4

    goto :goto_48

    .line 2335
    :cond_9d
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->wcdma()Landroid/hardware/radio/V1_2/CellInfoWcdma;

    move-result-object v0

    .line 2336
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/V1_2/CellIdentityWcdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;

    move-result-object v3

    .line 2337
    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoWcdma;->signalStrengthWcdma:Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v0

    move-object v4, v0

    move-object v0, v1

    move-object v6, v0

    move-object v8, v6

    move-object v10, v8

    move-object v11, v10

    move-object v13, v11

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v12, v3

    move v7, v5

    move-object/from16 v3, v16

    move-object v5, v3

    goto :goto_105

    .line 2321
    :cond_c0
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->cdma()Landroid/hardware/radio/V1_2/CellInfoCdma;

    move-result-object v0

    .line 2322
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->cellIdentityCdma:Landroid/hardware/radio/V1_2/CellIdentityCdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;

    move-result-object v3

    .line 2323
    iget-object v4, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthCdma:Landroid/hardware/radio/V1_0/CdmaSignalStrength;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthEvdo:Landroid/hardware/radio/V1_0/EvdoSignalStrength;

    invoke-static {v4, v0}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v0

    move-object v4, v1

    move-object v5, v4

    move-object v6, v5

    move-object v8, v6

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v10, v3

    move-object v3, v0

    move-object/from16 v0, v16

    goto :goto_105

    .line 2315
    :cond_e4
    iget-object v0, v0, Landroid/hardware/radio/V1_4/CellInfo;->info:Landroid/hardware/radio/V1_4/CellInfo$Info;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_4/CellInfo$Info;->gsm()Landroid/hardware/radio/V1_2/CellInfoGsm;

    move-result-object v0

    .line 2316
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/V1_2/CellIdentityGsm;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;

    move-result-object v3

    .line 2317
    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoGsm;->signalStrengthGsm:Landroid/hardware/radio/V1_0/GsmSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    move-object v4, v1

    move-object v5, v4

    move-object v6, v5

    move-object v10, v6

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move v7, v8

    move-object v8, v3

    move-object/from16 v3, v16

    :goto_105
    move-object/from16 v23, v0

    move-object/from16 v22, v8

    move-object v0, v10

    move-object/from16 v17, v16

    move v10, v2

    move-object v8, v3

    move-object/from16 v16, v6

    move-object v2, v12

    move-object v3, v13

    move-object v6, v5

    move-object v5, v4

    move-object v4, v14

    move-object v14, v11

    :goto_116
    move v11, v9

    goto/16 :goto_2d7

    .line 2353
    :cond_119
    instance-of v2, v0, Landroid/hardware/radio/V1_5/CellInfo;

    if-eqz v2, :cond_220

    .line 2354
    check-cast v0, Landroid/hardware/radio/V1_5/CellInfo;

    .line 2356
    iget v2, v0, Landroid/hardware/radio/V1_5/CellInfo;->connectionStatus:I

    .line 2357
    iget-boolean v9, v0, Landroid/hardware/radio/V1_5/CellInfo;->registered:Z

    .line 2358
    iget-object v10, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v10}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->getDiscriminator()B

    move-result v10

    if-eqz v10, :cond_1eb

    if-eq v10, v8, :cond_1c8

    if-eq v10, v7, :cond_1a7

    if-eq v10, v6, :cond_17f

    if-eq v10, v5, :cond_15c

    if-eq v10, v4, :cond_136

    return-object v1

    .line 2369
    :cond_136
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->cdma()Landroid/hardware/radio/V1_2/CellInfoCdma;

    move-result-object v0

    .line 2370
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->cellIdentityCdma:Landroid/hardware/radio/V1_2/CellIdentityCdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;

    move-result-object v3

    .line 2371
    iget-object v4, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthCdma:Landroid/hardware/radio/V1_0/CdmaSignalStrength;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthEvdo:Landroid/hardware/radio/V1_0/EvdoSignalStrength;

    invoke-static {v4, v0}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v0

    :goto_14a
    move-object v4, v0

    move-object v0, v1

    move-object v5, v0

    move-object v6, v5

    move-object v8, v6

    move-object v11, v8

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v10, v3

    move v3, v7

    move-object/from16 v7, v16

    goto/16 :goto_20e

    .line 2401
    :cond_15c
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->nr()Landroid/hardware/radio/V1_5/CellInfoNr;

    move-result-object v0

    .line 2402
    iget-object v4, v0, Landroid/hardware/radio/V1_5/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/V1_5/CellIdentityNr;

    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object v4

    .line 2403
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoNr;->signalStrengthNr:Landroid/hardware/radio/V1_4/NrSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v0

    move-object v7, v0

    move-object v0, v1

    move-object v5, v0

    move-object v6, v5

    move-object v8, v6

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object/from16 v16, v14

    move-object v15, v4

    :goto_17b
    move-object/from16 v4, v16

    goto/16 :goto_20e

    .line 2377
    :cond_17f
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->lte()Landroid/hardware/radio/V1_5/CellInfoLte;

    move-result-object v0

    .line 2378
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/V1_5/CellIdentityLte;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;

    move-result-object v3

    .line 2379
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoLte;->signalStrengthLte:Landroid/hardware/radio/V1_0/LteSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    .line 2380
    new-instance v4, Landroid/telephony/CellConfigLte;

    invoke-direct {v4}, Landroid/telephony/CellConfigLte;-><init>()V

    :goto_196
    move-object v14, v0

    move-object v0, v1

    move-object v5, v0

    move-object v7, v5

    move-object v8, v7

    move-object v10, v8

    move-object v12, v10

    move-object v13, v12

    move-object v15, v13

    move-object v11, v3

    move-object/from16 v16, v4

    move v3, v6

    move-object v4, v15

    move-object v6, v4

    goto/16 :goto_20e

    .line 2393
    :cond_1a7
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    .line 2394
    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->tdscdma()Landroid/hardware/radio/V1_5/CellInfoTdscdma;

    move-result-object v0

    .line 2395
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoTdscdma;->cellIdentityTdscdma:Landroid/hardware/radio/V1_5/CellIdentityTdscdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object v3

    .line 2396
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoTdscdma;->signalStrengthTdscdma:Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v0

    move-object v6, v0

    move-object v0, v1

    move-object v5, v0

    move-object v7, v5

    move-object v8, v7

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v14, v12

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v13, v3

    move v3, v4

    goto :goto_17b

    .line 2385
    :cond_1c8
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    .line 2386
    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->wcdma()Landroid/hardware/radio/V1_5/CellInfoWcdma;

    move-result-object v0

    .line 2387
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/V1_5/CellIdentityWcdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;

    move-result-object v3

    .line 2388
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoWcdma;->signalStrengthWcdma:Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v0

    :goto_1da
    move-object v4, v1

    move-object v6, v4

    move-object v7, v6

    move-object v8, v7

    move-object v10, v8

    move-object v11, v10

    move-object v13, v11

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v12, v3

    move v3, v5

    move-object v5, v0

    move-object/from16 v0, v16

    goto :goto_20e

    .line 2362
    :cond_1eb
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/CellInfo$CellInfoRatSpecificInfo;->gsm()Landroid/hardware/radio/V1_5/CellInfoGsm;

    move-result-object v0

    .line 2363
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/V1_5/CellIdentityGsm;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;

    move-result-object v3

    .line 2364
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoGsm;->signalStrengthGsm:Landroid/hardware/radio/V1_0/GsmSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    :goto_1fd
    move-object v4, v1

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    move-object v10, v7

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    move/from16 v24, v8

    move-object v8, v3

    move/from16 v3, v24

    :goto_20e
    move-object/from16 v23, v0

    move-object/from16 v22, v8

    move-object v0, v10

    move-object/from16 v17, v16

    move v10, v2

    move-object v8, v4

    move-object/from16 v16, v7

    move-object v2, v12

    move-object v4, v14

    move v7, v3

    move-object v14, v11

    move-object v3, v13

    goto/16 :goto_116

    .line 2407
    :cond_220
    instance-of v2, v0, Landroid/hardware/radio/V1_6/CellInfo;

    if-eqz v2, :cond_323

    .line 2408
    check-cast v0, Landroid/hardware/radio/V1_6/CellInfo;

    .line 2410
    iget v2, v0, Landroid/hardware/radio/V1_6/CellInfo;->connectionStatus:I

    .line 2411
    iget-boolean v9, v0, Landroid/hardware/radio/V1_6/CellInfo;->registered:Z

    .line 2412
    iget-object v10, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v10}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->getDiscriminator()B

    move-result v10

    if-eqz v10, :cond_2c3

    if-eq v10, v8, :cond_2af

    if-eq v10, v7, :cond_28d

    if-eq v10, v6, :cond_274

    if-eq v10, v5, :cond_253

    if-eq v10, v4, :cond_23d

    return-object v1

    .line 2423
    :cond_23d
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->cdma()Landroid/hardware/radio/V1_2/CellInfoCdma;

    move-result-object v0

    .line 2424
    iget-object v3, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->cellIdentityCdma:Landroid/hardware/radio/V1_2/CellIdentityCdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityCdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityCdma;

    move-result-object v3

    .line 2425
    iget-object v4, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthCdma:Landroid/hardware/radio/V1_0/CdmaSignalStrength;

    iget-object v0, v0, Landroid/hardware/radio/V1_2/CellInfoCdma;->signalStrengthEvdo:Landroid/hardware/radio/V1_0/EvdoSignalStrength;

    invoke-static {v4, v0}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v0

    goto/16 :goto_14a

    .line 2455
    :cond_253
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->nr()Landroid/hardware/radio/V1_6/CellInfoNr;

    move-result-object v0

    .line 2456
    iget-object v4, v0, Landroid/hardware/radio/V1_6/CellInfoNr;->cellIdentityNr:Landroid/hardware/radio/V1_5/CellIdentityNr;

    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityNr(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object v4

    .line 2457
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfoNr;->signalStrengthNr:Landroid/hardware/radio/V1_6/NrSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v0

    move-object v7, v0

    move-object v0, v1

    move-object v5, v0

    move-object v6, v5

    move-object v8, v6

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    move-object v14, v13

    move-object/from16 v16, v14

    move-object v15, v4

    goto/16 :goto_17b

    .line 2431
    :cond_274
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->lte()Landroid/hardware/radio/V1_6/CellInfoLte;

    move-result-object v0

    .line 2432
    iget-object v3, v0, Landroid/hardware/radio/V1_6/CellInfoLte;->cellIdentityLte:Landroid/hardware/radio/V1_5/CellIdentityLte;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityLte(Ljava/lang/Object;)Landroid/telephony/CellIdentityLte;

    move-result-object v3

    .line 2433
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfoLte;->signalStrengthLte:Landroid/hardware/radio/V1_6/LteSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    .line 2434
    new-instance v4, Landroid/telephony/CellConfigLte;

    invoke-direct {v4}, Landroid/telephony/CellConfigLte;-><init>()V

    goto/16 :goto_196

    .line 2447
    :cond_28d
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    .line 2448
    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->tdscdma()Landroid/hardware/radio/V1_5/CellInfoTdscdma;

    move-result-object v0

    .line 2449
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoTdscdma;->cellIdentityTdscdma:Landroid/hardware/radio/V1_5/CellIdentityTdscdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityTdscdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityTdscdma;

    move-result-object v3

    .line 2450
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoTdscdma;->signalStrengthTdscdma:Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v0

    move-object v6, v0

    move-object v0, v1

    move-object v5, v0

    move-object v7, v5

    move-object v8, v7

    move-object v10, v8

    move-object v11, v10

    move-object v12, v11

    move-object v14, v12

    move-object v15, v14

    move-object/from16 v16, v15

    move-object v13, v3

    move v3, v4

    goto/16 :goto_17b

    .line 2439
    :cond_2af
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    .line 2440
    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->wcdma()Landroid/hardware/radio/V1_5/CellInfoWcdma;

    move-result-object v0

    .line 2441
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoWcdma;->cellIdentityWcdma:Landroid/hardware/radio/V1_5/CellIdentityWcdma;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityWcdma(Ljava/lang/Object;)Landroid/telephony/CellIdentityWcdma;

    move-result-object v3

    .line 2442
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoWcdma;->signalStrengthWcdma:Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v0

    goto/16 :goto_1da

    .line 2416
    :cond_2c3
    iget-object v0, v0, Landroid/hardware/radio/V1_6/CellInfo;->ratSpecificInfo:Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/CellInfo$CellInfoRatSpecificInfo;->gsm()Landroid/hardware/radio/V1_5/CellInfoGsm;

    move-result-object v0

    .line 2417
    iget-object v3, v0, Landroid/hardware/radio/V1_5/CellInfoGsm;->cellIdentityGsm:Landroid/hardware/radio/V1_5/CellIdentityGsm;

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalCellIdentityGsm(Ljava/lang/Object;)Landroid/telephony/CellIdentityGsm;

    move-result-object v3

    .line 2418
    iget-object v0, v0, Landroid/hardware/radio/V1_5/CellInfoGsm;->signalStrengthGsm:Landroid/hardware/radio/V1_0/GsmSignalStrength;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    goto/16 :goto_1fd

    :goto_2d7
    packed-switch v7, :pswitch_data_324

    return-object v1

    .line 2478
    :pswitch_2db
    new-instance v0, Landroid/telephony/CellInfoNr;

    move-object v9, v0

    move-wide/from16 v12, p1

    move-object v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v9 .. v15}, Landroid/telephony/CellInfoNr;-><init>(IZJLandroid/telephony/CellIdentityNr;Landroid/telephony/CellSignalStrengthNr;)V

    return-object v0

    .line 2475
    :pswitch_2e7
    new-instance v0, Landroid/telephony/CellInfoTdscdma;

    move-object v9, v0

    move-wide/from16 v12, p1

    move-object v14, v3

    move-object v15, v6

    invoke-direct/range {v9 .. v15}, Landroid/telephony/CellInfoTdscdma;-><init>(IZJLandroid/telephony/CellIdentityTdscdma;Landroid/telephony/CellSignalStrengthTdscdma;)V

    return-object v0

    .line 2473
    :pswitch_2f2
    new-instance v0, Landroid/telephony/CellInfoWcdma;

    move-object v9, v0

    move-wide/from16 v12, p1

    move-object v14, v2

    move-object v15, v5

    invoke-direct/range {v9 .. v15}, Landroid/telephony/CellInfoWcdma;-><init>(IZJLandroid/telephony/CellIdentityWcdma;Landroid/telephony/CellSignalStrengthWcdma;)V

    return-object v0

    .line 2471
    :pswitch_2fd
    new-instance v0, Landroid/telephony/CellInfoLte;

    move-object v9, v0

    move-wide/from16 v12, p1

    move-object v15, v4

    move-object/from16 v16, v17

    invoke-direct/range {v9 .. v16}, Landroid/telephony/CellInfoLte;-><init>(IZJLandroid/telephony/CellIdentityLte;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellConfigLte;)V

    return-object v0

    .line 2469
    :pswitch_309
    new-instance v1, Landroid/telephony/CellInfoCdma;

    move-object v2, v1

    move v3, v10

    move v4, v11

    move-wide/from16 v5, p1

    move-object v7, v0

    invoke-direct/range {v2 .. v8}, Landroid/telephony/CellInfoCdma;-><init>(IZJLandroid/telephony/CellIdentityCdma;Landroid/telephony/CellSignalStrengthCdma;)V

    return-object v1

    .line 2467
    :pswitch_315
    new-instance v0, Landroid/telephony/CellInfoGsm;

    move-object/from16 v17, v0

    move/from16 v18, v10

    move/from16 v19, v11

    move-wide/from16 v20, p1

    invoke-direct/range {v17 .. v23}, Landroid/telephony/CellInfoGsm;-><init>(IZJLandroid/telephony/CellIdentityGsm;Landroid/telephony/CellSignalStrengthGsm;)V

    return-object v0

    :cond_323
    return-object v1

    :pswitch_data_324
    .packed-switch 0x1
        :pswitch_315
        :pswitch_309
        :pswitch_2fd
        :pswitch_2f2
        :pswitch_2e7
        :pswitch_2db
    .end packed-switch
.end method

.method public static blacklist convertHalCellInfoList(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation

    .line 2258
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2259
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    return-object v0

    .line 2260
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 2261
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2262
    invoke-static {v3, v1, v2}, Lcom/android/internal/telephony/RILUtils;->convertHalCellInfo(Ljava/lang/Object;J)Landroid/telephony/CellInfo;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2a
    return-object v0
.end method

.method public static blacklist convertHalCellInfoList([Landroid/hardware/radio/network/CellInfo;)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/network/CellInfo;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation

    .line 2274
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2275
    array-length v1, p0

    if-nez v1, :cond_a

    return-object v0

    .line 2276
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 2277
    array-length v3, p0

    const/4 v4, 0x0

    :goto_10
    if-ge v4, v3, :cond_1e

    aget-object v5, p0, v4

    .line 2278
    invoke-static {v5, v1, v2}, Lcom/android/internal/telephony/RILUtils;->convertHalCellInfo(Landroid/hardware/radio/network/CellInfo;J)Landroid/telephony/CellInfo;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_1e
    return-object v0
.end method

.method private static blacklist convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/V1_5/OptionalCsgInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;
    .registers 4

    .line 3111
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/OptionalCsgInfo;->getDiscriminator()B

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_d

    .line 3113
    invoke-virtual {p0}, Landroid/hardware/radio/V1_5/OptionalCsgInfo;->csgInfo()Landroid/hardware/radio/V1_5/ClosedSubscriberGroupInfo;

    move-result-object p0

    goto :goto_e

    :cond_d
    move-object p0, v2

    :goto_e
    if-nez p0, :cond_11

    return-object v2

    .line 3115
    :cond_11
    new-instance v0, Landroid/telephony/ClosedSubscriberGroupInfo;

    iget-boolean v1, p0, Landroid/hardware/radio/V1_5/ClosedSubscriberGroupInfo;->csgIndication:Z

    iget-object v2, p0, Landroid/hardware/radio/V1_5/ClosedSubscriberGroupInfo;->homeNodebName:Ljava/lang/String;

    iget p0, p0, Landroid/hardware/radio/V1_5/ClosedSubscriberGroupInfo;->csgIdentity:I

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/ClosedSubscriberGroupInfo;-><init>(ZLjava/lang/String;I)V

    return-object v0
.end method

.method private static blacklist convertHalClosedSubscriberGroupInfo(Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;)Landroid/telephony/ClosedSubscriberGroupInfo;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 3122
    :cond_4
    new-instance v0, Landroid/telephony/ClosedSubscriberGroupInfo;

    iget-boolean v1, p0, Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;->csgIndication:Z

    iget-object v2, p0, Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;->homeNodebName:Ljava/lang/String;

    iget p0, p0, Landroid/hardware/radio/network/ClosedSubscriberGroupInfo;->csgIdentity:I

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/ClosedSubscriberGroupInfo;-><init>(ZLjava/lang/String;I)V

    return-object v0
.end method

.method public static blacklist convertHalConnectionFailureReason(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_1c

    const p0, 0xffff

    return p0

    :pswitch_7
    const/16 p0, 0x9

    return p0

    :pswitch_a
    const/16 p0, 0x8

    return p0

    :pswitch_d
    const/4 p0, 0x7

    return p0

    :pswitch_f
    const/4 p0, 0x6

    return p0

    :pswitch_11
    const/4 p0, 0x5

    return p0

    :pswitch_13
    const/4 p0, 0x4

    return p0

    :pswitch_15
    const/4 p0, 0x3

    return p0

    :pswitch_17
    const/4 p0, 0x2

    return p0

    :pswitch_19
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_a
        :pswitch_7
    .end packed-switch
.end method

.method public static blacklist convertHalDataCallResult(Landroid/hardware/radio/data/SetupDataCallResult;)Landroid/telephony/data/DataCallResponse;
    .registers 15
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 3407
    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3408
    iget-object v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->addresses:[Landroid/hardware/radio/data/LinkAddress;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_e
    if-ge v5, v3, :cond_24

    aget-object v6, v2, v5

    .line 3409
    iget-object v7, v6, Landroid/hardware/radio/data/LinkAddress;->address:Ljava/lang/String;

    iget v8, v6, Landroid/hardware/radio/data/LinkAddress;->addressProperties:I

    iget-wide v9, v6, Landroid/hardware/radio/data/LinkAddress;->deprecationTime:J

    iget-wide v11, v6, Landroid/hardware/radio/data/LinkAddress;->expirationTime:J

    invoke-static/range {v7 .. v12}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;IJJ)Landroid/net/LinkAddress;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 3412
    :cond_24
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3413
    iget-object v3, p0, Landroid/hardware/radio/data/SetupDataCallResult;->dnses:[Ljava/lang/String;

    const-string v5, "RILUtils"

    if-eqz v3, :cond_59

    .line 3414
    array-length v6, v3

    move v7, v4

    :goto_31
    if-ge v7, v6, :cond_59

    aget-object v8, v3, v7

    .line 3415
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 3418
    :try_start_39
    invoke-static {v8}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v9

    .line 3419
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_39 .. :try_end_40} :catch_41

    goto :goto_56

    :catch_41
    move-exception v9

    .line 3421
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unknown dns: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8, v9}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_56
    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    .line 3425
    :cond_59
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3426
    iget-object v6, p0, Landroid/hardware/radio/data/SetupDataCallResult;->gateways:[Ljava/lang/String;

    if-eqz v6, :cond_8c

    .line 3427
    array-length v7, v6

    move v8, v4

    :goto_64
    if-ge v8, v7, :cond_8c

    aget-object v9, v6, v8

    .line 3428
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 3431
    :try_start_6c
    invoke-static {v9}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v10

    .line 3432
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_73
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6c .. :try_end_73} :catch_74

    goto :goto_89

    :catch_74
    move-exception v10

    .line 3434
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unknown gateway: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9, v10}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_89
    add-int/lit8 v8, v8, 0x1

    goto :goto_64

    .line 3438
    :cond_8c
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 3439
    iget-object v7, p0, Landroid/hardware/radio/data/SetupDataCallResult;->pcscf:[Ljava/lang/String;

    if-eqz v7, :cond_bf

    .line 3440
    array-length v8, v7

    move v9, v4

    :goto_97
    if-ge v9, v8, :cond_bf

    aget-object v10, v7, v9

    .line 3441
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 3444
    :try_start_9f
    invoke-static {v10}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v11

    .line 3445
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9f .. :try_end_a6} :catch_a7

    goto :goto_bc

    :catch_a7
    move-exception v11

    .line 3447
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Unknown pcscf: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10, v11}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_bc
    add-int/lit8 v9, v9, 0x1

    goto :goto_97

    .line 3451
    :cond_bf
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 3452
    iget-object v7, p0, Landroid/hardware/radio/data/SetupDataCallResult;->qosSessions:[Landroid/hardware/radio/data/QosSession;

    array-length v8, v7

    move v9, v4

    :goto_c8
    if-ge v9, v8, :cond_d6

    aget-object v10, v7, v9

    .line 3453
    invoke-static {v10}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBearerSession(Landroid/hardware/radio/data/QosSession;)Landroid/telephony/data/QosBearerSession;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_c8

    .line 3455
    :cond_d6
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3456
    iget-object v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->trafficDescriptors:[Landroid/hardware/radio/data/TrafficDescriptor;

    array-length v9, v8

    :goto_de
    if-ge v4, v9, :cond_102

    aget-object v10, v8, v4

    .line 3458
    :try_start_e2
    invoke-static {v10}, Lcom/android/internal/telephony/RILUtils;->convertHalTrafficDescriptor(Landroid/hardware/radio/data/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_e9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e2 .. :try_end_e9} :catch_ea

    goto :goto_ff

    :catch_ea
    move-exception v10

    .line 3460
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "convertHalDataCallResult: Failed to convert traffic descriptor. e="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    :goto_ff
    add-int/lit8 v4, v4, 0x1

    goto :goto_de

    .line 3464
    :cond_102
    new-instance v4, Landroid/telephony/data/DataCallResponse$Builder;

    invoke-direct {v4}, Landroid/telephony/data/DataCallResponse$Builder;-><init>()V

    iget v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->cause:I

    .line 3465
    invoke-virtual {v4, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setCause(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    iget-wide v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->suggestedRetryTime:J

    .line 3466
    invoke-virtual {v4, v8, v9}, Landroid/telephony/data/DataCallResponse$Builder;->setRetryDurationMillis(J)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    iget v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->cid:I

    .line 3467
    invoke-virtual {v4, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setId(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    iget v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->active:I

    .line 3468
    invoke-virtual {v4, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setLinkStatus(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    iget v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->type:I

    .line 3469
    invoke-virtual {v4, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setProtocolType(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    iget-object v8, p0, Landroid/hardware/radio/data/SetupDataCallResult;->ifname:Ljava/lang/String;

    .line 3470
    invoke-virtual {v4, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setInterfaceName(Ljava/lang/String;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v4

    .line 3471
    invoke-virtual {v4, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    .line 3472
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setDnsAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    .line 3473
    invoke-virtual {v1, v3}, Landroid/telephony/data/DataCallResponse$Builder;->setGatewayAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    .line 3474
    invoke-virtual {v1, v6}, Landroid/telephony/data/DataCallResponse$Builder;->setPcscfAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->mtuV4:I

    iget v3, p0, Landroid/hardware/radio/data/SetupDataCallResult;->mtuV6:I

    .line 3475
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setMtu(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->mtuV4:I

    .line 3476
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setMtuV4(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->mtuV6:I

    .line 3477
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setMtuV6(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget-byte v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->handoverFailureMode:B

    .line 3478
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setHandoverFailureMode(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->pduSessionId:I

    .line 3479
    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setPduSessionId(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    iget-object v2, p0, Landroid/hardware/radio/data/SetupDataCallResult;->defaultQos:Landroid/hardware/radio/data/Qos;

    .line 3480
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalQos(Landroid/hardware/radio/data/Qos;)Landroid/telephony/data/Qos;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setDefaultQos(Landroid/telephony/data/Qos;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    .line 3481
    invoke-virtual {v1, v5}, Landroid/telephony/data/DataCallResponse$Builder;->setQosBearerSessions(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v1

    .line 3482
    iget-object p0, p0, Landroid/hardware/radio/data/SetupDataCallResult;->sliceInfo:Landroid/hardware/radio/data/SliceInfo;

    if-nez p0, :cond_172

    goto :goto_176

    .line 3483
    :cond_172
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceInfo(Landroid/hardware/radio/data/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;

    move-result-object v0

    .line 3482
    :goto_176
    invoke-virtual {v1, v0}, Landroid/telephony/data/DataCallResponse$Builder;->setSliceInfo(Landroid/telephony/data/NetworkSliceInfo;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object p0

    .line 3484
    invoke-virtual {p0, v7}, Landroid/telephony/data/DataCallResponse$Builder;->setTrafficDescriptors(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object p0

    .line 3485
    invoke-virtual {p0}, Landroid/telephony/data/DataCallResponse$Builder;->build()Landroid/telephony/data/DataCallResponse;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist convertHalDataCallResult(Ljava/lang/Object;)Landroid/telephony/data/DataCallResponse;
    .registers 31
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 3250
    :cond_6
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3251
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3253
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3255
    instance-of v5, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;

    const/4 v6, 0x0

    if-eqz v5, :cond_8c

    .line 3256
    check-cast v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;

    .line 3258
    iget v5, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->cause:I

    .line 3259
    iget v7, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->suggestedRetryTime:I

    int-to-long v7, v7

    .line 3260
    iget v9, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->cid:I

    .line 3261
    iget v10, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->active:I

    .line 3262
    iget v11, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->type:I

    .line 3263
    iget-object v12, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->ifname:Ljava/lang/String;

    .line 3264
    iget-object v13, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->addresses:Ljava/util/ArrayList;

    new-array v14, v6, [Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [Ljava/lang/String;

    .line 3265
    iget-object v14, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->dnses:Ljava/util/ArrayList;

    new-array v15, v6, [Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/String;

    .line 3266
    iget-object v15, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->gateways:Ljava/util/ArrayList;

    new-array v1, v6, [Ljava/lang/String;

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3267
    iget-object v15, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->pcscf:Ljava/util/ArrayList;

    move-object/from16 p0, v1

    new-array v1, v6, [Ljava/lang/String;

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3268
    iget v0, v0, Landroid/hardware/radio/V1_4/SetupDataCallResult;->mtu:I

    if-eqz v13, :cond_6a

    .line 3270
    array-length v15, v13

    :goto_58
    if-ge v6, v15, :cond_6a

    aget-object v18, v13, v6

    move/from16 v19, v0

    .line 3271
    invoke-static/range {v18 .. v18}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move/from16 v0, v19

    goto :goto_58

    :cond_6a
    move/from16 v19, v0

    move-object/from16 v16, v4

    move/from16 v6, v19

    move v13, v6

    move v15, v13

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v3

    move-object v3, v1

    move-object/from16 v1, p0

    :goto_7f
    move-wide/from16 v28, v7

    move-object v7, v2

    move v8, v11

    move-object v2, v12

    move-object v11, v14

    move v12, v9

    move v14, v10

    move v9, v5

    move-wide/from16 v4, v28

    goto/16 :goto_1e5

    .line 3274
    :cond_8c
    instance-of v1, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;

    if-eqz v1, :cond_f4

    .line 3275
    check-cast v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;

    .line 3277
    iget v5, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->cause:I

    .line 3278
    iget v1, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->suggestedRetryTime:I

    int-to-long v7, v1

    .line 3279
    iget v9, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->cid:I

    .line 3280
    iget v10, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->active:I

    .line 3281
    iget v11, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->type:I

    .line 3282
    iget-object v12, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->ifname:Ljava/lang/String;

    .line 3283
    iget-object v1, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->addresses:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 3285
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    .line 3286
    iget-object v1, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->dnses:Ljava/util/ArrayList;

    const/4 v6, 0x0

    new-array v13, v6, [Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, [Ljava/lang/String;

    .line 3287
    iget-object v1, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->gateways:Ljava/util/ArrayList;

    new-array v13, v6, [Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3288
    iget-object v13, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->pcscf:Ljava/util/ArrayList;

    new-array v15, v6, [Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 3289
    iget v13, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->mtuV4:I

    iget v15, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->mtuV6:I

    invoke-static {v13, v15}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 3290
    iget v15, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->mtuV4:I

    .line 3291
    iget v0, v0, Landroid/hardware/radio/V1_5/SetupDataCallResult;->mtuV6:I

    move-object/from16 v19, v3

    move-object/from16 v16, v4

    move-object v3, v6

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move v6, v0

    goto :goto_7f

    .line 3292
    :cond_f4
    instance-of v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;

    if-eqz v1, :cond_31b

    .line 3293
    check-cast v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;

    .line 3295
    iget v5, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->cause:I

    .line 3296
    iget-wide v7, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->suggestedRetryTime:J

    .line 3297
    iget v9, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->cid:I

    .line 3298
    iget v10, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->active:I

    .line 3299
    iget v11, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->type:I

    .line 3300
    iget-object v12, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->ifname:Ljava/lang/String;

    .line 3301
    iget-object v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->addresses:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 3303
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    .line 3304
    iget-object v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->dnses:Ljava/util/ArrayList;

    const/4 v6, 0x0

    new-array v3, v6, [Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, [Ljava/lang/String;

    .line 3305
    iget-object v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->gateways:Ljava/util/ArrayList;

    new-array v3, v6, [Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3306
    iget-object v3, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->pcscf:Ljava/util/ArrayList;

    new-array v13, v6, [Ljava/lang/String;

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 3307
    iget v13, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->mtuV4:I

    iget v15, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->mtuV6:I

    invoke-static {v13, v15}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 3308
    iget v15, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->mtuV4:I

    .line 3309
    iget v6, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->mtuV6:I

    move-object/from16 p0, v1

    .line 3310
    iget-byte v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->handoverFailureMode:B

    move/from16 v18, v1

    .line 3311
    iget v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->pduSessionId:I

    move/from16 v19, v1

    .line 3312
    iget-object v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->defaultQos:Landroid/hardware/radio/V1_6/Qos;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalQos(Landroid/hardware/radio/V1_6/Qos;)Landroid/telephony/data/Qos;

    move-result-object v1

    move-object/from16 v20, v1

    .line 3313
    iget-object v1, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->qosSessions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    move-object/from16 v21, v2

    new-instance v2, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 3314
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3316
    iget-object v2, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->sliceInfo:Landroid/hardware/radio/V1_6/OptionalSliceInfo;

    .line 3315
    invoke-virtual {v2}, Landroid/hardware/radio/V1_6/OptionalSliceInfo;->getDiscriminator()B

    move-result v2

    if-nez v2, :cond_184

    const/16 v16, 0x0

    goto :goto_190

    .line 3317
    :cond_184
    iget-object v2, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->sliceInfo:Landroid/hardware/radio/V1_6/OptionalSliceInfo;

    invoke-virtual {v2}, Landroid/hardware/radio/V1_6/OptionalSliceInfo;->value()Landroid/hardware/radio/V1_6/SliceInfo;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceInfo(Landroid/hardware/radio/V1_6/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;

    move-result-object v2

    move-object/from16 v16, v2

    .line 3318
    :goto_190
    iget-object v0, v0, Landroid/hardware/radio/V1_6/SetupDataCallResult;->trafficDescriptors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_196
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1cc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/V1_6/TrafficDescriptor;

    .line 3320
    :try_start_1a2
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTrafficDescriptor(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a2 .. :try_end_1a9} :catch_1ae

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    goto :goto_1c7

    :catch_1ae
    move-exception v0

    move-object/from16 v22, v1

    .line 3322
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v2

    const-string v2, "convertHalDataCallResult: Failed to convert traffic descriptor. e="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    :goto_1c7
    move-object/from16 v1, v22

    move-object/from16 v2, v23

    goto :goto_196

    :cond_1cc
    move-object/from16 v22, v1

    move-object/from16 v1, p0

    move-object v2, v12

    move v12, v9

    move v9, v5

    move-object/from16 v28, v16

    move-object/from16 v16, v4

    move-wide v4, v7

    move v8, v11

    move-object v11, v14

    move-object/from16 v7, v21

    move v14, v10

    move/from16 v21, v19

    move-object/from16 v19, v22

    move/from16 v22, v18

    move-object/from16 v18, v28

    .line 3331
    :goto_1e5
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move/from16 v23, v6

    .line 3332
    const-string v6, "RILUtils"

    if-eqz v11, :cond_231

    move/from16 p0, v15

    .line 3333
    array-length v15, v11

    move/from16 v24, v13

    const/4 v13, 0x0

    :goto_1f6
    if-ge v13, v15, :cond_22e

    aget-object v0, v11, v13

    move-object/from16 v25, v11

    .line 3334
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 3337
    :try_start_200
    invoke-static {v11}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 3338
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_207
    .catch Ljava/lang/IllegalArgumentException; {:try_start_200 .. :try_end_207} :catch_20c

    move-object/from16 v27, v10

    move/from16 v26, v15

    goto :goto_225

    :catch_20c
    move-exception v0

    move/from16 v26, v15

    .line 3340
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v10

    const-string v10, "Unknown dns: "

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_225
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v11, v25

    move/from16 v15, v26

    move-object/from16 v10, v27

    goto :goto_1f6

    :cond_22e
    move-object/from16 v27, v10

    goto :goto_237

    :cond_231
    move-object/from16 v27, v10

    move/from16 v24, v13

    move/from16 p0, v15

    .line 3346
    :goto_237
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_274

    .line 3348
    array-length v11, v1

    const/4 v13, 0x0

    :goto_240
    if-ge v13, v11, :cond_274

    aget-object v0, v1, v13

    .line 3349
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 3352
    :try_start_248
    invoke-static {v15}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 3353
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_24f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_248 .. :try_end_24f} :catch_254

    move-object/from16 v25, v1

    move/from16 v26, v11

    goto :goto_26d

    :catch_254
    move-exception v0

    move-object/from16 v25, v1

    .line 3355
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v11

    const-string v11, "Unknown gateway: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_26d
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, v25

    move/from16 v11, v26

    goto :goto_240

    .line 3361
    :cond_274
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_2b1

    .line 3363
    array-length v11, v3

    const/4 v13, 0x0

    :goto_27d
    if-ge v13, v11, :cond_2b1

    aget-object v0, v3, v13

    .line 3364
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 3367
    :try_start_285
    invoke-static {v15}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 3368
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_28c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_285 .. :try_end_28c} :catch_291

    move-object/from16 v17, v3

    move/from16 v25, v11

    goto :goto_2aa

    :catch_291
    move-exception v0

    move-object/from16 v17, v3

    .line 3370
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v25, v11

    const-string v11, "Unknown pcscf: "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2aa
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v17

    move/from16 v11, v25

    goto :goto_27d

    .line 3375
    :cond_2b1
    new-instance v0, Landroid/telephony/data/DataCallResponse$Builder;

    invoke-direct {v0}, Landroid/telephony/data/DataCallResponse$Builder;-><init>()V

    .line 3376
    invoke-virtual {v0, v9}, Landroid/telephony/data/DataCallResponse$Builder;->setCause(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3377
    invoke-virtual {v0, v4, v5}, Landroid/telephony/data/DataCallResponse$Builder;->setRetryDurationMillis(J)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3378
    invoke-virtual {v0, v12}, Landroid/telephony/data/DataCallResponse$Builder;->setId(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3379
    invoke-virtual {v0, v14}, Landroid/telephony/data/DataCallResponse$Builder;->setLinkStatus(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3380
    invoke-virtual {v0, v8}, Landroid/telephony/data/DataCallResponse$Builder;->setProtocolType(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3381
    invoke-virtual {v0, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setInterfaceName(Ljava/lang/String;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3382
    invoke-virtual {v0, v7}, Landroid/telephony/data/DataCallResponse$Builder;->setAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move-object/from16 v2, v27

    .line 3383
    invoke-virtual {v0, v2}, Landroid/telephony/data/DataCallResponse$Builder;->setDnsAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3384
    invoke-virtual {v0, v10}, Landroid/telephony/data/DataCallResponse$Builder;->setGatewayAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3385
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setPcscfAddresses(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move/from16 v13, v24

    .line 3386
    invoke-virtual {v0, v13}, Landroid/telephony/data/DataCallResponse$Builder;->setMtu(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move/from16 v15, p0

    .line 3387
    invoke-virtual {v0, v15}, Landroid/telephony/data/DataCallResponse$Builder;->setMtuV4(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move/from16 v6, v23

    .line 3388
    invoke-virtual {v0, v6}, Landroid/telephony/data/DataCallResponse$Builder;->setMtuV6(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move/from16 v1, v22

    .line 3389
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setHandoverFailureMode(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move/from16 v1, v21

    .line 3390
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setPduSessionId(I)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move-object/from16 v1, v20

    .line 3391
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setDefaultQos(Landroid/telephony/data/Qos;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move-object/from16 v3, v19

    .line 3392
    invoke-virtual {v0, v3}, Landroid/telephony/data/DataCallResponse$Builder;->setQosBearerSessions(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move-object/from16 v1, v18

    .line 3393
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setSliceInfo(Landroid/telephony/data/NetworkSliceInfo;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    move-object/from16 v1, v16

    .line 3394
    invoke-virtual {v0, v1}, Landroid/telephony/data/DataCallResponse$Builder;->setTrafficDescriptors(Ljava/util/List;)Landroid/telephony/data/DataCallResponse$Builder;

    move-result-object v0

    .line 3395
    invoke-virtual {v0}, Landroid/telephony/data/DataCallResponse$Builder;->build()Landroid/telephony/data/DataCallResponse;

    move-result-object v0

    return-object v0

    .line 3326
    :cond_31b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported SetupDataCallResult "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static blacklist convertHalDataCallResultList(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Landroid/telephony/data/DataCallResponse;",
            ">;"
        }
    .end annotation

    .line 3817
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 3819
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 3820
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalDataCallResult(Ljava/lang/Object;)Landroid/telephony/data/DataCallResponse;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1f
    return-object v0
.end method

.method public static blacklist convertHalDataCallResultList([Landroid/hardware/radio/data/SetupDataCallResult;)Ljava/util/ArrayList;
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/data/SetupDataCallResult;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/telephony/data/DataCallResponse;",
            ">;"
        }
    .end annotation

    .line 3834
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 3836
    array-length v1, p0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_16

    aget-object v3, p0, v2

    .line 3837
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertHalDataCallResult(Landroid/hardware/radio/data/SetupDataCallResult;)Landroid/telephony/data/DataCallResponse;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_16
    return-object v0
.end method

.method public static blacklist convertHalDeregistrationReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    const/4 v0, 0x2

    if-eq p0, v0, :cond_b

    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    return v0
.end method

.method public static blacklist convertHalEmergencyRegResult(Landroid/hardware/radio/network/EmergencyRegResult;)Landroid/telephony/EmergencyRegistrationResult;
    .registers 13

    .line 4558
    new-instance v11, Landroid/telephony/EmergencyRegistrationResult;

    iget v1, p0, Landroid/hardware/radio/network/EmergencyRegResult;->accessNetwork:I

    iget v0, p0, Landroid/hardware/radio/network/EmergencyRegResult;->regState:I

    .line 4560
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalRegState(I)I

    move-result v2

    iget v3, p0, Landroid/hardware/radio/network/EmergencyRegResult;->emcDomain:I

    iget-boolean v4, p0, Landroid/hardware/radio/network/EmergencyRegResult;->isVopsSupported:Z

    iget-boolean v5, p0, Landroid/hardware/radio/network/EmergencyRegResult;->isEmcBearerSupported:Z

    iget-byte v6, p0, Landroid/hardware/radio/network/EmergencyRegResult;->nwProvidedEmc:B

    iget-byte v7, p0, Landroid/hardware/radio/network/EmergencyRegResult;->nwProvidedEmf:B

    iget-object v8, p0, Landroid/hardware/radio/network/EmergencyRegResult;->mcc:Ljava/lang/String;

    iget-object v9, p0, Landroid/hardware/radio/network/EmergencyRegResult;->mnc:Ljava/lang/String;

    .line 4568
    invoke-static {v8, v9}, Lcom/android/internal/telephony/RILUtils;->getCountryCodeForMccMnc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Landroid/telephony/EmergencyRegistrationResult;-><init>(IIIZZIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v11
.end method

.method public static blacklist convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;
    .registers 4

    .line 2894
    new-instance v0, Landroid/telephony/CellSignalStrengthGsm;

    iget v1, p0, Landroid/hardware/radio/V1_0/GsmSignalStrength;->signalStrength:I

    .line 2895
    invoke-static {v1}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v1

    iget v2, p0, Landroid/hardware/radio/V1_0/GsmSignalStrength;->bitErrorRate:I

    iget p0, p0, Landroid/hardware/radio/V1_0/GsmSignalStrength;->timingAdvance:I

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/CellSignalStrengthGsm;-><init>(III)V

    .line 2897
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getRssi()I

    move-result p0

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_1f

    .line 2898
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->setDefaultValues()V

    const/4 p0, 0x0

    .line 2899
    invoke-virtual {v0, p0, p0}, Landroid/telephony/CellSignalStrengthGsm;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_1f
    return-object v0
.end method

.method public static blacklist convertHalGsmSignalStrength(Landroid/hardware/radio/network/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;
    .registers 4

    .line 2911
    new-instance v0, Landroid/telephony/CellSignalStrengthGsm;

    iget v1, p0, Landroid/hardware/radio/network/GsmSignalStrength;->signalStrength:I

    .line 2912
    invoke-static {v1}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v1

    iget v2, p0, Landroid/hardware/radio/network/GsmSignalStrength;->bitErrorRate:I

    iget p0, p0, Landroid/hardware/radio/network/GsmSignalStrength;->timingAdvance:I

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/CellSignalStrengthGsm;-><init>(III)V

    .line 2914
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getRssi()I

    move-result p0

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_1f

    .line 2915
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->setDefaultValues()V

    const/4 p0, 0x0

    .line 2916
    invoke-virtual {v0, p0, p0}, Landroid/telephony/CellSignalStrengthGsm;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_1f
    return-object v0
.end method

.method public static blacklist convertHalHardwareConfigList(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/hardware/radio/V1_0/HardwareConfig;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/HardwareConfig;",
            ">;"
        }
    .end annotation

    .line 2082
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 2083
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 2085
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/V1_0/HardwareConfig;

    .line 2086
    iget v2, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->type:I

    const/4 v3, 0x0

    if-eqz v2, :cond_4f

    const/4 v4, 0x1

    if-ne v2, v4, :cond_38

    .line 2096
    new-instance v4, Lcom/android/internal/telephony/HardwareConfig;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/HardwareConfig;-><init>(I)V

    .line 2097
    iget-object v2, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->uuid:Ljava/lang/String;

    iget v5, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->state:I

    iget-object v0, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->sim:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/radio/V1_0/HardwareConfigSim;

    iget-object v0, v0, Landroid/hardware/radio/V1_0/HardwareConfigSim;->modemUuid:Ljava/lang/String;

    invoke-virtual {v4, v2, v5, v0}, Lcom/android/internal/telephony/HardwareConfig;->assignSim(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_6f

    .line 2101
    :cond_38
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RIL_REQUEST_GET_HARDWARE_CONFIG invalid hardware type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2089
    :cond_4f
    new-instance v10, Lcom/android/internal/telephony/HardwareConfig;

    invoke-direct {v10, v2}, Lcom/android/internal/telephony/HardwareConfig;-><init>(I)V

    .line 2090
    iget-object v2, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->modem:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;

    .line 2091
    iget-object v3, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->uuid:Ljava/lang/String;

    iget v4, v0, Landroid/hardware/radio/V1_0/HardwareConfig;->state:I

    iget v5, v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;->rilModel:I

    iget v6, v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;->rat:I

    iget v7, v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;->maxVoice:I

    iget v8, v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;->maxData:I

    iget v9, v2, Landroid/hardware/radio/V1_0/HardwareConfigModem;->maxStandby:I

    move-object v2, v10

    invoke-virtual/range {v2 .. v9}, Lcom/android/internal/telephony/HardwareConfig;->assignModem(Ljava/lang/String;IIIIII)V

    move-object v4, v10

    .line 2105
    :goto_6f
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_73
    return-object v1
.end method

.method public static blacklist convertHalHardwareConfigList([Landroid/hardware/radio/modem/HardwareConfig;)Ljava/util/ArrayList;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/hardware/radio/modem/HardwareConfig;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/HardwareConfig;",
            ">;"
        }
    .end annotation

    .line 2117
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2120
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_67

    aget-object v4, p0, v3

    .line 2121
    iget v5, v4, Landroid/hardware/radio/modem/HardwareConfig;->type:I

    if-eqz v5, :cond_3e

    const/4 v6, 0x1

    if-ne v5, v6, :cond_27

    .line 2131
    new-instance v6, Lcom/android/internal/telephony/HardwareConfig;

    invoke-direct {v6, v5}, Lcom/android/internal/telephony/HardwareConfig;-><init>(I)V

    .line 2132
    iget-object v5, v4, Landroid/hardware/radio/modem/HardwareConfig;->uuid:Ljava/lang/String;

    iget v7, v4, Landroid/hardware/radio/modem/HardwareConfig;->state:I

    iget-object v4, v4, Landroid/hardware/radio/modem/HardwareConfig;->sim:[Landroid/hardware/radio/modem/HardwareConfigSim;

    aget-object v4, v4, v2

    iget-object v4, v4, Landroid/hardware/radio/modem/HardwareConfigSim;->modemUuid:Ljava/lang/String;

    invoke-virtual {v6, v5, v7, v4}, Lcom/android/internal/telephony/HardwareConfig;->assignSim(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_61

    .line 2136
    :cond_27
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RIL_REQUEST_GET_HARDWARE_CONFIG invalid hardware type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2124
    :cond_3e
    new-instance v12, Lcom/android/internal/telephony/HardwareConfig;

    invoke-direct {v12, v5}, Lcom/android/internal/telephony/HardwareConfig;-><init>(I)V

    .line 2125
    iget-object v5, v4, Landroid/hardware/radio/modem/HardwareConfig;->modem:[Landroid/hardware/radio/modem/HardwareConfigModem;

    aget-object v5, v5, v2

    .line 2126
    iget-object v6, v4, Landroid/hardware/radio/modem/HardwareConfig;->uuid:Ljava/lang/String;

    iget v7, v4, Landroid/hardware/radio/modem/HardwareConfig;->state:I

    iget v8, v5, Landroid/hardware/radio/modem/HardwareConfigModem;->rilModel:I

    iget v9, v5, Landroid/hardware/radio/modem/HardwareConfigModem;->rat:I

    iget v10, v5, Landroid/hardware/radio/modem/HardwareConfigModem;->maxVoiceCalls:I

    iget v11, v5, Landroid/hardware/radio/modem/HardwareConfigModem;->maxDataCalls:I

    iget v13, v5, Landroid/hardware/radio/modem/HardwareConfigModem;->maxStandby:I

    move-object v4, v12

    move-object v5, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v13

    invoke-virtual/range {v4 .. v11}, Lcom/android/internal/telephony/HardwareConfig;->assignModem(Ljava/lang/String;IIIIII)V

    move-object v6, v12

    .line 2140
    :goto_61
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_67
    return-object v0
.end method

.method public static blacklist convertHalKeepaliveStatusCode(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, -0x1

    return p0

    :cond_a
    return v0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertHalLinkCapacityEstimate(Landroid/hardware/radio/network/LinkCapacityEstimate;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/network/LinkCapacityEstimate;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/LinkCapacityEstimate;",
            ">;"
        }
    .end annotation

    .line 2230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2231
    iget v1, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->downlinkCapacityKbps:I

    .line 2232
    iget v2, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->uplinkCapacityKbps:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_11

    .line 2233
    iget v4, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->secondaryDownlinkCapacityKbps:I

    if-eq v4, v3, :cond_11

    sub-int/2addr v1, v4

    :cond_11
    if-eq v2, v3, :cond_18

    .line 2238
    iget v4, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->secondaryUplinkCapacityKbps:I

    if-eq v4, v3, :cond_18

    sub-int/2addr v2, v4

    .line 2243
    :cond_18
    new-instance v3, Landroid/telephony/LinkCapacityEstimate;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v2}, Landroid/telephony/LinkCapacityEstimate;-><init>(III)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2245
    new-instance v1, Landroid/telephony/LinkCapacityEstimate;

    iget v2, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->secondaryDownlinkCapacityKbps:I

    iget p0, p0, Landroid/hardware/radio/network/LinkCapacityEstimate;->secondaryUplinkCapacityKbps:I

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2, p0}, Landroid/telephony/LinkCapacityEstimate;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static blacklist convertHalLinkCapacityEstimate(Ljava/lang/Object;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/LinkCapacityEstimate;",
            ">;"
        }
    .end annotation

    .line 2192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 2194
    :cond_8
    instance-of v1, p0, Landroid/hardware/radio/V1_2/LinkCapacityEstimate;

    if-eqz v1, :cond_1c

    .line 2195
    check-cast p0, Landroid/hardware/radio/V1_2/LinkCapacityEstimate;

    .line 2197
    new-instance v1, Landroid/telephony/LinkCapacityEstimate;

    iget v2, p0, Landroid/hardware/radio/V1_2/LinkCapacityEstimate;->downlinkCapacityKbps:I

    iget p0, p0, Landroid/hardware/radio/V1_2/LinkCapacityEstimate;->uplinkCapacityKbps:I

    const/4 v3, 0x2

    invoke-direct {v1, v3, v2, p0}, Landroid/telephony/LinkCapacityEstimate;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 2199
    :cond_1c
    instance-of v1, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;

    if-eqz v1, :cond_4b

    .line 2200
    check-cast p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;

    .line 2202
    iget v1, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->downlinkCapacityKbps:I

    .line 2203
    iget v2, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->uplinkCapacityKbps:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2e

    .line 2204
    iget v4, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->secondaryDownlinkCapacityKbps:I

    if-eq v4, v3, :cond_2e

    sub-int/2addr v1, v4

    :cond_2e
    if-eq v2, v3, :cond_35

    .line 2209
    iget v4, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->secondaryUplinkCapacityKbps:I

    if-eq v4, v3, :cond_35

    sub-int/2addr v2, v4

    .line 2214
    :cond_35
    new-instance v3, Landroid/telephony/LinkCapacityEstimate;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v2}, Landroid/telephony/LinkCapacityEstimate;-><init>(III)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2216
    new-instance v1, Landroid/telephony/LinkCapacityEstimate;

    iget v2, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->secondaryDownlinkCapacityKbps:I

    iget p0, p0, Landroid/hardware/radio/V1_6/LinkCapacityEstimate;->secondaryUplinkCapacityKbps:I

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2, p0}, Landroid/telephony/LinkCapacityEstimate;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4b
    :goto_4b
    return-object v0
.end method

.method public static blacklist convertHalLteSignalStrength(Landroid/hardware/radio/network/LteSignalStrength;)Landroid/telephony/CellSignalStrengthLte;
    .registers 10

    .line 2986
    new-instance v8, Landroid/telephony/CellSignalStrengthLte;

    iget v0, p0, Landroid/hardware/radio/network/LteSignalStrength;->signalStrength:I

    .line 2987
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthLte;->convertRssiAsuToDBm(I)I

    move-result v1

    .line 2988
    iget v0, p0, Landroid/hardware/radio/network/LteSignalStrength;->rsrp:I

    const v2, 0x7fffffff

    if-eq v0, v2, :cond_10

    neg-int v0, v0

    :cond_10
    move v3, v0

    .line 2989
    iget v0, p0, Landroid/hardware/radio/network/LteSignalStrength;->rsrq:I

    if-eq v0, v2, :cond_16

    neg-int v0, v0

    :cond_16
    move v4, v0

    iget v0, p0, Landroid/hardware/radio/network/LteSignalStrength;->rssnr:I

    .line 2990
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthLte;->convertRssnrUnitFromTenDbToDB(I)I

    move-result v5

    iget v6, p0, Landroid/hardware/radio/network/LteSignalStrength;->cqiTableIndex:I

    iget v7, p0, Landroid/hardware/radio/network/LteSignalStrength;->cqi:I

    iget p0, p0, Landroid/hardware/radio/network/LteSignalStrength;->timingAdvance:I

    move-object v0, v8

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, p0

    invoke-direct/range {v0 .. v7}, Landroid/telephony/CellSignalStrengthLte;-><init>(IIIIIII)V

    return-object v8
.end method

.method public static blacklist convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2956
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;

    const v2, 0x7fffffff

    if-eqz v1, :cond_30

    .line 2957
    check-cast p0, Landroid/hardware/radio/V1_0/LteSignalStrength;

    .line 2959
    new-instance v0, Landroid/telephony/CellSignalStrengthLte;

    iget v1, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->signalStrength:I

    .line 2960
    invoke-static {v1}, Landroid/telephony/CellSignalStrengthLte;->convertRssiAsuToDBm(I)I

    move-result v4

    .line 2961
    iget v1, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->rsrp:I

    if-eq v1, v2, :cond_1a

    neg-int v1, v1

    :cond_1a
    move v5, v1

    .line 2962
    iget v1, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->rsrq:I

    if-eq v1, v2, :cond_20

    neg-int v1, v1

    :cond_20
    move v6, v1

    iget v1, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->rssnr:I

    .line 2963
    invoke-static {v1}, Landroid/telephony/CellSignalStrengthLte;->convertRssnrUnitFromTenDbToDB(I)I

    move-result v7

    iget v8, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->cqi:I

    iget v9, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->timingAdvance:I

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Landroid/telephony/CellSignalStrengthLte;-><init>(IIIIII)V

    return-object v0

    .line 2965
    :cond_30
    instance-of v1, p0, Landroid/hardware/radio/V1_6/LteSignalStrength;

    if-eqz v1, :cond_62

    .line 2966
    check-cast p0, Landroid/hardware/radio/V1_6/LteSignalStrength;

    .line 2968
    new-instance v0, Landroid/telephony/CellSignalStrengthLte;

    iget-object v1, p0, Landroid/hardware/radio/V1_6/LteSignalStrength;->base:Landroid/hardware/radio/V1_0/LteSignalStrength;

    iget v1, v1, Landroid/hardware/radio/V1_0/LteSignalStrength;->signalStrength:I

    .line 2969
    invoke-static {v1}, Landroid/telephony/CellSignalStrengthLte;->convertRssiAsuToDBm(I)I

    move-result v4

    .line 2970
    iget-object v1, p0, Landroid/hardware/radio/V1_6/LteSignalStrength;->base:Landroid/hardware/radio/V1_0/LteSignalStrength;

    iget v3, v1, Landroid/hardware/radio/V1_0/LteSignalStrength;->rsrp:I

    if-eq v3, v2, :cond_47

    neg-int v3, v3

    :cond_47
    move v5, v3

    .line 2971
    iget v3, v1, Landroid/hardware/radio/V1_0/LteSignalStrength;->rsrq:I

    if-eq v3, v2, :cond_4f

    neg-int v2, v3

    move v6, v2

    goto :goto_50

    :cond_4f
    move v6, v3

    :goto_50
    iget v1, v1, Landroid/hardware/radio/V1_0/LteSignalStrength;->rssnr:I

    .line 2972
    invoke-static {v1}, Landroid/telephony/CellSignalStrengthLte;->convertRssnrUnitFromTenDbToDB(I)I

    move-result v7

    iget v8, p0, Landroid/hardware/radio/V1_6/LteSignalStrength;->cqiTableIndex:I

    iget-object p0, p0, Landroid/hardware/radio/V1_6/LteSignalStrength;->base:Landroid/hardware/radio/V1_0/LteSignalStrength;

    iget v9, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->cqi:I

    iget v10, p0, Landroid/hardware/radio/V1_0/LteSignalStrength;->timingAdvance:I

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Landroid/telephony/CellSignalStrengthLte;-><init>(IIIIIII)V

    :cond_62
    return-object v0
.end method

.method public static blacklist convertHalNetworkTypeBitMask(I)I
    .registers 8

    .line 0
    const/high16 v0, 0x10000

    and-int/2addr v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    int-to-long v2, v1

    const-wide/32 v4, 0x8000

    or-long/2addr v2, v4

    long-to-int v0, v2

    goto :goto_e

    :cond_d
    move v0, v1

    :goto_e
    and-int/lit8 v2, p0, 0x2

    if-eqz v2, :cond_17

    int-to-long v2, v0

    const-wide/16 v4, 0x1

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_17
    and-int/lit8 v2, p0, 0x4

    if-eqz v2, :cond_20

    int-to-long v2, v0

    const-wide/16 v4, 0x2

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_20
    and-int/lit8 v2, p0, 0x10

    const-wide/16 v3, 0x8

    if-eqz v2, :cond_29

    int-to-long v5, v0

    or-long/2addr v5, v3

    long-to-int v0, v5

    :cond_29
    and-int/lit8 v2, p0, 0x20

    if-eqz v2, :cond_31

    int-to-long v5, v0

    or-long v2, v5, v3

    long-to-int v0, v2

    :cond_31
    and-int/lit8 v2, p0, 0x40

    if-eqz v2, :cond_3a

    int-to-long v2, v0

    const-wide/16 v4, 0x40

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_3a
    and-int/lit16 v2, p0, 0x80

    if-eqz v2, :cond_43

    int-to-long v2, v0

    const-wide/16 v4, 0x10

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_43
    and-int/lit16 v2, p0, 0x100

    if-eqz v2, :cond_4c

    int-to-long v2, v0

    const-wide/16 v4, 0x20

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_4c
    and-int/lit16 v2, p0, 0x1000

    if-eqz v2, :cond_55

    int-to-long v2, v0

    const-wide/16 v4, 0x800

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_55
    and-int/lit16 v2, p0, 0x2000

    if-eqz v2, :cond_5e

    int-to-long v2, v0

    const-wide/16 v4, 0x2000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_5e
    and-int/lit16 v2, p0, 0x400

    if-eqz v2, :cond_67

    int-to-long v2, v0

    const-wide/16 v4, 0x100

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_67
    and-int/lit16 v2, p0, 0x200

    if-eqz v2, :cond_70

    int-to-long v2, v0

    const-wide/16 v4, 0x80

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_70
    and-int/lit16 v2, p0, 0x800

    if-eqz v2, :cond_79

    int-to-long v2, v0

    const-wide/16 v4, 0x200

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_79
    const v2, 0x8000

    and-int/2addr v2, p0

    if-eqz v2, :cond_84

    int-to-long v2, v0

    const-wide/16 v4, 0x4000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_84
    and-int/lit8 v2, p0, 0x8

    if-eqz v2, :cond_8d

    int-to-long v2, v0

    const-wide/16 v4, 0x4

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_8d
    const/high16 v2, 0x20000

    and-int/2addr v2, p0

    if-eqz v2, :cond_98

    int-to-long v2, v0

    const-wide/32 v4, 0x10000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_98
    and-int/lit16 v2, p0, 0x4000

    if-eqz v2, :cond_a1

    int-to-long v2, v0

    const-wide/16 v4, 0x1000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_a1
    const/high16 v2, 0x80000

    and-int/2addr v2, p0

    if-eqz v2, :cond_ac

    int-to-long v2, v0

    const-wide/32 v4, 0x40000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_ac
    const/high16 v2, 0x100000

    and-int/2addr v2, p0

    if-eqz v2, :cond_b7

    int-to-long v2, v0

    const-wide/32 v4, 0x80000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_b7
    const/high16 v2, 0x40000

    and-int/2addr p0, v2

    if-eqz p0, :cond_c2

    int-to-long v2, v0

    const-wide/32 v4, 0x20000

    or-long/2addr v2, v4

    long-to-int v0, v2

    :cond_c2
    if-nez v0, :cond_c5

    goto :goto_c6

    :cond_c5
    move v1, v0

    :goto_c6
    return v1
.end method

.method public static blacklist convertHalNrSignalStrength(Landroid/hardware/radio/network/NrSignalStrength;)Landroid/telephony/CellSignalStrengthNr;
    .registers 12

    .line 3102
    new-instance v10, Landroid/telephony/CellSignalStrengthNr;

    iget v0, p0, Landroid/hardware/radio/network/NrSignalStrength;->csiRsrp:I

    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v1

    iget v0, p0, Landroid/hardware/radio/network/NrSignalStrength;->csiRsrq:I

    .line 3103
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v2

    iget v3, p0, Landroid/hardware/radio/network/NrSignalStrength;->csiSinr:I

    iget v4, p0, Landroid/hardware/radio/network/NrSignalStrength;->csiCqiTableIndex:I

    iget-object v0, p0, Landroid/hardware/radio/network/NrSignalStrength;->csiCqiReport:[B

    .line 3104
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v5

    iget v0, p0, Landroid/hardware/radio/network/NrSignalStrength;->ssRsrp:I

    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v6

    iget v0, p0, Landroid/hardware/radio/network/NrSignalStrength;->ssRsrq:I

    .line 3105
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v7

    iget v8, p0, Landroid/hardware/radio/network/NrSignalStrength;->ssSinr:I

    iget v9, p0, Landroid/hardware/radio/network/NrSignalStrength;->timingAdvance:I

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Landroid/telephony/CellSignalStrengthNr;-><init>(IIIILjava/util/List;IIII)V

    return-object v10
.end method

.method public static blacklist convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 3076
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;

    if-eqz v1, :cond_2d

    .line 3077
    check-cast p0, Landroid/hardware/radio/V1_4/NrSignalStrength;

    .line 3079
    new-instance v7, Landroid/telephony/CellSignalStrengthNr;

    iget v0, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiRsrp:I

    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v1

    iget v0, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiRsrq:I

    .line 3080
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v2

    iget v3, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiSinr:I

    iget v0, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssRsrp:I

    .line 3081
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v4

    iget v0, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssRsrq:I

    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v5

    iget v6, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssSinr:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/telephony/CellSignalStrengthNr;-><init>(IIIIII)V

    return-object v7

    .line 3083
    :cond_2d
    instance-of v1, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;

    if-eqz v1, :cond_67

    .line 3084
    check-cast p0, Landroid/hardware/radio/V1_6/NrSignalStrength;

    .line 3086
    new-instance v10, Landroid/telephony/CellSignalStrengthNr;

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->base:Landroid/hardware/radio/V1_4/NrSignalStrength;

    iget v0, v0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiRsrp:I

    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v1

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->base:Landroid/hardware/radio/V1_4/NrSignalStrength;

    iget v0, v0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiRsrq:I

    .line 3087
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v2

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->base:Landroid/hardware/radio/V1_4/NrSignalStrength;

    iget v3, v0, Landroid/hardware/radio/V1_4/NrSignalStrength;->csiSinr:I

    iget v4, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->csiCqiTableIndex:I

    iget-object v5, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->csiCqiReport:Ljava/util/ArrayList;

    iget v0, v0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssRsrp:I

    .line 3088
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v6

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->base:Landroid/hardware/radio/V1_4/NrSignalStrength;

    iget v0, v0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssRsrq:I

    .line 3089
    invoke-static {v0}, Landroid/telephony/CellSignalStrengthNr;->flip(I)I

    move-result v7

    iget-object p0, p0, Landroid/hardware/radio/V1_6/NrSignalStrength;->base:Landroid/hardware/radio/V1_4/NrSignalStrength;

    iget v8, p0, Landroid/hardware/radio/V1_4/NrSignalStrength;->ssSinr:I

    const v9, 0x7fffffff

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Landroid/telephony/CellSignalStrengthNr;-><init>(IIIILjava/util/List;IIII)V

    return-object v10

    :cond_67
    return-object v0
.end method

.method public static blacklist convertHalOperatorStatus(I)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_5

    .line 3998
    const-string p0, "unknown"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 4000
    const-string p0, "available"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 4002
    const-string p0, "current"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 4004
    const-string p0, "forbidden"

    return-object p0

    .line 4006
    :cond_17
    const-string p0, ""

    return-object p0
.end method

.method public static blacklist convertHalPhoneCapability([ILjava/lang/Object;)Landroid/telephony/PhoneCapability;
    .registers 10

    .line 4480
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4481
    instance-of v0, p1, Landroid/hardware/radio/config/PhoneCapability;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    .line 4482
    check-cast p1, Landroid/hardware/radio/config/PhoneCapability;

    .line 4484
    iget-byte v0, p1, Landroid/hardware/radio/config/PhoneCapability;->maxActiveData:B

    .line 4487
    iget-byte v2, p1, Landroid/hardware/radio/config/PhoneCapability;->maxActiveVoice:B

    const/4 v4, -0x1

    if-ne v2, v4, :cond_15

    .line 4489
    iget-byte v2, p1, Landroid/hardware/radio/config/PhoneCapability;->maxActiveInternetData:B

    .line 4493
    :cond_15
    iget-boolean v4, p1, Landroid/hardware/radio/config/PhoneCapability;->isInternetLingeringSupported:Z

    .line 4494
    iget-object p1, p1, Landroid/hardware/radio/config/PhoneCapability;->logicalModemIds:[B

    array-length v5, p1

    :goto_1a
    if-ge v1, v5, :cond_29

    aget-byte v6, p1, v1

    .line 4495
    new-instance v7, Landroid/telephony/ModemInfo;

    invoke-direct {v7, v6}, Landroid/telephony/ModemInfo;-><init>(I)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_29
    move v1, v2

    :goto_2a
    move v2, v0

    goto :goto_59

    .line 4497
    :cond_2c
    instance-of v0, p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;

    if-eqz v0, :cond_57

    .line 4498
    check-cast p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;

    .line 4500
    iget-byte v0, p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;->maxActiveData:B

    .line 4503
    iget-byte v1, p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;->maxActiveInternetData:B

    .line 4504
    iget-boolean v2, p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;->isInternetLingeringSupported:Z

    .line 4506
    iget-object p1, p1, Landroid/hardware/radio/config/V1_1/PhoneCapability;->logicalModemList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/config/V1_1/ModemInfo;

    .line 4507
    new-instance v5, Landroid/telephony/ModemInfo;

    iget-byte v4, v4, Landroid/hardware/radio/config/V1_1/ModemInfo;->modemId:B

    invoke-direct {v5, v4}, Landroid/telephony/ModemInfo;-><init>(I)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_55
    move v4, v2

    goto :goto_2a

    :cond_57
    move v2, v1

    move v4, v2

    .line 4510
    :goto_59
    new-instance p1, Landroid/telephony/PhoneCapability;

    move-object v0, p1

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Landroid/telephony/PhoneCapability;-><init>(IILjava/util/List;Z[I)V

    return-object p1
.end method

.method public static blacklist convertHalPhonebookCapacity(Landroid/hardware/radio/V1_6/PhonebookCapacity;)Lcom/android/internal/telephony/uicc/AdnCapacity;
    .registers 13

    if-eqz p0, :cond_1d

    .line 4282
    new-instance v11, Lcom/android/internal/telephony/uicc/AdnCapacity;

    iget v1, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxAdnRecords:I

    iget v2, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->usedAdnRecords:I

    iget v3, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxEmailRecords:I

    iget v4, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->usedEmailRecords:I

    iget v5, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxAdditionalNumberRecords:I

    iget v6, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->usedAdditionalNumberRecords:I

    iget v7, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxNameLen:I

    iget v8, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxNumberLen:I

    iget v9, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxEmailLen:I

    iget v10, p0, Landroid/hardware/radio/V1_6/PhonebookCapacity;->maxAdditionalNumberLen:I

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lcom/android/internal/telephony/uicc/AdnCapacity;-><init>(IIIIIIIIII)V

    return-object v11

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static blacklist convertHalPhonebookCapacity(Landroid/hardware/radio/sim/PhonebookCapacity;)Lcom/android/internal/telephony/uicc/AdnCapacity;
    .registers 13

    if-eqz p0, :cond_1d

    .line 4298
    new-instance v11, Lcom/android/internal/telephony/uicc/AdnCapacity;

    iget v1, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxAdnRecords:I

    iget v2, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->usedAdnRecords:I

    iget v3, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxEmailRecords:I

    iget v4, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->usedEmailRecords:I

    iget v5, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxAdditionalNumberRecords:I

    iget v6, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->usedAdditionalNumberRecords:I

    iget v7, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxNameLen:I

    iget v8, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxNumberLen:I

    iget v9, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxEmailLen:I

    iget v10, p0, Landroid/hardware/radio/sim/PhonebookCapacity;->maxAdditionalNumberLen:I

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lcom/android/internal/telephony/uicc/AdnCapacity;-><init>(IIIIIIIIII)V

    return-object v11

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static blacklist convertHalPhonebookRecordInfo(Landroid/hardware/radio/V1_6/PhonebookRecordInfo;)Lcom/android/internal/telephony/uicc/SimPhonebookRecord;
    .registers 9

    .line 4313
    iget-object v0, p0, Landroid/hardware/radio/V1_6/PhonebookRecordInfo;->emails:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v6, v1

    goto :goto_14

    .line 4314
    :cond_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    move-object v6, v0

    .line 4315
    :goto_14
    iget-object v0, p0, Landroid/hardware/radio/V1_6/PhonebookRecordInfo;->additionalNumbers:Ljava/util/ArrayList;

    if-nez v0, :cond_1a

    :goto_18
    move-object v7, v1

    goto :goto_28

    .line 4316
    :cond_1a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [Ljava/lang/String;

    goto :goto_18

    .line 4317
    :goto_28
    new-instance v0, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;

    iget v3, p0, Landroid/hardware/radio/V1_6/PhonebookRecordInfo;->recordId:I

    iget-object v4, p0, Landroid/hardware/radio/V1_6/PhonebookRecordInfo;->name:Ljava/lang/String;

    iget-object v5, p0, Landroid/hardware/radio/V1_6/PhonebookRecordInfo;->number:Ljava/lang/String;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;-><init>(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-object v0
.end method

.method public static blacklist convertHalPhonebookRecordInfo(Landroid/hardware/radio/sim/PhonebookRecordInfo;)Lcom/android/internal/telephony/uicc/SimPhonebookRecord;
    .registers 8

    .line 4328
    new-instance v6, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;

    iget v1, p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;->recordId:I

    iget-object v2, p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;->name:Ljava/lang/String;

    iget-object v3, p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;->number:Ljava/lang/String;

    iget-object v4, p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;->emails:[Ljava/lang/String;

    iget-object v5, p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;->additionalNumbers:[Ljava/lang/String;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;-><init>(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-object v6
.end method

.method private static blacklist convertHalQos(Landroid/hardware/radio/V1_6/Qos;)Landroid/telephony/data/Qos;
    .registers 8

    .line 3640
    invoke-virtual {p0}, Landroid/hardware/radio/V1_6/Qos;->getDiscriminator()B

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_29

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 3646
    :cond_c
    invoke-virtual {p0}, Landroid/hardware/radio/V1_6/Qos;->nr()Landroid/hardware/radio/V1_6/NrQos;

    move-result-object p0

    .line 3647
    new-instance v6, Landroid/telephony/data/NrQos;

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrQos;->downlink:Landroid/hardware/radio/V1_6/QosBandwidth;

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/V1_6/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v1

    iget-object v0, p0, Landroid/hardware/radio/V1_6/NrQos;->uplink:Landroid/hardware/radio/V1_6/QosBandwidth;

    .line 3648
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/V1_6/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v2

    iget-byte v3, p0, Landroid/hardware/radio/V1_6/NrQos;->qfi:B

    iget-short v4, p0, Landroid/hardware/radio/V1_6/NrQos;->fiveQi:S

    iget-short v5, p0, Landroid/hardware/radio/V1_6/NrQos;->averagingWindowMs:S

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/telephony/data/NrQos;-><init>(Landroid/telephony/data/Qos$QosBandwidth;Landroid/telephony/data/Qos$QosBandwidth;III)V

    return-object v6

    .line 3642
    :cond_29
    invoke-virtual {p0}, Landroid/hardware/radio/V1_6/Qos;->eps()Landroid/hardware/radio/V1_6/EpsQos;

    move-result-object p0

    .line 3643
    new-instance v0, Landroid/telephony/data/EpsQos;

    iget-object v1, p0, Landroid/hardware/radio/V1_6/EpsQos;->downlink:Landroid/hardware/radio/V1_6/QosBandwidth;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/V1_6/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v1

    iget-object v2, p0, Landroid/hardware/radio/V1_6/EpsQos;->uplink:Landroid/hardware/radio/V1_6/QosBandwidth;

    .line 3644
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/V1_6/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v2

    iget-short p0, p0, Landroid/hardware/radio/V1_6/EpsQos;->qci:S

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/data/EpsQos;-><init>(Landroid/telephony/data/Qos$QosBandwidth;Landroid/telephony/data/Qos$QosBandwidth;I)V

    return-object v0
.end method

.method private static blacklist convertHalQos(Landroid/hardware/radio/data/Qos;)Landroid/telephony/data/Qos;
    .registers 8

    .line 3655
    invoke-virtual {p0}, Landroid/hardware/radio/data/Qos;->getTag()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2f

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 3661
    :cond_c
    invoke-virtual {p0}, Landroid/hardware/radio/data/Qos;->getNr()Landroid/hardware/radio/data/NrQos;

    move-result-object p0

    .line 3662
    iget v0, p0, Landroid/hardware/radio/data/NrQos;->averagingWindowMillis:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_17

    .line 3665
    iget-char v0, p0, Landroid/hardware/radio/data/NrQos;->averagingWindowMs:C

    :cond_17
    move v6, v0

    .line 3667
    new-instance v0, Landroid/telephony/data/NrQos;

    iget-object v1, p0, Landroid/hardware/radio/data/NrQos;->downlink:Landroid/hardware/radio/data/QosBandwidth;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/data/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v2

    iget-object v1, p0, Landroid/hardware/radio/data/NrQos;->uplink:Landroid/hardware/radio/data/QosBandwidth;

    .line 3668
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/data/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v3

    iget-byte v4, p0, Landroid/hardware/radio/data/NrQos;->qfi:B

    iget v5, p0, Landroid/hardware/radio/data/NrQos;->fiveQi:I

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/telephony/data/NrQos;-><init>(Landroid/telephony/data/Qos$QosBandwidth;Landroid/telephony/data/Qos$QosBandwidth;III)V

    return-object v0

    .line 3657
    :cond_2f
    invoke-virtual {p0}, Landroid/hardware/radio/data/Qos;->getEps()Landroid/hardware/radio/data/EpsQos;

    move-result-object p0

    .line 3658
    new-instance v0, Landroid/telephony/data/EpsQos;

    iget-object v1, p0, Landroid/hardware/radio/data/EpsQos;->downlink:Landroid/hardware/radio/data/QosBandwidth;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/data/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v1

    iget-object v2, p0, Landroid/hardware/radio/data/EpsQos;->uplink:Landroid/hardware/radio/data/QosBandwidth;

    .line 3659
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBandwidth(Landroid/hardware/radio/data/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;

    move-result-object v2

    iget p0, p0, Landroid/hardware/radio/data/EpsQos;->qci:I

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/data/EpsQos;-><init>(Landroid/telephony/data/Qos$QosBandwidth;Landroid/telephony/data/Qos$QosBandwidth;I)V

    return-object v0
.end method

.method private static blacklist convertHalQosBandwidth(Landroid/hardware/radio/V1_6/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;
    .registers 3

    .line 3631
    new-instance v0, Landroid/telephony/data/Qos$QosBandwidth;

    iget v1, p0, Landroid/hardware/radio/V1_6/QosBandwidth;->maxBitrateKbps:I

    iget p0, p0, Landroid/hardware/radio/V1_6/QosBandwidth;->guaranteedBitrateKbps:I

    invoke-direct {v0, v1, p0}, Landroid/telephony/data/Qos$QosBandwidth;-><init>(II)V

    return-object v0
.end method

.method private static blacklist convertHalQosBandwidth(Landroid/hardware/radio/data/QosBandwidth;)Landroid/telephony/data/Qos$QosBandwidth;
    .registers 3

    .line 3636
    new-instance v0, Landroid/telephony/data/Qos$QosBandwidth;

    iget v1, p0, Landroid/hardware/radio/data/QosBandwidth;->maxBitrateKbps:I

    iget p0, p0, Landroid/hardware/radio/data/QosBandwidth;->guaranteedBitrateKbps:I

    invoke-direct {v0, v1, p0}, Landroid/telephony/data/Qos$QosBandwidth;-><init>(II)V

    return-object v0
.end method

.method private static blacklist convertHalQosBearerFilter(Landroid/hardware/radio/V1_6/QosFilter;)Landroid/telephony/data/QosBearerFilter;
    .registers 18

    move-object/from16 v0, p0

    .line 3676
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3677
    iget-object v2, v0, Landroid/hardware/radio/V1_6/QosFilter;->localAddresses:Ljava/util/ArrayList;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    if-eqz v2, :cond_24

    .line 3679
    array-length v4, v2

    move v5, v3

    :goto_16
    if-ge v5, v4, :cond_24

    aget-object v6, v2, v5

    .line 3680
    invoke-static {v6}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 3683
    :cond_24
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3684
    iget-object v4, v0, Landroid/hardware/radio/V1_6/QosFilter;->remoteAddresses:Ljava/util/ArrayList;

    new-array v5, v3, [Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    if-eqz v4, :cond_44

    .line 3686
    array-length v5, v4

    :goto_36
    if-ge v3, v5, :cond_44

    aget-object v6, v4, v3

    .line 3687
    invoke-static {v6}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    .line 3691
    :cond_44
    iget-object v3, v0, Landroid/hardware/radio/V1_6/QosFilter;->localPort:Landroid/hardware/radio/V1_6/MaybePort;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_61

    .line 3692
    invoke-virtual {v3}, Landroid/hardware/radio/V1_6/MaybePort;->getDiscriminator()B

    move-result v3

    if-ne v3, v5, :cond_61

    .line 3694
    iget-object v3, v0, Landroid/hardware/radio/V1_6/QosFilter;->localPort:Landroid/hardware/radio/V1_6/MaybePort;

    invoke-virtual {v3}, Landroid/hardware/radio/V1_6/MaybePort;->range()Landroid/hardware/radio/V1_6/PortRange;

    move-result-object v3

    .line 3695
    new-instance v6, Landroid/telephony/data/QosBearerFilter$PortRange;

    iget v7, v3, Landroid/hardware/radio/V1_6/PortRange;->start:I

    iget v3, v3, Landroid/hardware/radio/V1_6/PortRange;->end:I

    invoke-direct {v6, v7, v3}, Landroid/telephony/data/QosBearerFilter$PortRange;-><init>(II)V

    move-object v3, v6

    goto :goto_62

    :cond_61
    move-object v3, v4

    .line 3699
    :goto_62
    iget-object v6, v0, Landroid/hardware/radio/V1_6/QosFilter;->remotePort:Landroid/hardware/radio/V1_6/MaybePort;

    if-eqz v6, :cond_7c

    .line 3700
    invoke-virtual {v6}, Landroid/hardware/radio/V1_6/MaybePort;->getDiscriminator()B

    move-result v6

    if-ne v6, v5, :cond_7c

    .line 3702
    iget-object v4, v0, Landroid/hardware/radio/V1_6/QosFilter;->remotePort:Landroid/hardware/radio/V1_6/MaybePort;

    .line 3703
    invoke-virtual {v4}, Landroid/hardware/radio/V1_6/MaybePort;->range()Landroid/hardware/radio/V1_6/PortRange;

    move-result-object v4

    .line 3704
    new-instance v6, Landroid/telephony/data/QosBearerFilter$PortRange;

    iget v7, v4, Landroid/hardware/radio/V1_6/PortRange;->start:I

    iget v4, v4, Landroid/hardware/radio/V1_6/PortRange;->end:I

    invoke-direct {v6, v7, v4}, Landroid/telephony/data/QosBearerFilter$PortRange;-><init>(II)V

    move-object v4, v6

    .line 3708
    :cond_7c
    iget-object v6, v0, Landroid/hardware/radio/V1_6/QosFilter;->tos:Landroid/hardware/radio/V1_6/QosFilter$TypeOfService;

    if-eqz v6, :cond_8d

    .line 3709
    invoke-virtual {v6}, Landroid/hardware/radio/V1_6/QosFilter$TypeOfService;->getDiscriminator()B

    move-result v6

    if-ne v6, v5, :cond_8d

    .line 3711
    iget-object v6, v0, Landroid/hardware/radio/V1_6/QosFilter;->tos:Landroid/hardware/radio/V1_6/QosFilter$TypeOfService;

    invoke-virtual {v6}, Landroid/hardware/radio/V1_6/QosFilter$TypeOfService;->value()B

    move-result v6

    goto :goto_8e

    :cond_8d
    const/4 v6, -0x1

    .line 3715
    :goto_8e
    iget-object v7, v0, Landroid/hardware/radio/V1_6/QosFilter;->flowLabel:Landroid/hardware/radio/V1_6/QosFilter$Ipv6FlowLabel;

    const-wide/16 v8, -0x1

    if-eqz v7, :cond_a2

    .line 3716
    invoke-virtual {v7}, Landroid/hardware/radio/V1_6/QosFilter$Ipv6FlowLabel;->getDiscriminator()B

    move-result v7

    if-ne v7, v5, :cond_a2

    .line 3718
    iget-object v7, v0, Landroid/hardware/radio/V1_6/QosFilter;->flowLabel:Landroid/hardware/radio/V1_6/QosFilter$Ipv6FlowLabel;

    invoke-virtual {v7}, Landroid/hardware/radio/V1_6/QosFilter$Ipv6FlowLabel;->value()I

    move-result v7

    int-to-long v10, v7

    goto :goto_a3

    :cond_a2
    move-wide v10, v8

    .line 3722
    :goto_a3
    iget-object v7, v0, Landroid/hardware/radio/V1_6/QosFilter;->spi:Landroid/hardware/radio/V1_6/QosFilter$IpsecSpi;

    if-eqz v7, :cond_b6

    .line 3723
    invoke-virtual {v7}, Landroid/hardware/radio/V1_6/QosFilter$IpsecSpi;->getDiscriminator()B

    move-result v7

    if-ne v7, v5, :cond_b6

    .line 3725
    iget-object v5, v0, Landroid/hardware/radio/V1_6/QosFilter;->spi:Landroid/hardware/radio/V1_6/QosFilter$IpsecSpi;

    invoke-virtual {v5}, Landroid/hardware/radio/V1_6/QosFilter$IpsecSpi;->value()I

    move-result v5

    int-to-long v7, v5

    move-wide v12, v7

    goto :goto_b7

    :cond_b6
    move-wide v12, v8

    .line 3728
    :goto_b7
    new-instance v14, Landroid/telephony/data/QosBearerFilter;

    iget-byte v5, v0, Landroid/hardware/radio/V1_6/QosFilter;->protocol:B

    iget-byte v15, v0, Landroid/hardware/radio/V1_6/QosFilter;->direction:B

    iget v9, v0, Landroid/hardware/radio/V1_6/QosFilter;->precedence:I

    move-object v0, v14

    move-wide v7, v10

    move/from16 v16, v9

    move-wide v9, v12

    move v11, v15

    move/from16 v12, v16

    invoke-direct/range {v0 .. v12}, Landroid/telephony/data/QosBearerFilter;-><init>(Ljava/util/List;Ljava/util/List;Landroid/telephony/data/QosBearerFilter$PortRange;Landroid/telephony/data/QosBearerFilter$PortRange;IIJJII)V

    return-object v14
.end method

.method private static blacklist convertHalQosBearerFilter(Landroid/hardware/radio/data/QosFilter;)Landroid/telephony/data/QosBearerFilter;
    .registers 16

    .line 3734
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3735
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->localAddresses:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    .line 3737
    array-length v3, v0

    move v4, v2

    :goto_c
    if-ge v4, v3, :cond_1a

    aget-object v5, v0, v4

    .line 3738
    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 3741
    :cond_1a
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3742
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->remoteAddresses:[Ljava/lang/String;

    if-eqz v0, :cond_32

    .line 3744
    array-length v4, v0

    :goto_24
    if-ge v2, v4, :cond_32

    aget-object v5, v0, v2

    .line 3745
    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 3749
    :cond_32
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->localPort:Landroid/hardware/radio/data/PortRange;

    const/4 v2, 0x0

    if-eqz v0, :cond_44

    .line 3750
    new-instance v0, Landroid/telephony/data/QosBearerFilter$PortRange;

    iget-object v4, p0, Landroid/hardware/radio/data/QosFilter;->localPort:Landroid/hardware/radio/data/PortRange;

    iget v5, v4, Landroid/hardware/radio/data/PortRange;->start:I

    iget v4, v4, Landroid/hardware/radio/data/PortRange;->end:I

    invoke-direct {v0, v5, v4}, Landroid/telephony/data/QosBearerFilter$PortRange;-><init>(II)V

    move-object v4, v0

    goto :goto_45

    :cond_44
    move-object v4, v2

    .line 3754
    :goto_45
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->remotePort:Landroid/hardware/radio/data/PortRange;

    if-eqz v0, :cond_56

    .line 3755
    new-instance v0, Landroid/telephony/data/QosBearerFilter$PortRange;

    iget-object v2, p0, Landroid/hardware/radio/data/QosFilter;->remotePort:Landroid/hardware/radio/data/PortRange;

    iget v5, v2, Landroid/hardware/radio/data/PortRange;->start:I

    iget v2, v2, Landroid/hardware/radio/data/PortRange;->end:I

    invoke-direct {v0, v5, v2}, Landroid/telephony/data/QosBearerFilter$PortRange;-><init>(II)V

    move-object v5, v0

    goto :goto_57

    :cond_56
    move-object v5, v2

    .line 3759
    :goto_57
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->tos:Landroid/hardware/radio/data/QosFilterTypeOfService;

    const/4 v2, 0x1

    if-eqz v0, :cond_64

    .line 3760
    invoke-virtual {v0}, Landroid/hardware/radio/data/QosFilterTypeOfService;->getTag()I

    move-result v0

    if-ne v0, v2, :cond_64

    move v6, v2

    goto :goto_66

    :cond_64
    const/4 v0, -0x1

    move v6, v0

    .line 3766
    :goto_66
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->flowLabel:Landroid/hardware/radio/data/QosFilterIpv6FlowLabel;

    const-wide/16 v7, 0x1

    const-wide/16 v9, -0x1

    if-eqz v0, :cond_76

    .line 3767
    invoke-virtual {v0}, Landroid/hardware/radio/data/QosFilterIpv6FlowLabel;->getTag()I

    move-result v0

    if-ne v0, v2, :cond_76

    move-wide v11, v7

    goto :goto_77

    :cond_76
    move-wide v11, v9

    .line 3773
    :goto_77
    iget-object v0, p0, Landroid/hardware/radio/data/QosFilter;->spi:Landroid/hardware/radio/data/QosFilterIpsecSpi;

    if-eqz v0, :cond_82

    .line 3774
    invoke-virtual {v0}, Landroid/hardware/radio/data/QosFilterIpsecSpi;->getTag()I

    move-result v0

    if-ne v0, v2, :cond_82

    move-wide v9, v7

    .line 3779
    :cond_82
    new-instance v13, Landroid/telephony/data/QosBearerFilter;

    iget-byte v7, p0, Landroid/hardware/radio/data/QosFilter;->protocol:B

    iget-byte v14, p0, Landroid/hardware/radio/data/QosFilter;->direction:B

    iget p0, p0, Landroid/hardware/radio/data/QosFilter;->precedence:I

    move-object v0, v13

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move v5, v7

    move-wide v7, v11

    move v11, v14

    move v12, p0

    invoke-direct/range {v0 .. v12}, Landroid/telephony/data/QosBearerFilter;-><init>(Ljava/util/List;Ljava/util/List;Landroid/telephony/data/QosBearerFilter$PortRange;Landroid/telephony/data/QosBearerFilter$PortRange;IIJJII)V

    return-object v13
.end method

.method private static blacklist convertHalQosBearerSession(Landroid/hardware/radio/V1_6/QosSession;)Landroid/telephony/data/QosBearerSession;
    .registers 4

    .line 3785
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3786
    iget-object v1, p0, Landroid/hardware/radio/V1_6/QosSession;->qosFilters:Ljava/util/ArrayList;

    if-eqz v1, :cond_21

    .line 3787
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_6/QosFilter;

    .line 3788
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBearerFilter(Landroid/hardware/radio/V1_6/QosFilter;)Landroid/telephony/data/QosBearerFilter;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 3791
    :cond_21
    new-instance v1, Landroid/telephony/data/QosBearerSession;

    iget v2, p0, Landroid/hardware/radio/V1_6/QosSession;->qosSessionId:I

    iget-object p0, p0, Landroid/hardware/radio/V1_6/QosSession;->qos:Landroid/hardware/radio/V1_6/Qos;

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalQos(Landroid/hardware/radio/V1_6/Qos;)Landroid/telephony/data/Qos;

    move-result-object p0

    invoke-direct {v1, v2, p0, v0}, Landroid/telephony/data/QosBearerSession;-><init>(ILandroid/telephony/data/Qos;Ljava/util/List;)V

    return-object v1
.end method

.method private static blacklist convertHalQosBearerSession(Landroid/hardware/radio/data/QosSession;)Landroid/telephony/data/QosBearerSession;
    .registers 6

    .line 3797
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3798
    iget-object v1, p0, Landroid/hardware/radio/data/QosSession;->qosFilters:[Landroid/hardware/radio/data/QosFilter;

    if-eqz v1, :cond_19

    .line 3799
    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_19

    aget-object v4, v1, v3

    .line 3800
    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalQosBearerFilter(Landroid/hardware/radio/data/QosFilter;)Landroid/telephony/data/QosBearerFilter;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 3803
    :cond_19
    new-instance v1, Landroid/telephony/data/QosBearerSession;

    iget v2, p0, Landroid/hardware/radio/data/QosSession;->qosSessionId:I

    iget-object p0, p0, Landroid/hardware/radio/data/QosSession;->qos:Landroid/hardware/radio/data/Qos;

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalQos(Landroid/hardware/radio/data/Qos;)Landroid/telephony/data/Qos;

    move-result-object p0

    invoke-direct {v1, v2, p0, v0}, Landroid/telephony/data/QosBearerSession;-><init>(ILandroid/telephony/data/Qos;Ljava/util/List;)V

    return-object v1
.end method

.method public static blacklist convertHalRadioAccessNetworks(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    const/4 v0, 0x3

    if-eq p0, v0, :cond_14

    const/4 v0, 0x4

    if-eq p0, v0, :cond_12

    const/4 v1, 0x5

    if-eq p0, v1, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    return v0

    :cond_12
    const/4 p0, 0x6

    return p0

    :cond_14
    return v0
.end method

.method public static blacklist convertHalRadioAccessSpecifier(Landroid/hardware/radio/V1_5/RadioAccessSpecifier;)Landroid/telephony/RadioAccessSpecifier;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1259
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1260
    iget-object v1, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-virtual {v1}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->getDiscriminator()B

    move-result v1

    if-eqz v1, :cond_30

    const/4 v2, 0x1

    if-eq v1, v2, :cond_29

    const/4 v2, 0x2

    if-eq v1, v2, :cond_22

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1b

    goto :goto_36

    .line 1275
    :cond_1b
    iget-object v0, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->ngranBands()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_36

    .line 1271
    :cond_22
    iget-object v0, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->eutranBands()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_36

    .line 1267
    :cond_29
    iget-object v0, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->utranBands()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_36

    .line 1263
    :cond_30
    iget-object v0, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->geranBands()Ljava/util/ArrayList;

    move-result-object v0

    .line 1278
    :goto_36
    new-instance v1, Landroid/telephony/RadioAccessSpecifier;

    iget v2, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->radioAccessNetwork:I

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertHalRadioAccessNetworks(I)I

    move-result v2

    .line 1279
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v3, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    iget-object p0, p0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->channels:Ljava/util/ArrayList;

    .line 1280
    invoke-virtual {p0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v3, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    invoke-direct {v1, v2, v0, p0}, Landroid/telephony/RadioAccessSpecifier;-><init>(I[I[I)V

    return-object v1
.end method

.method public static blacklist convertHalRadioAccessSpecifier(Landroid/hardware/radio/network/RadioAccessSpecifier;)Landroid/telephony/RadioAccessSpecifier;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1292
    :cond_4
    iget-object v1, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-virtual {v1}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->getTag()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2c

    const/4 v2, 0x2

    if-eq v1, v2, :cond_25

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1e

    const/4 v2, 0x4

    if-eq v1, v2, :cond_17

    goto :goto_32

    .line 1303
    :cond_17
    iget-object v0, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-virtual {v0}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->getNgranBands()[I

    move-result-object v0

    goto :goto_32

    .line 1300
    :cond_1e
    iget-object v0, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-virtual {v0}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->getEutranBands()[I

    move-result-object v0

    goto :goto_32

    .line 1297
    :cond_25
    iget-object v0, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-virtual {v0}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->getUtranBands()[I

    move-result-object v0

    goto :goto_32

    .line 1294
    :cond_2c
    iget-object v0, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-virtual {v0}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->getGeranBands()[I

    move-result-object v0

    .line 1306
    :goto_32
    new-instance v1, Landroid/telephony/RadioAccessSpecifier;

    iget v2, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->accessNetwork:I

    iget-object p0, p0, Landroid/hardware/radio/network/RadioAccessSpecifier;->channels:[I

    invoke-direct {v1, v2, v0, p0}, Landroid/telephony/RadioAccessSpecifier;-><init>(I[I[I)V

    return-object v1
.end method

.method public static blacklist convertHalRadioCapability(Landroid/hardware/radio/V1_0/RadioCapability;Lcom/android/internal/telephony/RIL;)Lcom/android/internal/telephony/RadioCapability;
    .registers 9

    .line 2153
    iget v2, p0, Landroid/hardware/radio/V1_0/RadioCapability;->session:I

    .line 2154
    iget v3, p0, Landroid/hardware/radio/V1_0/RadioCapability;->phase:I

    .line 2155
    iget v0, p0, Landroid/hardware/radio/V1_0/RadioCapability;->raf:I

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalNetworkTypeBitMask(I)I

    move-result v4

    .line 2156
    iget-object v5, p0, Landroid/hardware/radio/V1_0/RadioCapability;->logicalModemUuid:Ljava/lang/String;

    .line 2157
    iget v6, p0, Landroid/hardware/radio/V1_0/RadioCapability;->status:I

    .line 2159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertHalRadioCapability: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", logicModemUuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rcRil.raf="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/hardware/radio/V1_0/RadioCapability;->raf:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/RIL;->riljLog(Ljava/lang/String;)V

    .line 2162
    new-instance p0, Lcom/android/internal/telephony/RadioCapability;

    iget-object p1, p1, Lcom/android/internal/telephony/RIL;->mPhoneId:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/RadioCapability;-><init>(IIIILjava/lang/String;I)V

    return-object p0
.end method

.method public static blacklist convertHalRadioCapability(Landroid/hardware/radio/modem/RadioCapability;Lcom/android/internal/telephony/RIL;)Lcom/android/internal/telephony/RadioCapability;
    .registers 9

    .line 2173
    iget v2, p0, Landroid/hardware/radio/modem/RadioCapability;->session:I

    .line 2174
    iget v3, p0, Landroid/hardware/radio/modem/RadioCapability;->phase:I

    .line 2175
    iget v0, p0, Landroid/hardware/radio/modem/RadioCapability;->raf:I

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalNetworkTypeBitMask(I)I

    move-result v4

    .line 2176
    iget-object v5, p0, Landroid/hardware/radio/modem/RadioCapability;->logicalModemUuid:Ljava/lang/String;

    .line 2177
    iget v6, p0, Landroid/hardware/radio/modem/RadioCapability;->status:I

    .line 2179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertHalRadioCapability: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", logicModemUuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rcRil.raf="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/hardware/radio/modem/RadioCapability;->raf:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/RIL;->riljLog(Ljava/lang/String;)V

    .line 2182
    new-instance p0, Lcom/android/internal/telephony/RadioCapability;

    iget-object p1, p1, Lcom/android/internal/telephony/RIL;->mPhoneId:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/RadioCapability;-><init>(IIIILjava/lang/String;I)V

    return-object p0
.end method

.method public static blacklist convertHalRadioState(I)I
    .registers 4

    if-eqz p0, :cond_23

    const/4 v0, 0x1

    if-eq p0, v0, :cond_21

    const/16 v1, 0xa

    if-ne p0, v1, :cond_a

    goto :goto_24

    .line 3879
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unrecognized RadioState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    const/4 v0, 0x2

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    return v0
.end method

.method public static blacklist convertHalRegState(I)I
    .registers 5

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 v0, 0x2

    if-eq p0, v0, :cond_17

    const/4 v1, 0x3

    if-eq p0, v1, :cond_16

    const/4 v2, 0x4

    if-eq p0, v2, :cond_15

    const/4 v3, 0x5

    if-eq p0, v3, :cond_14

    packed-switch p0, :pswitch_data_18

    const/4 p0, 0x0

    return p0

    :cond_14
    return v3

    :cond_15
    :pswitch_15
    return v2

    :cond_16
    :pswitch_16
    return v1

    :cond_17
    :pswitch_17
    return v0

    :pswitch_data_18
    .packed-switch 0xc
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch
.end method

.method public static blacklist convertHalSignalStrength(Landroid/hardware/radio/network/SignalStrength;)Landroid/telephony/SignalStrength;
    .registers 9

    .line 2878
    new-instance v7, Landroid/telephony/SignalStrength;

    iget-object v0, p0, Landroid/hardware/radio/network/SignalStrength;->cdma:Landroid/hardware/radio/network/CdmaSignalStrength;

    iget-object v1, p0, Landroid/hardware/radio/network/SignalStrength;->evdo:Landroid/hardware/radio/network/EvdoSignalStrength;

    .line 2879
    invoke-static {v0, v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/network/CdmaSignalStrength;Landroid/hardware/radio/network/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    iget-object v0, p0, Landroid/hardware/radio/network/SignalStrength;->gsm:Landroid/hardware/radio/network/GsmSignalStrength;

    .line 2880
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/network/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    iget-object v0, p0, Landroid/hardware/radio/network/SignalStrength;->wcdma:Landroid/hardware/radio/network/WcdmaSignalStrength;

    .line 2881
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Landroid/hardware/radio/network/WcdmaSignalStrength;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v3

    iget-object v0, p0, Landroid/hardware/radio/network/SignalStrength;->tdscdma:Landroid/hardware/radio/network/TdscdmaSignalStrength;

    .line 2882
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Landroid/hardware/radio/network/TdscdmaSignalStrength;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v4

    iget-object v0, p0, Landroid/hardware/radio/network/SignalStrength;->lte:Landroid/hardware/radio/network/LteSignalStrength;

    .line 2883
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Landroid/hardware/radio/network/LteSignalStrength;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v5

    iget-object p0, p0, Landroid/hardware/radio/network/SignalStrength;->nr:Landroid/hardware/radio/network/NrSignalStrength;

    .line 2884
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Landroid/hardware/radio/network/NrSignalStrength;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/telephony/SignalStrength;-><init>(Landroid/telephony/CellSignalStrengthCdma;Landroid/telephony/CellSignalStrengthGsm;Landroid/telephony/CellSignalStrengthWcdma;Landroid/telephony/CellSignalStrengthTdscdma;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellSignalStrengthNr;)V

    return-object v7
.end method

.method public static blacklist convertHalSignalStrength(Ljava/lang/Object;)Landroid/telephony/SignalStrength;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 2847
    :cond_4
    instance-of v1, p0, Landroid/hardware/radio/V1_4/SignalStrength;

    if-eqz v1, :cond_37

    .line 2848
    check-cast p0, Landroid/hardware/radio/V1_4/SignalStrength;

    .line 2850
    new-instance v7, Landroid/telephony/SignalStrength;

    iget-object v0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->cdma:Landroid/hardware/radio/V1_0/CdmaSignalStrength;

    iget-object v1, p0, Landroid/hardware/radio/V1_4/SignalStrength;->evdo:Landroid/hardware/radio/V1_0/EvdoSignalStrength;

    .line 2851
    invoke-static {v0, v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    iget-object v0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->gsm:Landroid/hardware/radio/V1_0/GsmSignalStrength;

    .line 2852
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    iget-object v0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->wcdma:Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    .line 2853
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v3

    iget-object v0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->tdscdma:Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    .line 2854
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v4

    iget-object v0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->lte:Landroid/hardware/radio/V1_0/LteSignalStrength;

    .line 2855
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v5

    iget-object p0, p0, Landroid/hardware/radio/V1_4/SignalStrength;->nr:Landroid/hardware/radio/V1_4/NrSignalStrength;

    .line 2856
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/telephony/SignalStrength;-><init>(Landroid/telephony/CellSignalStrengthCdma;Landroid/telephony/CellSignalStrengthGsm;Landroid/telephony/CellSignalStrengthWcdma;Landroid/telephony/CellSignalStrengthTdscdma;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellSignalStrengthNr;)V

    return-object v7

    .line 2857
    :cond_37
    instance-of v1, p0, Landroid/hardware/radio/V1_6/SignalStrength;

    if-eqz v1, :cond_6a

    .line 2858
    check-cast p0, Landroid/hardware/radio/V1_6/SignalStrength;

    .line 2860
    new-instance v7, Landroid/telephony/SignalStrength;

    iget-object v0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->cdma:Landroid/hardware/radio/V1_0/CdmaSignalStrength;

    iget-object v1, p0, Landroid/hardware/radio/V1_6/SignalStrength;->evdo:Landroid/hardware/radio/V1_0/EvdoSignalStrength;

    .line 2861
    invoke-static {v0, v1}, Lcom/android/internal/telephony/RILUtils;->convertHalCdmaSignalStrength(Landroid/hardware/radio/V1_0/CdmaSignalStrength;Landroid/hardware/radio/V1_0/EvdoSignalStrength;)Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    iget-object v0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->gsm:Landroid/hardware/radio/V1_0/GsmSignalStrength;

    .line 2862
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalGsmSignalStrength(Landroid/hardware/radio/V1_0/GsmSignalStrength;)Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    iget-object v0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->wcdma:Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    .line 2863
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v3

    iget-object v0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->tdscdma:Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    .line 2864
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;

    move-result-object v4

    iget-object v0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->lte:Landroid/hardware/radio/V1_6/LteSignalStrength;

    .line 2865
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalLteSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthLte;

    move-result-object v5

    iget-object p0, p0, Landroid/hardware/radio/V1_6/SignalStrength;->nr:Landroid/hardware/radio/V1_6/NrSignalStrength;

    .line 2866
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalNrSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/telephony/SignalStrength;-><init>(Landroid/telephony/CellSignalStrengthCdma;Landroid/telephony/CellSignalStrengthGsm;Landroid/telephony/CellSignalStrengthWcdma;Landroid/telephony/CellSignalStrengthTdscdma;Landroid/telephony/CellSignalStrengthLte;Landroid/telephony/CellSignalStrengthNr;)V

    return-object v7

    :cond_6a
    return-object v0
.end method

.method private static blacklist convertHalSliceInfo(Landroid/hardware/radio/V1_6/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;
    .registers 4

    .line 3489
    new-instance v0, Landroid/telephony/data/NetworkSliceInfo$Builder;

    invoke-direct {v0}, Landroid/telephony/data/NetworkSliceInfo$Builder;-><init>()V

    iget-byte v1, p0, Landroid/hardware/radio/V1_6/SliceInfo;->sst:B

    .line 3490
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setSliceServiceType(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    iget-byte v1, p0, Landroid/hardware/radio/V1_6/SliceInfo;->mappedHplmnSst:B

    .line 3491
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setMappedHplmnSliceServiceType(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    iget-byte v1, p0, Landroid/hardware/radio/V1_6/SliceInfo;->status:B

    .line 3492
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceStatus(B)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setStatus(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    .line 3493
    iget v1, p0, Landroid/hardware/radio/V1_6/SliceInfo;->sliceDifferentiator:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_29

    .line 3494
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setSliceDifferentiator(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v1

    iget p0, p0, Landroid/hardware/radio/V1_6/SliceInfo;->mappedHplmnSD:I

    .line 3495
    invoke-virtual {v1, p0}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setMappedHplmnSliceDifferentiator(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    .line 3497
    :cond_29
    invoke-virtual {v0}, Landroid/telephony/data/NetworkSliceInfo$Builder;->build()Landroid/telephony/data/NetworkSliceInfo;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist convertHalSliceInfo(Landroid/hardware/radio/data/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;
    .registers 4

    .line 3501
    new-instance v0, Landroid/telephony/data/NetworkSliceInfo$Builder;

    invoke-direct {v0}, Landroid/telephony/data/NetworkSliceInfo$Builder;-><init>()V

    iget-byte v1, p0, Landroid/hardware/radio/data/SliceInfo;->sliceServiceType:B

    .line 3502
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setSliceServiceType(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    iget-byte v1, p0, Landroid/hardware/radio/data/SliceInfo;->mappedHplmnSst:B

    .line 3503
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setMappedHplmnSliceServiceType(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    iget-byte v1, p0, Landroid/hardware/radio/data/SliceInfo;->status:B

    .line 3504
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceStatus(B)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setStatus(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v0

    .line 3505
    iget v1, p0, Landroid/hardware/radio/data/SliceInfo;->sliceDifferentiator:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_29

    .line 3506
    invoke-virtual {v0, v1}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setSliceDifferentiator(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    move-result-object v1

    iget p0, p0, Landroid/hardware/radio/data/SliceInfo;->mappedHplmnSd:I

    .line 3507
    invoke-virtual {v1, p0}, Landroid/telephony/data/NetworkSliceInfo$Builder;->setMappedHplmnSliceDifferentiator(I)Landroid/telephony/data/NetworkSliceInfo$Builder;

    .line 3509
    :cond_29
    invoke-virtual {v0}, Landroid/telephony/data/NetworkSliceInfo$Builder;->build()Landroid/telephony/data/NetworkSliceInfo;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist convertHalSliceStatus(B)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_11

    const/4 v0, 0x2

    if-eq p0, v0, :cond_11

    const/4 v0, 0x3

    if-eq p0, v0, :cond_11

    const/4 v0, 0x4

    if-eq p0, v0, :cond_11

    const/4 v0, 0x5

    if-eq p0, v0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    return v0
.end method

.method public static blacklist convertHalSlicingConfig(Landroid/hardware/radio/V1_6/SlicingConfig;)Landroid/telephony/data/NetworkSlicingConfig;
    .registers 4

    .line 3569
    iget-object v0, p0, Landroid/hardware/radio/V1_6/SlicingConfig;->urspRules:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 3588
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 3589
    new-instance v1, Landroid/telephony/data/NetworkSlicingConfig;

    iget-object p0, p0, Landroid/hardware/radio/V1_6/SlicingConfig;->sliceInfo:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda6;-><init>()V

    .line 3590
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-direct {v1, v0, p0}, Landroid/telephony/data/NetworkSlicingConfig;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method

.method public static blacklist convertHalSlicingConfig(Landroid/hardware/radio/data/SlicingConfig;)Landroid/telephony/data/NetworkSlicingConfig;
    .registers 21

    move-object/from16 v1, p0

    .line 3600
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3601
    iget-object v3, v1, Landroid/hardware/radio/data/SlicingConfig;->urspRules:[Landroid/hardware/radio/data/UrspRule;

    array-length v4, v3

    const/4 v6, 0x0

    :goto_b
    if-ge v6, v4, :cond_98

    aget-object v7, v3, v6

    .line 3602
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 3603
    iget-object v9, v7, Landroid/hardware/radio/data/UrspRule;->trafficDescriptors:[Landroid/hardware/radio/data/TrafficDescriptor;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_18
    if-ge v11, v10, :cond_3c

    aget-object v0, v9, v11

    .line 3605
    :try_start_1c
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertHalTrafficDescriptor(Landroid/hardware/radio/data/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_23
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_23} :catch_24

    goto :goto_39

    :catch_24
    move-exception v0

    .line 3607
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "convertHalTrafficDescriptor: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    :goto_39
    add-int/lit8 v11, v11, 0x1

    goto :goto_18

    .line 3610
    :cond_3c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3612
    iget-object v9, v7, Landroid/hardware/radio/data/UrspRule;->routeSelectionDescriptor:[Landroid/hardware/radio/data/RouteSelectionDescriptor;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_45
    if-ge v11, v10, :cond_86

    aget-object v12, v9, v11

    .line 3613
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 3614
    iget-object v13, v12, Landroid/hardware/radio/data/RouteSelectionDescriptor;->sliceInfo:[Landroid/hardware/radio/data/SliceInfo;

    array-length v14, v13

    const/4 v5, 0x0

    :goto_52
    if-ge v5, v14, :cond_64

    aget-object v16, v13, v5

    move-object/from16 v19, v3

    .line 3615
    invoke-static/range {v16 .. v16}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceInfo(Landroid/hardware/radio/data/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;

    move-result-object v3

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v3, v19

    goto :goto_52

    :cond_64
    move-object/from16 v19, v3

    .line 3617
    new-instance v3, Landroid/telephony/data/RouteSelectionDescriptor;

    iget-byte v14, v12, Landroid/hardware/radio/data/RouteSelectionDescriptor;->precedence:B

    iget v5, v12, Landroid/hardware/radio/data/RouteSelectionDescriptor;->sessionType:I

    iget-byte v13, v12, Landroid/hardware/radio/data/RouteSelectionDescriptor;->sscMode:B

    iget-object v12, v12, Landroid/hardware/radio/data/RouteSelectionDescriptor;->dnn:[Ljava/lang/String;

    .line 3618
    invoke-static {v12}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v18

    move v12, v13

    move-object v13, v3

    move-object/from16 v17, v15

    move v15, v5

    move/from16 v16, v12

    invoke-direct/range {v13 .. v18}, Landroid/telephony/data/RouteSelectionDescriptor;-><init>(IIILjava/util/List;Ljava/util/List;)V

    .line 3617
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, v19

    goto :goto_45

    :cond_86
    move-object/from16 v19, v3

    .line 3620
    new-instance v3, Landroid/telephony/data/UrspRule;

    iget v5, v7, Landroid/hardware/radio/data/UrspRule;->precedence:I

    invoke-direct {v3, v5, v8, v0}, Landroid/telephony/data/UrspRule;-><init>(ILjava/util/List;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v19

    goto/16 :goto_b

    .line 3622
    :cond_98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3623
    iget-object v1, v1, Landroid/hardware/radio/data/SlicingConfig;->sliceInfo:[Landroid/hardware/radio/data/SliceInfo;

    array-length v3, v1

    const/4 v5, 0x0

    :goto_a1
    if-ge v5, v3, :cond_af

    aget-object v4, v1, v5

    .line 3624
    invoke-static {v4}, Lcom/android/internal/telephony/RILUtils;->convertHalSliceInfo(Landroid/hardware/radio/data/SliceInfo;)Landroid/telephony/data/NetworkSliceInfo;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_a1

    .line 3626
    :cond_af
    new-instance v1, Landroid/telephony/data/NetworkSlicingConfig;

    invoke-direct {v1, v2, v0}, Landroid/telephony/data/NetworkSlicingConfig;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method

.method public static blacklist convertHalSlotStatus(Ljava/lang/Object;)Ljava/util/ArrayList;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/uicc/IccSlotStatus;",
            ">;"
        }
    .end annotation

    .line 4364
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 4366
    :try_start_7
    move-object v3, p0

    check-cast v3, [Landroid/hardware/radio/config/SimSlotStatus;

    .line 4368
    array-length v4, v3

    move v5, v2

    :goto_c
    if-ge v5, v4, :cond_57

    aget-object v6, v3, v5

    .line 4369
    new-instance v7, Lcom/android/internal/telephony/uicc/IccSlotStatus;

    invoke-direct {v7}, Lcom/android/internal/telephony/uicc/IccSlotStatus;-><init>()V

    .line 4370
    iget v8, v6, Landroid/hardware/radio/config/SimSlotStatus;->cardState:I

    invoke-virtual {v7, v8}, Lcom/android/internal/telephony/uicc/IccSlotStatus;->setCardState(I)V

    .line 4371
    iget-object v8, v6, Landroid/hardware/radio/config/SimSlotStatus;->portInfo:[Landroid/hardware/radio/config/SimPortInfo;

    array-length v8, v8

    .line 4372
    new-array v9, v8, [Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    iput-object v9, v7, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    move v9, v2

    :goto_22
    if-ge v9, v8, :cond_44

    .line 4374
    new-instance v10, Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    invoke-direct {v10}, Lcom/android/internal/telephony/uicc/IccSimPortInfo;-><init>()V

    .line 4375
    iget-object v11, v6, Landroid/hardware/radio/config/SimSlotStatus;->portInfo:[Landroid/hardware/radio/config/SimPortInfo;

    aget-object v11, v11, v9

    iget-object v12, v11, Landroid/hardware/radio/config/SimPortInfo;->iccId:Ljava/lang/String;

    iput-object v12, v10, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mIccId:Ljava/lang/String;

    .line 4378
    iget-boolean v12, v11, Landroid/hardware/radio/config/SimPortInfo;->portActive:Z

    if-eqz v12, :cond_38

    .line 4379
    iget v11, v11, Landroid/hardware/radio/config/SimPortInfo;->logicalSlotId:I

    goto :goto_39

    :cond_38
    move v11, v1

    :goto_39
    iput v11, v10, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mLogicalSlotIndex:I

    .line 4380
    iput-boolean v12, v10, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mPortActive:Z

    .line 4381
    iget-object v11, v7, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    aput-object v10, v11, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_22

    .line 4383
    :cond_44
    iget-object v8, v6, Landroid/hardware/radio/config/SimSlotStatus;->atr:Ljava/lang/String;

    iput-object v8, v7, Lcom/android/internal/telephony/uicc/IccSlotStatus;->atr:Ljava/lang/String;

    .line 4384
    iget-object v8, v6, Landroid/hardware/radio/config/SimSlotStatus;->eid:Ljava/lang/String;

    iput-object v8, v7, Lcom/android/internal/telephony/uicc/IccSlotStatus;->eid:Ljava/lang/String;

    .line 4385
    iget v6, v6, Landroid/hardware/radio/config/SimSlotStatus;->supportedMepMode:I

    invoke-virtual {v7, v6}, Lcom/android/internal/telephony/uicc/IccSlotStatus;->setMultipleEnabledProfilesMode(I)V

    .line 4386
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_54
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_54} :catch_58

    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_57
    return-object v0

    :catch_58
    const/4 v3, 0x1

    .line 4392
    :try_start_59
    move-object v4, p0

    check-cast v4, Ljava/util/ArrayList;

    .line 4395
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_60
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/radio/config/V1_2/SimSlotStatus;

    .line 4396
    new-instance v6, Lcom/android/internal/telephony/uicc/IccSlotStatus;

    invoke-direct {v6}, Lcom/android/internal/telephony/uicc/IccSlotStatus;-><init>()V

    .line 4397
    iget-object v7, v5, Landroid/hardware/radio/config/V1_2/SimSlotStatus;->base:Landroid/hardware/radio/config/V1_0/SimSlotStatus;

    iget v7, v7, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->cardState:I

    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/uicc/IccSlotStatus;->setCardState(I)V

    .line 4399
    new-array v7, v3, [Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    .line 4400
    new-instance v7, Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    invoke-direct {v7}, Lcom/android/internal/telephony/uicc/IccSimPortInfo;-><init>()V

    .line 4401
    iget-object v8, v5, Landroid/hardware/radio/config/V1_2/SimSlotStatus;->base:Landroid/hardware/radio/config/V1_0/SimSlotStatus;

    iget-object v9, v8, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->iccid:Ljava/lang/String;

    iput-object v9, v7, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mIccId:Ljava/lang/String;

    .line 4402
    iget v9, v8, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->slotState:I

    if-ne v9, v3, :cond_8d

    move v9, v3

    goto :goto_8e

    :cond_8d
    move v9, v2

    :goto_8e
    iput-boolean v9, v7, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mPortActive:Z

    if-eqz v9, :cond_95

    .line 4406
    iget v9, v8, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->logicalSlotId:I

    goto :goto_96

    :cond_95
    move v9, v1

    :goto_96
    iput v9, v7, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mLogicalSlotIndex:I

    .line 4407
    iget-object v9, v6, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    aput-object v7, v9, v2

    .line 4408
    iget-object v7, v8, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->atr:Ljava/lang/String;

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccSlotStatus;->atr:Ljava/lang/String;

    .line 4409
    iget-object v5, v5, Landroid/hardware/radio/config/V1_2/SimSlotStatus;->eid:Ljava/lang/String;

    iput-object v5, v6, Lcom/android/internal/telephony/uicc/IccSlotStatus;->eid:Ljava/lang/String;

    .line 4410
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a7
    .catch Ljava/lang/ClassCastException; {:try_start_59 .. :try_end_a7} :catch_a9

    goto :goto_60

    :cond_a8
    return-object v0

    .line 4416
    :catch_a9
    :try_start_a9
    check-cast p0, Ljava/util/ArrayList;

    .line 4419
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_af
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ef

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;

    .line 4420
    new-instance v5, Lcom/android/internal/telephony/uicc/IccSlotStatus;

    invoke-direct {v5}, Lcom/android/internal/telephony/uicc/IccSlotStatus;-><init>()V

    .line 4421
    iget v6, v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->cardState:I

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/uicc/IccSlotStatus;->setCardState(I)V

    .line 4423
    new-array v6, v3, [Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    iput-object v6, v5, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    .line 4424
    new-instance v6, Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    invoke-direct {v6}, Lcom/android/internal/telephony/uicc/IccSimPortInfo;-><init>()V

    .line 4425
    iget-object v7, v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->iccid:Ljava/lang/String;

    iput-object v7, v6, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mIccId:Ljava/lang/String;

    .line 4426
    iget v7, v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->slotState:I

    if-ne v7, v3, :cond_d8

    move v7, v3

    goto :goto_d9

    :cond_d8
    move v7, v2

    :goto_d9
    iput-boolean v7, v6, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mPortActive:Z

    if-eqz v7, :cond_e0

    .line 4430
    iget v7, v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->logicalSlotId:I

    goto :goto_e1

    :cond_e0
    move v7, v1

    :goto_e1
    iput v7, v6, Lcom/android/internal/telephony/uicc/IccSimPortInfo;->mLogicalSlotIndex:I

    .line 4431
    iget-object v7, v5, Lcom/android/internal/telephony/uicc/IccSlotStatus;->mSimPortInfos:[Lcom/android/internal/telephony/uicc/IccSimPortInfo;

    aput-object v6, v7, v2

    .line 4432
    iget-object v4, v4, Landroid/hardware/radio/config/V1_0/SimSlotStatus;->atr:Ljava/lang/String;

    iput-object v4, v5, Lcom/android/internal/telephony/uicc/IccSlotStatus;->atr:Ljava/lang/String;

    .line 4433
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_ee
    .catch Ljava/lang/ClassCastException; {:try_start_a9 .. :try_end_ee} :catch_ef

    goto :goto_af

    :catch_ef
    :cond_ef
    return-object v0
.end method

.method public static blacklist convertHalTdscdmaSignalStrength(Landroid/hardware/radio/network/TdscdmaSignalStrength;)Landroid/telephony/CellSignalStrengthTdscdma;
    .registers 4

    .line 3059
    new-instance v0, Landroid/telephony/CellSignalStrengthTdscdma;

    iget v1, p0, Landroid/hardware/radio/network/TdscdmaSignalStrength;->signalStrength:I

    .line 3060
    invoke-static {v1}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v1

    iget v2, p0, Landroid/hardware/radio/network/TdscdmaSignalStrength;->bitErrorRate:I

    iget p0, p0, Landroid/hardware/radio/network/TdscdmaSignalStrength;->rscp:I

    .line 3061
    invoke-static {p0}, Landroid/telephony/CellSignalStrength;->getRscpDbmFromAsu(I)I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/CellSignalStrengthTdscdma;-><init>(III)V

    .line 3062
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthTdscdma;->getRssi()I

    move-result p0

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_29

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthTdscdma;->getRscp()I

    move-result p0

    if-ne p0, v1, :cond_29

    .line 3063
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthTdscdma;->setDefaultValues()V

    const/4 p0, 0x0

    .line 3064
    invoke-virtual {v0, p0, p0}, Landroid/telephony/CellSignalStrengthTdscdma;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_29
    return-object v0
.end method

.method public static blacklist convertHalTdscdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthTdscdma;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 3039
    :cond_4
    check-cast p0, Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;

    .line 3041
    new-instance v1, Landroid/telephony/CellSignalStrengthTdscdma;

    iget v2, p0, Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;->signalStrength:I

    .line 3042
    invoke-static {v2}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v2

    iget v3, p0, Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;->bitErrorRate:I

    iget p0, p0, Landroid/hardware/radio/V1_2/TdscdmaSignalStrength;->rscp:I

    .line 3043
    invoke-static {p0}, Landroid/telephony/CellSignalStrength;->getRscpDbmFromAsu(I)I

    move-result p0

    invoke-direct {v1, v2, v3, p0}, Landroid/telephony/CellSignalStrengthTdscdma;-><init>(III)V

    .line 3044
    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthTdscdma;->getRssi()I

    move-result p0

    const v2, 0x7fffffff

    if-ne p0, v2, :cond_2e

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthTdscdma;->getRscp()I

    move-result p0

    if-ne p0, v2, :cond_2e

    .line 3045
    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthTdscdma;->setDefaultValues()V

    .line 3046
    invoke-virtual {v1, v0, v0}, Landroid/telephony/CellSignalStrengthTdscdma;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_2e
    return-object v1
.end method

.method private static blacklist convertHalTrafficDescriptor(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 3532
    iget-object v0, p0, Landroid/hardware/radio/V1_6/TrafficDescriptor;->dnn:Landroid/hardware/radio/V1_6/OptionalDnn;

    .line 3531
    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/OptionalDnn;->getDiscriminator()B

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    move-object v0, v1

    goto :goto_11

    .line 3533
    :cond_b
    iget-object v0, p0, Landroid/hardware/radio/V1_6/TrafficDescriptor;->dnn:Landroid/hardware/radio/V1_6/OptionalDnn;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/OptionalDnn;->value()Ljava/lang/String;

    move-result-object v0

    .line 3535
    :goto_11
    iget-object v2, p0, Landroid/hardware/radio/V1_6/TrafficDescriptor;->osAppId:Landroid/hardware/radio/V1_6/OptionalOsAppId;

    .line 3534
    invoke-virtual {v2}, Landroid/hardware/radio/V1_6/OptionalOsAppId;->getDiscriminator()B

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_26

    .line 3536
    :cond_1a
    iget-object p0, p0, Landroid/hardware/radio/V1_6/TrafficDescriptor;->osAppId:Landroid/hardware/radio/V1_6/OptionalOsAppId;

    invoke-virtual {p0}, Landroid/hardware/radio/V1_6/OptionalOsAppId;->value()Landroid/hardware/radio/V1_6/OsAppId;

    move-result-object p0

    iget-object p0, p0, Landroid/hardware/radio/V1_6/OsAppId;->osAppId:Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->arrayListToPrimitiveArray(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 3538
    :goto_26
    new-instance p0, Landroid/telephony/data/TrafficDescriptor$Builder;

    invoke-direct {p0}, Landroid/telephony/data/TrafficDescriptor$Builder;-><init>()V

    if-eqz v0, :cond_30

    .line 3540
    invoke-virtual {p0, v0}, Landroid/telephony/data/TrafficDescriptor$Builder;->setDataNetworkName(Ljava/lang/String;)Landroid/telephony/data/TrafficDescriptor$Builder;

    :cond_30
    if-eqz v1, :cond_35

    .line 3543
    invoke-virtual {p0, v1}, Landroid/telephony/data/TrafficDescriptor$Builder;->setOsAppId([B)Landroid/telephony/data/TrafficDescriptor$Builder;

    .line 3545
    :cond_35
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor$Builder;->build()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist convertHalTrafficDescriptor(Landroid/hardware/radio/data/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 3550
    iget-object v0, p0, Landroid/hardware/radio/data/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 3551
    iget-object p0, p0, Landroid/hardware/radio/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_a

    :cond_8
    iget-object p0, p0, Landroid/hardware/radio/data/OsAppId;->osAppId:[B

    .line 3552
    :goto_a
    new-instance v1, Landroid/telephony/data/TrafficDescriptor$Builder;

    invoke-direct {v1}, Landroid/telephony/data/TrafficDescriptor$Builder;-><init>()V

    if-eqz v0, :cond_14

    .line 3554
    invoke-virtual {v1, v0}, Landroid/telephony/data/TrafficDescriptor$Builder;->setDataNetworkName(Ljava/lang/String;)Landroid/telephony/data/TrafficDescriptor$Builder;

    :cond_14
    if-eqz p0, :cond_19

    .line 3557
    invoke-virtual {v1, p0}, Landroid/telephony/data/TrafficDescriptor$Builder;->setOsAppId([B)Landroid/telephony/data/TrafficDescriptor$Builder;

    .line 3559
    :cond_19
    invoke-virtual {v1}, Landroid/telephony/data/TrafficDescriptor$Builder;->build()Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist convertHalWcdmaSignalStrength(Landroid/hardware/radio/network/WcdmaSignalStrength;)Landroid/telephony/CellSignalStrengthWcdma;
    .registers 5

    .line 3021
    new-instance v0, Landroid/telephony/CellSignalStrengthWcdma;

    iget v1, p0, Landroid/hardware/radio/network/WcdmaSignalStrength;->signalStrength:I

    .line 3022
    invoke-static {v1}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v1

    iget v2, p0, Landroid/hardware/radio/network/WcdmaSignalStrength;->bitErrorRate:I

    iget v3, p0, Landroid/hardware/radio/network/WcdmaSignalStrength;->rscp:I

    .line 3023
    invoke-static {v3}, Landroid/telephony/CellSignalStrength;->getRscpDbmFromAsu(I)I

    move-result v3

    iget p0, p0, Landroid/hardware/radio/network/WcdmaSignalStrength;->ecno:I

    .line 3024
    invoke-static {p0}, Landroid/telephony/CellSignalStrength;->getEcNoDbFromAsu(I)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/telephony/CellSignalStrengthWcdma;-><init>(IIII)V

    .line 3025
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthWcdma;->getRssi()I

    move-result p0

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_2f

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthWcdma;->getRscp()I

    move-result p0

    if-ne p0, v1, :cond_2f

    .line 3026
    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthWcdma;->setDefaultValues()V

    const/4 p0, 0x0

    .line 3027
    invoke-virtual {v0, p0, p0}, Landroid/telephony/CellSignalStrengthWcdma;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_2f
    return-object v0
.end method

.method public static blacklist convertHalWcdmaSignalStrength(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthWcdma;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 3001
    :cond_4
    check-cast p0, Landroid/hardware/radio/V1_2/WcdmaSignalStrength;

    .line 3003
    new-instance v1, Landroid/telephony/CellSignalStrengthWcdma;

    iget-object v2, p0, Landroid/hardware/radio/V1_2/WcdmaSignalStrength;->base:Landroid/hardware/radio/V1_0/WcdmaSignalStrength;

    iget v2, v2, Landroid/hardware/radio/V1_0/WcdmaSignalStrength;->signalStrength:I

    .line 3004
    invoke-static {v2}, Landroid/telephony/CellSignalStrength;->getRssiDbmFromAsu(I)I

    move-result v2

    iget-object v3, p0, Landroid/hardware/radio/V1_2/WcdmaSignalStrength;->base:Landroid/hardware/radio/V1_0/WcdmaSignalStrength;

    iget v3, v3, Landroid/hardware/radio/V1_0/WcdmaSignalStrength;->bitErrorRate:I

    iget v4, p0, Landroid/hardware/radio/V1_2/WcdmaSignalStrength;->rscp:I

    .line 3005
    invoke-static {v4}, Landroid/telephony/CellSignalStrength;->getRscpDbmFromAsu(I)I

    move-result v4

    iget p0, p0, Landroid/hardware/radio/V1_2/WcdmaSignalStrength;->ecno:I

    .line 3006
    invoke-static {p0}, Landroid/telephony/CellSignalStrength;->getEcNoDbFromAsu(I)I

    move-result p0

    invoke-direct {v1, v2, v3, v4, p0}, Landroid/telephony/CellSignalStrengthWcdma;-><init>(IIII)V

    .line 3007
    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthWcdma;->getRssi()I

    move-result p0

    const v2, 0x7fffffff

    if-ne p0, v2, :cond_38

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthWcdma;->getRscp()I

    move-result p0

    if-ne p0, v2, :cond_38

    .line 3008
    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthWcdma;->setDefaultValues()V

    .line 3009
    invoke-virtual {v1, v0, v0}, Landroid/telephony/CellSignalStrengthWcdma;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    :cond_38
    return-object v1
.end method

.method public static blacklist convertImsCallInfo(Ljava/util/List;)[Landroid/hardware/radio/ims/ImsCall;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/imsphone/ImsCallInfo;",
            ">;)[",
            "Landroid/hardware/radio/ims/ImsCall;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 5776
    new-array p0, v0, [Landroid/hardware/radio/ims/ImsCall;

    return-object p0

    :cond_6
    move v1, v0

    move v2, v1

    .line 5780
    :goto_8
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_19

    .line 5781
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_16

    add-int/lit8 v2, v2, 0x1

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    if-nez v2, :cond_1e

    .line 5784
    new-array p0, v0, [Landroid/hardware/radio/ims/ImsCall;

    return-object p0

    .line 5787
    :cond_1e
    new-array v1, v2, [Landroid/hardware/radio/ims/ImsCall;

    move v2, v0

    .line 5791
    :goto_21
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_74

    .line 5792
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/imsphone/ImsCallInfo;

    if-nez v3, :cond_30

    goto :goto_71

    .line 5795
    :cond_30
    new-instance v4, Landroid/hardware/radio/ims/ImsCall;

    invoke-direct {v4}, Landroid/hardware/radio/ims/ImsCall;-><init>()V

    aput-object v4, v1, v2

    .line 5796
    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->getIndex()I

    move-result v5

    iput v5, v4, Landroid/hardware/radio/ims/ImsCall;->index:I

    .line 5797
    aget-object v4, v1, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->getCallState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToHalImsCallState(Lcom/android/internal/telephony/Call$State;)I

    move-result v5

    iput v5, v4, Landroid/hardware/radio/ims/ImsCall;->callState:I

    .line 5798
    aget-object v4, v1, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->isEmergencyCall()Z

    move-result v5

    .line 5800
    iput v5, v4, Landroid/hardware/radio/ims/ImsCall;->callType:I

    .line 5801
    aget-object v4, v1, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->getCallRadioTech()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetworkAidl(I)I

    move-result v5

    iput v5, v4, Landroid/hardware/radio/ims/ImsCall;->accessNetwork:I

    .line 5802
    aget-object v4, v1, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->isIncoming()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    .line 5804
    iput v5, v4, Landroid/hardware/radio/ims/ImsCall;->direction:I

    .line 5805
    aget-object v4, v1, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->isHeldByRemote()Z

    move-result v3

    iput-boolean v3, v4, Landroid/hardware/radio/ims/ImsCall;->isHeldByRemote:Z

    add-int/lit8 v2, v2, 0x1

    :goto_71
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_74
    return-object v1
.end method

.method public static blacklist convertImsCapability(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-lez v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x4

    if-lez v1, :cond_13

    or-int/lit8 v0, v0, 0x4

    :cond_13
    and-int/lit8 p0, p0, 0x8

    if-lez p0, :cond_19

    or-int/lit8 v0, v0, 0x8

    :cond_19
    return v0
.end method

.method public static blacklist convertImsRegistrationState(I)I
    .registers 4

    if-eqz p0, :cond_1e

    const/4 v0, 0x2

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    .line 5720
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertImsRegistrationTech(I)I
    .registers 3

    .line 0
    const/4 v0, 0x3

    if-eqz p0, :cond_13

    const/4 v1, 0x1

    if-eq p0, v1, :cond_11

    if-eq p0, v0, :cond_f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x2

    return p0

    :cond_f
    const/4 p0, 0x6

    return p0

    :cond_11
    const/4 p0, 0x5

    return p0

    :cond_13
    return v0
.end method

.method public static blacklist convertImsTrafficDirection(I)I
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertImsTrafficType(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_14

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_13

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    const/4 v0, 0x4

    if-eq p0, v0, :cond_13

    const/4 v0, 0x5

    if-eq p0, v0, :cond_13

    const/4 p0, 0x6

    return p0

    :cond_13
    return v0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_3

    goto :goto_5

    .line 4784
    :cond_3
    const-string p0, ""

    :goto_5
    return-object p0
.end method

.method public static blacklist convertPresentation(I)I
    .registers 4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_26

    const/4 v1, 0x2

    if-eq p0, v1, :cond_25

    const/4 v0, 0x3

    if-eq p0, v0, :cond_24

    const/4 v1, 0x4

    if-ne p0, v1, :cond_d

    return v0

    .line 5703
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal presentation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    return v1

    :cond_25
    return v0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertSecurityAlgorithmUpdate(Landroid/hardware/radio/network/SecurityAlgorithmUpdate;)Landroid/telephony/SecurityAlgorithmUpdate;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 5852
    :cond_4
    new-instance v0, Landroid/telephony/SecurityAlgorithmUpdate;

    iget v1, p0, Landroid/hardware/radio/network/SecurityAlgorithmUpdate;->connectionEvent:I

    iget v2, p0, Landroid/hardware/radio/network/SecurityAlgorithmUpdate;->encryption:I

    iget v3, p0, Landroid/hardware/radio/network/SecurityAlgorithmUpdate;->integrity:I

    iget-boolean p0, p0, Landroid/hardware/radio/network/SecurityAlgorithmUpdate;->isUnprotectedEmergency:Z

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/telephony/SecurityAlgorithmUpdate;-><init>(IIIZ)V

    return-object v0
.end method

.method public static blacklist convertSimSlotsMapping(Ljava/util/List;)[Landroid/hardware/radio/config/SlotPortMapping;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;)[",
            "Landroid/hardware/radio/config/SlotPortMapping;"
        }
    .end annotation

    .line 4448
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/hardware/radio/config/SlotPortMapping;

    .line 4449
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/UiccSlotMapping;

    .line 4450
    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getLogicalSlotIndex()I

    move-result v2

    .line 4451
    new-instance v3, Landroid/hardware/radio/config/SlotPortMapping;

    invoke-direct {v3}, Landroid/hardware/radio/config/SlotPortMapping;-><init>()V

    aput-object v3, v0, v2

    .line 4452
    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getPhysicalSlotIndex()I

    move-result v4

    iput v4, v3, Landroid/hardware/radio/config/SlotPortMapping;->physicalSlotId:I

    .line 4453
    aget-object v2, v0, v2

    .line 4454
    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getPhysicalSlotIndex()I

    move-result v3

    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getPortIndex()I

    move-result v1

    .line 4453
    invoke-static {v3, v1}, Lcom/android/internal/telephony/uicc/PortUtils;->convertToHalPortIndex(II)I

    move-result v1

    iput v1, v2, Landroid/hardware/radio/config/SlotPortMapping;->portId:I

    goto :goto_a

    :cond_38
    return-object v0
.end method

.method public static blacklist convertSlotMappingToList(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 4462
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 4463
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/UiccSlotMapping;

    .line 4464
    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getLogicalSlotIndex()I

    move-result v2

    invoke-virtual {v1}, Landroid/telephony/UiccSlotMapping;->getPhysicalSlotIndex()I

    move-result v1

    aput v1, v0, v2

    goto :goto_a

    .line 4466
    :cond_21
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist convertSrvccCallRingbackToneType(I)I
    .registers 4

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    return v0

    .line 5682
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal ringback tone type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    return v0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertSrvccCallSubState(I)I
    .registers 4

    if-eqz p0, :cond_1d

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    .line 5663
    :cond_6
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal substate "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertSrvccCallType(I)I
    .registers 4

    if-eqz p0, :cond_1d

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    .line 5627
    :cond_6
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "illegal call type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertToCensoredTerminalResponse(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1454
    :try_start_0
    invoke-static {p0}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_57

    const/4 v1, 0x0

    .line 1456
    invoke-static {v0, v1}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->decodeMany([BI)Ljava/util/List;

    move-result-object v0

    .line 1458
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/cat/ComprehensionTlv;

    .line 1461
    sget-object v3, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->TEXT_STRING:Lcom/android/internal/telephony/cat/ComprehensionTlvTag;

    invoke-virtual {v3}, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->value()I

    move-result v3

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getTag()I

    move-result v4

    if-ne v3, v4, :cond_4c

    .line 1462
    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v3

    .line 1463
    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v4

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v5

    add-int/2addr v4, v5

    .line 1462
    invoke-static {v3, v1, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 1464
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1465
    invoke-static {v1}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "********"

    .line 1464
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1469
    :cond_4c
    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v2
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_54} :catch_56

    add-int/2addr v1, v2

    goto :goto_f

    :catch_56
    const/4 p0, 0x0

    :cond_57
    return-object p0
.end method

.method public static blacklist convertToDataProfile(Landroid/hardware/radio/data/DataProfileInfo;)Landroid/telephony/data/DataProfile;
    .registers 5

    .line 1023
    new-instance v0, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {v0}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    iget-object v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->apn:Ljava/lang/String;

    .line 1024
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->apn:Ljava/lang/String;

    .line 1025
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->supportedApnTypesBitmap:I

    .line 1026
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->authType:I

    .line 1027
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setAuthType(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->maxConnsTime:I

    .line 1028
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMaxConnsTime(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->maxConns:I

    .line 1029
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMaxConns(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->waitTime:I

    .line 1030
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setWaitTime(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->enabled:Z

    .line 1031
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->persistent:Z

    .line 1032
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setModemCognitive(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->mtuV4:I

    .line 1033
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMtuV4(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->mtuV6:I

    .line 1034
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMtuV6(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->bearerBitmap:I

    .line 1035
    invoke-static {v1}, Landroid/telephony/ServiceState;->convertBearerBitmaskToNetworkTypeBitmask(I)I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setNetworkTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->profileId:I

    .line 1037
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProfileId(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->password:Ljava/lang/String;

    .line 1038
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setPassword(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->protocol:I

    .line 1039
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->roamingProtocol:I

    .line 1040
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->user:Ljava/lang/String;

    .line 1041
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setUser(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->alwaysOn:Z

    .line 1042
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setAlwaysOn(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    iget v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->infrastructureBitmap:I

    .line 1043
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setInfrastructureBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 1044
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting$Builder;->build()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 1048
    :try_start_81
    iget-object v1, p0, Landroid/hardware/radio/data/DataProfileInfo;->trafficDescriptor:Landroid/hardware/radio/data/TrafficDescriptor;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertHalTrafficDescriptor(Landroid/hardware/radio/data/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object v1
    :try_end_87
    .catch Ljava/lang/IllegalArgumentException; {:try_start_81 .. :try_end_87} :catch_88

    goto :goto_9e

    :catch_88
    move-exception v1

    .line 1050
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "convertToDataProfile: Failed to convert traffic descriptor. e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1054
    :goto_9e
    new-instance v2, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v2}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    iget v3, p0, Landroid/hardware/radio/data/DataProfileInfo;->type:I

    .line 1055
    invoke-virtual {v2, v3}, Landroid/telephony/data/DataProfile$Builder;->setType(I)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v2

    iget-boolean p0, p0, Landroid/hardware/radio/data/DataProfileInfo;->preferred:Z

    .line 1056
    invoke-virtual {v2, p0}, Landroid/telephony/data/DataProfile$Builder;->setPreferred(Z)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    .line 1057
    invoke-virtual {p0, v1}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    .line 1058
    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object p0

    .line 1059
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist convertToDriverCall(Landroid/hardware/radio/voice/Call;)Lcom/android/internal/telephony/DriverCall;
    .registers 5

    .line 3963
    new-instance v0, Lcom/android/internal/telephony/DriverCall;

    invoke-direct {v0}, Lcom/android/internal/telephony/DriverCall;-><init>()V

    .line 3964
    iget v1, p0, Landroid/hardware/radio/voice/Call;->state:I

    invoke-static {v1}, Lcom/android/internal/telephony/DriverCall;->stateFromCLCC(I)Lcom/android/internal/telephony/DriverCall$State;

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/DriverCall;->state:Lcom/android/internal/telephony/DriverCall$State;

    .line 3965
    iget v1, p0, Landroid/hardware/radio/voice/Call;->index:I

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->index:I

    .line 3966
    iget v1, p0, Landroid/hardware/radio/voice/Call;->toa:I

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->TOA:I

    .line 3967
    iget-boolean v1, p0, Landroid/hardware/radio/voice/Call;->isMpty:Z

    iput-boolean v1, v0, Lcom/android/internal/telephony/DriverCall;->isMpty:Z

    .line 3968
    iget-boolean v1, p0, Landroid/hardware/radio/voice/Call;->isMT:Z

    iput-boolean v1, v0, Lcom/android/internal/telephony/DriverCall;->isMT:Z

    .line 3969
    iget-byte v1, p0, Landroid/hardware/radio/voice/Call;->als:B

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->als:I

    .line 3970
    iget-boolean v1, p0, Landroid/hardware/radio/voice/Call;->isVoice:Z

    iput-boolean v1, v0, Lcom/android/internal/telephony/DriverCall;->isVoice:Z

    .line 3971
    iget-boolean v1, p0, Landroid/hardware/radio/voice/Call;->isVoicePrivacy:Z

    iput-boolean v1, v0, Lcom/android/internal/telephony/DriverCall;->isVoicePrivacy:Z

    .line 3972
    iget-object v1, p0, Landroid/hardware/radio/voice/Call;->number:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    .line 3973
    iget v1, p0, Landroid/hardware/radio/voice/Call;->numberPresentation:I

    invoke-static {v1}, Lcom/android/internal/telephony/DriverCall;->presentationFromCLIP(I)I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->numberPresentation:I

    .line 3974
    iget-object v1, p0, Landroid/hardware/radio/voice/Call;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/internal/telephony/DriverCall;->name:Ljava/lang/String;

    .line 3975
    iget v1, p0, Landroid/hardware/radio/voice/Call;->namePresentation:I

    invoke-static {v1}, Lcom/android/internal/telephony/DriverCall;->presentationFromCLIP(I)I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->namePresentation:I

    .line 3976
    iget-object v1, p0, Landroid/hardware/radio/voice/Call;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    array-length v1, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_7e

    .line 3977
    new-instance v1, Lcom/android/internal/telephony/UUSInfo;

    invoke-direct {v1}, Lcom/android/internal/telephony/UUSInfo;-><init>()V

    iput-object v1, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    .line 3978
    iget-object v2, p0, Landroid/hardware/radio/voice/Call;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    iget v2, v2, Landroid/hardware/radio/voice/UusInfo;->uusType:I

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/UUSInfo;->setType(I)V

    .line 3979
    iget-object v1, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    iget-object v2, p0, Landroid/hardware/radio/voice/Call;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    aget-object v2, v2, v3

    iget v2, v2, Landroid/hardware/radio/voice/UusInfo;->uusDcs:I

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/UUSInfo;->setDcs(I)V

    .line 3980
    iget-object v1, p0, Landroid/hardware/radio/voice/Call;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    aget-object v1, v1, v3

    iget-object v1, v1, Landroid/hardware/radio/voice/UusInfo;->uusData:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7e

    .line 3981
    iget-object v1, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    iget-object v2, p0, Landroid/hardware/radio/voice/Call;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    aget-object v2, v2, v3

    iget-object v2, v2, Landroid/hardware/radio/voice/UusInfo;->uusData:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/UUSInfo;->setUserData([B)V

    .line 3985
    :cond_7e
    iget-object v1, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    iget v2, v0, Lcom/android/internal/telephony/DriverCall;->TOA:I

    invoke-static {v1, v2}, Landroid/telephony/PhoneNumberUtils;->stringFromStringAndTOA(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    .line 3986
    iget v1, p0, Landroid/hardware/radio/voice/Call;->audioQuality:I

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->audioQuality:I

    .line 3987
    iget-object p0, p0, Landroid/hardware/radio/voice/Call;->forwardedNumber:Ljava/lang/String;

    iput-object p0, v0, Lcom/android/internal/telephony/DriverCall;->forwardedNumber:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist convertToDriverCall(Ljava/lang/Object;)Lcom/android/internal/telephony/DriverCall;
    .registers 8

    .line 3906
    new-instance v0, Lcom/android/internal/telephony/DriverCall;

    invoke-direct {v0}, Lcom/android/internal/telephony/DriverCall;-><init>()V

    .line 3910
    instance-of v1, p0, Landroid/hardware/radio/V1_6/Call;

    if-eqz v1, :cond_10

    .line 3911
    check-cast p0, Landroid/hardware/radio/V1_6/Call;

    .line 3912
    iget-object v1, p0, Landroid/hardware/radio/V1_6/Call;->base:Landroid/hardware/radio/V1_2/Call;

    .line 3913
    iget-object v2, v1, Landroid/hardware/radio/V1_2/Call;->base:Landroid/hardware/radio/V1_0/Call;

    goto :goto_20

    .line 3914
    :cond_10
    instance-of v1, p0, Landroid/hardware/radio/V1_2/Call;

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    .line 3916
    move-object v1, p0

    check-cast v1, Landroid/hardware/radio/V1_2/Call;

    .line 3917
    iget-object p0, v1, Landroid/hardware/radio/V1_2/Call;->base:Landroid/hardware/radio/V1_0/Call;

    move-object v6, v2

    move-object v2, p0

    move-object p0, v6

    goto :goto_20

    :cond_1e
    move-object p0, v2

    move-object v1, p0

    :goto_20
    if-eqz v2, :cond_b8

    .line 3924
    iget v3, v2, Landroid/hardware/radio/V1_0/Call;->state:I

    invoke-static {v3}, Lcom/android/internal/telephony/DriverCall;->stateFromCLCC(I)Lcom/android/internal/telephony/DriverCall$State;

    move-result-object v3

    iput-object v3, v0, Lcom/android/internal/telephony/DriverCall;->state:Lcom/android/internal/telephony/DriverCall$State;

    .line 3925
    iget v3, v2, Landroid/hardware/radio/V1_0/Call;->index:I

    iput v3, v0, Lcom/android/internal/telephony/DriverCall;->index:I

    .line 3926
    iget v3, v2, Landroid/hardware/radio/V1_0/Call;->toa:I

    iput v3, v0, Lcom/android/internal/telephony/DriverCall;->TOA:I

    .line 3927
    iget-boolean v3, v2, Landroid/hardware/radio/V1_0/Call;->isMpty:Z

    iput-boolean v3, v0, Lcom/android/internal/telephony/DriverCall;->isMpty:Z

    .line 3928
    iget-boolean v3, v2, Landroid/hardware/radio/V1_0/Call;->isMT:Z

    iput-boolean v3, v0, Lcom/android/internal/telephony/DriverCall;->isMT:Z

    .line 3929
    iget-byte v3, v2, Landroid/hardware/radio/V1_0/Call;->als:B

    iput v3, v0, Lcom/android/internal/telephony/DriverCall;->als:I

    .line 3930
    iget-boolean v3, v2, Landroid/hardware/radio/V1_0/Call;->isVoice:Z

    iput-boolean v3, v0, Lcom/android/internal/telephony/DriverCall;->isVoice:Z

    .line 3931
    iget-boolean v3, v2, Landroid/hardware/radio/V1_0/Call;->isVoicePrivacy:Z

    iput-boolean v3, v0, Lcom/android/internal/telephony/DriverCall;->isVoicePrivacy:Z

    .line 3932
    iget-object v3, v2, Landroid/hardware/radio/V1_0/Call;->number:Ljava/lang/String;

    iput-object v3, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    .line 3933
    iget v3, v2, Landroid/hardware/radio/V1_0/Call;->numberPresentation:I

    invoke-static {v3}, Lcom/android/internal/telephony/DriverCall;->presentationFromCLIP(I)I

    move-result v3

    iput v3, v0, Lcom/android/internal/telephony/DriverCall;->numberPresentation:I

    .line 3934
    iget-object v3, v2, Landroid/hardware/radio/V1_0/Call;->name:Ljava/lang/String;

    iput-object v3, v0, Lcom/android/internal/telephony/DriverCall;->name:Ljava/lang/String;

    .line 3935
    iget v3, v2, Landroid/hardware/radio/V1_0/Call;->namePresentation:I

    invoke-static {v3}, Lcom/android/internal/telephony/DriverCall;->presentationFromCLIP(I)I

    move-result v3

    iput v3, v0, Lcom/android/internal/telephony/DriverCall;->namePresentation:I

    .line 3936
    iget-object v3, v2, Landroid/hardware/radio/V1_0/Call;->uusInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_ae

    .line 3937
    new-instance v3, Lcom/android/internal/telephony/UUSInfo;

    invoke-direct {v3}, Lcom/android/internal/telephony/UUSInfo;-><init>()V

    iput-object v3, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    .line 3938
    iget-object v4, v2, Landroid/hardware/radio/V1_0/Call;->uusInfo:Ljava/util/ArrayList;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/V1_0/UusInfo;

    iget v4, v4, Landroid/hardware/radio/V1_0/UusInfo;->uusType:I

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/UUSInfo;->setType(I)V

    .line 3939
    iget-object v3, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    iget-object v4, v2, Landroid/hardware/radio/V1_0/Call;->uusInfo:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/V1_0/UusInfo;

    iget v4, v4, Landroid/hardware/radio/V1_0/UusInfo;->uusDcs:I

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/UUSInfo;->setDcs(I)V

    .line 3940
    iget-object v3, v2, Landroid/hardware/radio/V1_0/Call;->uusInfo:Ljava/util/ArrayList;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/radio/V1_0/UusInfo;

    iget-object v3, v3, Landroid/hardware/radio/V1_0/UusInfo;->uusData:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ae

    .line 3941
    iget-object v2, v2, Landroid/hardware/radio/V1_0/Call;->uusInfo:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/radio/V1_0/UusInfo;

    iget-object v2, v2, Landroid/hardware/radio/V1_0/UusInfo;->uusData:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 3942
    iget-object v3, v0, Lcom/android/internal/telephony/DriverCall;->uusInfo:Lcom/android/internal/telephony/UUSInfo;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/UUSInfo;->setUserData([B)V

    .line 3946
    :cond_ae
    iget-object v2, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    iget v3, v0, Lcom/android/internal/telephony/DriverCall;->TOA:I

    invoke-static {v2, v3}, Landroid/telephony/PhoneNumberUtils;->stringFromStringAndTOA(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/android/internal/telephony/DriverCall;->number:Ljava/lang/String;

    :cond_b8
    if-eqz v1, :cond_be

    .line 3949
    iget v1, v1, Landroid/hardware/radio/V1_2/Call;->audioQuality:I

    iput v1, v0, Lcom/android/internal/telephony/DriverCall;->audioQuality:I

    :cond_be
    if-eqz p0, :cond_c4

    .line 3952
    iget-object p0, p0, Landroid/hardware/radio/V1_6/Call;->forwardedNumber:Ljava/lang/String;

    iput-object p0, v0, Lcom/android/internal/telephony/DriverCall;->forwardedNumber:Ljava/lang/String;

    :cond_c4
    return-object v0
.end method

.method public static blacklist convertToHalAccessNetwork(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_12

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x6

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x4

    return p0

    :pswitch_b
    const/4 p0, 0x3

    return p0

    :pswitch_d
    const/4 p0, 0x2

    return p0

    :pswitch_f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist convertToHalAccessNetworkAidl(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_12

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x6

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x4

    return p0

    :pswitch_b
    const/4 p0, 0x3

    return p0

    :pswitch_d
    const/4 p0, 0x2

    return p0

    :pswitch_f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist convertToHalCarrierRestrictionList(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/carrier/CarrierIdentifier;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Landroid/hardware/radio/V1_0/Carrier;",
            ">;"
        }
    .end annotation

    .line 1886
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1887
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/carrier/CarrierIdentifier;

    .line 1888
    new-instance v2, Landroid/hardware/radio/V1_0/Carrier;

    invoke-direct {v2}, Landroid/hardware/radio/V1_0/Carrier;-><init>()V

    .line 1889
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getMcc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_0/Carrier;->mcc:Ljava/lang/String;

    .line 1890
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getMnc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_0/Carrier;->mnc:Ljava/lang/String;

    .line 1893
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getSpn()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3e

    .line 1895
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getSpn()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    goto :goto_70

    .line 1896
    :cond_3e
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4e

    .line 1898
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getImsi()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    goto :goto_70

    .line 1899
    :cond_4e
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getGid1()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5e

    .line 1901
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getGid1()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    goto :goto_70

    .line 1902
    :cond_5e
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getGid2()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6e

    .line 1904
    invoke-virtual {v1}, Landroid/service/carrier/CarrierIdentifier;->getGid2()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    goto :goto_70

    :cond_6e
    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 1906
    :goto_70
    iput v3, v2, Landroid/hardware/radio/V1_0/Carrier;->matchType:I

    .line 1907
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Landroid/hardware/radio/V1_0/Carrier;->matchData:Ljava/lang/String;

    .line 1908
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_7c
    return-object v0
.end method

.method public static blacklist convertToHalCarrierRestrictionListAidl(Ljava/util/List;)[Landroid/hardware/radio/sim/Carrier;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/carrier/CarrierIdentifier;",
            ">;)[",
            "Landroid/hardware/radio/sim/Carrier;"
        }
    .end annotation

    .line 1921
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/hardware/radio/sim/Carrier;

    const/4 v1, 0x0

    move v2, v1

    .line 1922
    :goto_8
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7c

    .line 1923
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/carrier/CarrierIdentifier;

    .line 1924
    new-instance v4, Landroid/hardware/radio/sim/Carrier;

    invoke-direct {v4}, Landroid/hardware/radio/sim/Carrier;-><init>()V

    .line 1925
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getMcc()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/sim/Carrier;->mcc:Ljava/lang/String;

    .line 1926
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getMnc()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/sim/Carrier;->mnc:Ljava/lang/String;

    .line 1929
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getSpn()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 1931
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getSpn()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    goto :goto_6f

    .line 1932
    :cond_3d
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getImsi()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4d

    .line 1934
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getImsi()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    goto :goto_6f

    .line 1935
    :cond_4d
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getGid1()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5d

    .line 1937
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getGid1()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    goto :goto_6f

    .line 1938
    :cond_5d
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getGid2()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6d

    .line 1940
    invoke-virtual {v3}, Landroid/service/carrier/CarrierIdentifier;->getGid2()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    goto :goto_6f

    :cond_6d
    const/4 v3, 0x0

    move v5, v1

    .line 1942
    :goto_6f
    iput v5, v4, Landroid/hardware/radio/sim/Carrier;->matchType:I

    .line 1943
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Landroid/hardware/radio/sim/Carrier;->matchData:Ljava/lang/String;

    .line 1944
    aput-object v4, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_7c
    return-object v0
.end method

.method public static blacklist convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;
    .registers 8

    .line 644
    new-instance v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/CdmaSmsMessage;-><init>()V

    .line 649
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 650
    new-instance p0, Ljava/io/DataInputStream;

    invoke-direct {p0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 653
    :try_start_f
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->teleserviceId:I

    .line 654
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    int-to-byte v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_20

    move v1, v3

    goto :goto_21

    :cond_20
    move v1, v2

    :goto_21
    iput-boolean v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->isServicePresent:Z

    .line 655
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->serviceCategory:I

    .line 656
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->digitMode:I

    .line 657
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberMode:I

    .line 658
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberType:I

    .line 659
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->numberPlan:I

    .line 660
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    int-to-byte v1, v1

    move v4, v2

    :goto_4f
    if-ge v4, v1, :cond_63

    .line 662
    iget-object v5, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->address:Landroid/hardware/radio/V1_0/CdmaSmsAddress;

    iget-object v5, v5, Landroid/hardware/radio/V1_0/CdmaSmsAddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4f

    .line 664
    :cond_63
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->subaddressType:I

    .line 665
    iget-object v1, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    int-to-byte v4, v4

    if-ne v4, v3, :cond_75

    goto :goto_76

    :cond_75
    move v3, v2

    :goto_76
    iput-boolean v3, v1, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->odd:Z

    .line 666
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    int-to-byte v1, v1

    move v3, v2

    :goto_7e
    if-ge v3, v1, :cond_92

    .line 668
    iget-object v4, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;

    iget-object v4, v4, Landroid/hardware/radio/V1_0/CdmaSmsSubaddress;->digits:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_7e

    .line 671
    :cond_92
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    :goto_96
    if-ge v2, v1, :cond_a8

    .line 673
    iget-object v3, v0, Landroid/hardware/radio/V1_0/CdmaSmsMessage;->bearerData:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a5
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_a5} :catch_a8

    add-int/lit8 v2, v2, 0x1

    goto :goto_96

    :catch_a8
    :cond_a8
    return-object v0
.end method

.method public static blacklist convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;
    .registers 8

    .line 687
    new-instance v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/CdmaSmsMessage;-><init>()V

    .line 689
    new-instance v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;

    invoke-direct {v1}, Landroid/hardware/radio/messaging/CdmaSmsAddress;-><init>()V

    iput-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    .line 690
    new-instance v1, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    invoke-direct {v1}, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;-><init>()V

    iput-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    .line 694
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 695
    new-instance p0, Ljava/io/DataInputStream;

    invoke-direct {p0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 698
    :try_start_1d
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->teleserviceId:I

    .line 699
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    int-to-byte v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2e

    move v1, v3

    goto :goto_2f

    :cond_2e
    move v1, v2

    :goto_2f
    iput-boolean v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->isServicePresent:Z

    .line 700
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->serviceCategory:I

    .line 701
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;->digitMode:I

    .line 702
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    .line 703
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    if-ne v4, v3, :cond_49

    move v4, v3

    goto :goto_4a

    :cond_49
    move v4, v2

    :goto_4a
    iput-boolean v4, v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;->isNumberModeDataNetwork:Z

    .line 704
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;->numberType:I

    .line 705
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;->numberPlan:I

    .line 706
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    int-to-byte v1, v1

    .line 707
    new-array v4, v1, [B

    move v5, v2

    :goto_64
    if-ge v5, v1, :cond_6f

    .line 709
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_64

    .line 711
    :cond_6f
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->address:Landroid/hardware/radio/messaging/CdmaSmsAddress;

    iput-object v4, v1, Landroid/hardware/radio/messaging/CdmaSmsAddress;->digits:[B

    .line 712
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    iput v4, v1, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->subaddressType:I

    .line 713
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v4

    int-to-byte v4, v4

    if-ne v4, v3, :cond_85

    goto :goto_86

    :cond_85
    move v3, v2

    :goto_86
    iput-boolean v3, v1, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->odd:Z

    .line 714
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    int-to-byte v1, v1

    .line 715
    new-array v3, v1, [B

    move v4, v2

    :goto_90
    if-ge v4, v1, :cond_9b

    .line 717
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    aput-byte v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_90

    .line 719
    :cond_9b
    iget-object v1, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->subAddress:Landroid/hardware/radio/messaging/CdmaSmsSubaddress;

    iput-object v3, v1, Landroid/hardware/radio/messaging/CdmaSmsSubaddress;->digits:[B

    .line 721
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result v1

    .line 722
    new-array v3, v1, [B

    :goto_a5
    if-ge v2, v1, :cond_b0

    .line 724
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_a5

    .line 726
    :cond_b0
    iput-object v3, v0, Landroid/hardware/radio/messaging/CdmaSmsMessage;->bearerData:[B
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_b2} :catch_b2

    :catch_b2
    return-object v0
.end method

.method public static blacklist convertToHalDataProfile(Landroid/telephony/data/DataProfile;)Landroid/hardware/radio/data/DataProfileInfo;
    .registers 4
    .param p0    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 977
    :cond_4
    new-instance v0, Landroid/hardware/radio/data/DataProfileInfo;

    invoke-direct {v0}, Landroid/hardware/radio/data/DataProfileInfo;-><init>()V

    .line 980
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApn()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->apn:Ljava/lang/String;

    .line 981
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->protocol:I

    .line 982
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getRoamingProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->roamingProtocol:I

    .line 983
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getAuthType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->authType:I

    .line 984
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getUserName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->user:Ljava/lang/String;

    .line 985
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->password:Ljava/lang/String;

    .line 986
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->type:I

    .line 987
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnectionsTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->maxConnsTime:I

    .line 988
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnections()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->maxConns:I

    .line 989
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getWaitTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->waitTime:I

    .line 990
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isEnabled()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->enabled:Z

    .line 991
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getSupportedApnTypesBitmask()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->supportedApnTypesBitmap:I

    .line 995
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getBearerBitmask()I

    move-result v1

    .line 994
    invoke-static {v1}, Landroid/telephony/ServiceState;->convertNetworkTypeBitmaskToBearerBitmask(I)I

    move-result v1

    const/4 v2, 0x1

    shl-int/2addr v1, v2

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->bearerBitmap:I

    .line 996
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMtuV4()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->mtuV4:I

    .line 997
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMtuV6()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->mtuV6:I

    .line 998
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPersistent()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->persistent:Z

    .line 999
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPreferred()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->preferred:Z

    const/4 v1, 0x0

    .line 1000
    iput-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->alwaysOn:Z

    .line 1001
    iput v2, v0, Landroid/hardware/radio/data/DataProfileInfo;->infrastructureBitmap:I

    .line 1003
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    if-eqz v1, :cond_9c

    .line 1004
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->isAlwaysOn()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->alwaysOn:Z

    .line 1005
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getInfrastructureBitmask()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->infrastructureBitmap:I

    .line 1007
    :cond_9c
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertToHalTrafficDescriptorAidl(Landroid/telephony/data/TrafficDescriptor;)Landroid/hardware/radio/data/TrafficDescriptor;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->trafficDescriptor:Landroid/hardware/radio/data/TrafficDescriptor;

    .line 1010
    iget-boolean v1, v0, Landroid/hardware/radio/data/DataProfileInfo;->persistent:Z

    if-eqz v1, :cond_af

    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProfileId()I

    move-result p0

    goto :goto_b0

    :cond_af
    const/4 p0, -0x1

    .line 1011
    :goto_b0
    iput p0, v0, Landroid/hardware/radio/data/DataProfileInfo;->profileId:I

    return-object v0
.end method

.method public static blacklist convertToHalDataProfile14(Landroid/telephony/data/DataProfile;)Landroid/hardware/radio/V1_4/DataProfileInfo;
    .registers 3

    .line 899
    new-instance v0, Landroid/hardware/radio/V1_4/DataProfileInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_4/DataProfileInfo;-><init>()V

    .line 902
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApn()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->apn:Ljava/lang/String;

    .line 903
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->protocol:I

    .line 904
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getRoamingProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->roamingProtocol:I

    .line 905
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getAuthType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->authType:I

    .line 906
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getUserName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->user:Ljava/lang/String;

    .line 907
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->password:Ljava/lang/String;

    .line 908
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->type:I

    .line 909
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnectionsTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->maxConnsTime:I

    .line 910
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnections()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->maxConns:I

    .line 911
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getWaitTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->waitTime:I

    .line 912
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isEnabled()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->enabled:Z

    .line 913
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getSupportedApnTypesBitmask()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->supportedApnTypesBitmap:I

    .line 918
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getBearerBitmask()I

    move-result v1

    .line 917
    invoke-static {v1}, Landroid/telephony/ServiceState;->convertNetworkTypeBitmaskToBearerBitmask(I)I

    move-result v1

    shl-int/lit8 v1, v1, 0x1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->bearerBitmap:I

    .line 919
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMtuV4()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->mtu:I

    .line 920
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPersistent()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->persistent:Z

    .line 921
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPreferred()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->preferred:Z

    .line 924
    iget-boolean v1, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->persistent:Z

    if-eqz v1, :cond_7c

    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProfileId()I

    move-result p0

    goto :goto_7d

    :cond_7c
    const/4 p0, -0x1

    .line 925
    :goto_7d
    iput p0, v0, Landroid/hardware/radio/V1_4/DataProfileInfo;->profileId:I

    return-object v0
.end method

.method public static blacklist convertToHalDataProfile15(Landroid/telephony/data/DataProfile;)Landroid/hardware/radio/V1_5/DataProfileInfo;
    .registers 3

    .line 937
    new-instance v0, Landroid/hardware/radio/V1_5/DataProfileInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_5/DataProfileInfo;-><init>()V

    .line 940
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getApn()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->apn:Ljava/lang/String;

    .line 941
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->protocol:I

    .line 942
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getRoamingProtocolType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->roamingProtocol:I

    .line 943
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getAuthType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->authType:I

    .line 944
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getUserName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->user:Ljava/lang/String;

    .line 945
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->password:Ljava/lang/String;

    .line 946
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->type:I

    .line 947
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnectionsTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->maxConnsTime:I

    .line 948
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMaxConnections()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->maxConns:I

    .line 949
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getWaitTime()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->waitTime:I

    .line 950
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isEnabled()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->enabled:Z

    .line 951
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getSupportedApnTypesBitmask()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->supportedApnTypesBitmap:I

    .line 956
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getBearerBitmask()I

    move-result v1

    .line 955
    invoke-static {v1}, Landroid/telephony/ServiceState;->convertNetworkTypeBitmaskToBearerBitmask(I)I

    move-result v1

    shl-int/lit8 v1, v1, 0x1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->bearerBitmap:I

    .line 957
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMtuV4()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->mtuV4:I

    .line 958
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getMtuV6()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->mtuV6:I

    .line 959
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPersistent()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->persistent:Z

    .line 960
    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->isPreferred()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->preferred:Z

    .line 963
    iget-boolean v1, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->persistent:Z

    if-eqz v1, :cond_82

    invoke-virtual {p0}, Landroid/telephony/data/DataProfile;->getProfileId()I

    move-result p0

    goto :goto_83

    :cond_82
    const/4 p0, -0x1

    .line 964
    :goto_83
    iput p0, v0, Landroid/hardware/radio/V1_5/DataProfileInfo;->profileId:I

    return-object v0
.end method

.method public static blacklist convertToHalDial(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/V1_0/Dial;
    .registers 4

    .line 1958
    new-instance v0, Landroid/hardware/radio/V1_0/Dial;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/Dial;-><init>()V

    .line 1959
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/V1_0/Dial;->address:Ljava/lang/String;

    .line 1960
    iput p1, v0, Landroid/hardware/radio/V1_0/Dial;->clir:I

    if-eqz p2, :cond_30

    .line 1962
    new-instance p0, Landroid/hardware/radio/V1_0/UusInfo;

    invoke-direct {p0}, Landroid/hardware/radio/V1_0/UusInfo;-><init>()V

    .line 1963
    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getType()I

    move-result p1

    iput p1, p0, Landroid/hardware/radio/V1_0/UusInfo;->uusType:I

    .line 1964
    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getDcs()I

    move-result p1

    iput p1, p0, Landroid/hardware/radio/V1_0/UusInfo;->uusDcs:I

    .line 1965
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getUserData()[B

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([B)V

    iput-object p1, p0, Landroid/hardware/radio/V1_0/UusInfo;->uusData:Ljava/lang/String;

    .line 1966
    iget-object p1, v0, Landroid/hardware/radio/V1_0/Dial;->uusInfo:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    return-object v0
.end method

.method public static blacklist convertToHalDialAidl(Ljava/lang/String;ILcom/android/internal/telephony/UUSInfo;)Landroid/hardware/radio/voice/Dial;
    .registers 5

    .line 1980
    new-instance v0, Landroid/hardware/radio/voice/Dial;

    invoke-direct {v0}, Landroid/hardware/radio/voice/Dial;-><init>()V

    .line 1981
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/voice/Dial;->address:Ljava/lang/String;

    .line 1982
    iput p1, v0, Landroid/hardware/radio/voice/Dial;->clir:I

    const/4 p0, 0x0

    if-eqz p2, :cond_34

    .line 1984
    new-instance p1, Landroid/hardware/radio/voice/UusInfo;

    invoke-direct {p1}, Landroid/hardware/radio/voice/UusInfo;-><init>()V

    .line 1985
    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getType()I

    move-result v1

    iput v1, p1, Landroid/hardware/radio/voice/UusInfo;->uusType:I

    .line 1986
    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getDcs()I

    move-result v1

    iput v1, p1, Landroid/hardware/radio/voice/UusInfo;->uusDcs:I

    .line 1987
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p2}, Lcom/android/internal/telephony/UUSInfo;->getUserData()[B

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p1, Landroid/hardware/radio/voice/UusInfo;->uusData:Ljava/lang/String;

    const/4 p2, 0x1

    .line 1988
    new-array p2, p2, [Landroid/hardware/radio/voice/UusInfo;

    aput-object p1, p2, p0

    iput-object p2, v0, Landroid/hardware/radio/voice/Dial;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    goto :goto_38

    .line 1990
    :cond_34
    new-array p0, p0, [Landroid/hardware/radio/voice/UusInfo;

    iput-object p0, v0, Landroid/hardware/radio/voice/Dial;->uusInfo:[Landroid/hardware/radio/voice/UusInfo;

    :goto_38
    return-object v0
.end method

.method public static blacklist convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;
    .registers 4

    .line 615
    new-instance v0, Landroid/hardware/radio/V1_0/GsmSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/GsmSmsMessage;-><init>()V

    .line 617
    const-string v1, ""

    if-nez p0, :cond_a

    move-object p0, v1

    :cond_a
    iput-object p0, v0, Landroid/hardware/radio/V1_0/GsmSmsMessage;->smscPdu:Ljava/lang/String;

    if-nez p1, :cond_f

    move-object p1, v1

    .line 618
    :cond_f
    iput-object p1, v0, Landroid/hardware/radio/V1_0/GsmSmsMessage;->pdu:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist convertToHalGsmSmsMessageAidl(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/messaging/GsmSmsMessage;
    .registers 3

    .line 630
    new-instance v0, Landroid/hardware/radio/messaging/GsmSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/GsmSmsMessage;-><init>()V

    .line 632
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/messaging/GsmSmsMessage;->smscPdu:Ljava/lang/String;

    .line 633
    invoke-static {p1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/messaging/GsmSmsMessage;->pdu:Ljava/lang/String;

    return-object v0
.end method

.method private static blacklist convertToHalImsCallState(Lcom/android/internal/telephony/Call$State;)I
    .registers 2

    .line 5819
    sget-object v0, Lcom/android/internal/telephony/RILUtils$1;->$SwitchMap$com$android$internal$telephony$Call$State:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_1c

    const/4 p0, 0x7

    return p0

    :pswitch_d
    const/4 p0, 0x6

    return p0

    :pswitch_f
    const/4 p0, 0x5

    return p0

    :pswitch_11
    const/4 p0, 0x4

    return p0

    :pswitch_13
    const/4 p0, 0x3

    return p0

    :pswitch_15
    const/4 p0, 0x2

    return p0

    :pswitch_17
    const/4 p0, 0x1

    return p0

    :pswitch_19
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method public static blacklist convertToHalLinkProperties(Landroid/net/LinkProperties;)[Landroid/hardware/radio/data/LinkAddress;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 1233
    new-array p0, v0, [Landroid/hardware/radio/data/LinkAddress;

    return-object p0

    .line 1237
    :cond_6
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/hardware/radio/data/LinkAddress;

    .line 1238
    :goto_10
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4a

    .line 1239
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/LinkAddress;

    .line 1240
    new-instance v3, Landroid/hardware/radio/data/LinkAddress;

    invoke-direct {v3}, Landroid/hardware/radio/data/LinkAddress;-><init>()V

    .line 1242
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/hardware/radio/data/LinkAddress;->address:Ljava/lang/String;

    .line 1243
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getFlags()I

    move-result v4

    iput v4, v3, Landroid/hardware/radio/data/LinkAddress;->addressProperties:I

    .line 1244
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getDeprecationTime()J

    move-result-wide v4

    iput-wide v4, v3, Landroid/hardware/radio/data/LinkAddress;->deprecationTime:J

    .line 1245
    invoke-virtual {v2}, Landroid/net/LinkAddress;->getExpirationTime()J

    move-result-wide v4

    iput-wide v4, v3, Landroid/hardware/radio/data/LinkAddress;->expirationTime:J

    .line 1246
    aput-object v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_4a
    return-object v1
.end method

.method public static blacklist convertToHalLinkProperties15(Landroid/net/LinkProperties;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/hardware/radio/V1_5/LinkAddress;",
            ">;"
        }
    .end annotation

    .line 1210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_40

    .line 1212
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    .line 1213
    new-instance v2, Landroid/hardware/radio/V1_5/LinkAddress;

    invoke-direct {v2}, Landroid/hardware/radio/V1_5/LinkAddress;-><init>()V

    .line 1215
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_5/LinkAddress;->address:Ljava/lang/String;

    .line 1216
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getFlags()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/V1_5/LinkAddress;->properties:I

    .line 1217
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getDeprecationTime()J

    move-result-wide v3

    iput-wide v3, v2, Landroid/hardware/radio/V1_5/LinkAddress;->deprecationTime:J

    .line 1218
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getExpirationTime()J

    move-result-wide v3

    iput-wide v3, v2, Landroid/hardware/radio/V1_5/LinkAddress;->expirationTime:J

    .line 1219
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_40
    return-object v0
.end method

.method public static blacklist convertToHalPersoType(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)I
    .registers 2

    .line 452
    sget-object v0, Lcom/android/internal/telephony/RILUtils$1;->$SwitchMap$com$android$internal$telephony$uicc$IccCardApplicationStatus$PersoSubState:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_6c

    const/4 p0, 0x0

    return p0

    :pswitch_d
    const/16 p0, 0x22

    return p0

    :pswitch_10
    const/16 p0, 0x21

    return p0

    :pswitch_13
    const/16 p0, 0x20

    return p0

    :pswitch_16
    const/16 p0, 0x1f

    return p0

    :pswitch_19
    const/16 p0, 0x1e

    return p0

    :pswitch_1c
    const/16 p0, 0x1d

    return p0

    :pswitch_1f
    const/16 p0, 0x1c

    return p0

    :pswitch_22
    const/16 p0, 0x1b

    return p0

    :pswitch_25
    const/16 p0, 0x1a

    return p0

    :pswitch_28
    const/16 p0, 0x19

    return p0

    :pswitch_2b
    const/16 p0, 0x18

    return p0

    :pswitch_2e
    const/16 p0, 0x17

    return p0

    :pswitch_31
    const/16 p0, 0x16

    return p0

    :pswitch_34
    const/16 p0, 0x15

    return p0

    :pswitch_37
    const/16 p0, 0x14

    return p0

    :pswitch_3a
    const/16 p0, 0x13

    return p0

    :pswitch_3d
    const/16 p0, 0x12

    return p0

    :pswitch_40
    const/16 p0, 0x11

    return p0

    :pswitch_43
    const/16 p0, 0x10

    return p0

    :pswitch_46
    const/16 p0, 0xf

    return p0

    :pswitch_49
    const/16 p0, 0xe

    return p0

    :pswitch_4c
    const/16 p0, 0xd

    return p0

    :pswitch_4f
    const/16 p0, 0xc

    return p0

    :pswitch_52
    const/16 p0, 0xb

    return p0

    :pswitch_55
    const/16 p0, 0xa

    return p0

    :pswitch_58
    const/16 p0, 0x9

    return p0

    :pswitch_5b
    const/16 p0, 0x8

    return p0

    :pswitch_5e
    const/4 p0, 0x7

    return p0

    :pswitch_60
    const/4 p0, 0x6

    return p0

    :pswitch_62
    const/4 p0, 0x5

    return p0

    :pswitch_64
    const/4 p0, 0x4

    return p0

    :pswitch_66
    const/4 p0, 0x3

    return p0

    :pswitch_68
    const/4 p0, 0x2

    return p0

    :pswitch_6a
    const/4 p0, 0x1

    return p0

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_68
        :pswitch_66
        :pswitch_64
        :pswitch_62
        :pswitch_60
        :pswitch_5e
        :pswitch_5b
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method public static blacklist convertToHalPersoTypeAidl(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)I
    .registers 2

    .line 533
    sget-object v0, Lcom/android/internal/telephony/RILUtils$1;->$SwitchMap$com$android$internal$telephony$uicc$IccCardApplicationStatus$PersoSubState:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_6c

    const/4 p0, 0x0

    return p0

    :pswitch_d
    const/16 p0, 0x22

    return p0

    :pswitch_10
    const/16 p0, 0x21

    return p0

    :pswitch_13
    const/16 p0, 0x20

    return p0

    :pswitch_16
    const/16 p0, 0x1f

    return p0

    :pswitch_19
    const/16 p0, 0x1e

    return p0

    :pswitch_1c
    const/16 p0, 0x1d

    return p0

    :pswitch_1f
    const/16 p0, 0x1c

    return p0

    :pswitch_22
    const/16 p0, 0x1b

    return p0

    :pswitch_25
    const/16 p0, 0x1a

    return p0

    :pswitch_28
    const/16 p0, 0x19

    return p0

    :pswitch_2b
    const/16 p0, 0x18

    return p0

    :pswitch_2e
    const/16 p0, 0x17

    return p0

    :pswitch_31
    const/16 p0, 0x16

    return p0

    :pswitch_34
    const/16 p0, 0x15

    return p0

    :pswitch_37
    const/16 p0, 0x14

    return p0

    :pswitch_3a
    const/16 p0, 0x13

    return p0

    :pswitch_3d
    const/16 p0, 0x12

    return p0

    :pswitch_40
    const/16 p0, 0x11

    return p0

    :pswitch_43
    const/16 p0, 0x10

    return p0

    :pswitch_46
    const/16 p0, 0xf

    return p0

    :pswitch_49
    const/16 p0, 0xe

    return p0

    :pswitch_4c
    const/16 p0, 0xd

    return p0

    :pswitch_4f
    const/16 p0, 0xc

    return p0

    :pswitch_52
    const/16 p0, 0xb

    return p0

    :pswitch_55
    const/16 p0, 0xa

    return p0

    :pswitch_58
    const/16 p0, 0x9

    return p0

    :pswitch_5b
    const/16 p0, 0x8

    return p0

    :pswitch_5e
    const/4 p0, 0x7

    return p0

    :pswitch_60
    const/4 p0, 0x6

    return p0

    :pswitch_62
    const/4 p0, 0x5

    return p0

    :pswitch_64
    const/4 p0, 0x4

    return p0

    :pswitch_66
    const/4 p0, 0x3

    return p0

    :pswitch_68
    const/4 p0, 0x2

    return p0

    :pswitch_6a
    const/4 p0, 0x1

    return p0

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_68
        :pswitch_66
        :pswitch_64
        :pswitch_62
        :pswitch_60
        :pswitch_5e
        :pswitch_5b
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method public static blacklist convertToHalPhonebookRecordInfo(Lcom/android/internal/telephony/uicc/SimPhonebookRecord;)Landroid/hardware/radio/V1_6/PhonebookRecordInfo;
    .registers 1

    if-eqz p0, :cond_7

    .line 4340
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;->toPhonebookRecordInfo()Landroid/hardware/radio/V1_6/PhonebookRecordInfo;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static blacklist convertToHalPhonebookRecordInfoAidl(Lcom/android/internal/telephony/uicc/SimPhonebookRecord;)Landroid/hardware/radio/sim/PhonebookRecordInfo;
    .registers 1

    if-eqz p0, :cond_7

    .line 4353
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/SimPhonebookRecord;->toPhonebookRecordInfoAidl()Landroid/hardware/radio/sim/PhonebookRecordInfo;

    move-result-object p0

    return-object p0

    .line 4355
    :cond_7
    new-instance p0, Landroid/hardware/radio/sim/PhonebookRecordInfo;

    invoke-direct {p0}, Landroid/hardware/radio/sim/PhonebookRecordInfo;-><init>()V

    return-object p0
.end method

.method public static blacklist convertToHalRadioAccessFamily(I)I
    .registers 7

    .line 0
    int-to-long v0, p0

    const-wide/32 v2, 0x8000

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_e

    const/high16 p0, 0x10000

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    const-wide/16 v2, 0x1

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_18

    or-int/lit8 p0, p0, 0x2

    :cond_18
    const-wide/16 v2, 0x2

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    or-int/lit8 p0, p0, 0x4

    :cond_21
    const-wide/16 v2, 0x8

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2a

    or-int/lit8 p0, p0, 0x10

    :cond_2a
    const-wide/16 v2, 0x40

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_33

    or-int/lit8 p0, p0, 0x40

    :cond_33
    const-wide/16 v2, 0x10

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3c

    or-int/lit16 p0, p0, 0x80

    :cond_3c
    const-wide/16 v2, 0x20

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_45

    or-int/lit16 p0, p0, 0x100

    :cond_45
    const-wide/16 v2, 0x800

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4e

    or-int/lit16 p0, p0, 0x1000

    :cond_4e
    const-wide/16 v2, 0x2000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_57

    or-int/lit16 p0, p0, 0x2000

    :cond_57
    const-wide/16 v2, 0x100

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_60

    or-int/lit16 p0, p0, 0x400

    :cond_60
    const-wide/16 v2, 0x80

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_69

    or-int/lit16 p0, p0, 0x200

    :cond_69
    const-wide/16 v2, 0x200

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_72

    or-int/lit16 p0, p0, 0x800

    :cond_72
    const-wide/16 v2, 0x4000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_7d

    const v2, 0x8000

    or-int/2addr p0, v2

    :cond_7d
    const-wide/16 v2, 0x4

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_86

    or-int/lit8 p0, p0, 0x8

    :cond_86
    const-wide/32 v2, 0x10000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_91

    const/high16 v2, 0x20000

    or-int/2addr p0, v2

    :cond_91
    const-wide/32 v2, 0x20000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_9c

    const/high16 v2, 0x40000

    or-int/2addr p0, v2

    :cond_9c
    const-wide/16 v2, 0x1000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_a5

    or-int/lit16 p0, p0, 0x4000

    :cond_a5
    const-wide/32 v2, 0x40000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_b0

    const/high16 v2, 0x80000

    or-int/2addr p0, v2

    :cond_b0
    const-wide/32 v2, 0x80000

    and-long/2addr v0, v2

    cmp-long v0, v0, v4

    if-eqz v0, :cond_bb

    const/high16 v0, 0x100000

    or-int/2addr p0, v0

    :cond_bb
    if-nez p0, :cond_be

    const/4 p0, 0x1

    :cond_be
    return p0
.end method

.method public static blacklist convertToHalRadioAccessFamilyAidl(I)I
    .registers 7

    .line 0
    int-to-long v0, p0

    const-wide/32 v2, 0x8000

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_e

    const/high16 p0, 0x10000

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    const-wide/16 v2, 0x1

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_18

    or-int/lit8 p0, p0, 0x2

    :cond_18
    const-wide/16 v2, 0x2

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    or-int/lit8 p0, p0, 0x4

    :cond_21
    const-wide/16 v2, 0x8

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2a

    or-int/lit8 p0, p0, 0x10

    :cond_2a
    const-wide/16 v2, 0x40

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_33

    or-int/lit8 p0, p0, 0x40

    :cond_33
    const-wide/16 v2, 0x10

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3c

    or-int/lit16 p0, p0, 0x80

    :cond_3c
    const-wide/16 v2, 0x20

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_45

    or-int/lit16 p0, p0, 0x100

    :cond_45
    const-wide/16 v2, 0x800

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4e

    or-int/lit16 p0, p0, 0x1000

    :cond_4e
    const-wide/16 v2, 0x2000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_57

    or-int/lit16 p0, p0, 0x2000

    :cond_57
    const-wide/16 v2, 0x100

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_60

    or-int/lit16 p0, p0, 0x400

    :cond_60
    const-wide/16 v2, 0x80

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_69

    or-int/lit16 p0, p0, 0x200

    :cond_69
    const-wide/16 v2, 0x200

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_72

    or-int/lit16 p0, p0, 0x800

    :cond_72
    const-wide/16 v2, 0x4000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_7d

    const v2, 0x8000

    or-int/2addr p0, v2

    :cond_7d
    const-wide/16 v2, 0x4

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_86

    or-int/lit8 p0, p0, 0x8

    :cond_86
    const-wide/32 v2, 0x10000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_91

    const/high16 v2, 0x20000

    or-int/2addr p0, v2

    :cond_91
    const-wide/32 v2, 0x20000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_9c

    const/high16 v2, 0x40000

    or-int/2addr p0, v2

    :cond_9c
    const-wide/16 v2, 0x1000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-nez v2, :cond_ab

    const-wide/32 v2, 0x40000

    and-long/2addr v2, v0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_ad

    :cond_ab
    or-int/lit16 p0, p0, 0x4000

    :cond_ad
    const-wide/32 v2, 0x80000

    and-long/2addr v0, v2

    cmp-long v0, v0, v4

    if-eqz v0, :cond_b8

    const/high16 v0, 0x100000

    or-int/2addr p0, v0

    :cond_b8
    if-nez p0, :cond_bb

    const/4 p0, 0x1

    :cond_bb
    return p0
.end method

.method public static blacklist convertToHalRadioAccessNetworks(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    const/4 v0, 0x3

    if-eq p0, v0, :cond_14

    const/4 v0, 0x4

    if-eq p0, v0, :cond_12

    const/4 v1, 0x6

    if-eq p0, v1, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    return v0

    :cond_12
    const/4 p0, 0x5

    return p0

    :cond_14
    return v0
.end method

.method public static blacklist convertToHalRadioAccessSpecifier11(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/V1_1/RadioAccessSpecifier;
    .registers 8

    .line 1316
    new-instance v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;

    invoke-direct {v0}, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;-><init>()V

    .line 1318
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;->radioAccessNetwork:I

    .line 1319
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1320
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2b

    .line 1321
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v2

    array-length v4, v2

    move v5, v3

    :goto_1d
    if-ge v5, v4, :cond_2b

    aget v6, v2, v5

    .line 1322
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 1325
    :cond_2b
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v4, :cond_40

    const/4 v4, 0x2

    if-eq v2, v4, :cond_3d

    const/4 v4, 0x3

    if-eq v2, v4, :cond_3a

    const/4 p0, 0x0

    return-object p0

    .line 1333
    :cond_3a
    iput-object v1, v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;->eutranBands:Ljava/util/ArrayList;

    goto :goto_42

    .line 1330
    :cond_3d
    iput-object v1, v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;->utranBands:Ljava/util/ArrayList;

    goto :goto_42

    .line 1327
    :cond_40
    iput-object v1, v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;->geranBands:Ljava/util/ArrayList;

    .line 1339
    :goto_42
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v1

    if-eqz v1, :cond_5d

    .line 1340
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object p0

    array-length v1, p0

    :goto_4d
    if-ge v3, v1, :cond_5d

    aget v2, p0, v3

    .line 1341
    iget-object v4, v0, Landroid/hardware/radio/V1_1/RadioAccessSpecifier;->channels:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    :cond_5d
    return-object v0
.end method

.method public static blacklist convertToHalRadioAccessSpecifier15(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/V1_5/RadioAccessSpecifier;
    .registers 9

    .line 1355
    new-instance v0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;

    invoke-direct {v0}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;-><init>()V

    .line 1357
    new-instance v1, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    invoke-direct {v1}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;-><init>()V

    .line 1360
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v2

    .line 1359
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertToHalRadioAccessNetworks(I)I

    move-result v2

    iput v2, v0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->radioAccessNetwork:I

    .line 1361
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1362
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_34

    .line 1363
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v3

    array-length v5, v3

    move v6, v4

    :goto_26
    if-ge v6, v5, :cond_34

    aget v7, v3, v6

    .line 1364
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_26

    .line 1367
    :cond_34
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v3

    const/4 v5, 0x1

    if-eq v3, v5, :cond_52

    const/4 v5, 0x2

    if-eq v3, v5, :cond_4e

    const/4 v5, 0x3

    if-eq v3, v5, :cond_4a

    const/4 v5, 0x6

    if-eq v3, v5, :cond_46

    const/4 p0, 0x0

    return-object p0

    .line 1378
    :cond_46
    invoke-virtual {v1, v2}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->ngranBands(Ljava/util/ArrayList;)V

    goto :goto_55

    .line 1375
    :cond_4a
    invoke-virtual {v1, v2}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->eutranBands(Ljava/util/ArrayList;)V

    goto :goto_55

    .line 1372
    :cond_4e
    invoke-virtual {v1, v2}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->utranBands(Ljava/util/ArrayList;)V

    goto :goto_55

    .line 1369
    :cond_52
    invoke-virtual {v1, v2}, Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;->geranBands(Ljava/util/ArrayList;)V

    .line 1383
    :goto_55
    iput-object v1, v0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->bands:Landroid/hardware/radio/V1_5/RadioAccessSpecifier$Bands;

    .line 1385
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v1

    if-eqz v1, :cond_72

    .line 1386
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object p0

    array-length v1, p0

    :goto_62
    if-ge v4, v1, :cond_72

    aget v2, p0, v4

    .line 1387
    iget-object v3, v0, Landroid/hardware/radio/V1_5/RadioAccessSpecifier;->channels:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    :cond_72
    return-object v0
.end method

.method public static blacklist convertToHalRadioAccessSpecifierAidl(Landroid/telephony/RadioAccessSpecifier;)Landroid/hardware/radio/network/RadioAccessSpecifier;
    .registers 7

    .line 1401
    new-instance v0, Landroid/hardware/radio/network/RadioAccessSpecifier;

    invoke-direct {v0}, Landroid/hardware/radio/network/RadioAccessSpecifier;-><init>()V

    .line 1403
    new-instance v1, Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    invoke-direct {v1}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;-><init>()V

    .line 1405
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertToHalAccessNetworkAidl(I)I

    move-result v2

    iput v2, v0, Landroid/hardware/radio/network/RadioAccessSpecifier;->accessNetwork:I

    .line 1407
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    .line 1408
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    move v4, v3

    .line 1409
    :goto_23
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v5

    array-length v5, v5

    if-ge v4, v5, :cond_37

    .line 1410
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getBands()[I

    move-result-object v5

    aget v5, v5, v4

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 1413
    :cond_35
    new-array v2, v3, [I

    .line 1415
    :cond_37
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getRadioAccessNetwork()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_55

    const/4 v5, 0x2

    if-eq v4, v5, :cond_51

    const/4 v5, 0x3

    if-eq v4, v5, :cond_4d

    const/4 v5, 0x6

    if-eq v4, v5, :cond_49

    const/4 p0, 0x0

    return-object p0

    .line 1426
    :cond_49
    invoke-virtual {v1, v2}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->setNgranBands([I)V

    goto :goto_58

    .line 1423
    :cond_4d
    invoke-virtual {v1, v2}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->setEutranBands([I)V

    goto :goto_58

    .line 1420
    :cond_51
    invoke-virtual {v1, v2}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->setUtranBands([I)V

    goto :goto_58

    .line 1417
    :cond_55
    invoke-virtual {v1, v2}, Landroid/hardware/radio/network/RadioAccessSpecifierBands;->setGeranBands([I)V

    .line 1431
    :goto_58
    iput-object v1, v0, Landroid/hardware/radio/network/RadioAccessSpecifier;->bands:Landroid/hardware/radio/network/RadioAccessSpecifierBands;

    .line 1434
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v1

    if-eqz v1, :cond_79

    .line 1435
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v1

    array-length v1, v1

    new-array v1, v1, [I

    .line 1436
    :goto_67
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v2

    array-length v2, v2

    if-ge v3, v2, :cond_7b

    .line 1437
    invoke-virtual {p0}, Landroid/telephony/RadioAccessSpecifier;->getChannels()[I

    move-result-object v2

    aget v2, v2, v3

    aput v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_67

    .line 1440
    :cond_79
    new-array v1, v3, [I

    .line 1442
    :cond_7b
    iput-object v1, v0, Landroid/hardware/radio/network/RadioAccessSpecifier;->channels:[I

    return-object v0
.end method

.method public static blacklist convertToHalResetNvType(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v1, 0x2

    if-eq p0, v1, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const/4 p0, -0x1

    return p0

    :cond_b
    return v1

    :cond_c
    return v0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertToHalResetNvTypeAidl(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v1, 0x2

    if-eq p0, v1, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const/4 p0, -0x1

    return p0

    :cond_b
    return v1

    :cond_c
    return v0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertToHalSignalThresholdInfo(Landroid/telephony/SignalThresholdInfo;)Landroid/hardware/radio/V1_5/SignalThresholdInfo;
    .registers 3

    .line 2002
    new-instance v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_5/SignalThresholdInfo;-><init>()V

    .line 2004
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getSignalMeasurementType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;->signalMeasurement:I

    .line 2005
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisMs()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;->hysteresisMs:I

    .line 2006
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisDb()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;->hysteresisDb:I

    .line 2008
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getThresholds()[I

    move-result-object v1

    .line 2007
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([I)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;->thresholds:Ljava/util/ArrayList;

    .line 2009
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->isEnabled()Z

    move-result p0

    iput-boolean p0, v0, Landroid/hardware/radio/V1_5/SignalThresholdInfo;->isEnabled:Z

    return-object v0
.end method

.method public static blacklist convertToHalSignalThresholdInfoAidl(Landroid/telephony/SignalThresholdInfo;)Landroid/hardware/radio/network/SignalThresholdInfo;
    .registers 3

    .line 2020
    new-instance v0, Landroid/hardware/radio/network/SignalThresholdInfo;

    invoke-direct {v0}, Landroid/hardware/radio/network/SignalThresholdInfo;-><init>()V

    .line 2022
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getSignalMeasurementType()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->signalMeasurement:I

    .line 2023
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisMs()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->hysteresisMs:I

    .line 2024
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getHysteresisDb()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->hysteresisDb:I

    .line 2025
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getThresholds()[I

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->thresholds:[I

    .line 2026
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->isEnabled()Z

    move-result v1

    iput-boolean v1, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->isEnabled:Z

    .line 2027
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo;->getRadioAccessNetworkType()I

    move-result p0

    iput p0, v0, Landroid/hardware/radio/network/SignalThresholdInfo;->ran:I

    return-object v0
.end method

.method public static blacklist convertToHalSimApdu(IIIIIILjava/lang/String;)Landroid/hardware/radio/V1_0/SimApdu;
    .registers 8

    .line 1803
    new-instance v0, Landroid/hardware/radio/V1_0/SimApdu;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/SimApdu;-><init>()V

    .line 1804
    iput p0, v0, Landroid/hardware/radio/V1_0/SimApdu;->sessionId:I

    .line 1805
    iput p1, v0, Landroid/hardware/radio/V1_0/SimApdu;->cla:I

    .line 1806
    iput p2, v0, Landroid/hardware/radio/V1_0/SimApdu;->instruction:I

    .line 1807
    iput p3, v0, Landroid/hardware/radio/V1_0/SimApdu;->p1:I

    .line 1808
    iput p4, v0, Landroid/hardware/radio/V1_0/SimApdu;->p2:I

    .line 1809
    iput p5, v0, Landroid/hardware/radio/V1_0/SimApdu;->p3:I

    .line 1810
    invoke-static {p6}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/V1_0/SimApdu;->data:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist convertToHalSimApduAidl(IIIIIILjava/lang/String;ZLcom/android/internal/telephony/HalVersion;)Landroid/hardware/radio/sim/SimApdu;
    .registers 10

    .line 1829
    new-instance v0, Landroid/hardware/radio/sim/SimApdu;

    invoke-direct {v0}, Landroid/hardware/radio/sim/SimApdu;-><init>()V

    .line 1830
    iput p0, v0, Landroid/hardware/radio/sim/SimApdu;->sessionId:I

    .line 1831
    iput p1, v0, Landroid/hardware/radio/sim/SimApdu;->cla:I

    .line 1832
    iput p2, v0, Landroid/hardware/radio/sim/SimApdu;->instruction:I

    .line 1833
    iput p3, v0, Landroid/hardware/radio/sim/SimApdu;->p1:I

    .line 1834
    iput p4, v0, Landroid/hardware/radio/sim/SimApdu;->p2:I

    .line 1835
    iput p5, v0, Landroid/hardware/radio/sim/SimApdu;->p3:I

    .line 1836
    invoke-static {p6}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/hardware/radio/sim/SimApdu;->data:Ljava/lang/String;

    .line 1837
    sget-object p0, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_1:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p8, p0}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 1838
    iput-boolean p7, v0, Landroid/hardware/radio/sim/SimApdu;->isEs10:Z

    :cond_21
    return-object v0
.end method

.method public static blacklist convertToHalSimLockMultiSimPolicy(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    return v0
.end method

.method public static blacklist convertToHalSimLockMultiSimPolicyAidl(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    return v0
.end method

.method public static blacklist convertToHalSliceInfo(Landroid/telephony/data/NetworkSliceInfo;)Landroid/hardware/radio/V1_6/OptionalSliceInfo;
    .registers 4
    .param p0    # Landroid/telephony/data/NetworkSliceInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1069
    new-instance v0, Landroid/hardware/radio/V1_6/OptionalSliceInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_6/OptionalSliceInfo;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 1075
    :cond_8
    new-instance v1, Landroid/hardware/radio/V1_6/SliceInfo;

    invoke-direct {v1}, Landroid/hardware/radio/V1_6/SliceInfo;-><init>()V

    .line 1076
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getSliceServiceType()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, v1, Landroid/hardware/radio/V1_6/SliceInfo;->sst:B

    .line 1077
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getMappedHplmnSliceServiceType()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, v1, Landroid/hardware/radio/V1_6/SliceInfo;->mappedHplmnSst:B

    .line 1078
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getSliceDifferentiator()I

    move-result v2

    iput v2, v1, Landroid/hardware/radio/V1_6/SliceInfo;->sliceDifferentiator:I

    .line 1079
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getMappedHplmnSliceDifferentiator()I

    move-result p0

    iput p0, v1, Landroid/hardware/radio/V1_6/SliceInfo;->mappedHplmnSD:I

    .line 1080
    invoke-virtual {v0, v1}, Landroid/hardware/radio/V1_6/OptionalSliceInfo;->value(Landroid/hardware/radio/V1_6/SliceInfo;)V

    return-object v0
.end method

.method public static blacklist convertToHalSliceInfoAidl(Landroid/telephony/data/NetworkSliceInfo;)Landroid/hardware/radio/data/SliceInfo;
    .registers 3
    .param p0    # Landroid/telephony/data/NetworkSliceInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1095
    :cond_4
    new-instance v0, Landroid/hardware/radio/data/SliceInfo;

    invoke-direct {v0}, Landroid/hardware/radio/data/SliceInfo;-><init>()V

    .line 1096
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getSliceServiceType()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Landroid/hardware/radio/data/SliceInfo;->sliceServiceType:B

    .line 1097
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getMappedHplmnSliceServiceType()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Landroid/hardware/radio/data/SliceInfo;->mappedHplmnSst:B

    .line 1098
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getSliceDifferentiator()I

    move-result v1

    iput v1, v0, Landroid/hardware/radio/data/SliceInfo;->sliceDifferentiator:I

    .line 1099
    invoke-virtual {p0}, Landroid/telephony/data/NetworkSliceInfo;->getMappedHplmnSliceDifferentiator()I

    move-result p0

    iput p0, v0, Landroid/hardware/radio/data/SliceInfo;->mappedHplmnSd:I

    return-object v0
.end method

.method public static blacklist convertToHalSmsWriteArgsStatus(I)I
    .registers 4

    .line 0
    const/4 v0, 0x7

    and-int/2addr p0, v0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_f

    const/4 v2, 0x5

    if-eq p0, v2, :cond_e

    if-eq p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x2

    return p0

    :cond_e
    return v1

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertToHalSmsWriteArgsStatusAidl(I)I
    .registers 4

    .line 0
    const/4 v0, 0x7

    and-int/2addr p0, v0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_f

    const/4 v2, 0x5

    if-eq p0, v2, :cond_e

    if-eq p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x2

    return p0

    :cond_e
    return v1

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static blacklist convertToHalSrvccCall([Lcom/android/internal/telephony/SrvccConnection;)[Landroid/hardware/radio/ims/SrvccCall;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 5585
    new-array p0, v0, [Landroid/hardware/radio/ims/SrvccCall;

    return-object p0

    .line 5588
    :cond_6
    array-length v1, p0

    .line 5589
    new-array v2, v1, [Landroid/hardware/radio/ims/SrvccCall;

    :goto_9
    if-ge v0, v1, :cond_9b

    .line 5593
    new-instance v3, Landroid/hardware/radio/ims/SrvccCall;

    invoke-direct {v3}, Landroid/hardware/radio/ims/SrvccCall;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v4, v0, 0x1

    .line 5594
    iput v4, v3, Landroid/hardware/radio/ims/SrvccCall;->index:I

    .line 5595
    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getType()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertSrvccCallType(I)I

    move-result v5

    iput v5, v3, Landroid/hardware/radio/ims/SrvccCall;->callType:I

    .line 5596
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertCallState(Lcom/android/internal/telephony/Call$State;)I

    move-result v5

    iput v5, v3, Landroid/hardware/radio/ims/SrvccCall;->callState:I

    .line 5597
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    .line 5598
    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getSubState()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertSrvccCallSubState(I)I

    move-result v5

    iput v5, v3, Landroid/hardware/radio/ims/SrvccCall;->callSubstate:I

    .line 5599
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    .line 5600
    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getRingbackToneType()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertSrvccCallRingbackToneType(I)I

    move-result v5

    iput v5, v3, Landroid/hardware/radio/ims/SrvccCall;->ringbackToneType:I

    .line 5601
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->isMultiParty()Z

    move-result v5

    iput-boolean v5, v3, Landroid/hardware/radio/ims/SrvccCall;->isMpty:Z

    .line 5602
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->isIncoming()Z

    move-result v5

    iput-boolean v5, v3, Landroid/hardware/radio/ims/SrvccCall;->isMT:Z

    .line 5603
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getNumber()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Landroid/hardware/radio/ims/SrvccCall;->number:Ljava/lang/String;

    .line 5604
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    .line 5605
    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getNumberPresentation()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertPresentation(I)I

    move-result v5

    iput v5, v3, Landroid/hardware/radio/ims/SrvccCall;->numPresentation:I

    .line 5606
    aget-object v3, v2, v0

    aget-object v5, p0, v0

    invoke-virtual {v5}, Lcom/android/internal/telephony/SrvccConnection;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Landroid/hardware/radio/ims/SrvccCall;->name:Ljava/lang/String;

    .line 5607
    aget-object v3, v2, v0

    aget-object v0, p0, v0

    .line 5608
    invoke-virtual {v0}, Lcom/android/internal/telephony/SrvccConnection;->getNamePresentation()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertPresentation(I)I

    move-result v0

    iput v0, v3, Landroid/hardware/radio/ims/SrvccCall;->namePresentation:I

    move v0, v4

    goto/16 :goto_9

    :cond_9b
    return-object v2
.end method

.method public static blacklist convertToHalTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/hardware/radio/V1_6/OptionalTrafficDescriptor;
    .registers 5
    .param p0    # Landroid/telephony/data/TrafficDescriptor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1110
    new-instance v0, Landroid/hardware/radio/V1_6/OptionalTrafficDescriptor;

    invoke-direct {v0}, Landroid/hardware/radio/V1_6/OptionalTrafficDescriptor;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 1116
    :cond_8
    new-instance v1, Landroid/hardware/radio/V1_6/TrafficDescriptor;

    invoke-direct {v1}, Landroid/hardware/radio/V1_6/TrafficDescriptor;-><init>()V

    .line 1119
    new-instance v2, Landroid/hardware/radio/V1_6/OptionalDnn;

    invoke-direct {v2}, Landroid/hardware/radio/V1_6/OptionalDnn;-><init>()V

    .line 1121
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getDataNetworkName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1f

    .line 1122
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getDataNetworkName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/hardware/radio/V1_6/OptionalDnn;->value(Ljava/lang/String;)V

    .line 1124
    :cond_1f
    iput-object v2, v1, Landroid/hardware/radio/V1_6/TrafficDescriptor;->dnn:Landroid/hardware/radio/V1_6/OptionalDnn;

    .line 1126
    new-instance v2, Landroid/hardware/radio/V1_6/OptionalOsAppId;

    invoke-direct {v2}, Landroid/hardware/radio/V1_6/OptionalOsAppId;-><init>()V

    .line 1128
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object v3

    if-eqz v3, :cond_3e

    .line 1129
    new-instance v3, Landroid/hardware/radio/V1_6/OsAppId;

    invoke-direct {v3}, Landroid/hardware/radio/V1_6/OsAppId;-><init>()V

    .line 1130
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p0

    iput-object p0, v3, Landroid/hardware/radio/V1_6/OsAppId;->osAppId:Ljava/util/ArrayList;

    .line 1131
    invoke-virtual {v2, v3}, Landroid/hardware/radio/V1_6/OptionalOsAppId;->value(Landroid/hardware/radio/V1_6/OsAppId;)V

    .line 1133
    :cond_3e
    iput-object v2, v1, Landroid/hardware/radio/V1_6/TrafficDescriptor;->osAppId:Landroid/hardware/radio/V1_6/OptionalOsAppId;

    .line 1135
    invoke-virtual {v0, v1}, Landroid/hardware/radio/V1_6/OptionalTrafficDescriptor;->value(Landroid/hardware/radio/V1_6/TrafficDescriptor;)V

    return-object v0
.end method

.method public static blacklist convertToHalTrafficDescriptorAidl(Landroid/telephony/data/TrafficDescriptor;)Landroid/hardware/radio/data/TrafficDescriptor;
    .registers 3
    .param p0    # Landroid/telephony/data/TrafficDescriptor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p0, :cond_8

    .line 1147
    new-instance p0, Landroid/hardware/radio/data/TrafficDescriptor;

    invoke-direct {p0}, Landroid/hardware/radio/data/TrafficDescriptor;-><init>()V

    return-object p0

    .line 1150
    :cond_8
    new-instance v0, Landroid/hardware/radio/data/TrafficDescriptor;

    invoke-direct {v0}, Landroid/hardware/radio/data/TrafficDescriptor;-><init>()V

    .line 1152
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getDataNetworkName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/data/TrafficDescriptor;->dnn:Ljava/lang/String;

    .line 1153
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object v1

    if-nez v1, :cond_1d

    const/4 p0, 0x0

    .line 1154
    iput-object p0, v0, Landroid/hardware/radio/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    goto :goto_2a

    .line 1156
    :cond_1d
    new-instance v1, Landroid/hardware/radio/data/OsAppId;

    invoke-direct {v1}, Landroid/hardware/radio/data/OsAppId;-><init>()V

    .line 1157
    invoke-virtual {p0}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object p0

    iput-object p0, v1, Landroid/hardware/radio/data/OsAppId;->osAppId:[B

    .line 1158
    iput-object v1, v0, Landroid/hardware/radio/data/TrafficDescriptor;->osAppId:Landroid/hardware/radio/data/OsAppId;

    :goto_2a
    return-object v0
.end method

.method private static blacklist convertToLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;
    .registers 7

    const-wide/16 v2, -0x1

    const-wide/16 v4, -0x1

    const/4 v1, 0x0

    move-object v0, p0

    .line 3197
    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;IJJ)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist convertToLinkAddress(Ljava/lang/String;IJJ)Landroid/net/LinkAddress;
    .registers 18

    .line 3203
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    .line 3207
    :try_start_6
    const-string v3, "/"

    const/4 v4, 0x2

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    .line 3208
    aget-object v5, v3, v5

    invoke-static {v5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 3209
    array-length v5, v3

    const/4 v6, 0x1

    if-ne v5, v6, :cond_22

    .line 3210
    instance-of v3, v1, Ljava/net/Inet4Address;

    if-eqz v3, :cond_1f

    const/16 v3, 0x20

    goto :goto_2d

    :cond_1f
    const/16 v3, 0x80

    goto :goto_2d

    .line 3211
    :cond_22
    array-length v5, v3

    if-ne v5, v4, :cond_2c

    .line 3212
    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_2b
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_2b} :catch_30
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_6 .. :try_end_2b} :catch_30
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_2b} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_2b} :catch_30

    goto :goto_2d

    :cond_2c
    move v3, v2

    :goto_2d
    move-object v4, v1

    move v5, v3

    goto :goto_32

    :catch_30
    move-object v4, v1

    move v5, v2

    :goto_32
    if-eqz v4, :cond_42

    if-eq v5, v2, :cond_42

    .line 3224
    new-instance v0, Landroid/net/LinkAddress;

    const/4 v7, 0x0

    move-object v3, v0

    move v6, p1

    move-wide v8, p2

    move-wide/from16 v10, p4

    invoke-direct/range {v3 .. v11}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;IIIJJ)V

    return-object v0

    .line 3221
    :cond_42
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid link address "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist convertToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 5484
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "toString"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/Object;
    :try_end_14
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_14} :catch_18

    if-eq v2, v3, :cond_20

    goto/16 :goto_1a3

    :catch_18
    move-exception v2

    .line 5486
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    .line 5488
    :cond_20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->isPrimitiveOrWrapper(Ljava/lang/Class;)Z

    move-result v2

    if-nez v2, :cond_1a3

    instance-of v2, p0, Ljava/util/ArrayList;

    if-eqz v2, :cond_30

    goto/16 :goto_1a3

    .line 5491
    :cond_30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->isArray()Z

    move-result v2

    const-string v3, ", "

    const/4 v4, 0x1

    if-eqz v2, :cond_9b

    .line 5493
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5495
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->isPrimitiveOrWrapper(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_6b

    move v2, v1

    .line 5496
    :goto_53
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v5

    if-ge v1, v5, :cond_82

    .line 5497
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_53

    .line 5501
    :cond_6b
    check-cast p0, [Ljava/lang/Object;

    array-length v2, p0

    move v5, v1

    :goto_6f
    if-ge v1, v2, :cond_81

    aget-object v5, p0, v1

    .line 5502
    invoke-static {v5}, Lcom/android/internal/telephony/RILUtils;->convertToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    move v5, v4

    goto :goto_6f

    :cond_81
    move v2, v5

    :cond_82
    if-eqz v2, :cond_91

    .line 5508
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 5510
    :cond_91
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5511
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5513
    :cond_9b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5514
    const-string v5, "{"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5515
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v6, -0x1

    .line 5518
    :try_start_b6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "getTag"

    new-array v9, v1, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7
    :try_end_cc
    .catch Ljava/lang/IllegalAccessException; {:try_start_b6 .. :try_end_cc} :catch_cd
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_b6 .. :try_end_cc} :catch_cd
    .catch Ljava/lang/NoSuchMethodException; {:try_start_b6 .. :try_end_cc} :catch_d5

    goto :goto_d6

    :catch_cd
    move-exception v7

    .line 5520
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    :catch_d5
    move v7, v6

    .line 5524
    :goto_d6
    const-string v8, "="

    if-eq v7, v6, :cond_150

    .line 5528
    :try_start_da
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "_tagString"

    new-array v6, v4, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v6, v1

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 5529
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 5530
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_fb
    .catch Ljava/lang/NoSuchMethodException; {:try_start_da .. :try_end_fb} :catch_fc
    .catch Ljava/lang/IllegalAccessException; {:try_start_da .. :try_end_fb} :catch_fc
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_da .. :try_end_fb} :catch_fc

    goto :goto_105

    :catch_fc
    move-exception v3

    .line 5532
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    move-object v3, v0

    :goto_105
    if-eqz v3, :cond_199

    .line 5535
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5536
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5538
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "get"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5539
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5542
    :try_start_12f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v3, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_13d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_12f .. :try_end_13d} :catch_13e
    .catch Ljava/lang/IllegalAccessException; {:try_start_12f .. :try_end_13d} :catch_13e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_12f .. :try_end_13d} :catch_13e

    goto :goto_146

    :catch_13e
    move-exception p0

    .line 5545
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    :goto_146
    if-eqz v0, :cond_199

    .line 5548
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_199

    .line 5553
    :cond_150
    array-length v6, v5

    move v7, v1

    :goto_152
    if-ge v1, v6, :cond_18a

    aget-object v9, v5, v1

    .line 5555
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v10

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v10

    if-eqz v10, :cond_161

    goto :goto_187

    .line 5556
    :cond_161
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5559
    :try_start_16b
    invoke-virtual {v9, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_16f
    .catch Ljava/lang/IllegalAccessException; {:try_start_16b .. :try_end_16f} :catch_170

    goto :goto_179

    :catch_170
    move-exception v9

    .line 5561
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    move-object v9, v0

    :goto_179
    if-nez v9, :cond_17c

    goto :goto_187

    .line 5564
    :cond_17c
    invoke-static {v9}, Lcom/android/internal/telephony/RILUtils;->convertToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v7, v4

    :goto_187
    add-int/lit8 v1, v1, 0x1

    goto :goto_152

    :cond_18a
    if-eqz v7, :cond_199

    .line 5569
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    invoke-virtual {v2, p0, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 5572
    :cond_199
    :goto_199
    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5573
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5489
    :cond_1a3
    :goto_1a3
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist deactivateDataReasonToString(I)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_2b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_28

    const/4 v0, 0x2

    if-eq p0, v0, :cond_25

    const/4 v0, 0x3

    if-eq p0, v0, :cond_22

    .line 4823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4817
    :cond_22
    const-string p0, "HANDOVER"

    return-object p0

    .line 4819
    :cond_25
    const-string p0, "SHUTDOWN"

    return-object p0

    .line 4815
    :cond_28
    const-string p0, "NORMAL"

    return-object p0

    .line 4821
    :cond_2b
    const-string p0, "UNKNOWN"

    return-object p0
.end method

.method public static blacklist getCaps(Lcom/android/internal/telephony/HalVersion;Z)Ljava/util/Set;
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/HalVersion;",
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5441
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 5443
    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/HalVersion;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 5445
    const-string v1, "Radio Hal Version is UNKNOWN!"

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    .line 5448
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Radio Hal Version = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/HalVersion;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    .line 5449
    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result p0

    if-eqz p0, :cond_6d

    .line 5450
    const-string p0, "CAPABILITY_USES_ALLOWED_NETWORK_TYPES_BITMASK"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5451
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    if-nez p1, :cond_65

    .line 5454
    const-string p0, "CAPABILITY_SECONDARY_LINK_BANDWIDTH_VISIBLE"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5455
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    .line 5456
    const-string p0, "CAPABILITY_NR_DUAL_CONNECTIVITY_CONFIGURATION_AVAILABLE"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5457
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    .line 5458
    const-string p0, "CAPABILITY_THERMAL_MITIGATION_DATA_THROTTLING"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5459
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    .line 5460
    const-string p0, "CAPABILITY_SLICING_CONFIG_SUPPORTED"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5461
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    .line 5462
    const-string p0, "CAPABILITY_PHYSICAL_CHANNEL_CONFIG_1_6_SUPPORTED"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5463
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    goto :goto_6d

    .line 5465
    :cond_65
    const-string p0, "CAPABILITY_SIM_PHONEBOOK_IN_MODEM"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5466
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->logd(Ljava/lang/String;)V

    :cond_6d
    :goto_6d
    return-object v0
.end method

.method private static blacklist getCountryCodeForMccMnc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4573
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 4574
    :cond_9
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p1, "000"

    :cond_11
    const/4 v0, 0x2

    .line 4575
    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    invoke-static {v0}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4577
    invoke-static {p0}, Lcom/android/internal/telephony/MccTable$MccMnc;->fromOperatorNumeric(Ljava/lang/String;)Lcom/android/internal/telephony/MccTable$MccMnc;

    move-result-object p0

    .line 4578
    invoke-static {p0}, Lcom/android/internal/telephony/MccTable;->geoCountryCodeForMccMnc(Lcom/android/internal/telephony/MccTable$MccMnc;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist isPrimitiveOrWrapper(Ljava/lang/Class;)Z
    .registers 2

    .line 5473
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_11

    sget-object v0, Lcom/android/internal/telephony/RILUtils;->WRAPPER_CLASSES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private static synthetic blacklist lambda$convertHalDataCallResult$0(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;
    .registers 7

    .line 3283
    iget-object v0, p0, Landroid/hardware/radio/V1_5/LinkAddress;->address:Ljava/lang/String;

    iget v1, p0, Landroid/hardware/radio/V1_5/LinkAddress;->properties:I

    iget-wide v2, p0, Landroid/hardware/radio/V1_5/LinkAddress;->deprecationTime:J

    iget-wide v4, p0, Landroid/hardware/radio/V1_5/LinkAddress;->expirationTime:J

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;IJJ)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$convertHalDataCallResult$1(Landroid/hardware/radio/V1_5/LinkAddress;)Landroid/net/LinkAddress;
    .registers 7

    .line 3301
    iget-object v0, p0, Landroid/hardware/radio/V1_5/LinkAddress;->address:Ljava/lang/String;

    iget v1, p0, Landroid/hardware/radio/V1_5/LinkAddress;->properties:I

    iget-wide v2, p0, Landroid/hardware/radio/V1_5/LinkAddress;->deprecationTime:J

    iget-wide v4, p0, Landroid/hardware/radio/V1_5/LinkAddress;->expirationTime:J

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/RILUtils;->convertToLinkAddress(Ljava/lang/String;IJJ)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$convertHalSlicingConfig$2(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;
    .registers 3

    .line 3573
    :try_start_0
    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->convertHalTrafficDescriptor(Landroid/hardware/radio/V1_6/TrafficDescriptor;)Landroid/telephony/data/TrafficDescriptor;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 3575
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertHalSlicingConfig: Failed to convert traffic descriptor. e="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/RILUtils;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$convertHalSlicingConfig$3(Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;)Landroid/telephony/data/RouteSelectionDescriptor;
    .registers 8

    .line 3583
    new-instance v6, Landroid/telephony/data/RouteSelectionDescriptor;

    iget-byte v1, p0, Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;->precedence:B

    iget-object v0, p0, Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;->sessionType:Landroid/hardware/radio/V1_6/OptionalPdpProtocolType;

    .line 3584
    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/OptionalPdpProtocolType;->value()I

    move-result v2

    iget-object v0, p0, Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;->sscMode:Landroid/hardware/radio/V1_6/OptionalSscMode;

    invoke-virtual {v0}, Landroid/hardware/radio/V1_6/OptionalSscMode;->value()B

    move-result v3

    iget-object v0, p0, Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;->sliceInfo:Ljava/util/ArrayList;

    .line 3585
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 3586
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    iget-object v5, p0, Landroid/hardware/radio/V1_6/RouteSelectionDescriptor;->dnn:Ljava/util/ArrayList;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/telephony/data/RouteSelectionDescriptor;-><init>(IIILjava/util/List;Ljava/util/List;)V

    return-object v6
.end method

.method private static synthetic blacklist lambda$convertHalSlicingConfig$4(Landroid/hardware/radio/V1_6/UrspRule;)Landroid/telephony/data/UrspRule;
    .registers 5

    .line 3569
    new-instance v0, Landroid/telephony/data/UrspRule;

    iget-byte v1, p0, Landroid/hardware/radio/V1_6/UrspRule;->precedence:B

    iget-object v2, p0, Landroid/hardware/radio/V1_6/UrspRule;->trafficDescriptors:Ljava/util/ArrayList;

    .line 3570
    invoke-virtual {v2}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda7;-><init>()V

    .line 3571
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda8;-><init>()V

    .line 3580
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 3581
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object p0, p0, Landroid/hardware/radio/V1_6/UrspRule;->routeSelectionDescriptor:Ljava/util/ArrayList;

    .line 3582
    invoke-virtual {p0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v3, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 3587
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, v1, v2, p0}, Landroid/telephony/data/UrspRule;-><init>(ILjava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2

    .line 5860
    const-string v0, "RILUtils"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2

    .line 5864
    const-string v0, "RILUtils"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist primitiveArrayToArrayList([B)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 4752
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 4753
    array-length v1, p0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_16

    aget-byte v3, p0, v2

    .line 4754
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_16
    return-object v0
.end method

.method public static blacklist primitiveArrayToArrayList([I)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 4761
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 4762
    array-length v1, p0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_16

    aget v3, p0, v2

    .line 4763
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_16
    return-object v0
.end method

.method public static blacklist primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4770
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static blacklist requestToString(I)Ljava/lang/String;
    .registers 8

    packed-switch p0, :pswitch_data_2c4

    packed-switch p0, :pswitch_data_3f8

    .line 5245
    const-string v0, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5246
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ">"

    const-string v2, "<unknown request "

    if-eqz v0, :cond_4f

    .line 5248
    :try_start_18
    const-string v0, "com.mediatek.internal.telephony.MtkRIL"

    .line 5249
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 5250
    const-string v3, "requestToStringEx"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Integer;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 5252
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_3b} :catch_3c

    goto :goto_61

    .line 5254
    :catch_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_61

    .line 5257
    :cond_4f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_61
    return-object v0

    .line 5240
    :pswitch_62
    const-string p0, "GET_SIMULTANEOUS_CALLING_SUPPORT"

    return-object p0

    .line 5238
    :pswitch_65
    const-string p0, "IS_SECURITY_ALGORITHMS_UPDATED_ENABLED"

    return-object p0

    .line 5236
    :pswitch_68
    const-string p0, "SET_SECURITY_ALGORITHMS_UPDATED_ENABLED"

    return-object p0

    .line 5234
    :pswitch_6b
    const-string p0, "SET_CELLULAR_IDENTIFIER_DISCLOSED_ENABLED"

    return-object p0

    .line 5232
    :pswitch_6e
    const-string p0, "IS_CELLULAR_IDENTIFIER_DISCLOSED_ENABLED"

    return-object p0

    .line 5220
    :pswitch_71
    const-string p0, "IS_NULL_CIPHER_AND_INTEGRITY_ENABLED"

    return-object p0

    .line 5230
    :pswitch_74
    const-string p0, "GET_LOCATION_PRIVACY_SETTING"

    return-object p0

    .line 5228
    :pswitch_77
    const-string p0, "SET_LOCATION_PRIVACY_SETTING"

    return-object p0

    .line 5226
    :pswitch_7a
    const-string p0, "IS_N1_MODE_ENABLED"

    return-object p0

    .line 5224
    :pswitch_7d
    const-string p0, "SET_N1_MODE_ENABLED"

    return-object p0

    .line 5222
    :pswitch_80
    const-string p0, "UPDATE_IMS_CALL_STATUS"

    return-object p0

    .line 5218
    :pswitch_83
    const-string p0, "SET_NULL_CIPHER_AND_INTEGRITY_ENABLED"

    return-object p0

    .line 5216
    :pswitch_86
    const-string p0, "TRIGGER_EPS_FALLBACK"

    return-object p0

    .line 5214
    :pswitch_89
    const-string p0, "SEND_ANBR_QUERY"

    return-object p0

    .line 5212
    :pswitch_8c
    const-string p0, "STOP_IMS_TRAFFIC"

    return-object p0

    .line 5210
    :pswitch_8f
    const-string p0, "START_IMS_TRAFFIC"

    return-object p0

    .line 5208
    :pswitch_92
    const-string p0, "UPDATE_IMS_REGISTRATION_INFO"

    return-object p0

    .line 5206
    :pswitch_95
    const-string p0, "SET_SRVCC_CALL_INFO"

    return-object p0

    .line 5204
    :pswitch_98
    const-string p0, "EXIT_EMERGENCY_MODE"

    return-object p0

    .line 5202
    :pswitch_9b
    const-string p0, "CANCEL_EMERGENCY_NETWORK_SCAN"

    return-object p0

    .line 5200
    :pswitch_9e
    const-string p0, "TRIGGER_EMERGENCY_NETWORK_SCAN"

    return-object p0

    .line 5198
    :pswitch_a1
    const-string p0, "SET_EMERGENCY_MODE"

    return-object p0

    .line 5196
    :pswitch_a4
    const-string p0, "GET_USAGE_SETTING"

    return-object p0

    .line 5194
    :pswitch_a7
    const-string p0, "SET_USAGE_SETTING"

    return-object p0

    .line 5192
    :pswitch_aa
    const-string p0, "IS_VONR_ENABLED"

    return-object p0

    .line 5190
    :pswitch_ad
    const-string p0, "ENABLE_VONR"

    return-object p0

    .line 5188
    :pswitch_b0
    const-string p0, "GET_SLICING_CONFIG"

    return-object p0

    .line 5186
    :pswitch_b3
    const-string p0, "GET_ALLOWED_NETWORK_TYPES_BITMAP"

    return-object p0

    .line 5184
    :pswitch_b6
    const-string p0, "SET_ALLOWED_NETWORK_TYPES_BITMAP"

    return-object p0

    .line 5182
    :pswitch_b9
    const-string p0, "SET_DATA_THROTTLING"

    return-object p0

    .line 5180
    :pswitch_bc
    const-string p0, "GET_HAL_DEVICE_CAPABILITIES"

    return-object p0

    .line 5178
    :pswitch_bf
    const-string p0, "GET_SYSTEM_SELECTION_CHANNELS"

    return-object p0

    .line 5176
    :pswitch_c2
    const-string p0, "CANCEL_HANDOVER"

    return-object p0

    .line 5174
    :pswitch_c5
    const-string p0, "START_HANDOVER"

    return-object p0

    .line 5172
    :pswitch_c8
    const-string p0, "RELEASE_PDU_SESSION_ID"

    return-object p0

    .line 5170
    :pswitch_cb
    const-string p0, "ALLOCATE_PDU_SESSION_ID"

    return-object p0

    .line 5168
    :pswitch_ce
    const-string p0, "IS_NR_DUAL_CONNECTIVITY_ENABLED"

    return-object p0

    .line 5166
    :pswitch_d1
    const-string p0, "ENABLE_NR_DUAL_CONNECTIVITY"

    return-object p0

    .line 5164
    :pswitch_d4
    const-string p0, "ENTER_SIM_DEPERSONALIZATION"

    return-object p0

    .line 5162
    :pswitch_d7
    const-string p0, "GET_BARRING_INFO"

    return-object p0

    .line 5160
    :pswitch_da
    const-string p0, "SET_SYSTEM_SELECTION_CHANNELS"

    return-object p0

    .line 5158
    :pswitch_dd
    const-string p0, "GET_UICC_APPLICATIONS_ENABLEMENT"

    return-object p0

    .line 5156
    :pswitch_e0
    const-string p0, "ENABLE_UICC_APPLICATIONS"

    return-object p0

    .line 5154
    :pswitch_e3
    const-string p0, "SWITCH_DUAL_SIM_CONFIG"

    return-object p0

    .line 5152
    :pswitch_e6
    const-string p0, "GET_PHONE_CAPABILITY"

    return-object p0

    .line 5150
    :pswitch_e9
    const-string p0, "EMERGENCY_DIAL"

    return-object p0

    .line 5148
    :pswitch_ec
    const-string p0, "SET_PREFERRED_DATA_MODEM"

    return-object p0

    .line 5146
    :pswitch_ef
    const-string p0, "SET_LINK_CAPACITY_REPORTING_CRITERIA"

    return-object p0

    .line 5144
    :pswitch_f2
    const-string p0, "SET_SIGNAL_STRENGTH_REPORTING_CRITERIA"

    return-object p0

    .line 5142
    :pswitch_f5
    const-string p0, "SET_LOGICAL_TO_PHYSICAL_SLOT_MAPPING"

    return-object p0

    .line 5140
    :pswitch_f8
    const-string p0, "GET_SLOT_STATUS"

    return-object p0

    .line 5137
    :pswitch_fb
    const-string p0, "DEVICE_IMEI"

    return-object p0

    .line 5135
    :pswitch_fe
    const-string p0, "UPDATE_SIM_PHONEBOOK_RECORD"

    return-object p0

    .line 5133
    :pswitch_101
    const-string p0, "GET_SIM_PHONEBOOK_RECORDS"

    return-object p0

    .line 5131
    :pswitch_104
    const-string p0, "GET_SIM_PHONEBOOK_CAPACITY"

    return-object p0

    .line 5129
    :pswitch_107
    const-string p0, "CDMA_SEND_SMS_EXPECT_MORE"

    return-object p0

    .line 5127
    :pswitch_10a
    const-string p0, "GET_MODEM_STATUS"

    return-object p0

    .line 5125
    :pswitch_10d
    const-string p0, "ENABLE_MODEM"

    return-object p0

    .line 5123
    :pswitch_110
    const-string p0, "STOP_KEEPALIVE"

    return-object p0

    .line 5121
    :pswitch_113
    const-string p0, "START_KEEPALIVE"

    return-object p0

    .line 5119
    :pswitch_116
    const-string p0, "STOP_NETWORK_SCAN"

    return-object p0

    .line 5117
    :pswitch_119
    const-string p0, "START_NETWORK_SCAN"

    return-object p0

    .line 5115
    :pswitch_11c
    const-string p0, "SET_CARRIER_INFO_IMSI_ENCRYPTION"

    return-object p0

    .line 5113
    :pswitch_11f
    const-string p0, "SET_SIM_CARD_POWER"

    return-object p0

    .line 5111
    :pswitch_122
    const-string p0, "SET_UNSOLICITED_RESPONSE_FILTER"

    return-object p0

    .line 5109
    :pswitch_125
    const-string p0, "SEND_DEVICE_STATE"

    return-object p0

    .line 5107
    :pswitch_128
    const-string p0, "GET_ALLOWED_CARRIERS"

    return-object p0

    .line 5105
    :pswitch_12b
    const-string p0, "SET_ALLOWED_CARRIERS"

    return-object p0

    .line 5103
    :pswitch_12e
    const-string p0, "GET_ACTIVITY_INFO"

    return-object p0

    .line 5101
    :pswitch_131
    const-string p0, "PULL_LCEDATA"

    return-object p0

    .line 5099
    :pswitch_134
    const-string p0, "STOP_LCE"

    return-object p0

    .line 5097
    :pswitch_137
    const-string p0, "START_LCE"

    return-object p0

    .line 5095
    :pswitch_13a
    const-string p0, "SET_RADIO_CAPABILITY"

    return-object p0

    .line 5093
    :pswitch_13d
    const-string p0, "GET_RADIO_CAPABILITY"

    return-object p0

    .line 5091
    :pswitch_140
    const-string p0, "SHUTDOWN"

    return-object p0

    .line 5089
    :pswitch_143
    const-string p0, "SET_DATA_PROFILE"

    return-object p0

    .line 5087
    :pswitch_146
    const-string p0, "SET_DC_RT_INFO_RATE"

    return-object p0

    .line 5085
    :pswitch_149
    const-string p0, "GET_DC_RT_INFO"

    return-object p0

    .line 5083
    :pswitch_14c
    const-string p0, "SIM_AUTHENTICATION"

    return-object p0

    .line 5081
    :pswitch_14f
    const-string p0, "GET_HARDWARE_CONFIG"

    return-object p0

    .line 5079
    :pswitch_152
    const-string p0, "ALLOW_DATA"

    return-object p0

    .line 5077
    :pswitch_155
    const-string p0, "SET_UICC_SUBSCRIPTION"

    return-object p0

    .line 5075
    :pswitch_158
    const-string p0, "NV_RESET_CONFIG"

    return-object p0

    .line 5073
    :pswitch_15b
    const-string p0, "NV_WRITE_CDMA_PRL"

    return-object p0

    .line 5071
    :pswitch_15e
    const-string p0, "NV_WRITE_ITEM"

    return-object p0

    .line 5069
    :pswitch_161
    const-string p0, "NV_READ_ITEM"

    return-object p0

    .line 5067
    :pswitch_164
    const-string p0, "SIM_TRANSMIT_APDU_CHANNEL"

    return-object p0

    .line 5065
    :pswitch_167
    const-string p0, "SIM_CLOSE_CHANNEL"

    return-object p0

    .line 5063
    :pswitch_16a
    const-string p0, "SIM_OPEN_CHANNEL"

    return-object p0

    .line 5061
    :pswitch_16d
    const-string p0, "SIM_TRANSMIT_APDU_BASIC"

    return-object p0

    .line 5059
    :pswitch_170
    const-string p0, "IMS_SEND_SMS"

    return-object p0

    .line 5057
    :pswitch_173
    const-string p0, "IMS_REGISTRATION_STATE"

    return-object p0

    .line 5055
    :pswitch_176
    const-string p0, "SET_INITIAL_ATTACH_APN"

    return-object p0

    .line 5053
    :pswitch_179
    const-string p0, "SET_CELL_INFO_LIST_RATE"

    return-object p0

    .line 5051
    :pswitch_17c
    const-string p0, "GET_CELL_INFO_LIST"

    return-object p0

    .line 5049
    :pswitch_17f
    const-string p0, "VOICE_RADIO_TECH"

    return-object p0

    .line 5047
    :pswitch_182
    const-string p0, "STK_SEND_ENVELOPE_WITH_STATUS"

    return-object p0

    .line 5045
    :pswitch_185
    const-string p0, "ACKNOWLEDGE_INCOMING_GSM_SMS_WITH_PDU"

    return-object p0

    .line 5043
    :pswitch_188
    const-string p0, "ISIM_AUTHENTICATION"

    return-object p0

    .line 5041
    :pswitch_18b
    const-string p0, "CDMA_GET_SUBSCRIPTION_SOURCE"

    return-object p0

    .line 5039
    :pswitch_18e
    const-string p0, "REPORT_STK_SERVICE_IS_RUNNING"

    return-object p0

    .line 5037
    :pswitch_191
    const-string p0, "REPORT_SMS_MEMORY_STATUS"

    return-object p0

    .line 5035
    :pswitch_194
    const-string p0, "SET_SMSC_ADDRESS"

    return-object p0

    .line 5033
    :pswitch_197
    const-string p0, "GET_SMSC_ADDRESS"

    return-object p0

    .line 5031
    :pswitch_19a
    const-string p0, "EXIT_EMERGENCY_CALLBACK_MODE"

    return-object p0

    .line 5029
    :pswitch_19d
    const-string p0, "DEVICE_IDENTITY"

    return-object p0

    .line 5027
    :pswitch_1a0
    const-string p0, "CDMA_DELETE_SMS_ON_RUIM"

    return-object p0

    .line 5025
    :pswitch_1a3
    const-string p0, "CDMA_WRITE_SMS_TO_RUIM"

    return-object p0

    .line 5023
    :pswitch_1a6
    const-string p0, "CDMA_SUBSCRIPTION"

    return-object p0

    .line 5021
    :pswitch_1a9
    const-string p0, "CDMA_BROADCAST_ACTIVATION"

    return-object p0

    .line 5019
    :pswitch_1ac
    const-string p0, "CDMA_SET_BROADCAST_CONFIG"

    return-object p0

    .line 5017
    :pswitch_1af
    const-string p0, "CDMA_GET_BROADCAST_CONFIG"

    return-object p0

    .line 5015
    :pswitch_1b2
    const-string p0, "GSM_BROADCAST_ACTIVATION"

    return-object p0

    .line 5013
    :pswitch_1b5
    const-string p0, "GSM_SET_BROADCAST_CONFIG"

    return-object p0

    .line 5011
    :pswitch_1b8
    const-string p0, "GSM_GET_BROADCAST_CONFIG"

    return-object p0

    .line 5009
    :pswitch_1bb
    const-string p0, "CDMA_SMS_ACKNOWLEDGE"

    return-object p0

    .line 5007
    :pswitch_1be
    const-string p0, "CDMA_SEND_SMS"

    return-object p0

    .line 5005
    :pswitch_1c1
    const-string p0, "CDMA_VALIDATE_AND_WRITE_AKEY"

    return-object p0

    .line 5003
    :pswitch_1c4
    const-string p0, "CDMA_BURST_DTMF"

    return-object p0

    .line 5001
    :pswitch_1c7
    const-string p0, "CDMA_FLASH"

    return-object p0

    .line 4999
    :pswitch_1ca
    const-string p0, "CDMA_QUERY_PREFERRED_VOICE_PRIVACY_MODE"

    return-object p0

    .line 4997
    :pswitch_1cd
    const-string p0, "CDMA_SET_PREFERRED_VOICE_PRIVACY_MODE"

    return-object p0

    .line 4995
    :pswitch_1d0
    const-string p0, "QUERY_TTY_MODE"

    return-object p0

    .line 4993
    :pswitch_1d3
    const-string p0, "SET_TTY_MODE"

    return-object p0

    .line 4991
    :pswitch_1d6
    const-string p0, "CDMA_QUERY_ROAMING_PREFERENCE"

    return-object p0

    .line 4989
    :pswitch_1d9
    const-string p0, "CDMA_SET_ROAMING_PREFERENCE"

    return-object p0

    .line 4987
    :pswitch_1dc
    const-string p0, "CDMA_SET_SUBSCRIPTION_SOURCE"

    return-object p0

    .line 4985
    :pswitch_1df
    const-string p0, "SET_LOCATION_UPDATES"

    return-object p0

    .line 4983
    :pswitch_1e2
    const-string p0, "GET_NEIGHBORING_CELL_IDS"

    return-object p0

    .line 4981
    :pswitch_1e5
    const-string p0, "GET_PREFERRED_NETWORK_TYPE"

    return-object p0

    .line 4979
    :pswitch_1e8
    const-string p0, "SET_PREFERRED_NETWORK_TYPE"

    return-object p0

    .line 4977
    :pswitch_1eb
    const-string p0, "EXPLICIT_CALL_TRANSFER"

    return-object p0

    .line 4975
    :pswitch_1ee
    const-string p0, "STK_HANDLE_CALL_SETUP_REQUESTED_FROM_SIM"

    return-object p0

    .line 4973
    :pswitch_1f1
    const-string p0, "STK_SEND_TERMINAL_RESPONSE"

    return-object p0

    .line 4971
    :pswitch_1f4
    const-string p0, "STK_SEND_ENVELOPE_COMMAND"

    return-object p0

    .line 4969
    :pswitch_1f7
    const-string p0, "STK_SET_PROFILE"

    return-object p0

    .line 4967
    :pswitch_1fa
    const-string p0, "STK_GET_PROFILE"

    return-object p0

    .line 4965
    :pswitch_1fd
    const-string p0, "QUERY_AVAILABLE_BAND_MODE"

    return-object p0

    .line 4963
    :pswitch_200
    const-string p0, "SET_BAND_MODE"

    return-object p0

    .line 4961
    :pswitch_203
    const-string p0, "DELETE_SMS_ON_SIM"

    return-object p0

    .line 4959
    :pswitch_206
    const-string p0, "WRITE_SMS_TO_SIM"

    return-object p0

    .line 4957
    :pswitch_209
    const-string p0, "SET_SUPP_SVC_NOTIFICATION"

    return-object p0

    .line 4955
    :pswitch_20c
    const-string p0, "SCREEN_STATE"

    return-object p0

    .line 4953
    :pswitch_20f
    const-string p0, "OEM_HOOK_STRINGS"

    return-object p0

    .line 4951
    :pswitch_212
    const-string p0, "OEM_HOOK_RAW"

    return-object p0

    .line 4949
    :pswitch_215
    const-string p0, "RESET_RADIO"

    return-object p0

    .line 4947
    :pswitch_218
    const-string p0, "DATA_CALL_LIST"

    return-object p0

    .line 4945
    :pswitch_21b
    const-string p0, "LAST_DATA_CALL_FAIL_CAUSE"

    return-object p0

    .line 4943
    :pswitch_21e
    const-string p0, "QUERY_CLIP"

    return-object p0

    .line 4941
    :pswitch_221
    const-string p0, "GET_MUTE"

    return-object p0

    .line 4939
    :pswitch_224
    const-string p0, "SET_MUTE"

    return-object p0

    .line 4937
    :pswitch_227
    const-string p0, "SEPARATE_CONNECTION"

    return-object p0

    .line 4935
    :pswitch_22a
    const-string p0, "BASEBAND_VERSION"

    return-object p0

    .line 4933
    :pswitch_22d
    const-string p0, "DTMF_STOP"

    return-object p0

    .line 4931
    :pswitch_230
    const-string p0, "DTMF_START"

    return-object p0

    .line 4929
    :pswitch_233
    const-string p0, "QUERY_AVAILABLE_NETWORKS "

    return-object p0

    .line 4927
    :pswitch_236
    const-string p0, "SET_NETWORK_SELECTION_MANUAL"

    return-object p0

    .line 4925
    :pswitch_239
    const-string p0, "SET_NETWORK_SELECTION_AUTOMATIC"

    return-object p0

    .line 4923
    :pswitch_23c
    const-string p0, "QUERY_NETWORK_SELECTION_MODE"

    return-object p0

    .line 4921
    :pswitch_23f
    const-string p0, "CHANGE_BARRING_PASSWORD"

    return-object p0

    .line 4919
    :pswitch_242
    const-string p0, "SET_FACILITY_LOCK"

    return-object p0

    .line 4917
    :pswitch_245
    const-string p0, "QUERY_FACILITY_LOCK"

    return-object p0

    .line 4915
    :pswitch_248
    const-string p0, "DEACTIVATE_DATA_CALL"

    return-object p0

    .line 4913
    :pswitch_24b
    const-string p0, "ANSWER"

    return-object p0

    .line 4911
    :pswitch_24e
    const-string p0, "GET_IMEISV"

    return-object p0

    .line 4909
    :pswitch_251
    const-string p0, "GET_IMEI"

    return-object p0

    .line 4907
    :pswitch_254
    const-string p0, "SMS_ACKNOWLEDGE"

    return-object p0

    .line 4905
    :pswitch_257
    const-string p0, "SET_CALL_WAITING"

    return-object p0

    .line 4903
    :pswitch_25a
    const-string p0, "QUERY_CALL_WAITING"

    return-object p0

    .line 4901
    :pswitch_25d
    const-string p0, "SET_CALL_FORWARD"

    return-object p0

    .line 4899
    :pswitch_260
    const-string p0, "QUERY_CALL_FORWARD_STATUS"

    return-object p0

    .line 4897
    :pswitch_263
    const-string p0, "SET_CLIR"

    return-object p0

    .line 4895
    :pswitch_266
    const-string p0, "GET_CLIR"

    return-object p0

    .line 4893
    :pswitch_269
    const-string p0, "CANCEL_USSD"

    return-object p0

    .line 4891
    :pswitch_26c
    const-string p0, "SEND_USSD"

    return-object p0

    .line 4889
    :pswitch_26f
    const-string p0, "SIM_IO"

    return-object p0

    .line 4887
    :pswitch_272
    const-string p0, "SETUP_DATA_CALL"

    return-object p0

    .line 4885
    :pswitch_275
    const-string p0, "SEND_SMS_EXPECT_MORE"

    return-object p0

    .line 4883
    :pswitch_278
    const-string p0, "SEND_SMS"

    return-object p0

    .line 4881
    :pswitch_27b
    const-string p0, "DTMF"

    return-object p0

    .line 4879
    :pswitch_27e
    const-string p0, "RADIO_POWER"

    return-object p0

    .line 4877
    :pswitch_281
    const-string p0, "OPERATOR"

    return-object p0

    .line 4875
    :pswitch_284
    const-string p0, "DATA_REGISTRATION_STATE"

    return-object p0

    .line 4873
    :pswitch_287
    const-string p0, "VOICE_REGISTRATION_STATE"

    return-object p0

    .line 4871
    :pswitch_28a
    const-string p0, "SIGNAL_STRENGTH"

    return-object p0

    .line 4869
    :pswitch_28d
    const-string p0, "LAST_CALL_FAIL_CAUSE"

    return-object p0

    .line 4867
    :pswitch_290
    const-string p0, "UDUB"

    return-object p0

    .line 4865
    :pswitch_293
    const-string p0, "CONFERENCE"

    return-object p0

    .line 4863
    :pswitch_296
    const-string p0, "REQUEST_SWITCH_WAITING_OR_HOLDING_AND_ACTIVE"

    return-object p0

    .line 4861
    :pswitch_299
    const-string p0, "HANGUP_FOREGROUND_RESUME_BACKGROUND"

    return-object p0

    .line 4859
    :pswitch_29c
    const-string p0, "HANGUP_WAITING_OR_BACKGROUND"

    return-object p0

    .line 4857
    :pswitch_29f
    const-string p0, "HANGUP"

    return-object p0

    .line 4855
    :pswitch_2a2
    const-string p0, "GET_IMSI"

    return-object p0

    .line 4853
    :pswitch_2a5
    const-string p0, "DIAL"

    return-object p0

    .line 4851
    :pswitch_2a8
    const-string p0, "GET_CURRENT_CALLS"

    return-object p0

    .line 4849
    :pswitch_2ab
    const-string p0, "ENTER_NETWORK_DEPERSONALIZATION"

    return-object p0

    .line 4847
    :pswitch_2ae
    const-string p0, "CHANGE_SIM_PIN2"

    return-object p0

    .line 4845
    :pswitch_2b1
    const-string p0, "CHANGE_SIM_PIN"

    return-object p0

    .line 4843
    :pswitch_2b4
    const-string p0, "ENTER_SIM_PUK2"

    return-object p0

    .line 4841
    :pswitch_2b7
    const-string p0, "ENTER_SIM_PIN2"

    return-object p0

    .line 4839
    :pswitch_2ba
    const-string p0, "ENTER_SIM_PUK"

    return-object p0

    .line 4837
    :pswitch_2bd
    const-string p0, "ENTER_SIM_PIN"

    return-object p0

    .line 4835
    :pswitch_2c0
    const-string p0, "GET_SIM_STATUS"

    return-object p0

    nop

    :pswitch_data_2c4
    .packed-switch 0x1
        :pswitch_2c0
        :pswitch_2bd
        :pswitch_2ba
        :pswitch_2b7
        :pswitch_2b4
        :pswitch_2b1
        :pswitch_2ae
        :pswitch_2ab
        :pswitch_2a8
        :pswitch_2a5
        :pswitch_2a2
        :pswitch_29f
        :pswitch_29c
        :pswitch_299
        :pswitch_296
        :pswitch_293
        :pswitch_290
        :pswitch_28d
        :pswitch_28a
        :pswitch_287
        :pswitch_284
        :pswitch_281
        :pswitch_27e
        :pswitch_27b
        :pswitch_278
        :pswitch_275
        :pswitch_272
        :pswitch_26f
        :pswitch_26c
        :pswitch_269
        :pswitch_266
        :pswitch_263
        :pswitch_260
        :pswitch_25d
        :pswitch_25a
        :pswitch_257
        :pswitch_254
        :pswitch_251
        :pswitch_24e
        :pswitch_24b
        :pswitch_248
        :pswitch_245
        :pswitch_242
        :pswitch_23f
        :pswitch_23c
        :pswitch_239
        :pswitch_236
        :pswitch_233
        :pswitch_230
        :pswitch_22d
        :pswitch_22a
        :pswitch_227
        :pswitch_224
        :pswitch_221
        :pswitch_21e
        :pswitch_21b
        :pswitch_218
        :pswitch_215
        :pswitch_212
        :pswitch_20f
        :pswitch_20c
        :pswitch_209
        :pswitch_206
        :pswitch_203
        :pswitch_200
        :pswitch_1fd
        :pswitch_1fa
        :pswitch_1f7
        :pswitch_1f4
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
        :pswitch_1e8
        :pswitch_1e5
        :pswitch_1e2
        :pswitch_1df
        :pswitch_1dc
        :pswitch_1d9
        :pswitch_1d6
        :pswitch_1d3
        :pswitch_1d0
        :pswitch_1cd
        :pswitch_1ca
        :pswitch_1c7
        :pswitch_1c4
        :pswitch_1c1
        :pswitch_1be
        :pswitch_1bb
        :pswitch_1b8
        :pswitch_1b5
        :pswitch_1b2
        :pswitch_1af
        :pswitch_1ac
        :pswitch_1a9
        :pswitch_1a6
        :pswitch_1a3
        :pswitch_1a0
        :pswitch_19d
        :pswitch_19a
        :pswitch_197
        :pswitch_194
        :pswitch_191
        :pswitch_18e
        :pswitch_18b
        :pswitch_188
        :pswitch_185
        :pswitch_182
        :pswitch_17f
        :pswitch_17c
        :pswitch_179
        :pswitch_176
        :pswitch_173
        :pswitch_170
        :pswitch_16d
        :pswitch_16a
        :pswitch_167
        :pswitch_164
        :pswitch_161
        :pswitch_15e
        :pswitch_15b
        :pswitch_158
        :pswitch_155
        :pswitch_152
        :pswitch_14f
        :pswitch_14c
        :pswitch_149
        :pswitch_146
        :pswitch_143
        :pswitch_140
        :pswitch_13d
        :pswitch_13a
        :pswitch_137
        :pswitch_134
        :pswitch_131
        :pswitch_12e
        :pswitch_12b
        :pswitch_128
        :pswitch_125
        :pswitch_122
        :pswitch_11f
        :pswitch_11c
        :pswitch_119
        :pswitch_116
        :pswitch_113
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
    .end packed-switch

    :pswitch_data_3f8
    .packed-switch 0xc8
        :pswitch_f8
        :pswitch_f5
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
    .end packed-switch
.end method

.method public static blacklist responseToString(I)Ljava/lang/String;
    .registers 7

    packed-switch p0, :pswitch_data_10e

    packed-switch p0, :pswitch_data_178

    packed-switch p0, :pswitch_data_188

    .line 5414
    const-string v0, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5415
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "<unknown response>"

    if-eqz v0, :cond_3d

    .line 5417
    :try_start_19
    const-string v0, "com.mediatek.internal.telephony.MtkRIL"

    .line 5418
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 5419
    const-string v2, "responseToStringEx"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 5421
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_3c} :catch_3d

    move-object v1, p0

    :catch_3d
    :cond_3d
    return-object v1

    .line 5409
    :pswitch_3e
    const-string p0, "UNSOL_SIMULTANEOUS_CALLING_SUPPORT_CHANGED"

    return-object p0

    .line 5407
    :pswitch_41
    const-string p0, "UNSOL_IMEI_MAPPING_CHANGED"

    return-object p0

    .line 5403
    :pswitch_44
    const-string p0, "UNSOL_NOTIFY_ANBR"

    return-object p0

    .line 5401
    :pswitch_47
    const-string p0, "UNSOL_CONNECTION_SETUP_FAILURE"

    return-object p0

    .line 5405
    :pswitch_4a
    const-string p0, "UNSOL_TRIGGER_IMS_DEREGISTRATION"

    return-object p0

    .line 5399
    :pswitch_4d
    const-string p0, "UNSOL_EMERGENCY_NETWORK_SCAN_RESULT"

    return-object p0

    .line 5397
    :pswitch_50
    const-string p0, "UNSOL_BARRING_INFO_CHANGED"

    return-object p0

    .line 5395
    :pswitch_53
    const-string p0, "UNSOL_REGISTRATION_FAILED"

    return-object p0

    .line 5393
    :pswitch_56
    const-string p0, "UNSOL_UICC_APPLICATIONS_ENABLEMENT_CHANGED"

    return-object p0

    .line 5391
    :pswitch_59
    const-string p0, "UNSOL_EMERGENCY_NUMBER_LIST"

    return-object p0

    .line 5389
    :pswitch_5c
    const-string p0, "UNSOL_PHYSICAL_CHANNEL_CONFIG"

    return-object p0

    .line 5387
    :pswitch_5f
    const-string p0, "UNSOL_ICC_SLOT_STATUS"

    return-object p0

    .line 5384
    :pswitch_62
    const-string p0, "UNSOL_SECURITY_ALGORITHMS_UPDATED"

    return-object p0

    .line 5382
    :pswitch_65
    const-string p0, "UNSOL_CELLULAR_IDENTIFIER_DISCLOSED"

    return-object p0

    .line 5380
    :pswitch_68
    const-string p0, "UNSOL_SLICING_CONFIG_CHANGED"

    return-object p0

    .line 5378
    :pswitch_6b
    const-string p0, "UNSOL_RESPONSE_SIM_PHONEBOOK_RECORDS_RECEIVED"

    return-object p0

    .line 5376
    :pswitch_6e
    const-string p0, "UNSOL_RESPONSE_SIM_PHONEBOOK_CHANGED"

    return-object p0

    .line 5374
    :pswitch_71
    const-string p0, "UNSOL_UNTHROTTLE_APN"

    return-object p0

    .line 5372
    :pswitch_74
    const-string p0, "UNSOL_KEEPALIVE_STATUS"

    return-object p0

    .line 5370
    :pswitch_77
    const-string p0, "UNSOL_NETWORK_SCAN_RESULT"

    return-object p0

    .line 5368
    :pswitch_7a
    const-string p0, "UNSOL_CARRIER_INFO_IMSI_ENCRYPTION"

    return-object p0

    .line 5366
    :pswitch_7d
    const-string p0, "UNSOL_MODEM_RESTART"

    return-object p0

    .line 5364
    :pswitch_80
    const-string p0, "UNSOL_PCO_DATA"

    return-object p0

    .line 5362
    :pswitch_83
    const-string p0, "UNSOL_LCE_INFO_RECV"

    return-object p0

    .line 5360
    :pswitch_86
    const-string p0, "UNSOL_STK_CC_ALPHA_NOTIFY"

    return-object p0

    .line 5358
    :pswitch_89
    const-string p0, "UNSOL_ON_SS"

    return-object p0

    .line 5356
    :pswitch_8c
    const-string p0, "UNSOL_RADIO_CAPABILITY"

    return-object p0

    .line 5354
    :pswitch_8f
    const-string p0, "UNSOL_DC_RT_INFO_CHANGED"

    return-object p0

    .line 5352
    :pswitch_92
    const-string p0, "UNSOL_HARDWARE_CONFIG_CHANGED"

    return-object p0

    .line 5350
    :pswitch_95
    const-string p0, "UNSOL_SRVCC_STATE_NOTIFY"

    return-object p0

    .line 5348
    :pswitch_98
    const-string p0, "UNSOL_UICC_SUBSCRIPTION_STATUS_CHANGED"

    return-object p0

    .line 5346
    :pswitch_9b
    const-string p0, "UNSOL_RESPONSE_IMS_NETWORK_STATE_CHANGED"

    return-object p0

    .line 5344
    :pswitch_9e
    const-string p0, "UNSOL_CELL_INFO_LIST"

    return-object p0

    .line 5342
    :pswitch_a1
    const-string p0, "UNSOL_VOICE_RADIO_TECH_CHANGED"

    return-object p0

    .line 5340
    :pswitch_a4
    const-string p0, "UNSOL_RIL_CONNECTED"

    return-object p0

    .line 5338
    :pswitch_a7
    const-string p0, "UNSOL_EXIT_EMERGENCY_CALLBACK_MODE"

    return-object p0

    .line 5336
    :pswitch_aa
    const-string p0, "UNSOL_CDMA_PRL_CHANGED"

    return-object p0

    .line 5334
    :pswitch_ad
    const-string p0, "UNSOL_CDMA_SUBSCRIPTION_SOURCE_CHANGED"

    return-object p0

    .line 5332
    :pswitch_b0
    const-string p0, "UNSOL_RESEND_INCALL_MUTE"

    return-object p0

    .line 5330
    :pswitch_b3
    const-string p0, "UNSOL_RINGBACK_TONE"

    return-object p0

    .line 5328
    :pswitch_b6
    const-string p0, "UNSOL_OEM_HOOK_RAW"

    return-object p0

    .line 5326
    :pswitch_b9
    const-string p0, "UNSOL_CDMA_INFO_REC"

    return-object p0

    .line 5324
    :pswitch_bc
    const-string p0, "UNSOL_CDMA_OTA_PROVISION_STATUS"

    return-object p0

    .line 5322
    :pswitch_bf
    const-string p0, "UNSOL_CDMA_CALL_WAITING"

    return-object p0

    .line 5320
    :pswitch_c2
    const-string p0, "UNSOL_ENTER_EMERGENCY_CALLBACK_MODE"

    return-object p0

    .line 5318
    :pswitch_c5
    const-string p0, "UNSOL_RESTRICTED_STATE_CHANGED"

    return-object p0

    .line 5316
    :pswitch_c8
    const-string p0, "UNSOL_CDMA_RUIM_SMS_STORAGE_FULL"

    return-object p0

    .line 5314
    :pswitch_cb
    const-string p0, "UNSOL_RESPONSE_NEW_BROADCAST_SMS"

    return-object p0

    .line 5312
    :pswitch_ce
    const-string p0, "UNSOL_RESPONSE_CDMA_NEW_SMS"

    return-object p0

    .line 5310
    :pswitch_d1
    const-string p0, "UNSOL_RESPONSE_SIM_STATUS_CHANGED"

    return-object p0

    .line 5308
    :pswitch_d4
    const-string p0, "UNSOL_CALL_RING"

    return-object p0

    .line 5306
    :pswitch_d7
    const-string p0, "UNSOL_SIM_REFRESH"

    return-object p0

    .line 5304
    :pswitch_da
    const-string p0, "UNSOL_SIM_SMS_STORAGE_FULL"

    return-object p0

    .line 5302
    :pswitch_dd
    const-string p0, "UNSOL_STK_CALL_SETUP"

    return-object p0

    .line 5300
    :pswitch_e0
    const-string p0, "UNSOL_STK_EVENT_NOTIFY"

    return-object p0

    .line 5298
    :pswitch_e3
    const-string p0, "UNSOL_STK_PROACTIVE_COMMAND"

    return-object p0

    .line 5296
    :pswitch_e6
    const-string p0, "UNSOL_STK_SESSION_END"

    return-object p0

    .line 5294
    :pswitch_e9
    const-string p0, "UNSOL_SUPP_SVC_NOTIFICATION"

    return-object p0

    .line 5292
    :pswitch_ec
    const-string p0, "UNSOL_DATA_CALL_LIST_CHANGED"

    return-object p0

    .line 5290
    :pswitch_ef
    const-string p0, "UNSOL_SIGNAL_STRENGTH"

    return-object p0

    .line 5288
    :pswitch_f2
    const-string p0, "UNSOL_NITZ_TIME_RECEIVED"

    return-object p0

    .line 5286
    :pswitch_f5
    const-string p0, "UNSOL_ON_USSD_REQUEST"

    return-object p0

    .line 5284
    :pswitch_f8
    const-string p0, "UNSOL_ON_USSD"

    return-object p0

    .line 5282
    :pswitch_fb
    const-string p0, "UNSOL_RESPONSE_NEW_SMS_ON_SIM"

    return-object p0

    .line 5280
    :pswitch_fe
    const-string p0, "UNSOL_RESPONSE_NEW_SMS_STATUS_REPORT"

    return-object p0

    .line 5278
    :pswitch_101
    const-string p0, "UNSOL_RESPONSE_NEW_SMS"

    return-object p0

    .line 5276
    :pswitch_104
    const-string p0, "UNSOL_RESPONSE_NETWORK_STATE_CHANGED"

    return-object p0

    .line 5274
    :pswitch_107
    const-string p0, "UNSOL_RESPONSE_CALL_STATE_CHANGED"

    return-object p0

    .line 5272
    :pswitch_10a
    const-string p0, "UNSOL_RESPONSE_RADIO_STATE_CHANGED"

    return-object p0

    nop

    :pswitch_data_10e
    .packed-switch 0x3e8
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
    .end packed-switch

    :pswitch_data_178
    .packed-switch 0x41c
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
    .end packed-switch

    :pswitch_data_188
    .packed-switch 0x44c
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
    .end packed-switch
.end method

.method public static blacklist scanTypeToString(I)Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    .line 4647
    const-string p0, "NO_PREFERENCE"

    return-object p0

    .line 4645
    :cond_9
    const-string p0, "FULL_SERVICE"

    return-object p0

    .line 4643
    :cond_c
    const-string p0, "LIMITED_SERVICE"

    return-object p0
.end method

.method public static blacklist setupDataReasonToString(I)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_25

    const/4 v0, 0x1

    if-eq p0, v0, :cond_22

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1f

    .line 4802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4798
    :cond_1f
    const-string p0, "HANDOVER"

    return-object p0

    .line 4796
    :cond_22
    const-string p0, "NORMAL"

    return-object p0

    .line 4800
    :cond_25
    const-string p0, "UNKNOWN"

    return-object p0
.end method
