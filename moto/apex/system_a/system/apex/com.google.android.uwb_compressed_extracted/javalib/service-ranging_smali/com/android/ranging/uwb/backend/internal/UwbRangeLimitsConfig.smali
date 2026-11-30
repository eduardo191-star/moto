.class public final Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;
.super Ljava/lang/Object;
.source "UwbRangeLimitsConfig.java"


# instance fields
.field private final mRangeMaxNumberOfMeasurements:I

.field private final mRangeMaxRangingRoundRetries:I


# direct methods
.method private constructor <init>(II)V
    .registers 8

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const v2, 0xffff

    if-gt p1, v2, :cond_c

    move v3, v1

    goto :goto_d

    :cond_c
    move v3, v0

    .line 37
    :goto_d
    const-string v4, "Uwb Range Max Number of Measurements %s should be less than %s"

    invoke-static {v3, v4, p1, v2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;II)V

    if-gt p2, v2, :cond_15

    move v0, v1

    .line 42
    :cond_15
    const-string v1, "UWB Range Max Ranging Round Retries should be less than and %s"

    invoke-static {v0, v1, v2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    .line 47
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    .line 48
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    return-void
.end method

.method synthetic constructor <init>(IILcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;-><init>(II)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 95
    :cond_4
    instance-of v1, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 98
    :cond_a
    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    .line 99
    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    iget v3, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    if-ne v1, v3, :cond_19

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    iget p1, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    if-ne p0, p1, :cond_19

    return v0

    :cond_19
    return v2
.end method

.method public getRangeMaxNumberOfMeasurements()I
    .registers 1

    .line 52
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    return p0
.end method

.method public getRangeMaxRangingRoundRetries()I
    .registers 1

    .line 56
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 105
    iget v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbRangeLimitsConfig{rangeMaxNumberOfMeasurements="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxNumberOfMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rangeMaxRangingRoundRetries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;->mRangeMaxRangingRoundRetries:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
