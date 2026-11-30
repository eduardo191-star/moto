.class public Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
.super Ljava/lang/Object;
.source "ExerciseSegmentInternal.java"


# instance fields
.field private blacklist mEndTime:J

.field private blacklist mRateOfPerceivedExertion:F

.field private blacklist mRepetitionsCount:I

.field private blacklist mSegmentType:I

.field private blacklist mSetIndex:I

.field private blacklist mStartTime:J

.field private blacklist mWeightGrams:Ljava/lang/Double;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    .line 56
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    return-void
.end method

.method static blacklist getExternalSegments(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseSegment;",
            ">;"
        }
    .end annotation

    .line 93
    .local p0, "internalSegments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 94
    .local v0, "externalSegments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/ExerciseSegment;>;"
    new-instance v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-interface {p0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 95
    return-object v0
.end method

.method static synthetic blacklist lambda$getExternalSegments$0(Ljava/util/List;Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;)V
    .registers 3
    .param p0, "externalSegments"    # Ljava/util/List;
    .param p1, "segment"    # Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 94
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->toExternalRecord()Landroid/health/connect/datatypes/ExerciseSegment;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic blacklist lambda$writeSegmentsToParcel$1(Landroid/os/Parcel;Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;)V
    .registers 2
    .param p0, "parcel"    # Landroid/os/Parcel;
    .param p1, "segment"    # Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 105
    invoke-virtual {p1, p0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->writeToParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method static blacklist populateSegmentsFromParcel(Landroid/os/Parcel;)Ljava/util/List;
    .registers 5
    .param p0, "parcel"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;"
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 81
    .local v0, "size":I
    if-nez v0, :cond_8

    .line 82
    const/4 v1, 0x0

    return-object v1

    .line 84
    :cond_8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 85
    .local v1, "segments":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, v0, :cond_1a

    .line 86
    invoke-static {p0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->readFromParcel(Landroid/os/Parcel;)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 88
    .end local v2    # "i":I
    :cond_1a
    return-object v1
.end method

.method public static blacklist readFromParcel(Landroid/os/Parcel;)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 5
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 61
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;-><init>()V

    .line 63
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 64
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 65
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRepetitionsCount(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 66
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSegmentType(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    move-result-object v0

    .line 67
    .local v0, "segment":Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 68
    invoke-virtual {p0}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 69
    .local v1, "weightIsSet":Z
    if-eqz v1, :cond_38

    .line 70
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setWeightGrams(D)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 72
    :cond_38
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSetIndex(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 73
    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 75
    .end local v1    # "weightIsSet":Z
    :cond_46
    return-object v0
.end method

.method static blacklist writeSegmentsToParcel(Ljava/util/List;Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;",
            "Landroid/os/Parcel;",
            ")V"
        }
    .end annotation

    .line 100
    .local p0, "segments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;>;"
    if-nez p0, :cond_7

    .line 101
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    return-void

    .line 104
    :cond_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal$$ExternalSyntheticLambda0;-><init>(Landroid/os/Parcel;)V

    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 106
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 235
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 236
    :cond_4
    instance-of v1, p1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 237
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 238
    .local v1, "that":Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    iget v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    iget v4, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    if-ne v3, v4, :cond_42

    iget v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    iget v4, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    if-ne v3, v4, :cond_42

    iget-wide v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    iget-wide v5, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_42

    iget-wide v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    iget-wide v5, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_42

    iget-object v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    iget-object v4, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    .line 242
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    iget v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    iget v4, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    if-ne v3, v4, :cond_42

    iget v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    iget v4, v1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_42

    goto :goto_43

    :cond_42
    move v0, v2

    .line 238
    :goto_43
    return v0
.end method

.method public blacklist getEndTime()J
    .registers 3

    .line 171
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    return-wide v0
.end method

.method public blacklist getRateOfPerceivedExertion()F
    .registers 2

    .line 192
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    return v0
.end method

.method public blacklist getRepetitionsCount()I
    .registers 2

    .line 176
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    return v0
.end method

.method public blacklist getSegmentType()I
    .registers 2

    .line 224
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    return v0
.end method

.method public blacklist getSetIndex()I
    .registers 2

    .line 187
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    return v0
.end method

.method public blacklist getStartTime()J
    .registers 3

    .line 166
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    return-wide v0
.end method

.method public blacklist getWeightGrams()Ljava/lang/Double;
    .registers 2

    .line 182
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 10

    .line 249
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    .line 250
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    .line 251
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    .line 252
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    .line 253
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    .line 255
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    .line 256
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    .line 249
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 3
    .param p1, "endTime"    # J

    .line 160
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    .line 161
    return-object p0
.end method

.method public blacklist setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 2
    .param p1, "rateOfPerceivedExertion"    # F

    .line 218
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    .line 219
    return-object p0
.end method

.method public blacklist setRepetitionsCount(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 2
    .param p1, "repetitionsCount"    # I

    .line 197
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    .line 198
    return-object p0
.end method

.method public blacklist setSegmentType(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 2
    .param p1, "segmentType"    # I

    .line 229
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    .line 230
    return-object p0
.end method

.method public blacklist setSetIndex(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 2
    .param p1, "setIndex"    # I

    .line 209
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    .line 210
    return-object p0
.end method

.method public blacklist setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 3
    .param p1, "startTime"    # J

    .line 154
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    .line 155
    return-object p0
.end method

.method public blacklist setWeightGrams(D)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;
    .registers 4
    .param p1, "weightGrams"    # D

    .line 203
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    .line 204
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/ExerciseSegment;
    .registers 5

    .line 129
    new-instance v0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;

    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    .line 131
    invoke-static {v1, v2}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    iget-wide v2, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    .line 132
    invoke-static {v2, v3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    .line 133
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSegmentType()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;-><init>(Ljava/time/Instant;Ljava/time/Instant;I)V

    .line 134
    .local v0, "builder":Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->setRepetitionsCount(I)Landroid/health/connect/datatypes/ExerciseSegment$Builder;

    .line 137
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 138
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 139
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    if-eqz v1, :cond_37

    .line 140
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->setWeight(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/ExerciseSegment$Builder;

    .line 142
    :cond_37
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_41

    .line 143
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->setSetIndex(I)Landroid/health/connect/datatypes/ExerciseSegment$Builder;

    .line 145
    :cond_41
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    const/4 v2, 0x1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_4d

    .line 146
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->setRateOfPerceivedExertion(F)Landroid/health/connect/datatypes/ExerciseSegment$Builder;

    .line 149
    :cond_4d
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/ExerciseSegment;

    move-result-object v1

    return-object v1
.end method

.method public blacklist writeToParcel(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 111
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mStartTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 112
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mEndTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 113
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRepetitionsCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 114
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSegmentType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 115
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 116
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 117
    .local v0, "weightIsSet":Z
    :goto_21
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 118
    if-eqz v0, :cond_2f

    .line 119
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mWeightGrams:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeDouble(D)V

    .line 121
    :cond_2f
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mSetIndex:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 122
    iget v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->mRateOfPerceivedExertion:F

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 124
    .end local v0    # "weightIsSet":Z
    :cond_39
    return-void
.end method
