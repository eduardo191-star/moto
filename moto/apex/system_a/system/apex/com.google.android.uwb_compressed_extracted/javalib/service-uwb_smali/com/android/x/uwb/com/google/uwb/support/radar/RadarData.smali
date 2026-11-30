.class public Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;
.super Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.source "RadarData.java"


# instance fields
.field private final mBitsPerSample:I

.field private final mRadarDataType:I

.field private final mSamplesPerSweep:I

.field private final mStatusCode:I

.field private final mSweepData:Ljava/util/List;

.field private final mSweepOffset:I


# direct methods
.method private constructor <init>(IIIIILjava/util/List;)V
    .registers 7

    .line 58
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;-><init>()V

    .line 59
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mStatusCode:I

    .line 60
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mRadarDataType:I

    .line 61
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSamplesPerSweep:I

    .line 62
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mBitsPerSample:I

    .line 63
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSweepOffset:I

    .line 64
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSweepData:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(IIIIILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$1;)V
    .registers 8

    .line 34
    invoke-direct/range {p0 .. p6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;-><init>(IIIIILjava/util/List;)V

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
    .registers 6

    .line 74
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 75
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mStatusCode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 76
    const-string v1, "radar_data_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mRadarDataType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 77
    const-string v1, "samples_per_sweep"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSamplesPerSweep:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 78
    const-string v1, "bits_per_samples"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mBitsPerSample:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string v1, "sweep_offset"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSweepOffset:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 81
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->mSweepData:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_2e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "sweep_data"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/os/PersistableBundle;->putPersistableBundle(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2e

    :cond_52
    return-object v0
.end method
