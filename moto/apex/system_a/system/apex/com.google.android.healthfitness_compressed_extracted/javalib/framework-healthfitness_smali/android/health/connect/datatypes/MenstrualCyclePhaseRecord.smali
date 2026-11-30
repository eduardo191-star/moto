.class public final Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
.super Landroid/health/connect/datatypes/IntervalRecord;
.source "MenstrualCyclePhaseRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2e
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$CyclePhase;,
        Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    }
.end annotation


# static fields
.field private static final blacklist DAY_OF_CYCLE_LOWER_BOUND:I = 0x1

.field private static final blacklist DAY_OF_CYCLE_UPPER_BOUND:I = 0xb4

.field public static final blacklist PHASE_FOLLICULAR:I = 0x1

.field public static final blacklist PHASE_LUTEAL:I = 0x2

.field public static final blacklist PHASE_UNKNOWN:I

.field private static final blacklist VALID_CYCLE_PHASES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDayOfCycle:I

.field private final blacklist mPhase:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 95
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->VALID_CYCLE_PHASES:Ljava/util/Set;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IIZ)V
    .registers 19
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "startZoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "endTime"    # Ljava/time/Instant;
    .param p5, "endZoneOffset"    # Ljava/time/ZoneOffset;
    .param p6, "phase"    # I
    .param p7, "dayOfCycle"    # I
    .param p8, "skipValidation"    # Z

    .line 261
    move/from16 v0, p6

    move/from16 v1, p7

    const/4 v9, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move/from16 v8, p8

    invoke-direct/range {v2 .. v9}, Landroid/health/connect/datatypes/IntervalRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;ZZ)V

    .line 270
    if-nez p8, :cond_28

    .line 271
    sget-object v3, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->VALID_CYCLE_PHASES:Ljava/util/Set;

    const-class v4, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$CyclePhase;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 272
    const/4 v3, -0x1

    if-eq v1, v3, :cond_28

    .line 273
    const/16 v3, 0xb4

    const-string v4, "dayOfCycle"

    const/4 v5, 0x1

    invoke-static {v1, v5, v3, v4}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(IIILjava/lang/String;)V

    .line 281
    :cond_28
    iput v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    .line 282
    iput v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    .line 283
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IIZLandroid/health/connect/datatypes/MenstrualCyclePhaseRecord-IA;)V
    .registers 10

    invoke-direct/range {p0 .. p8}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IIZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 128
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 129
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2b

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_2b

    .line 130
    :cond_12
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/IntervalRecord;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    return v1

    .line 131
    :cond_19
    move-object v2, p1

    check-cast v2, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    .line 132
    .local v2, "that":Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
    iget v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    iget v4, v2, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    if-ne v3, v4, :cond_29

    iget v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    iget v4, v2, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    if-ne v3, v4, :cond_29

    goto :goto_2a

    :cond_29
    move v0, v1

    :goto_2a
    return v0

    .line 129
    .end local v2    # "that":Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
    :cond_2b
    :goto_2b
    return v1
.end method

.method public blacklist getDate()Ljava/time/LocalDate;
    .registers 3

    .line 123
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getDayOfCycle()I
    .registers 3

    .line 114
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->isDayOfCycleSet()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 117
    iget v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    return v0

    .line 115
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Day of cycle was not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getPhase()I
    .registers 2

    .line 100
    iget v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 137
    invoke-super {p0}, Landroid/health/connect/datatypes/IntervalRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isDayOfCycleSet()Z
    .registers 3

    .line 105
    iget v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;"
        }
    .end annotation

    .line 288
    new-instance v0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;-><init>()V

    .line 290
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 291
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;
    nop

    .line 292
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v1

    .line 293
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v1

    .line 294
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v1

    .line 295
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 296
    iget v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mPhase:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setPhase(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    move-result-object v1

    iget v2, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;->mDayOfCycle:I

    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setDayOfCycle(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 297
    return-object v0
.end method
