.class public final Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
.super Ljava/lang/Object;
.source "HeartRateRecordInternal.java"

# interfaces
.implements Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HeartRateSample"
.end annotation


# instance fields
.field private final blacklist mBeatsPerMinute:I

.field private final blacklist mEpochMillis:J


# direct methods
.method public constructor blacklist <init>(IJ)V
    .registers 4
    .param p1, "beatsPerMinute"    # I
    .param p2, "epochMillis"    # J

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput p1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mBeatsPerMinute:I

    .line 50
    iput-wide p2, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mEpochMillis:J

    .line 51
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 10
    .param p1, "object"    # Ljava/lang/Object;

    .line 63
    instance-of v0, p1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    const/4 v1, 0x0

    if-eqz v0, :cond_33

    move-object v0, p1

    check-cast v0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 64
    .local v0, "other":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1f

    .line 65
    iget-wide v4, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mEpochMillis:J

    iget-wide v6, v0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mEpochMillis:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_1e

    iget v2, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mBeatsPerMinute:I

    iget v4, v0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mBeatsPerMinute:I

    if-ne v2, v4, :cond_1e

    move v1, v3

    :cond_1e
    return v1

    .line 68
    :cond_1f
    invoke-super {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_32

    move v1, v3

    :cond_32
    return v1

    .line 71
    .end local v0    # "other":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    :cond_33
    return v1
.end method

.method public blacklist getBeatsPerMinute()I
    .registers 2

    .line 54
    iget v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mBeatsPerMinute:I

    return v0
.end method

.method public blacklist getEpochMillis()J
    .registers 3

    .line 58
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mEpochMillis:J

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 76
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 77
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mEpochMillis:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget v1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->mBeatsPerMinute:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 79
    :cond_1b
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
