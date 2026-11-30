.class public Lcom/android/server/uwb/secure/csml/UwbCapability;
.super Ljava/lang/Object;
.source "UwbCapability.java"


# instance fields
.field public final mAoaSupport:Ljava/util/Optional;

.field public final mBlockStriding:Ljava/util/Optional;

.field public final mBprfParameterSet:Ljava/util/Optional;

.field public final mCcConstraintLength:Ljava/util/Optional;

.field public final mChannels:Ljava/util/Optional;

.field public final mDeviceRoles:Ljava/util/Optional;

.field public final mExtendedMacSupport:Ljava/util/Optional;

.field public final mHoppingMode:Ljava/util/Optional;

.field public final mHprfParameterSet:Ljava/util/Optional;

.field public final mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field public final mMultiNodeMode:Ljava/util/Optional;

.field public final mRangingMethod:Ljava/util/Optional;

.field public final mRangingTimeStruct:Ljava/util/Optional;

.field public final mRframeConfig:Ljava/util/Optional;

.field public final mScheduledMode:Ljava/util/Optional;

.field public final mStsConfig:Ljava/util/Optional;

.field public final mUwbInitiationTime:Ljava/util/Optional;


# direct methods
.method public static synthetic $r8$lambda$KIiLsyJrNfuJTt-v7GW5ood9OiE(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Byte;)V
    .registers 3

    const/16 v0, 0x87

    .line 247
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$Q9Mx6wg-lzP162Cu7SCLBmZFZcw(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Byte;)V
    .registers 3

    const/16 v0, 0x91

    .line 329
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$Ygo4K56gXFllxUfxQ-DNXVnf5UU(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 253
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x89

    .line 252
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$btyLMeSg9WwYAff-IKPkRAZS24c(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Byte;)V
    .registers 3

    const/16 v0, 0x86

    .line 244
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$sZqMi-aPJstrcbXlvem3eFMrqu4(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 256
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x8a

    .line 255
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$utDhWoLCLPe_mxgyk2aCgldvews(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Boolean;)V
    .registers 3

    .line 250
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x88

    .line 249
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 21

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 154
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 155
    iput-object p3, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 156
    iput-object p4, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 157
    iput-object p5, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    .line 158
    iput-object p6, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    .line 159
    iput-object p7, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    .line 160
    iput-object p8, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMultiNodeMode:Ljava/util/Optional;

    .line 161
    iput-object p9, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingTimeStruct:Ljava/util/Optional;

    .line 162
    iput-object p10, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mScheduledMode:Ljava/util/Optional;

    .line 163
    iput-object p11, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHoppingMode:Ljava/util/Optional;

    .line 164
    iput-object p12, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBlockStriding:Ljava/util/Optional;

    .line 165
    iput-object p13, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mUwbInitiationTime:Ljava/util/Optional;

    .line 166
    iput-object p14, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    .line 167
    iput-object p15, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    move-object/from16 p1, p16

    .line 168
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    move-object/from16 p1, p17

    .line 169
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBprfParameterSet:Ljava/util/Optional;

    move-object/from16 p1, p18

    .line 170
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHprfParameterSet:Ljava/util/Optional;

    move-object/from16 p1, p19

    .line 171
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    move-object/from16 p1, p20

    .line 172
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mExtendedMacSupport:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability-IA;)V
    .registers 22

    .line 0
    invoke-direct/range {p0 .. p20}, Lcom/android/server/uwb/secure/csml/UwbCapability;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/secure/csml/UwbCapability;
    .registers 12

    .line 614
    new-instance v0, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    const/16 v1, 0x12

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 615
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    .line 616
    new-instance p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;-><init>()V

    const/16 v1, 0x80

    .line 618
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_3b

    .line 619
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v2

    .line 620
    array-length v8, v2

    if-ne v8, v5, :cond_3b

    .line 621
    new-instance v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v9, v2, v4

    aget-byte v10, v2, v7

    invoke-direct {v8, v9, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 623
    new-instance v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v10, v2, v6

    aget-byte v2, v2, v3

    invoke-direct {v9, v10, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 625
    invoke-virtual {p0, v8}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    .line 626
    invoke-virtual {p0, v9}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_3b
    const/16 v2, 0x81

    .line 629
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v8

    if-eqz v8, :cond_62

    .line 630
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v2

    .line 631
    array-length v8, v2

    if-ne v8, v5, :cond_62

    .line 632
    new-instance v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v9, v2, v4

    aget-byte v10, v2, v7

    invoke-direct {v8, v9, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 634
    new-instance v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    aget-byte v10, v2, v6

    aget-byte v2, v2, v3

    invoke-direct {v9, v10, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 636
    invoke-virtual {p0, v8}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    .line 637
    invoke-virtual {p0, v9}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_62
    const/16 v2, 0x82

    .line 640
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_9b

    .line 641
    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v3

    .line 643
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 644
    invoke-static {v2, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_88

    .line 645
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 647
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 650
    :cond_88
    invoke-static {v2, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_98

    .line 651
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v3, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 653
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v3, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 656
    :cond_98
    invoke-virtual {p0, v3}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setDeviceRoles(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_9b
    const/16 v2, 0x83

    .line 658
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_ae

    .line 659
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setRangingMethod(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_ae
    const/16 v2, 0x84

    .line 661
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_e8

    .line 662
    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v3

    .line 664
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 665
    invoke-static {v2, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_cf

    .line 666
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 668
    :cond_cf
    invoke-static {v2, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_da

    .line 669
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 671
    :cond_da
    invoke-static {v2, v5}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_e5

    .line 672
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v3, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 676
    :cond_e5
    invoke-virtual {p0, v3}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setStsConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_e8
    const/16 v2, 0x85

    .line 678
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_122

    .line 679
    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v3

    .line 681
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 682
    invoke-static {v2, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_109

    .line 683
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 685
    :cond_109
    invoke-static {v2, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_114

    .line 686
    sget-object v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_ONE_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v3, v8}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 688
    :cond_114
    invoke-static {v2, v5}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_11f

    .line 689
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_MANY_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v3, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 691
    :cond_11f
    invoke-virtual {p0, v3}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMultiMode(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_122
    const/16 v2, 0x86

    .line 693
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_131

    .line 695
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    .line 694
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setRangingTimeStruct(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_131
    const/16 v2, 0x87

    .line 697
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_140

    .line 698
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setScheduledMode(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_140
    const/16 v2, 0x88

    .line 700
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_15c

    .line 701
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    if-ne v2, v7, :cond_154

    move v2, v7

    goto :goto_155

    :cond_154
    move v2, v4

    :goto_155
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setHoppingMode(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_15c
    const/16 v2, 0x89

    .line 703
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_178

    .line 704
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    if-ne v2, v7, :cond_170

    move v2, v7

    goto :goto_171

    :cond_170
    move v2, v4

    :goto_171
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_178
    const/16 v2, 0x8a

    .line 706
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    if-eqz v3, :cond_192

    .line 708
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    if-ne v2, v7, :cond_18b

    move v4, v7

    :cond_18b
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 707
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setUwbInitiationTime(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_192
    const/16 v2, 0x8b

    .line 710
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_226

    .line 711
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 712
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 713
    invoke-static {v2, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1b7

    const/4 v8, 0x5

    .line 714
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 716
    :cond_1b7
    invoke-static {v2, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1c5

    const/4 v8, 0x6

    .line 717
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 719
    :cond_1c5
    invoke-static {v2, v5}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1d2

    .line 720
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 722
    :cond_1d2
    invoke-static {v2, v4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1e1

    const/16 v8, 0x9

    .line 723
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1e1
    const/16 v8, 0x10

    .line 725
    invoke-static {v2, v8}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1f2

    const/16 v8, 0xa

    .line 726
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1f2
    const/16 v8, 0x20

    .line 728
    invoke-static {v2, v8}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_203

    const/16 v8, 0xc

    .line 729
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_203
    const/16 v8, 0x40

    .line 731
    invoke-static {v2, v8}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_214

    const/16 v8, 0xd

    .line 732
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 734
    :cond_214
    invoke-static {v2, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_223

    const/16 v1, 0xe

    .line 735
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    :cond_223
    invoke-virtual {p0, v3}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setChannels(Ljava/util/List;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_226
    const/16 v1, 0x8c

    .line 739
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_260

    .line 740
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 742
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 743
    invoke-static {v1, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_247

    .line 744
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 746
    :cond_247
    invoke-static {v1, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_252

    .line 747
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 749
    :cond_252
    invoke-static {v1, v4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_25d

    .line 750
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 752
    :cond_25d
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setRFrameConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_260
    const/16 v1, 0x8d

    .line 754
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_273

    .line 755
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 756
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setCcConstraintLength(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_273
    const/16 v1, 0x90

    .line 758
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_2b8

    .line 759
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 761
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 762
    invoke-static {v1, v7}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_294

    .line 763
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 765
    :cond_294
    invoke-static {v1, v6}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_29f

    .line 766
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 768
    :cond_29f
    invoke-static {v1, v5}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_2aa

    .line 769
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 771
    :cond_2aa
    invoke-static {v1, v4}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_2b5

    .line 772
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 774
    :cond_2b5
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setAoaSupport(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_2b8
    const/16 v1, 0x8e

    .line 776
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_2d3

    .line 777
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 781
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    move-result-object v2

    .line 780
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    .line 782
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setBprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_2d3
    const/16 v1, 0x8f

    .line 784
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_2f0

    const/16 v1, 0x8f

    .line 785
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 789
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    move-result-object v2

    .line 788
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    .line 790
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setHprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    :cond_2f0
    const/16 v1, 0x91

    .line 792
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_301

    const/16 v1, 0x91

    .line 794
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    .line 793
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setExtendedMacSupport(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    .line 796
    :cond_301
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->build()Lcom/android/server/uwb/secure/csml/UwbCapability;

    move-result-object p0

    return-object p0
.end method

.method public static fromFiRaSpecificationParam(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/server/uwb/secure/csml/UwbCapability;
    .registers 3

    .line 376
    new-instance v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;-><init>()V

    .line 377
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMinPhyVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 378
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMaxPhyVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 379
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMinMacVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 380
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMaxMacVersionSupported()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 381
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getDeviceRoleCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setDeviceRoles(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 382
    invoke-static {p0}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getRangingMethod(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setRangingMethod(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 383
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getStsCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setStsConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 384
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getMultiNodeCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setMultiNodeMode(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 385
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasBlockStridingSupport()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 386
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasInitiationTimeSupport()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setUwbInitiationTime(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 387
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getSupportedChannels()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setChannels(Ljava/util/List;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 388
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getRframeCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setRFrameConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 390
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getPsduDataRateCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    .line 389
    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/UwbCapability;->getCcConstraintLength(Ljava/util/EnumSet;)B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setCcConstraintLength(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 391
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getBprfParameterSetCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setBprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 392
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getHprfParameterSetCapabilities()Ljava/util/EnumSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setHprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object v0

    .line 393
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getAoaCapabilities()Ljava/util/EnumSet;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->setAoaSupport(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;

    move-result-object p0

    .line 394
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->build()Lcom/android/server/uwb/secure/csml/UwbCapability;

    move-result-object p0

    return-object p0
.end method

.method private static getCcConstraintLength(Ljava/util/EnumSet;)B
    .registers 3

    .line 400
    invoke-virtual {p0}, Ljava/util/EnumSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 401
    invoke-virtual {p0, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_27M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 403
    invoke-virtual {p0, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v0, 0x1

    .line 407
    :goto_1a
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_7M80_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {p0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_31M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 409
    invoke-virtual {p0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_2c

    :cond_2b
    return v0

    :cond_2c
    :goto_2c
    or-int/lit8 p0, v0, 0x2

    int-to-byte p0, p0

    return p0
.end method

.method private static getRangingMethod(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)B
    .registers 4

    .line 353
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->getRangingRoundCapabilities()Ljava/util/EnumSet;

    move-result-object v0

    .line 355
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 358
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasNonDeferredModeSupport()Z

    move-result v1

    if-eqz v1, :cond_15

    const/16 v1, 0x14

    goto :goto_18

    :cond_15
    const/4 v1, 0x4

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    .line 362
    :goto_18
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_SS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    .line 363
    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    or-int/lit8 v0, v1, 0x2

    .line 365
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasNonDeferredModeSupport()Z

    move-result p0

    if-eqz p0, :cond_2b

    or-int/lit8 v1, v1, 0xa

    goto :goto_2c

    :cond_2b
    move v1, v0

    :cond_2c
    :goto_2c
    int-to-byte p0, v1

    return p0
.end method

.method private static isBitSet(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private static isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z
    .registers 2

    .line 340
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_7

    .line 343
    :catch_4
    :try_start_4
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_7} :catch_9

    :goto_7
    const/4 p0, 0x1

    return p0

    :catch_9
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method getPreferredBlockStriding(Ljava/util/Optional;)Z
    .registers 4

    .line 601
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBlockStriding:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_2c

    .line 604
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBlockStriding:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2c

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 p0, 0x1

    return p0

    :cond_2c
    :goto_2c
    return v1
.end method

.method getPreferredChannel(Ljava/util/Optional;)Ljava/util/Optional;
    .registers 4

    const/16 v0, 0x9

    .line 543
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 542
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    :cond_14
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    .line 543
    invoke-virtual {v1}, Ljava/util/Optional;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 544
    :cond_28
    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 545
    :cond_3c
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 547
    :cond_41
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 548
    invoke-interface {p0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 549
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 551
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method getPreferredConstrainLengthOfConvolutionalCode(Ljava/util/Optional;)I
    .registers 4

    .line 564
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_2d

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_2d

    .line 567
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    and-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_2d

    const/4 p0, 0x7

    return p0

    :cond_2d
    :goto_2d
    return v1
.end method

.method getPreferredHoppingMode(Ljava/util/Optional;)Z
    .registers 4

    .line 555
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHoppingMode:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_2c

    .line 558
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHoppingMode:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2c

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 p0, 0x1

    return p0

    :cond_2c
    :goto_2c
    return v1
.end method

.method getPreferredMacAddressMode(Ljava/util/Optional;)I
    .registers 3

    .line 473
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mExtendedMacSupport:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mExtendedMacSupport:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    if-eqz p0, :cond_2a

    .line 474
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    if-eqz p0, :cond_2a

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x2

    return p0

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method getPreferredMacVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 5

    .line 461
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-ge v0, v1, :cond_d

    goto :goto_26

    .line 463
    :cond_d
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    .line 465
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    if-le v0, v1, :cond_1c

    return-object v2

    :cond_1c
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v1

    if-ge v0, v1, :cond_27

    :goto_26
    return-object p1

    .line 468
    :cond_27
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method getPreferredPhyVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 5

    .line 447
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-ge v0, v1, :cond_d

    goto :goto_26

    .line 449
    :cond_d
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    .line 451
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    if-le v0, v1, :cond_1c

    return-object v2

    :cond_1c
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v1

    if-ge v0, v1, :cond_27

    :goto_26
    return-object p1

    .line 454
    :cond_27
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method getPreferredRangingMethod(Ljava/util/Optional;)I
    .registers 4

    .line 576
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_44

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_44

    .line 580
    :cond_10
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    and-int/2addr p0, p1

    int-to-byte p0, p0

    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_2d

    return v1

    :cond_2d
    and-int/lit8 p1, p0, 0x10

    if-eqz p1, :cond_33

    const/4 p0, 0x4

    return p0

    :cond_33
    and-int/lit8 p1, p0, 0x2

    const/4 v0, 0x1

    if-eqz p1, :cond_39

    return v0

    :cond_39
    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_3f

    const/4 p0, 0x3

    return p0

    :cond_3f
    and-int/2addr p0, v0

    if-eqz p0, :cond_44

    const/4 p0, 0x5

    return p0

    :cond_44
    :goto_44
    return v1
.end method

.method getPreferredRframeConfig(Ljava/util/Optional;)I
    .registers 5

    .line 493
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_69

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_69

    .line 496
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 497
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/EnumSet;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    return v1

    .line 501
    :cond_2d
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 502
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/EnumSet;

    invoke-virtual {v0, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    const/4 p0, 0x1

    return p0

    .line 506
    :cond_4b
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/EnumSet;

    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {p0, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_69

    .line 507
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/EnumSet;

    invoke-virtual {p0, v0}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_69

    const/4 p0, 0x0

    return p0

    :cond_69
    :goto_69
    return v1
.end method

.method getPreferredScheduleMode(Ljava/util/Optional;)I
    .registers 4

    .line 482
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mScheduledMode:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2b

    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mScheduledMode:Ljava/util/Optional;

    .line 483
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    and-int/2addr p0, p1

    and-int/2addr p0, v1

    if-eqz p0, :cond_2b

    const/4 p0, 0x0

    return p0

    :cond_2b
    return v1
.end method

.method getPreferredStsConfig(Ljava/util/Optional;Z)I
    .registers 6

    const/4 v0, 0x1

    if-nez p2, :cond_4

    return v0

    .line 521
    :cond_4
    iget-object p2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {p2}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    const/4 v1, 0x2

    if-eqz p2, :cond_14

    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_14

    return v1

    .line 525
    :cond_14
    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2a

    iget-object p2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {p2, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5c

    :cond_2a
    iget-object p2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    .line 527
    invoke-virtual {p2}, Ljava/util/Optional;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_40

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {p2, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5c

    :cond_40
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    .line 529
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/EnumSet;

    sget-object p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {p0, p2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5d

    .line 531
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/EnumSet;

    invoke-virtual {p0, p2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5d

    :cond_5c
    return v1

    :cond_5d
    return v0
.end method

.method isCompatibleTo(Lcom/android/server/uwb/secure/csml/UwbCapability;)Z
    .registers 5

    .line 420
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_77

    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 421
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 422
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-ge v0, v1, :cond_1e

    goto :goto_77

    .line 424
    :cond_1e
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v1

    if-gt v0, v1, :cond_77

    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 425
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 426
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v1

    if-ge v0, v1, :cond_3b

    goto :goto_77

    .line 431
    :cond_3b
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-gt v0, v1, :cond_77

    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 432
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 433
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    if-ge v0, v1, :cond_58

    goto :goto_77

    .line 435
    :cond_58
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v0

    iget-object v1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v1

    if-gt v0, v1, :cond_77

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 436
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result p0

    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 437
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result p1

    if-ge p0, p1, :cond_75

    goto :goto_77

    :cond_75
    const/4 p0, 0x1

    return p0

    :cond_77
    :goto_77
    return v2
.end method

.method public toBytes()[B
    .registers 11

    .line 180
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 182
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v1

    int-to-byte v1, v1

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 183
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v2

    int-to-byte v2, v2

    iget-object v3, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 184
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v3

    int-to-byte v3, v3

    iget-object v4, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 185
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v4

    int-to-byte v4, v4

    const/4 v5, 0x4

    new-array v6, v5, [B

    const/4 v7, 0x0

    aput-byte v1, v6, v7

    const/4 v1, 0x1

    aput-byte v2, v6, v1

    const/4 v2, 0x2

    aput-byte v3, v6, v2

    const/4 v3, 0x3

    aput-byte v4, v6, v3

    const/16 v4, 0x80

    .line 181
    invoke-virtual {v0, v4, v6}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    iget-object v4, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 188
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v4

    int-to-byte v4, v4

    iget-object v6, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 189
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v6

    int-to-byte v6, v6

    iget-object v8, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 190
    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v8

    int-to-byte v8, v8

    iget-object v9, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 191
    invoke-virtual {v9}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMinor()I

    move-result v9

    int-to-byte v9, v9

    new-array v5, v5, [B

    aput-byte v4, v5, v7

    aput-byte v6, v5, v1

    aput-byte v8, v5, v2

    aput-byte v9, v5, v3

    const/16 v2, 0x81

    .line 187
    invoke-virtual {v0, v2, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 193
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_b3

    .line 195
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8b

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    .line 197
    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8b

    move v7, v1

    .line 201
    :cond_8b
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ae

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mDeviceRoles:Ljava/util/Optional;

    .line 203
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ae

    or-int/lit8 v1, v7, 0x2

    int-to-byte v7, v1

    :cond_ae
    const/16 v1, 0x82

    .line 207
    invoke-virtual {v0, v1, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 209
    :cond_b3
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_cc

    .line 210
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingMethod:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    const/16 v2, 0x83

    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 212
    :cond_cc
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_10d

    .line 214
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 217
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f5

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 220
    :cond_f5
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mStsConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_108

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    :cond_108
    const/16 v2, 0x84

    .line 225
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 227
    :cond_10d
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMultiNodeMode:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_14e

    .line 229
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMultiNodeMode:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 233
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMultiNodeMode:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_ONE_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_136

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 237
    :cond_136
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mMultiNodeMode:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_MANY_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_149

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    :cond_149
    const/16 v2, 0x85

    .line 241
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 243
    :cond_14e
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRangingTimeStruct:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 246
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mScheduledMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 249
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHoppingMode:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 252
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBlockStriding:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 255
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mUwbInitiationTime:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 257
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_23e

    .line 259
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 262
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1af

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 265
    :cond_1af
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c6

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    .line 268
    :cond_1c6
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1dd

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    .line 271
    :cond_1dd
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f4

    or-int/lit8 v1, v1, 0x10

    int-to-byte v1, v1

    .line 274
    :cond_1f4
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20b

    or-int/lit8 v1, v1, 0x20

    int-to-byte v1, v1

    .line 277
    :cond_20b
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0xd

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_222

    or-int/lit8 v1, v1, 0x40

    int-to-byte v1, v1

    .line 280
    :cond_222
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mChannels:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/16 v3, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_239

    or-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    :cond_239
    const/16 v2, 0x8b

    .line 283
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 285
    :cond_23e
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_27f

    .line 287
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 291
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_267

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 295
    :cond_267
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mRframeConfig:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27a

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    :cond_27a
    const/16 v2, 0x8c

    .line 299
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 301
    :cond_27f
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_298

    .line 302
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mCcConstraintLength:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Byte;

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    const/16 v2, 0x8d

    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 304
    :cond_298
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBprfParameterSet:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_2b2

    .line 305
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mBprfParameterSet:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    int-to-byte v1, v1

    const/16 v2, 0x8e

    .line 306
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 308
    :cond_2b2
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHprfParameterSet:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_2cc

    .line 309
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mHprfParameterSet:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toInt(Ljava/util/Set;)I

    move-result v1

    int-to-byte v1, v1

    const/16 v2, 0x8f

    .line 310
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 312
    :cond_2cc
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_320

    .line 314
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/EnumSet;

    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 317
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f5

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    .line 320
    :cond_2f5
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_308

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    .line 323
    :cond_308
    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mAoaSupport:Ljava/util/Optional;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/EnumSet;

    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31b

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    :cond_31b
    const/16 v2, 0x90

    .line 326
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 328
    :cond_320
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability;->mExtendedMacSupport:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Lcom/android/server/uwb/secure/csml/UwbCapability$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 331
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object p0

    return-object p0
.end method
