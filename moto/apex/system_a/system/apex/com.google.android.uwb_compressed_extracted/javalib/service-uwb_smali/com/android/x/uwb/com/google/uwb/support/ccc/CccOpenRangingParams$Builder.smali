.class public final Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
.super Ljava/lang/Object;
.source "CccOpenRangingParams.java"


# instance fields
.field private mAbsoluteInitiationTimeUs:J

.field private mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mHopModeKey:I

.field private mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mInitiationTimeMs:J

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

.field private mSessionType:I

.field private mStsIndex:I

.field private mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mUrskTtl:I

.field private mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 376
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 377
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 378
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa0

    .line 379
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    .line 380
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 381
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 382
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 383
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 384
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 385
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 387
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 390
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 392
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 394
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 395
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 397
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    .line 400
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 403
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v0, 0x4e20

    .line 406
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v0, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 409
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    .line 412
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 415
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 418
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/16 v0, 0x2d0

    .line 420
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;)V
    .registers 5

    .line 424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 376
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 377
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 378
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa0

    .line 379
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    .line 380
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 381
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 382
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 383
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 384
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 385
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 387
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 390
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 392
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 394
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 395
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 397
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    .line 400
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 403
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v0, 0x4e20

    .line 406
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v0, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 409
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    .line 412
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 415
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 418
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/16 v0, 0x2d0

    .line 420
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    .line 425
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 426
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 427
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 428
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 429
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    .line 430
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 431
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 432
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 433
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 434
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 435
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 436
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    .line 437
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 438
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 439
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    .line 440
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 441
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 442
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 443
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    .line 444
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    .line 445
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 446
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 447
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 448
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 449
    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V
    .registers 5

    .line 452
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 376
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 377
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 378
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa0

    .line 379
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    .line 380
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 381
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 382
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 383
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 384
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 385
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 387
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 390
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 392
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    const-wide/16 v1, 0x0

    .line 394
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 395
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 397
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    .line 400
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 403
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v0, 0x4e20

    .line 406
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v0, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 409
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    .line 412
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 415
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 418
    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    const/16 v0, 0x2d0

    .line 420
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    .line 453
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 454
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUwbConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 455
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 456
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionId:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 457
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    .line 458
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRanMultiplier:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$500(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 459
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mChannel:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$600(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 460
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumChapsPerSlot:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$700(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 461
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumResponderNodes:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$800(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 462
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumSlotsPerRound:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$900(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 463
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSyncCodeIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 464
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHopModeKey:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    .line 465
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingConfigMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 466
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingSequence:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 467
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mStsIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    .line 468
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mInitiationTimeMs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1500(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    .line 469
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mAbsoluteInitiationTimeUs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1600(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    .line 470
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1700(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    .line 471
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityNear:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1800(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    .line 472
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityFar:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$1900(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    .line 473
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$2000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 474
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$2100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 475
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$2200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 476
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$2300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 477
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUrskTtl:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->access$2400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    return-void
.end method

.method private checkRangeDataNtfConfig()V
    .registers 15

    .line 628
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    const-wide v7, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    const/16 v9, 0x4e20

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v0, :cond_5f

    .line 629
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_22

    move v0, v11

    goto :goto_23

    :cond_22
    move v0, v10

    :goto_23
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 631
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_2c

    move v0, v11

    goto :goto_2d

    :cond_2c
    move v0, v10

    :goto_2d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 633
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_38

    move v0, v11

    goto :goto_39

    :cond_38
    move v0, v10

    :goto_39
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 635
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_44

    move v0, v11

    goto :goto_45

    :cond_44
    move v0, v10

    :goto_45
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 637
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_50

    move v0, v11

    goto :goto_51

    :cond_50
    move v0, v10

    :goto_51
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 639
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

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

    .line 671
    :cond_76
    :goto_76
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_96

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_96

    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_96

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_96

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_96

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_97

    :cond_96
    move v10, v11

    :cond_97
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 656
    :cond_9b
    :goto_9b
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_a1

    move v0, v11

    goto :goto_a2

    :cond_a1
    move v0, v10

    :goto_a2
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 658
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_ab

    move v0, v11

    goto :goto_ac

    :cond_ab
    move v0, v10

    :goto_ac
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 660
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_c7

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_c7

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_c7

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_c8

    :cond_c7
    move v10, v11

    :cond_c8
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 643
    :cond_cc
    :goto_cc
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_d7

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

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

    .line 646
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_e3

    move v0, v11

    goto :goto_e4

    :cond_e3
    move v0, v10

    :goto_e4
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 648
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_ef

    move v0, v11

    goto :goto_f0

    :cond_ef
    move v0, v10

    :goto_f0
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 650
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_fb

    move v0, v11

    goto :goto_fc

    :cond_fb
    move v0, v10

    :goto_fc
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 652
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-nez p0, :cond_106

    move v10, v11

    :cond_106
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;
    .registers 38

    move-object/from16 v0, p0

    .line 686
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->checkRangeDataNtfConfig()V

    .line 687
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 688
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 689
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 690
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 691
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move-object v6, v1

    move-object v1, v2

    move v2, v3

    move-object v3, v4

    move v4, v5

    iget v5, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionType:I

    iget-object v7, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 693
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 694
    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 695
    invoke-virtual {v9}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 696
    invoke-virtual {v10}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 697
    invoke-virtual {v11}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-object v12, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 698
    invoke-virtual {v12}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    move-object v13, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    iget v12, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    iget-object v14, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 700
    invoke-virtual {v14}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v15, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 701
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move-object/from16 v16, v13

    move v13, v14

    move v14, v15

    iget v15, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    move-object/from16 v18, v1

    move/from16 v17, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    move-wide/from16 v21, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    iget v2, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    move/from16 v23, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    move/from16 v25, v1

    move/from16 v24, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 v26, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 v28, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 v30, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    iget v0, v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    const/16 v32, 0x0

    move-wide/from16 v33, v30

    move/from16 v31, v0

    move-object/from16 v0, v16

    move-wide/from16 v35, v1

    move/from16 v2, v17

    move-object/from16 v1, v18

    move-wide/from16 v16, v19

    move-wide/from16 v18, v21

    move/from16 v20, v23

    move/from16 v21, v24

    move/from16 v22, v25

    move-wide/from16 v23, v26

    move-wide/from16 v25, v28

    move-wide/from16 v27, v33

    move-wide/from16 v29, v35

    invoke-direct/range {v0 .. v32}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDILcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$1;)V

    move-object/from16 v16, v0

    return-object v16
.end method

.method public setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 564
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mAbsoluteInitiationTimeUs:J

    return-object p0
.end method

.method public setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 506
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mChannel:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 532
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHopModeKey:I

    return-object p0
.end method

.method public setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 537
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingConfigMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 542
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mHoppingSequence:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 553
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mInitiationTimeMs:J

    return-object p0
.end method

.method public setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 511
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumChapsPerSlot:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 516
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumResponderNodes:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 521
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mNumSlotsPerRound:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 481
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 491
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 501
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 594
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 602
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 610
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 618
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    return-object p0
.end method

.method public setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 570
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfConfig:I

    return-object p0
.end method

.method public setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 586
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityFar:I

    return-object p0
.end method

.method public setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 578
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mRangeDataNtfProximityNear:I

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 496
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 547
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mStsIndex:I

    return-object p0
.end method

.method public setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 526
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setUrskTtl(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 623
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUrskTtl:I

    return-object p0
.end method

.method public setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 3

    .line 486
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->mUwbConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
