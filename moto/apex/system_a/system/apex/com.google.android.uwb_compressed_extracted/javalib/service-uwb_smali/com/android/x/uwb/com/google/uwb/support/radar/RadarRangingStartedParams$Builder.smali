.class public final Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
.super Ljava/lang/Object;
.source "RadarRangingStartedParams.java"


# instance fields
.field private mAntennaBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mGpioBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRxGain:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mTxPower:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 272
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 273
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 274
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 275
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 276
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 277
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 278
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 280
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 283
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 284
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 285
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 286
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 287
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 288
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mAntennaBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 289
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mGpioBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 290
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mTxPower:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 291
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRxGain:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;
    .registers 22

    move-object/from16 v0, p0

    .line 447
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 448
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 449
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 450
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 451
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 452
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 453
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 454
    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 455
    invoke-virtual {v9}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 456
    invoke-virtual {v10}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 457
    invoke-virtual {v11}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-object v12, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 458
    invoke-virtual {v12}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    iget-object v13, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 459
    invoke-virtual {v13}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    iget-object v14, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 460
    invoke-virtual {v14}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v15, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 461
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mAntennaBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 462
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v17, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mGpioBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 463
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v18, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mTxPower:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 464
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRxGain:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 465
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v19, 0x0

    move/from16 v20, v18

    move/from16 v18, v0

    move-object/from16 v0, v16

    move/from16 v16, v20

    move/from16 v20, v17

    move/from16 v17, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move v12, v13

    move v13, v14

    move v14, v15

    move/from16 v15, v20

    invoke-direct/range {v0 .. v19}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;-><init>(IIIIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$1;)V

    return-object v0
.end method

.method public setAntennaBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 423
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mAntennaBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 399
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 339
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 363
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setGpioBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 429
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mGpioBitmap:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 411
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 387
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 381
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 405
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 417
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 375
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRxGain(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 441
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mRxGain:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 357
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 393
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 369
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 345
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 351
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTxPower(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;
    .registers 3

    .line 435
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->mTxPower:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
