.class public Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
.super Ljava/lang/Object;
.source "UwbCapability.java"


# instance fields
.field private mAoaSupport:Ljava/util/Optional;

.field private mBlockStriding:Ljava/util/Optional;

.field private mBprfParameterSet:Ljava/util/Optional;

.field private mCcConstraintLength:Ljava/util/Optional;

.field private mChannels:Ljava/util/Optional;

.field private mDeviceRoles:Ljava/util/Optional;

.field private mExtendedMacSupport:Ljava/util/Optional;

.field private mHoppingMode:Ljava/util/Optional;

.field private mHprfParameterSet:Ljava/util/Optional;

.field private mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMultiNodeMode:Ljava/util/Optional;

.field private mRangingMethod:Ljava/util/Optional;

.field private mRangingTimeStruct:Ljava/util/Optional;

.field private mRframeConfig:Ljava/util/Optional;

.field private mScheduledMode:Ljava/util/Optional;

.field private mStsConfig:Ljava/util/Optional;

.field private mUwbInitiationTime:Ljava/util/Optional;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 800
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 802
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 803
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 804
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 805
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 807
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mDeviceRoles:Ljava/util/Optional;

    .line 808
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingMethod:Ljava/util/Optional;

    .line 809
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mStsConfig:Ljava/util/Optional;

    .line 811
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMultiNodeMode:Ljava/util/Optional;

    .line 812
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    .line 813
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mScheduledMode:Ljava/util/Optional;

    .line 814
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHoppingMode:Ljava/util/Optional;

    .line 815
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBlockStriding:Ljava/util/Optional;

    .line 816
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    .line 817
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mChannels:Ljava/util/Optional;

    .line 818
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRframeConfig:Ljava/util/Optional;

    .line 820
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mCcConstraintLength:Ljava/util/Optional;

    .line 822
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBprfParameterSet:Ljava/util/Optional;

    .line 824
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHprfParameterSet:Ljava/util/Optional;

    .line 825
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mAoaSupport:Ljava/util/Optional;

    .line 826
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mExtendedMacSupport:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/uwb/secure/csml/UwbCapability;
    .registers 24

    move-object/from16 v0, p0

    .line 947
    new-instance v1, Lcom/android/server/uwb/secure/csml/UwbCapability;

    move-object v2, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v3, v2

    iget-object v2, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v4, v3

    iget-object v3, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v5, v4

    iget-object v4, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v6, v5

    iget-object v5, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mDeviceRoles:Ljava/util/Optional;

    move-object v7, v6

    iget-object v6, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingMethod:Ljava/util/Optional;

    move-object v8, v7

    iget-object v7, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mStsConfig:Ljava/util/Optional;

    move-object v9, v8

    iget-object v8, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMultiNodeMode:Ljava/util/Optional;

    move-object v10, v9

    iget-object v9, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    move-object v11, v10

    iget-object v10, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mScheduledMode:Ljava/util/Optional;

    move-object v12, v11

    iget-object v11, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHoppingMode:Ljava/util/Optional;

    move-object v13, v12

    iget-object v12, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBlockStriding:Ljava/util/Optional;

    move-object v14, v13

    iget-object v13, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    move-object v15, v14

    iget-object v14, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mChannels:Ljava/util/Optional;

    move-object/from16 v16, v15

    iget-object v15, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRframeConfig:Ljava/util/Optional;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mCcConstraintLength:Ljava/util/Optional;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBprfParameterSet:Ljava/util/Optional;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHprfParameterSet:Ljava/util/Optional;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mAoaSupport:Ljava/util/Optional;

    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mExtendedMacSupport:Ljava/util/Optional;

    const/16 v21, 0x0

    move-object/from16 v22, v20

    move-object/from16 v20, v0

    move-object/from16 v0, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v22

    move-object/from16 v22, v19

    move-object/from16 v19, v1

    move-object/from16 v1, v17

    move-object/from16 v17, v22

    invoke-direct/range {v0 .. v21}, Lcom/android/server/uwb/secure/csml/UwbCapability;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/UwbCapability-IA;)V

    return-object v0
.end method

.method setAoaSupport(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 937
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mAoaSupport:Ljava/util/Optional;

    return-object p0
.end method

.method setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 892
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBlockStriding:Ljava/util/Optional;

    return-object p0
.end method

.method setBprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 925
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mBprfParameterSet:Ljava/util/Optional;

    return-object p0
.end method

.method setCcConstraintLength(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 919
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mCcConstraintLength:Ljava/util/Optional;

    return-object p0
.end method

.method setChannels(Ljava/util/List;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 902
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mChannels:Ljava/util/Optional;

    return-object p0
.end method

.method setDeviceRoles(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 854
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mDeviceRoles:Ljava/util/Optional;

    return-object p0
.end method

.method setExtendedMacSupport(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 942
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mExtendedMacSupport:Ljava/util/Optional;

    return-object p0
.end method

.method setHoppingMode(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 887
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHoppingMode:Ljava/util/Optional;

    return-object p0
.end method

.method setHprfParameterSet(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 931
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mHprfParameterSet:Ljava/util/Optional;

    return-object p0
.end method

.method setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 848
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 836
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMaxPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 842
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinMacVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 830
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMinPhyVersionSupported:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setMultiMode(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 872
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMultiNodeMode:Ljava/util/Optional;

    return-object p0
.end method

.method setMultiNodeMode(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 908
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mMultiNodeMode:Ljava/util/Optional;

    return-object p0
.end method

.method setRFrameConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 914
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRframeConfig:Ljava/util/Optional;

    return-object p0
.end method

.method setRangingMethod(B)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 860
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingMethod:Ljava/util/Optional;

    return-object p0
.end method

.method setRangingTimeStruct(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 877
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    return-object p0
.end method

.method setScheduledMode(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 882
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mScheduledMode:Ljava/util/Optional;

    return-object p0
.end method

.method setStsConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 866
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mStsConfig:Ljava/util/Optional;

    return-object p0
.end method

.method setUwbInitiationTime(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;
    .registers 2

    .line 897
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/UwbCapability$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    return-object p0
.end method
