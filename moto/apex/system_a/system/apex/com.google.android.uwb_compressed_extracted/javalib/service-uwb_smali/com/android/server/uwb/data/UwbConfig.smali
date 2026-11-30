.class public Lcom/android/server/uwb/data/UwbConfig;
.super Ljava/lang/Object;
.source "UwbConfig.java"


# instance fields
.field public final mAoaAzimuthReport:Z

.field public final mAoaElevationReport:Z

.field public final mAoaFomReport:Z

.field public final mBlockStriding:Z

.field public final mConstraintLengthConvolutionalCode:I

.field public final mKeyRotationRate:I

.field public final mMacFcsType:I

.field public final mMaxContentionPhaseLength:I

.field public final mMaxRetry:I

.field public final mMultiNodeMode:I

.field public final mOobBleRole:I

.field public final mOobType:I

.field public final mPrfMode:I

.field public final mRangingIntervalMs:I

.field public final mRangingRoundControl:I

.field public final mRangingRoundUsage:I

.field public final mRframeConfig:I

.field public final mRoundHopping:I

.field public final mScheduleMode:I

.field public final mSlotDurationRstu:I

.field public final mSlotsPerRangingRound:I

.field public final mSp0PhyParameterSet:I

.field public final mSp1PhyParameterSet:I

.field public final mSp3PhyParameterSet:I

.field public final mStaticStsIV:[B

.field public final mStsConfig:I

.field public final mTofReport:Z

.field public final mUwbChannel:I

.field public final mUwbInitiationTimeMs:I

.field public final mUwbPreambleCodeIndex:I

.field public final mUwbRole:I

.field public final mVendorID:[B


# direct methods
.method private constructor <init>(IIIIIIIIZZZZZIIIIIIIIIIIIIII[B[BII)V
    .registers 33

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mUwbRole:I

    .line 187
    iput p2, p0, Lcom/android/server/uwb/data/UwbConfig;->mRangingRoundUsage:I

    .line 188
    iput p3, p0, Lcom/android/server/uwb/data/UwbConfig;->mMultiNodeMode:I

    .line 189
    iput p4, p0, Lcom/android/server/uwb/data/UwbConfig;->mRframeConfig:I

    .line 190
    iput p5, p0, Lcom/android/server/uwb/data/UwbConfig;->mStsConfig:I

    .line 191
    iput p6, p0, Lcom/android/server/uwb/data/UwbConfig;->mRoundHopping:I

    .line 192
    iput p7, p0, Lcom/android/server/uwb/data/UwbConfig;->mScheduleMode:I

    .line 193
    iput p8, p0, Lcom/android/server/uwb/data/UwbConfig;->mMaxContentionPhaseLength:I

    .line 194
    iput-boolean p9, p0, Lcom/android/server/uwb/data/UwbConfig;->mTofReport:Z

    .line 195
    iput-boolean p10, p0, Lcom/android/server/uwb/data/UwbConfig;->mAoaAzimuthReport:Z

    .line 196
    iput-boolean p11, p0, Lcom/android/server/uwb/data/UwbConfig;->mAoaElevationReport:Z

    .line 197
    iput-boolean p12, p0, Lcom/android/server/uwb/data/UwbConfig;->mAoaFomReport:Z

    .line 198
    iput-boolean p13, p0, Lcom/android/server/uwb/data/UwbConfig;->mBlockStriding:Z

    .line 199
    iput p14, p0, Lcom/android/server/uwb/data/UwbConfig;->mSlotDurationRstu:I

    .line 200
    iput p15, p0, Lcom/android/server/uwb/data/UwbConfig;->mSlotsPerRangingRound:I

    move/from16 p1, p16

    .line 201
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mRangingIntervalMs:I

    move/from16 p1, p17

    .line 202
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mUwbChannel:I

    move/from16 p1, p18

    .line 203
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mUwbPreambleCodeIndex:I

    move/from16 p1, p19

    .line 204
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mSp0PhyParameterSet:I

    move/from16 p1, p20

    .line 205
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mSp1PhyParameterSet:I

    move/from16 p1, p21

    .line 206
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mSp3PhyParameterSet:I

    move/from16 p1, p22

    .line 207
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mMaxRetry:I

    move/from16 p1, p23

    .line 208
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mPrfMode:I

    move/from16 p1, p24

    .line 209
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mConstraintLengthConvolutionalCode:I

    move/from16 p1, p25

    .line 210
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mUwbInitiationTimeMs:I

    move/from16 p1, p26

    .line 211
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mKeyRotationRate:I

    move/from16 p1, p27

    .line 212
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mMacFcsType:I

    move/from16 p1, p28

    .line 213
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mRangingRoundControl:I

    move-object/from16 p1, p29

    .line 214
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mVendorID:[B

    move-object/from16 p1, p30

    .line 215
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mStaticStsIV:[B

    move/from16 p1, p31

    .line 216
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mOobType:I

    move/from16 p1, p32

    .line 217
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig;->mOobBleRole:I

    return-void
.end method

.method synthetic constructor <init>(IIIIIIIIZZZZZIIIIIIIIIIIIIII[B[BIILcom/android/server/uwb/data/UwbConfig-IA;)V
    .registers 34

    .line 0
    invoke-direct/range {p0 .. p32}, Lcom/android/server/uwb/data/UwbConfig;-><init>(IIIIIIIIZZZZZIIIIIIIIIIIIIII[B[BII)V

    return-void
.end method

.method public static fromSessionData(Lcom/android/server/uwb/data/UwbConfig$Builder;Lcom/android/server/uwb/secure/csml/SessionData;)Lcom/android/server/uwb/data/UwbConfig;
    .registers 4

    .line 575
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/SessionData;->mConfigurationParams:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_c7

    .line 576
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/SessionData;->mConfigurationParams:Ljava/util/Optional;

    .line 577
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    .line 578
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mScheduleMode:Ljava/util/Optional;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 579
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mBlockStriding:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 580
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mStsConfig:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 581
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mChannel:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 582
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp0PhyParameterSet:Ljava/util/Optional;

    .line 583
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 582
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 584
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp1PhyParameterSet:Ljava/util/Optional;

    .line 585
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 584
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 586
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSp3PhyParameterSet:Ljava/util/Optional;

    .line 587
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 586
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 588
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPreambleCodeIndex:Ljava/util/Optional;

    .line 589
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 588
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 590
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotsPerRangingRound:Ljava/util/Optional;

    .line 591
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 590
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 592
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMaxContentionPhaseLength:Ljava/util/Optional;

    .line 593
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 592
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 594
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mSlotDuration:Ljava/util/Optional;

    .line 595
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 594
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 596
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingIntervalMs:Ljava/util/Optional;

    .line 597
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 596
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 598
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mKeyRotationRate:Ljava/util/Optional;

    .line 599
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 598
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 600
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mMacFcsType:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 601
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRangingMethod:Ljava/util/Optional;

    .line 602
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 601
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 603
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mPrfMode:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 604
    iget-object v0, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mCcConstraintLength:Ljava/util/Optional;

    .line 605
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    .line 604
    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 606
    iget-object p1, p1, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->mRframeConfig:Ljava/util/Optional;

    new-instance v0, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/uwb/data/UwbConfig$Builder;)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 609
    :cond_c7
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbConfig$Builder;->build()Lcom/android/server/uwb/data/UwbConfig;

    move-result-object p0

    return-object p0
.end method

.method public static getOpenSessionParams(Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;Lcom/android/server/uwb/data/UwbConfig;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 5

    .line 544
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 545
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    .line 546
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->getSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    .line 547
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->getDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mDestAddressList:Ljava/util/List;

    .line 548
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    .line 549
    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mUwbRole:I

    and-int/lit8 v1, v1, 0x1

    .line 550
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mUwbRole:I

    and-int/lit8 v1, v1, 0x2

    .line 551
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mRangingRoundUsage:I

    .line 552
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mMultiNodeMode:I

    .line 553
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mRframeConfig:I

    .line 554
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mStsConfig:I

    .line 555
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mRoundHopping:I

    .line 556
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHoppingMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mTofReport:Z

    .line 557
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasTimeOfFlightReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mAoaAzimuthReport:Z

    .line 558
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalAzimuthReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mAoaElevationReport:Z

    .line 559
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalElevationReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mRangingIntervalMs:I

    .line 560
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 561
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbConfig;->getPsduDataRate()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/data/UwbConfig;->mPrfMode:I

    .line 562
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    iget p1, p1, Lcom/android/server/uwb/data/UwbConfig;->mScheduleMode:I

    .line 563
    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setScheduledMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p1

    .line 565
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->subSessionId:Ljava/util/Optional;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda18;

    invoke-direct {v1, p1}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda18;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 566
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSubSessionKey:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda19;

    invoke-direct {v1, p1}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda19;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 567
    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionKey:Ljava/util/Optional;

    new-instance v0, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda20;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/data/UwbConfig$$ExternalSyntheticLambda20;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 569
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method getPsduDataRate()I
    .registers 3

    .line 523
    iget v0, p0, Lcom/android/server/uwb/data/UwbConfig;->mPrfMode:I

    .line 530
    iget p0, p0, Lcom/android/server/uwb/data/UwbConfig;->mConstraintLengthConvolutionalCode:I

    const/4 v1, 0x3

    if-nez v0, :cond_d

    if-ne p0, v1, :cond_b

    const/4 p0, 0x2

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 v0, 0x7

    if-ne p0, v0, :cond_11

    return v1

    :cond_11
    const/4 p0, 0x1

    return p0
.end method
