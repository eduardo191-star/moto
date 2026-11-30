.class public Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;
.super Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.source "RadarOpenSessionParams.java"


# instance fields
.field private final mBitsPerSample:I

.field private final mBurstPeriod:I

.field private final mChannelNumber:I

.field private final mNumberOfBursts:I

.field private final mPreambleCodeIndex:I

.field private final mPreambleDuration:I

.field private final mPrfMode:I

.field private final mRadarDataType:I

.field private final mRframeConfig:I

.field private final mSamplesPerSweep:I

.field private final mSessionId:I

.field private final mSessionPriority:I

.field private final mSessionType:I

.field private final mSweepOffset:I

.field private final mSweepPeriod:I

.field private final mSweepsPerBurst:I


# direct methods
.method private constructor <init>(IIIIIIIIIIIIIIII)V
    .registers 17

    .line 88
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;-><init>()V

    .line 89
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionId:I

    .line 90
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionType:I

    .line 91
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBurstPeriod:I

    .line 92
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepPeriod:I

    .line 93
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepsPerBurst:I

    .line 94
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSamplesPerSweep:I

    .line 95
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mChannelNumber:I

    .line 96
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepOffset:I

    .line 97
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRframeConfig:I

    .line 98
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleDuration:I

    .line 99
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleCodeIndex:I

    .line 100
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionPriority:I

    .line 101
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBitsPerSample:I

    .line 102
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPrfMode:I

    .line 103
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mNumberOfBursts:I

    move/from16 p1, p16

    .line 104
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRadarDataType:I

    return-void
.end method

.method synthetic constructor <init>(IIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$1;)V
    .registers 18

    .line 34
    invoke-direct/range {p0 .. p16}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;-><init>(IIIIIIIIIIIIIIII)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;
    .registers 3

    .line 136
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 140
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 142
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    move-result-object p0

    return-object p0

    .line 145
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 137
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;
    .registers 3

    .line 150
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;-><init>()V

    const-string v1, "session_id"

    .line 151
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "burst_period"

    .line 152
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sweep_period"

    .line 153
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sweeps_per_burst"

    .line 154
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "samples_per_sweep"

    .line 155
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "channel_number"

    .line 156
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sweep_offset"

    .line 157
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "rframe_config"

    .line 158
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_duration"

    .line 159
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_code_index"

    .line 160
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "session_priority"

    .line 161
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "bits_per_samples"

    .line 162
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "prf_mode"

    .line 163
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "number_of_bursts"

    .line 164
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "radar_data_type"

    .line 165
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object p0

    .line 166
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBitsPerSample()I
    .registers 1

    .line 230
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBitsPerSample:I

    return p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getBurstPeriod()I
    .registers 1

    .line 180
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBurstPeriod:I

    return p0
.end method

.method public getChannelNumber()I
    .registers 1

    .line 200
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mChannelNumber:I

    return p0
.end method

.method public getNumberOfBursts()I
    .registers 1

    .line 240
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mNumberOfBursts:I

    return p0
.end method

.method public getPreambleCodeIndex()I
    .registers 1

    .line 220
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleCodeIndex:I

    return p0
.end method

.method public getPreambleDuration()I
    .registers 1

    .line 215
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleDuration:I

    return p0
.end method

.method public getPrfMode()I
    .registers 1

    .line 235
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPrfMode:I

    return p0
.end method

.method public getRadarDataType()I
    .registers 1

    .line 245
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRadarDataType:I

    return p0
.end method

.method public getRframeConfig()I
    .registers 1

    .line 210
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRframeConfig:I

    return p0
.end method

.method public getSamplesPerSweep()I
    .registers 1

    .line 195
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSamplesPerSweep:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 170
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionId:I

    return p0
.end method

.method public getSessionPriority()I
    .registers 1

    .line 225
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionPriority:I

    return p0
.end method

.method public getSessionType()I
    .registers 1

    .line 175
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionType:I

    return p0
.end method

.method public getSweepOffset()I
    .registers 1

    .line 205
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepOffset:I

    return p0
.end method

.method public getSweepPeriod()I
    .registers 1

    .line 185
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepPeriod:I

    return p0
.end method

.method public getSweepsPerBurst()I
    .registers 1

    .line 190
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepsPerBurst:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 114
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 115
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 116
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 117
    const-string v1, "burst_period"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBurstPeriod:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 118
    const-string v1, "sweep_period"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepPeriod:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 119
    const-string v1, "sweeps_per_burst"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepsPerBurst:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 120
    const-string v1, "samples_per_sweep"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSamplesPerSweep:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 121
    const-string v1, "channel_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mChannelNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 122
    const-string v1, "sweep_offset"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSweepOffset:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 123
    const-string v1, "rframe_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRframeConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 124
    const-string v1, "preamble_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleDuration:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 125
    const-string v1, "preamble_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPreambleCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 126
    const-string v1, "session_priority"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mSessionPriority:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 127
    const-string v1, "bits_per_samples"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mBitsPerSample:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 128
    const-string v1, "prf_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mPrfMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 129
    const-string v1, "number_of_bursts"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mNumberOfBursts:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 130
    const-string v1, "radar_data_type"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->mRadarDataType:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
