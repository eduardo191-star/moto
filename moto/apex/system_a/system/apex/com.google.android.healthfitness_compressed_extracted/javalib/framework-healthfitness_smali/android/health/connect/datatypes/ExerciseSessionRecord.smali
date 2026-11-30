.class public final Landroid/health/connect/datatypes/ExerciseSessionRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "ExerciseSessionRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x25
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/ExerciseSessionRecord$Builder;
    }
.end annotation


# static fields
.field public static final whitelist EXERCISE_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/health/connect/datatypes/AggregationType<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mExerciseType:I

.field private final blacklist mHasRoute:Z

.field private final blacklist mLaps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseLap;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mNotes:Ljava/lang/CharSequence;

.field private final blacklist mPlannedExerciseSessionId:Ljava/lang/String;

.field private final blacklist mRateOfPerceivedExertion:F

.field private final blacklist mRoute:Landroid/health/connect/datatypes/ExerciseRoute;

.field private final blacklist mSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseSegment;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTitle:Ljava/lang/CharSequence;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 59
    new-instance v0, Landroid/health/connect/datatypes/AggregationType;

    const/16 v1, 0x25

    const-class v2, Ljava/lang/Long;

    const/16 v3, 0x43

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/health/connect/datatypes/AggregationType;-><init>(IIILjava/lang/Class;)V

    sput-object v0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->EXERCISE_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Landroid/health/connect/datatypes/ExerciseRoute;ZLjava/util/List;Ljava/util/List;Ljava/lang/String;FZ)V
    .registers 28
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "notes"    # Ljava/lang/CharSequence;
    .param p7, "exerciseType"    # I
    .param p8, "title"    # Ljava/lang/CharSequence;
    .param p9, "route"    # Landroid/health/connect/datatypes/ExerciseRoute;
    .param p10, "hasRoute"    # Z
    .param p13, "plannedExerciseSessionId"    # Ljava/lang/String;
    .param p14, "rateOfPerceivedExertion"    # F
    .param p15, "skipValidation"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/Metadata;",
            "Ljava/time/Instant;",
            "Ljava/time/ZoneOffset;",
            "Ljava/time/Instant;",
            "Ljava/time/ZoneOffset;",
            "Ljava/lang/CharSequence;",
            "I",
            "Ljava/lang/CharSequence;",
            "Landroid/health/connect/datatypes/ExerciseRoute;",
            "Z",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseSegment;",
            ">;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseLap;",
            ">;",
            "Ljava/lang/String;",
            "FZ)V"
        }
    .end annotation

    .line 110
    .local p11, "segments":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/ExerciseSegment;>;"
    .local p12, "laps":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/ExerciseLap;>;"
    move/from16 v8, p7

    move-object/from16 v9, p9

    move/from16 v10, p10

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p15

    invoke-direct/range {v0 .. v7}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 118
    move-object/from16 v1, p6

    iput-object v1, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mNotes:Ljava/lang/CharSequence;

    .line 119
    iput v8, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mExerciseType:I

    .line 120
    move-object/from16 v3, p8

    iput-object v3, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mTitle:Ljava/lang/CharSequence;

    .line 121
    if-eqz v9, :cond_2b

    if-eqz v10, :cond_23

    goto :goto_2b

    .line 122
    :cond_23
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "HasRoute must be true if the route is not null"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 124
    :cond_2b
    :goto_2b
    iput-object v9, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRoute:Landroid/health/connect/datatypes/ExerciseRoute;

    .line 125
    if-nez p15, :cond_32

    .line 126
    invoke-static {p2, v4, v9}, Landroid/health/connect/datatypes/validation/ExerciseSessionTypesValidation;->validateExerciseRouteTimestamps(Ljava/time/Instant;Ljava/time/Instant;Landroid/health/connect/datatypes/ExerciseRoute;)V

    .line 129
    :cond_32
    iput-boolean v10, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mHasRoute:Z

    .line 130
    nop

    .line 133
    move-object/from16 v5, p11

    invoke-static {p2, v4, v5}, Landroid/health/connect/datatypes/validation/ValidationUtils;->sortAndValidateTimeIntervalHolders(Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 131
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mSegments:Ljava/util/List;

    .line 134
    if-nez p15, :cond_48

    .line 135
    iget-object v6, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mSegments:Ljava/util/List;

    invoke-static {v8, v6}, Landroid/health/connect/datatypes/validation/ExerciseSessionTypesValidation;->validateSessionAndSegmentsTypes(ILjava/util/List;)V

    .line 137
    :cond_48
    nop

    .line 140
    move-object/from16 v6, p12

    invoke-static {p2, v4, v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->sortAndValidateTimeIntervalHolders(Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    .line 138
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    iput-object v7, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mLaps:Ljava/util/List;

    .line 141
    move-object/from16 v7, p13

    iput-object v7, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mPlannedExerciseSessionId:Ljava/lang/String;

    .line 142
    move/from16 v11, p14

    iput v11, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    .line 143
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Landroid/health/connect/datatypes/ExerciseRoute;ZLjava/util/List;Ljava/util/List;Ljava/lang/String;FZLandroid/health/connect/datatypes/ExerciseSessionRecord-IA;)V
    .registers 17

    invoke-direct/range {p0 .. p15}, Landroid/health/connect/datatypes/ExerciseSessionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Landroid/health/connect/datatypes/ExerciseRoute;ZLjava/util/List;Ljava/util/List;Ljava/lang/String;FZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 234
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 235
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/ExerciseSessionRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 236
    :cond_a
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return v2

    .line 237
    :cond_11
    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/ExerciseSessionRecord;

    .line 238
    .local v1, "that":Landroid/health/connect/datatypes/ExerciseSessionRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getExerciseType()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getExerciseType()I

    move-result v4

    if-ne v3, v4, :cond_7b

    .line 239
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getNotes()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getNotes()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/health/connect/datatypes/RecordUtils;->isEqualNullableCharSequences(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 240
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/health/connect/datatypes/RecordUtils;->isEqualNullableCharSequences(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 241
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 242
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 243
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getPlannedExerciseSessionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getPlannedExerciseSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 244
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    iget v4, v1, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_7b

    goto :goto_7c

    :cond_7b
    move v0, v2

    .line 238
    :goto_7c
    return v0
.end method

.method public whitelist getExerciseType()I
    .registers 2

    .line 148
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mExerciseType:I

    return v0
.end method

.method public whitelist getLaps()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseLap;",
            ">;"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mLaps:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getNotes()Ljava/lang/CharSequence;
    .registers 2

    .line 154
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mNotes:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist getPlannedExerciseSessionId()Ljava/lang/String;
    .registers 2

    .line 199
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mPlannedExerciseSessionId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getRateOfPerceivedExertion()F
    .registers 3

    .line 216
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    const/4 v1, 0x1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_a

    .line 221
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    return v0

    .line 217
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Rate of perceived exertion is not set. Use `hasRateOfPerceivedExertion` to check whether RPE exists for this session."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getRoute()Landroid/health/connect/datatypes/ExerciseRoute;
    .registers 2

    .line 166
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRoute:Landroid/health/connect/datatypes/ExerciseRoute;

    return-object v0
.end method

.method public whitelist getSegments()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/ExerciseSegment;",
            ">;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mSegments:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getTitle()Ljava/lang/CharSequence;
    .registers 2

    .line 160
    iget-object v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mTitle:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public whitelist hasRateOfPerceivedExertion()Z
    .registers 3

    .line 229
    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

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

.method public whitelist hasRoute()Z
    .registers 2

    .line 189
    iget-boolean v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mHasRoute:Z

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 11

    .line 252
    nop

    .line 253
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 254
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getExerciseType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 255
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getNotes()Ljava/lang/CharSequence;

    move-result-object v3

    .line 256
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    .line 257
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v5

    .line 258
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v6

    .line 259
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getPlannedExerciseSessionId()Ljava/lang/String;

    move-result-object v7

    .line 260
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v8

    iget v0, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mRateOfPerceivedExertion:F

    .line 261
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array/range {v1 .. v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 252
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    .registers 4

    .line 502
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;-><init>()V

    .line 504
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 505
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 507
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getNotes()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 508
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getNotes()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 511
    :cond_23
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 512
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 515
    :cond_34
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->hasRoute()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setHasRoute(Z)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 516
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 517
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRoute()Landroid/health/connect/datatypes/ExerciseRoute;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/datatypes/ExerciseRoute;->toRouteInternal()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setRoute(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 520
    :cond_4c
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_7b

    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7b

    .line 521
    nop

    .line 522
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getLaps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/datatypes/ExerciseSessionRecord$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/health/connect/datatypes/ExerciseSessionRecord$$ExternalSyntheticLambda0;-><init>()V

    .line 523
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 524
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 521
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseLaps(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 527
    :cond_7b
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_aa

    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_aa

    .line 528
    nop

    .line 529
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/datatypes/ExerciseSessionRecord$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/datatypes/ExerciseSessionRecord$$ExternalSyntheticLambda1;-><init>()V

    .line 530
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 531
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 528
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseSegments(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 533
    :cond_aa
    iget v1, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mExerciseType:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseType(I)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 534
    iget-object v1, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mPlannedExerciseSessionId:Ljava/lang/String;

    if-eqz v1, :cond_bc

    .line 535
    iget-object v1, p0, Landroid/health/connect/datatypes/ExerciseSessionRecord;->mPlannedExerciseSessionId:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setPlannedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 537
    :cond_bc
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->exerciseSegmentImprovements()Z

    move-result v1

    if-eqz v1, :cond_cf

    .line 538
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->hasRateOfPerceivedExertion()Z

    move-result v1

    if-eqz v1, :cond_cf

    .line 539
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getRateOfPerceivedExertion()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 542
    :cond_cf
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 51
    invoke-virtual {p0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    move-result-object v0

    return-object v0
.end method
