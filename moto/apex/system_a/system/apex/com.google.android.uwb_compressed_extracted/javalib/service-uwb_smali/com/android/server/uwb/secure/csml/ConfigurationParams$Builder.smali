.class Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
.super Ljava/lang/Object;
.source "ConfigurationParams.java"


# instance fields
.field private mBlockStriding:Ljava/util/Optional;

.field private mCcConstraintLength:Ljava/util/Optional;

.field private mChannel:Ljava/util/Optional;

.field private mControleeShortMacAddress:Ljava/util/Optional;

.field private mControllerMacAddress:Ljava/util/Optional;

.field private mDeviceRole:Ljava/util/Optional;

.field private mHoppingMode:Ljava/util/Optional;

.field private mKeyRotationRate:Ljava/util/Optional;

.field private mMacAddressMode:Ljava/util/Optional;

.field private mMacFcsType:Ljava/util/Optional;

.field private mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mMaxContentionPhaseLength:Ljava/util/Optional;

.field private mMaxRangingRoundRetry:Ljava/util/Optional;

.field private mMultiNodeMode:Ljava/util/Optional;

.field private mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mPreambleCodeIndex:Ljava/util/Optional;

.field private mPrfMode:Ljava/util/Optional;

.field private mRangingIntervalMs:Ljava/util/Optional;

.field private mRangingMethod:Ljava/util/Optional;

.field private mRangingTimeStruct:Ljava/util/Optional;

.field private mResultReportConfig:Ljava/util/Optional;

.field private mRframeConfig:Ljava/util/Optional;

.field private mScheduleMode:Ljava/util/Optional;

.field private mSlotDuration:Ljava/util/Optional;

.field private mSlotsPerRangingRound:Ljava/util/Optional;

.field private mSp0PhyParameterSet:Ljava/util/Optional;

.field private mSp1PhyParameterSet:Ljava/util/Optional;

.field private mSp3PhyParameterSet:Ljava/util/Optional;

.field private mStsConfig:Ljava/util/Optional;

.field private mUwbInitiationTime:Ljava/util/Optional;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 475
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 477
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 478
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-direct {v0, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 480
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mDeviceRole:Ljava/util/Optional;

    .line 482
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingMethod:Ljava/util/Optional;

    .line 483
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mStsConfig:Ljava/util/Optional;

    .line 485
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMultiNodeMode:Ljava/util/Optional;

    .line 486
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    .line 487
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mScheduleMode:Ljava/util/Optional;

    .line 488
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mHoppingMode:Ljava/util/Optional;

    .line 489
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mBlockStriding:Ljava/util/Optional;

    .line 490
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    .line 491
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mChannel:Ljava/util/Optional;

    .line 492
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRframeConfig:Ljava/util/Optional;

    .line 494
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mCcConstraintLength:Ljava/util/Optional;

    .line 495
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPrfMode:Ljava/util/Optional;

    .line 496
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp0PhyParameterSet:Ljava/util/Optional;

    .line 497
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp1PhyParameterSet:Ljava/util/Optional;

    .line 498
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp3PhyParameterSet:Ljava/util/Optional;

    .line 499
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPreambleCodeIndex:Ljava/util/Optional;

    .line 501
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mResultReportConfig:Ljava/util/Optional;

    .line 502
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacAddressMode:Ljava/util/Optional;

    .line 503
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControleeShortMacAddress:Ljava/util/Optional;

    .line 504
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControllerMacAddress:Ljava/util/Optional;

    .line 505
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotsPerRangingRound:Ljava/util/Optional;

    .line 506
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxContentionPhaseLength:Ljava/util/Optional;

    .line 507
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotDuration:Ljava/util/Optional;

    .line 508
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingIntervalMs:Ljava/util/Optional;

    .line 509
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mKeyRotationRate:Ljava/util/Optional;

    .line 510
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacFcsType:Ljava/util/Optional;

    .line 511
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxRangingRoundRetry:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/uwb/secure/csml/ConfigurationParams;
    .registers 33

    move-object/from16 v0, p0

    .line 684
    new-instance v1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    move-object v2, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v3, v2

    iget-object v2, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-object v4, v3

    iget-object v3, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mDeviceRole:Ljava/util/Optional;

    move-object v5, v4

    iget-object v4, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingMethod:Ljava/util/Optional;

    move-object v6, v5

    iget-object v5, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mStsConfig:Ljava/util/Optional;

    move-object v7, v6

    iget-object v6, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMultiNodeMode:Ljava/util/Optional;

    move-object v8, v7

    iget-object v7, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    move-object v9, v8

    iget-object v8, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mScheduleMode:Ljava/util/Optional;

    move-object v10, v9

    iget-object v9, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mHoppingMode:Ljava/util/Optional;

    move-object v11, v10

    iget-object v10, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mBlockStriding:Ljava/util/Optional;

    move-object v12, v11

    iget-object v11, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    move-object v13, v12

    iget-object v12, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mChannel:Ljava/util/Optional;

    move-object v14, v13

    iget-object v13, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRframeConfig:Ljava/util/Optional;

    move-object v15, v14

    iget-object v14, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mCcConstraintLength:Ljava/util/Optional;

    move-object/from16 v16, v15

    iget-object v15, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPrfMode:Ljava/util/Optional;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp0PhyParameterSet:Ljava/util/Optional;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp1PhyParameterSet:Ljava/util/Optional;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp3PhyParameterSet:Ljava/util/Optional;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPreambleCodeIndex:Ljava/util/Optional;

    move-object/from16 v21, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mResultReportConfig:Ljava/util/Optional;

    move-object/from16 v22, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacAddressMode:Ljava/util/Optional;

    move-object/from16 v23, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControleeShortMacAddress:Ljava/util/Optional;

    move-object/from16 v24, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControllerMacAddress:Ljava/util/Optional;

    move-object/from16 v25, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotsPerRangingRound:Ljava/util/Optional;

    move-object/from16 v26, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxContentionPhaseLength:Ljava/util/Optional;

    move-object/from16 v27, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotDuration:Ljava/util/Optional;

    move-object/from16 v28, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingIntervalMs:Ljava/util/Optional;

    move-object/from16 v29, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mKeyRotationRate:Ljava/util/Optional;

    move-object/from16 v30, v1

    iget-object v1, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacFcsType:Ljava/util/Optional;

    iget-object v0, v0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxRangingRoundRetry:Ljava/util/Optional;

    move-object/from16 v31, v30

    move-object/from16 v30, v0

    move-object/from16 v0, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v20

    move-object/from16 v20, v22

    move-object/from16 v22, v24

    move-object/from16 v24, v26

    move-object/from16 v26, v28

    move-object/from16 v28, v31

    move-object/from16 v31, v29

    move-object/from16 v29, v1

    move-object/from16 v1, v17

    move-object/from16 v17, v19

    move-object/from16 v19, v21

    move-object/from16 v21, v23

    move-object/from16 v23, v25

    move-object/from16 v25, v27

    move-object/from16 v27, v31

    invoke-direct/range {v0 .. v30}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method setBlockStriding(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 564
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mBlockStriding:Ljava/util/Optional;

    return-object p0
.end method

.method setCcConstraintLength(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 587
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mCcConstraintLength:Ljava/util/Optional;

    return-object p0
.end method

.method setChannel(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 575
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mChannel:Ljava/util/Optional;

    return-object p0
.end method

.method setControleeShortMacAddress(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 634
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControleeShortMacAddress:Ljava/util/Optional;

    return-object p0
.end method

.method setControllerMacAddress(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 640
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mControllerMacAddress:Ljava/util/Optional;

    return-object p0
.end method

.method setDeviceRole(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 527
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mDeviceRole:Ljava/util/Optional;

    return-object p0
.end method

.method setHoppingMode(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 559
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mHoppingMode:Ljava/util/Optional;

    return-object p0
.end method

.method setKeyRotationRate(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 668
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mKeyRotationRate:Ljava/util/Optional;

    return-object p0
.end method

.method setMacAddressMode(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 628
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacAddressMode:Ljava/util/Optional;

    return-object p0
.end method

.method setMacVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 521
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMacVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setMaxContentionPhaseLength(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 652
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxContentionPhaseLength:Ljava/util/Optional;

    return-object p0
.end method

.method setMaxRangingRoundRetry(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 679
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMaxRangingRoundRetry:Ljava/util/Optional;

    return-object p0
.end method

.method setMultiNodeMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 544
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mMultiNodeMode:Ljava/util/Optional;

    return-object p0
.end method

.method setPhyVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 515
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPhyVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method setPreambleCodeIndex(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 616
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPreambleCodeIndex:Ljava/util/Optional;

    return-object p0
.end method

.method setPrfMode(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 592
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mPrfMode:Ljava/util/Optional;

    return-object p0
.end method

.method setRangingIntervalMs(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 663
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingIntervalMs:Ljava/util/Optional;

    return-object p0
.end method

.method setRangingMethod(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 533
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingMethod:Ljava/util/Optional;

    return-object p0
.end method

.method setRangingTimeStruct(Ljava/lang/Byte;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 549
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRangingTimeStruct:Ljava/util/Optional;

    return-object p0
.end method

.method setResultReportConfig(Ljava/util/EnumSet;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 622
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mResultReportConfig:Ljava/util/Optional;

    return-object p0
.end method

.method setRframeConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 581
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mRframeConfig:Ljava/util/Optional;

    return-object p0
.end method

.method setScheduleMode(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 554
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mScheduleMode:Ljava/util/Optional;

    return-object p0
.end method

.method setSlotDuration(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 657
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotDuration:Ljava/util/Optional;

    return-object p0
.end method

.method setSlotsPerRangingRound(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 646
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSlotsPerRangingRound:Ljava/util/Optional;

    return-object p0
.end method

.method setSp0PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 598
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp0PhyParameterSet:Ljava/util/Optional;

    return-object p0
.end method

.method setSp1PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 604
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp1PhyParameterSet:Ljava/util/Optional;

    return-object p0
.end method

.method setSp3PhyParameterSet(Ljava/lang/Integer;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 610
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mSp3PhyParameterSet:Ljava/util/Optional;

    return-object p0
.end method

.method setStsConfig(I)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 538
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mStsConfig:Ljava/util/Optional;

    return-object p0
.end method

.method setUwbInitiationTime(Ljava/lang/Boolean;)Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;
    .registers 2

    .line 570
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$Builder;->mUwbInitiationTime:Ljava/util/Optional;

    return-object p0
.end method
