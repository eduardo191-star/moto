.class public Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;
.super Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.source "RadarRangingStartedParams.java"


# instance fields
.field private final mAntennaBitmap:I

.field private final mBitsPerSample:I

.field private final mBurstPeriod:I

.field private final mChannelNumber:I

.field private final mGpioBitmap:I

.field private final mNumberOfBursts:I

.field private final mPreambleCodeIndex:I

.field private final mPreambleDuration:I

.field private final mPrfMode:I

.field private final mRadarDataType:I

.field private final mRframeConfig:I

.field private final mRxGain:I

.field private final mSamplesPerSweep:I

.field private final mSessionPriority:I

.field private final mSweepOffset:I

.field private final mSweepPeriod:I

.field private final mSweepsPerBurst:I

.field private final mTxPower:I


# direct methods
.method private constructor <init>(IIIIIIIIIIIIIIIIII)V
    .registers 19

    .line 94
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;-><init>()V

    .line 95
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mBurstPeriod:I

    .line 96
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepPeriod:I

    .line 97
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepsPerBurst:I

    .line 98
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSamplesPerSweep:I

    .line 99
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mChannelNumber:I

    .line 100
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepOffset:I

    .line 101
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRframeConfig:I

    .line 102
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPreambleDuration:I

    .line 103
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPreambleCodeIndex:I

    .line 104
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSessionPriority:I

    .line 105
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mBitsPerSample:I

    .line 106
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPrfMode:I

    .line 107
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mNumberOfBursts:I

    .line 108
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRadarDataType:I

    .line 109
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mAntennaBitmap:I

    move/from16 p1, p16

    .line 110
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mGpioBitmap:I

    move/from16 p1, p17

    .line 111
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mTxPower:I

    move/from16 p1, p18

    .line 112
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRxGain:I

    return-void
.end method

.method synthetic constructor <init>(IIIIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$1;)V
    .registers 20

    .line 34
    invoke-direct/range {p0 .. p18}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;-><init>(IIIIIIIIIIIIIIIIII)V

    return-void
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 123
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 124
    const-string v1, "burst_period"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mBurstPeriod:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 125
    const-string v1, "sweep_period"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepPeriod:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 126
    const-string v1, "sweeps_per_burst"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepsPerBurst:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 127
    const-string v1, "samples_per_sweep"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSamplesPerSweep:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 128
    const-string v1, "channel_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mChannelNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 129
    const-string v1, "sweep_offset"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSweepOffset:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 130
    const-string v1, "rframe_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRframeConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 131
    const-string v1, "preamble_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPreambleDuration:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 132
    const-string v1, "preamble_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPreambleCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 133
    const-string v1, "session_priority"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mSessionPriority:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 134
    const-string v1, "bits_per_samples"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mBitsPerSample:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 135
    const-string v1, "prf_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mPrfMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 136
    const-string v1, "number_of_bursts"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mNumberOfBursts:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 137
    const-string v1, "radar_data_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRadarDataType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 138
    const-string v1, "antenna_bitmap"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mAntennaBitmap:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 139
    const-string v1, "gpio_bitmap"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mGpioBitmap:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 140
    const-string v1, "tx_power"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mTxPower:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 141
    const-string v1, "rx_gain"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;->mRxGain:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
