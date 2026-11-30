.class public final Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
.super Ljava/lang/Object;
.source "AliroOpenRangingParams.java"


# instance fields
.field private mAbsoluteInitiationTimeUs:J

.field private mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mHopModeKey:I

.field private mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mInitiationTimeMs:J

.field private mMacModeOffset:I

.field private mMacModeRound:I

.field private mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRangeDataNtfAoaAzimuthLower:D

.field private mRangeDataNtfAoaAzimuthUpper:D

.field private mRangeDataNtfAoaElevationLower:D

.field private mRangeDataNtfAoaElevationUpper:D

.field private mRangeDataNtfConfig:I

.field private mRangeDataNtfProximityFar:I

.field private mRangeDataNtfProximityNear:I

.field private mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionKey:[B

.field private mSessionType:I

.field private mStsConfig:I

.field private mStsIndex:I

.field private mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mUrskTtl:I

.field private mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 439
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 440
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 441
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa2

    .line 442
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    .line 443
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 444
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 445
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 446
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 447
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 448
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 450
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 453
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 455
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 457
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 458
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 460
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    .line 462
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 465
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v1, 0x4e20

    .line 468
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v1, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 471
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    .line 474
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v1, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 477
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 480
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/4 v1, 0x1

    .line 482
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    const/4 v1, 0x0

    .line 485
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    .line 486
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    .line 487
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    const/16 v0, 0x2d0

    .line 489
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;)V
    .registers 5

    .line 493
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 439
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 440
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 441
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa2

    .line 442
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    .line 443
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 444
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 445
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 446
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 447
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 448
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 450
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 453
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 455
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 457
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 458
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 460
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    .line 462
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 465
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v1, 0x4e20

    .line 468
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v1, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 471
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    .line 474
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v1, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 477
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 480
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/4 v1, 0x1

    .line 482
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    const/4 v1, 0x0

    .line 485
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    .line 486
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    .line 487
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    const/16 v0, 0x2d0

    .line 489
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    .line 494
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 495
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 496
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 497
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 498
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    .line 499
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 500
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 501
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 502
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 503
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 504
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 505
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    .line 506
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 507
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 508
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    .line 509
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 510
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 511
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 512
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    .line 513
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    .line 514
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 515
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 516
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 517
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 518
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    .line 519
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    .line 520
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    .line 521
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    .line 522
    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V
    .registers 5

    .line 525
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 439
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 440
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 441
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa2

    .line 442
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    .line 443
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 444
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 445
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 446
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 447
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 448
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 450
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 453
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 455
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 457
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 458
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 460
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    .line 462
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 465
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v1, 0x4e20

    .line 468
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v1, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 471
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    .line 474
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v1, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 477
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 480
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/4 v1, 0x1

    .line 482
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    const/4 v1, 0x0

    .line 485
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    .line 486
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    .line 487
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    const/16 v0, 0x2d0

    .line 489
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    .line 526
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 527
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUwbConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 528
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 529
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionId:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 530
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    .line 531
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRanMultiplier:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 532
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mChannel:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 533
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumChapsPerSlot:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 534
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumResponderNodes:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 535
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumSlotsPerRound:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$900(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 536
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSyncCodeIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 537
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHopModeKey:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    .line 538
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingConfigMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 539
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingSequence:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 540
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    .line 541
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mInitiationTimeMs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 542
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mAbsoluteInitiationTimeUs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 543
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 544
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityNear:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    .line 545
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityFar:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$1900(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    .line 546
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 547
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 548
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 549
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 550
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    .line 551
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionKey:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    .line 552
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeRound:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    .line 553
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeOffset:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    .line 554
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUrskTtl:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->access$2800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method private checkRangeDataNtfConfig()V
    .registers 15

    .line 729
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    const-wide v7, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    const/16 v9, 0x4e20

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v0, :cond_5f

    .line 730
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_22

    move v0, v11

    goto :goto_23

    :cond_22
    move v0, v10

    :goto_23
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 732
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_2c

    move v0, v11

    goto :goto_2d

    :cond_2c
    move v0, v10

    :goto_2d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 734
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_38

    move v0, v11

    goto :goto_39

    :cond_38
    move v0, v10

    :goto_39
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 736
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_44

    move v0, v11

    goto :goto_45

    :cond_44
    move v0, v10

    :goto_45
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 738
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_50

    move v0, v11

    goto :goto_51

    :cond_50
    move v0, v10

    :goto_51
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 740
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-nez p0, :cond_5b

    move v10, v11

    :cond_5b
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    :cond_5f
    const/4 v12, 0x2

    if-eq v0, v12, :cond_cc

    const/4 v12, 0x5

    if-ne v0, v12, :cond_67

    goto/16 :goto_cc

    :cond_67
    const/4 v12, 0x3

    if-eq v0, v12, :cond_9b

    const/4 v12, 0x6

    if-ne v0, v12, :cond_6e

    goto :goto_9b

    :cond_6e
    const/4 v12, 0x4

    if-eq v0, v12, :cond_76

    const/4 v12, 0x7

    if-ne v0, v12, :cond_75

    goto :goto_76

    :cond_75
    return-void

    .line 772
    :cond_76
    :goto_76
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_96

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_96

    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_96

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_96

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_96

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_97

    :cond_96
    move v10, v11

    :cond_97
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 757
    :cond_9b
    :goto_9b
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_a1

    move v0, v11

    goto :goto_a2

    :cond_a1
    move v0, v10

    :goto_a2
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 759
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_ab

    move v0, v11

    goto :goto_ac

    :cond_ab
    move v0, v10

    :goto_ac
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 761
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_c7

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_c7

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_c7

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_c8

    :cond_c7
    move v10, v11

    :cond_c8
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 744
    :cond_cc
    :goto_cc
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_d7

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-eq v0, v9, :cond_d5

    goto :goto_d7

    :cond_d5
    move v0, v10

    goto :goto_d8

    :cond_d7
    :goto_d7
    move v0, v11

    :goto_d8
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 747
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_e3

    move v0, v11

    goto :goto_e4

    :cond_e3
    move v0, v10

    :goto_e4
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 749
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_ef

    move v0, v11

    goto :goto_f0

    :cond_ef
    move v0, v10

    :goto_f0
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 751
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_fb

    move v0, v11

    goto :goto_fc

    :cond_fb
    move v0, v10

    :goto_fc
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 753
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-nez p0, :cond_106

    move v10, v11

    :cond_106
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;
    .registers 40

    move-object/from16 v0, p0

    .line 787
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->checkRangeDataNtfConfig()V

    .line 788
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_13

    array-length v1, v1

    const/16 v4, 0x20

    if-ne v1, v4, :cond_11

    goto :goto_13

    :cond_11
    move v1, v2

    goto :goto_14

    :cond_13
    :goto_13
    move v1, v3

    :goto_14
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 789
    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    if-eqz v1, :cond_20

    if-ne v1, v3, :cond_1e

    goto :goto_20

    :cond_1e
    move v1, v2

    goto :goto_21

    :cond_20
    :goto_20
    move v1, v3

    :goto_21
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 790
    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    if-nez v1, :cond_2a

    move v1, v3

    goto :goto_2b

    :cond_2a
    move v1, v2

    :goto_2b
    iget v4, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    if-ne v4, v3, :cond_30

    move v2, v3

    :cond_30
    xor-int/2addr v1, v2

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 791
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 792
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 793
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 794
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 795
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionType:I

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 797
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 798
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 799
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 800
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 801
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v12

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 802
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v13

    iget v14, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 804
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v15

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 805
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v16

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    move/from16 v18, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    move-wide/from16 v21, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    iget v2, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    move/from16 v23, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    move/from16 v25, v1

    move/from16 v24, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 v26, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 v28, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 v30, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    move-wide/from16 v32, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    move/from16 v34, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    move/from16 v35, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    iget v0, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    const/16 v38, 0x0

    move/from16 v36, v34

    move-object/from16 v34, v2

    move-object/from16 v2, v17

    move/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move/from16 v22, v23

    move/from16 v23, v24

    move/from16 v24, v25

    move-wide/from16 v25, v26

    move-wide/from16 v27, v28

    move-wide/from16 v29, v30

    move-wide/from16 v31, v32

    move/from16 v33, v36

    move/from16 v37, v0

    move/from16 v36, v1

    invoke-direct/range {v2 .. v38}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI[BIIILcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$1;)V

    move-object/from16 v17, v2

    return-object v17
.end method

.method public setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 641
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    return-object p0
.end method

.method public setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 583
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 609
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHopModeKey:I

    return-object p0
.end method

.method public setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 614
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 619
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 630
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mInitiationTimeMs:J

    return-object p0
.end method

.method public setMacModeOffset(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 719
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeOffset:I

    return-object p0
.end method

.method public setMacModeRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 713
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mMacModeRound:I

    return-object p0
.end method

.method public setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 588
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 593
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 598
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 558
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 568
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 578
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 671
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 679
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 687
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 695
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    return-object p0
.end method

.method public setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 647
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    return-object p0
.end method

.method public setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 663
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    return-object p0
.end method

.method public setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 655
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 573
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 707
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSessionKey:[B

    return-object p0
.end method

.method public setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 701
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsConfig:I

    return-object p0
.end method

.method public setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 624
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mStsIndex:I

    return-object p0
.end method

.method public setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 603
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setUrskTtl(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 724
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUrskTtl:I

    return-object p0
.end method

.method public setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 3

    .line 563
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
