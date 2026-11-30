.class public final Lcom/android/server/uwb/data/UwbConfig$Builder;
.super Ljava/lang/Object;
.source "UwbConfig.java"


# instance fields
.field private mAoaAzimuthReport:Z

.field private mAoaElevationReport:Z

.field private mAoaFomReport:Z

.field private mBlockStriding:Z

.field private mConstraintLengthConvolutionalCode:I

.field private mKeyRotationRate:I

.field private mMacFcsType:I

.field private mMaxContentionPhaseLength:I

.field private mMaxRetry:I

.field private final mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mOobBleRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mOobType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPrfMode:I

.field private mRangingIntervalMs:I

.field private mRangingRoundControl:I

.field private mRangingRoundUsage:I

.field private mRframeConfig:I

.field private mRoundHopping:I

.field private mScheduleMode:I

.field private mSlotDurationRstu:I

.field private mSlotsPerRangingRound:I

.field private mSp0PhyParameterSet:I

.field private mSp1PhyParameterSet:I

.field private mSp3PhyParameterSet:I

.field private mStaticStsIV:[B

.field private mStsConfig:I

.field private mTofReport:Z

.field private mUwbChannel:I

.field private mUwbInitiationTimeMs:I

.field private mUwbPreambleCodeIndex:I

.field private final mUwbRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mVendorID:[B


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 222
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 223
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 224
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobBleRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x1

    .line 226
    iput v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mStsConfig:I

    const/4 v1, 0x2

    .line 230
    iput v1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingRoundUsage:I

    const/4 v1, 0x3

    .line 234
    iput v1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRframeConfig:I

    const/4 v2, 0x0

    .line 238
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRoundHopping:I

    .line 241
    iput v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mScheduleMode:I

    .line 245
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMaxContentionPhaseLength:I

    .line 248
    iput-boolean v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mTofReport:Z

    .line 251
    iput-boolean v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaAzimuthReport:Z

    .line 254
    iput-boolean v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaElevationReport:Z

    .line 257
    iput-boolean v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaFomReport:Z

    .line 260
    iput-boolean v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mBlockStriding:Z

    const/16 v3, 0x960

    .line 263
    iput v3, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotDurationRstu:I

    const/16 v3, 0x1e

    .line 266
    iput v3, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotsPerRangingRound:I

    const/16 v3, 0xc8

    .line 269
    iput v3, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingIntervalMs:I

    const/16 v3, 0x9

    .line 272
    iput v3, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbChannel:I

    const/16 v3, 0xa

    .line 276
    iput v3, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbPreambleCodeIndex:I

    .line 280
    iput v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp0PhyParameterSet:I

    .line 283
    iput v1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp1PhyParameterSet:I

    const/4 v0, 0x4

    .line 286
    iput v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp3PhyParameterSet:I

    .line 289
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMaxRetry:I

    .line 292
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mPrfMode:I

    .line 294
    iput v1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mConstraintLengthConvolutionalCode:I

    .line 298
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbInitiationTimeMs:I

    .line 301
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mKeyRotationRate:I

    .line 304
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMacFcsType:I

    .line 307
    iput v2, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingRoundControl:I

    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mVendorID:[B

    .line 311
    iput-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mStaticStsIV:[B

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/uwb/data/UwbConfig;
    .registers 36

    move-object/from16 v0, p0

    .line 485
    new-instance v1, Lcom/android/server/uwb/data/UwbConfig;

    iget-object v2, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 486
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object v3, v1

    move v1, v2

    iget v2, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingRoundUsage:I

    iget-object v4, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 488
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object v5, v3

    move v3, v4

    iget v4, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRframeConfig:I

    move-object v6, v5

    iget v5, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mStsConfig:I

    move-object v7, v6

    iget v6, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRoundHopping:I

    move-object v8, v7

    iget v7, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mScheduleMode:I

    move-object v9, v8

    iget v8, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMaxContentionPhaseLength:I

    move-object v10, v9

    iget-boolean v9, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mTofReport:Z

    move-object v11, v10

    iget-boolean v10, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaAzimuthReport:Z

    move-object v12, v11

    iget-boolean v11, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaElevationReport:Z

    move-object v13, v12

    iget-boolean v12, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mAoaFomReport:Z

    move-object v14, v13

    iget-boolean v13, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mBlockStriding:Z

    move-object v15, v14

    iget v14, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotDurationRstu:I

    move-object/from16 v16, v15

    iget v15, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotsPerRangingRound:I

    move/from16 v17, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingIntervalMs:I

    move/from16 v18, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbChannel:I

    move/from16 v19, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbPreambleCodeIndex:I

    move/from16 v20, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp0PhyParameterSet:I

    move/from16 v21, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp1PhyParameterSet:I

    move/from16 v22, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp3PhyParameterSet:I

    move/from16 v23, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMaxRetry:I

    move/from16 v24, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mPrfMode:I

    move/from16 v25, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mConstraintLengthConvolutionalCode:I

    move/from16 v26, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbInitiationTimeMs:I

    move/from16 v27, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mKeyRotationRate:I

    move/from16 v28, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMacFcsType:I

    move/from16 v29, v1

    iget v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingRoundControl:I

    move/from16 v30, v1

    iget-object v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mVendorID:[B

    move-object/from16 v31, v1

    iget-object v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mStaticStsIV:[B

    move-object/from16 v32, v1

    iget-object v1, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 516
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobBleRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 517
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v33, 0x0

    move-object/from16 v34, v32

    move/from16 v32, v0

    move-object/from16 v0, v16

    move/from16 v16, v18

    move/from16 v18, v20

    move/from16 v20, v22

    move/from16 v22, v24

    move/from16 v24, v26

    move/from16 v26, v28

    move/from16 v28, v30

    move-object/from16 v30, v34

    move-object/from16 v34, v31

    move/from16 v31, v1

    move/from16 v1, v17

    move/from16 v17, v19

    move/from16 v19, v21

    move/from16 v21, v23

    move/from16 v23, v25

    move/from16 v25, v27

    move/from16 v27, v29

    move-object/from16 v29, v34

    invoke-direct/range {v0 .. v33}, Lcom/android/server/uwb/data/UwbConfig;-><init>(IIIIIIIIZZZZZIIIIIIIIIIIIIII[B[BIILcom/android/server/uwb/data/UwbConfig-IA;)V

    return-object v0
.end method

.method setBlockStriding(Z)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 380
    iput-boolean p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mBlockStriding:Z

    return-object p0
.end method

.method setConstraintLengthConvolutionalCode(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 437
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mConstraintLengthConvolutionalCode:I

    return-object p0
.end method

.method setKMacFcsType(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 452
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMacFcsType:I

    return-object p0
.end method

.method setKeyRotationRate(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 447
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mKeyRotationRate:I

    return-object p0
.end method

.method setMaxContentionPhaseLength(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 354
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMaxContentionPhaseLength:I

    return-object p0
.end method

.method public setMultiNodeMode(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 3

    .line 322
    iget-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setOobBleRole(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 3

    .line 479
    iget-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobBleRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setOobType(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 3

    .line 473
    iget-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mOobType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method setPrfMode(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 431
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mPrfMode:I

    return-object p0
.end method

.method setRangingIntervalMs(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 395
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingIntervalMs:I

    return-object p0
.end method

.method setRangingRoundUsage(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 333
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRangingRoundUsage:I

    return-object p0
.end method

.method public setRframeConfig(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 339
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mRframeConfig:I

    return-object p0
.end method

.method setScheduleMode(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 349
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mScheduleMode:I

    return-object p0
.end method

.method setSlotDurationRstu(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 385
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotDurationRstu:I

    return-object p0
.end method

.method setSlotsPerRangingRound(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 390
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSlotsPerRangingRound:I

    return-object p0
.end method

.method setSp0PhyParameterSet(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 411
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp0PhyParameterSet:I

    return-object p0
.end method

.method setSp1PhyParameterSet(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 416
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp1PhyParameterSet:I

    return-object p0
.end method

.method setSp3PhyParameterSet(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 421
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mSp3PhyParameterSet:I

    return-object p0
.end method

.method public setStsConfig(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 328
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mStsConfig:I

    return-object p0
.end method

.method public setTofReport(Z)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 360
    iput-boolean p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mTofReport:Z

    return-object p0
.end method

.method setUwbChannel(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 400
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbChannel:I

    return-object p0
.end method

.method setUwbPreambleCodeIndex(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 2

    .line 406
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbPreambleCodeIndex:I

    return-object p0
.end method

.method public setUwbRole(I)Lcom/android/server/uwb/data/UwbConfig$Builder;
    .registers 3

    .line 316
    iget-object v0, p0, Lcom/android/server/uwb/data/UwbConfig$Builder;->mUwbRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
