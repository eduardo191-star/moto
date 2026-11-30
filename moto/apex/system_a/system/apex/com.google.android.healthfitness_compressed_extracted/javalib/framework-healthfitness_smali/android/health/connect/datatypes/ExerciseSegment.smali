.class public final Landroid/health/connect/datatypes/ExerciseSegment;
.super Ljava/lang/Object;
.source "ExerciseSegment.java"

# interfaces
.implements Landroid/health/connect/datatypes/TimeInterval$TimeIntervalHolder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mInterval:Landroid/health/connect/datatypes/TimeInterval;

.field private final blacklist mRateOfPerceivedExertion:F

.field private final blacklist mRepetitionsCount:I

.field private final blacklist mSegmentType:I

.field private final blacklist mSetIndex:I

.field private final blacklist mWeight:Landroid/health/connect/datatypes/units/Mass;


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/TimeInterval;IILandroid/health/connect/datatypes/units/Mass;IFZ)V
    .registers 11
    .param p1, "interval"    # Landroid/health/connect/datatypes/TimeInterval;
    .param p2, "segmentType"    # I
    .param p3, "repetitionsCount"    # I
    .param p4, "weight"    # Landroid/health/connect/datatypes/units/Mass;
    .param p5, "setIndex"    # I
    .param p6, "rateOfPerceivedExertion"    # F
    .param p7, "skipValidation"    # Z

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iput-object p1, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    .line 68
    iput p2, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSegmentType:I

    .line 70
    if-nez p7, :cond_12

    .line 71
    int-to-double v0, p3

    const-string v2, "repetitionsCount"

    invoke-static {v0, v1, v2}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireNonNegative(DLjava/lang/String;)V

    .line 73
    :cond_12
    iput p3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRepetitionsCount:I

    .line 74
    iput-object p4, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    .line 75
    iput p5, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    .line 76
    iput p6, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    .line 77
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/TimeInterval;IILandroid/health/connect/datatypes/units/Mass;IFZLandroid/health/connect/datatypes/ExerciseSegment-IA;)V
    .registers 9

    invoke-direct/range {p0 .. p7}, Landroid/health/connect/datatypes/ExerciseSegment;-><init>(Landroid/health/connect/datatypes/TimeInterval;IILandroid/health/connect/datatypes/units/Mass;IFZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 204
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 205
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/ExerciseSegment;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 206
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/ExerciseSegment;

    .line 207
    .local v1, "that":Landroid/health/connect/datatypes/ExerciseSegment;
    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSegmentType:I

    iget v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mSegmentType:I

    if-ne v3, v4, :cond_3c

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRepetitionsCount:I

    iget v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mRepetitionsCount:I

    if-ne v3, v4, :cond_3c

    iget-object v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    iget-object v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    .line 209
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    iget v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    if-ne v3, v4, :cond_3c

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    iget v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3c

    iget-object v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    iget-object v4, v1, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    .line 212
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    goto :goto_3d

    :cond_3c
    move v0, v2

    .line 207
    :goto_3d
    return v0
.end method

.method public whitelist getEndTime()Ljava/time/Instant;
    .registers 2

    .line 193
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/TimeInterval;->getEndTime()Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getInterval()Landroid/health/connect/datatypes/TimeInterval;
    .registers 2

    .line 199
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    return-object v0
.end method

.method public whitelist getRateOfPerceivedExertion()F
    .registers 3

    .line 164
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    const/4 v1, 0x1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_a

    .line 169
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    return v0

    .line 165
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Rate of perceived exertion is not set. Use `hasRateOfPerceivedExertion` to check whether RPE exists for this segment."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getRepetitionsCount()I
    .registers 2

    .line 92
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRepetitionsCount:I

    return v0
.end method

.method public whitelist getSegmentType()I
    .registers 2

    .line 84
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSegmentType:I

    return v0
.end method

.method public whitelist getSetIndex()I
    .registers 3

    .line 134
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8

    .line 139
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    return v0

    .line 135
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Set index is not set. Use `hasSetIndex` to check whether set index exists for this segment."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getStartTime()Ljava/time/Instant;
    .registers 2

    .line 185
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/TimeInterval;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getWeight()Landroid/health/connect/datatypes/units/Mass;
    .registers 2

    .line 103
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    return-object v0
.end method

.method public whitelist hasRateOfPerceivedExertion()Z
    .registers 3

    .line 177
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    const/4 v1, 0x1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public whitelist hasSetIndex()Z
    .registers 3

    .line 147
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 8

    .line 217
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSegmentType:I

    .line 218
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRepetitionsCount:I

    .line 219
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mSetIndex:I

    .line 221
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mRateOfPerceivedExertion:F

    .line 222
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v6, p0, Landroid/health/connect/datatypes/ExerciseSegment;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 217
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toSegmentInternal()Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 4

    .line 228
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;-><init>()V

    .line 230
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 231
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getEndTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 232
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getSegmentType()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSegmentType(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 233
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getRepetitionsCount()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRepetitionsCount(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 234
    .local v0, "segment":Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 235
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getWeight()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    if-eqz v1, :cond_44

    .line 236
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getWeight()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setWeightGrams(D)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 238
    :cond_44
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->hasSetIndex()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 239
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getSetIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSetIndex(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 241
    :cond_51
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->hasRateOfPerceivedExertion()Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 242
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSegment;->getRateOfPerceivedExertion()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 245
    :cond_5e
    return-object v0
.end method
