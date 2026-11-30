.class public final Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
.super Ljava/lang/Object;
.source "RadarOpenSessionParams.java"


# instance fields
.field private mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionType:I

.field private mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa1

    .line 251
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionType:I

    .line 252
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 253
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 254
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 255
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 256
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 257
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 258
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 259
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 261
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 264
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 265
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 266
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 267
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 268
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;)V
    .registers 4

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/16 v0, 0xa1

    .line 251
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionType:I

    .line 252
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 253
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 254
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 255
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 256
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 257
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 258
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 259
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 261
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 264
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 265
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 266
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 267
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 268
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 273
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 274
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionType:I

    .line 275
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 276
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 277
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 278
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 279
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 280
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 281
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 282
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 283
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 284
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 285
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 286
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 287
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object v1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 288
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    iget-object p1, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;
    .registers 20

    move-object/from16 v0, p0

    .line 402
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 403
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object v3, v1

    move v1, v2

    iget v2, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionType:I

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 405
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 406
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 407
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 408
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 409
    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 410
    invoke-virtual {v9}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 411
    invoke-virtual {v10}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 412
    invoke-virtual {v11}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iget-object v12, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 413
    invoke-virtual {v12}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    iget-object v13, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 414
    invoke-virtual {v13}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    iget-object v14, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 415
    invoke-virtual {v14}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v15, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 416
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move/from16 v16, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 417
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 418
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v17, 0x0

    move/from16 v18, v16

    move/from16 v16, v0

    move-object v0, v3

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

    move v15, v1

    move/from16 v1, v18

    invoke-direct/range {v0 .. v17}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;-><init>(IIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$1;)V

    return-object v0
.end method

.method public setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 378
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mBurstPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 342
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mChannelNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 390
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mNumberOfBursts:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 366
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 360
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPreambleDuration:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 384
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mPrfMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 396
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 354
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mRframeConfig:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 336
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 312
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 372
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSessionPriority:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 348
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 324
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepPeriod:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;
    .registers 3

    .line 330
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->mSweepsPerBurst:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
