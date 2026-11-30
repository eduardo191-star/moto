.class public final Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "ExerciseSessionRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x25
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/ExerciseSessionRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mExerciseLaps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseLapInternal;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

.field private blacklist mExerciseSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mExerciseType:I

.field private blacklist mHasRoute:Z

.field private blacklist mNotes:Ljava/lang/String;

.field private blacklist mPlannedExerciseSessionId:Ljava/util/UUID;

.field private blacklist mRateOfPerceivedExertion:F

.field private blacklist mTitle:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 63
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 60
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    .line 64
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    .line 65
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 68
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 60
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseType:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    .line 73
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->readFromParcel(Landroid/os/Parcel;)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 74
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->populateLapsFromParcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseLaps:Ljava/util/List;

    .line 75
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->populateSegmentsFromParcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseSegments:Ljava/util/List;

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 77
    .local v0, "uuid":Ljava/lang/String;
    if-nez v0, :cond_38

    const/4 v1, 0x0

    goto :goto_3c

    :cond_38
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    :goto_3c
    iput-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    .line 78
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    .line 81
    :cond_4a
    return-void
.end method


# virtual methods
.method public blacklist addRouteLocation(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;)V
    .registers 4
    .param p1, "location"    # Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 275
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    if-nez v0, :cond_13

    .line 276
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 277
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    goto :goto_18

    .line 279
    :cond_13
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    invoke-virtual {v0, p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->addLocation(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;)V

    .line 281
    :goto_18
    return-void
.end method

.method public blacklist getExerciseType()I
    .registers 2

    .line 97
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseType:I

    return v0
.end method

.method public blacklist getLaps()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseLapInternal;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseLaps:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getNotes()Ljava/lang/String;
    .registers 2

    .line 85
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPlannedExerciseSessionId()Ljava/util/UUID;
    .registers 2

    .line 191
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    return-object v0
.end method

.method public blacklist getRateOfPerceivedExertion()F
    .registers 2

    .line 205
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    return v0
.end method

.method public blacklist getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;
    .registers 2

    .line 124
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    return-object v0
.end method

.method public blacklist getSegments()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseSegments:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getTitle()Ljava/lang/String;
    .registers 2

    .line 109
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist hasRoute()Z
    .registers 2

    .line 137
    iget-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    return v0
.end method

.method public blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 259
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 260
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 261
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 262
    iget-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 263
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    invoke-static {v0, p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->writeToParcel(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;Landroid/os/Parcel;)V

    .line 264
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseLaps:Ljava/util/List;

    invoke-static {v0, p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->writeLapsToParcel(Ljava/util/List;Landroid/os/Parcel;)V

    .line 265
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseSegments:Ljava/util/List;

    invoke-static {v0, p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->writeSegmentsToParcel(Ljava/util/List;Landroid/os/Parcel;)V

    .line 266
    nop

    .line 267
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    if-nez v0, :cond_2a

    const/4 v0, 0x0

    goto :goto_30

    :cond_2a
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 266
    :goto_30
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 268
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 269
    iget v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 271
    :cond_3e
    return-void
.end method

.method public blacklist setExerciseLaps(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseLapInternal;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;"
        }
    .end annotation

    .line 159
    .local p1, "exerciseLaps":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseLapInternal;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseLaps:Ljava/util/List;

    .line 161
    return-object p0
.end method

.method public blacklist setExerciseSegments(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;"
        }
    .end annotation

    .line 173
    .local p1, "exerciseSegments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseSegments:Ljava/util/List;

    .line 175
    return-object p0
.end method

.method public blacklist setExerciseType(I)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 2
    .param p1, "exerciseType"    # I

    .line 103
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseType:I

    .line 104
    return-object p0
.end method

.method public blacklist setHasRoute(Z)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 4
    .param p1, "hasRoute"    # Z

    .line 143
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    if-eqz v0, :cond_f

    if-eqz p1, :cond_7

    goto :goto_f

    .line 144
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "HasRoute must be true if the route is not null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 146
    :cond_f
    :goto_f
    iput-boolean p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    .line 147
    return-object p0
.end method

.method public blacklist setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 2
    .param p1, "notes"    # Ljava/lang/String;

    .line 91
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    .line 92
    return-object p0
.end method

.method public blacklist setPlannedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 2
    .param p1, "id"    # Ljava/util/UUID;

    .line 181
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    .line 182
    return-object p0
.end method

.method public blacklist setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 2
    .param p1, "rateOfPerceivedExertion"    # F

    .line 199
    iput p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mRateOfPerceivedExertion:F

    .line 200
    return-object p0
.end method

.method public blacklist setRoute(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 3
    .param p1, "route"    # Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 130
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 131
    if-eqz p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    iput-boolean v0, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    .line 132
    return-object p0
.end method

.method public blacklist setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 2
    .param p1, "title"    # Ljava/lang/String;

    .line 115
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    .line 116
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/ExerciseSessionRecord;
    .registers 6

    .line 211
    new-instance v0, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 213
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getExerciseType()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;I)V

    .line 215
    .local v0, "builder":Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 216
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 219
    :cond_22
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 220
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 223
    :cond_2f
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3c

    .line 224
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 227
    :cond_3c
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_49

    .line 228
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 231
    :cond_49
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    if-eqz v1, :cond_56

    .line 232
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseRoute:Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->toExternalRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setRoute(Landroid/health/connect/datatypes/ExerciseRoute;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 235
    :cond_56
    iget-boolean v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mHasRoute:Z

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setHasRoute(Z)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 237
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseLaps:Ljava/util/List;

    .line 238
    .local v1, "laps":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseLapInternal;>;"
    if-eqz v1, :cond_66

    .line 239
    invoke-static {v1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getExternalLaps(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setLaps(Ljava/util/List;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 242
    :cond_66
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mExerciseSegments:Ljava/util/List;

    .line 243
    .local v2, "segments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;>;"
    if-eqz v2, :cond_71

    .line 244
    invoke-static {v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getExternalSegments(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setSegments(Ljava/util/List;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 247
    :cond_71
    iget-object v3, p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->mPlannedExerciseSessionId:Ljava/util/UUID;

    .line 248
    .local v3, "sessionId":Ljava/util/UUID;
    if-eqz v3, :cond_7c

    .line 249
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setPlannedExerciseSessionId(Ljava/lang/String;)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 251
    :cond_7c
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v4

    if-eqz v4, :cond_89

    .line 252
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRateOfPerceivedExertion()F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->setRateOfPerceivedExertion(F)Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;

    .line 254
    :cond_89
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/ExerciseSessionRecord;

    move-result-object v4

    return-object v4
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 41
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/ExerciseSessionRecord;

    move-result-object v0

    return-object v0
.end method
