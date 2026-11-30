.class public final Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
.super Ljava/lang/Object;
.source "MenstrualCyclePhaseRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDayOfCycle:I

.field private final blacklist mEndOfDay:Ljava/time/LocalDateTime;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private final blacklist mPhase:I

.field private final blacklist mStartOfDay:Ljava/time/LocalDateTime;

.field private blacklist mZoneOffset:Ljava/time/ZoneOffset;


# direct methods
.method public constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/LocalDate;I)V
    .registers 6
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "date"    # Ljava/time/LocalDate;
    .param p3, "phase"    # I

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mDayOfCycle:I

    .line 156
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    iput-object p1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 160
    iput p3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mPhase:I

    .line 162
    invoke-virtual {p2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mStartOfDay:Ljava/time/LocalDateTime;

    .line 163
    sget-object v0, Ljava/time/LocalTime;->MAX:Ljava/time/LocalTime;

    invoke-virtual {v0, p2}, Ljava/time/LocalTime;->atDate(Ljava/time/LocalDate;)Ljava/time/LocalDateTime;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mEndOfDay:Ljava/time/LocalDateTime;

    .line 164
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mStartOfDay:Ljava/time/LocalDateTime;

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 165
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
    .registers 11

    .line 230
    new-instance v0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mStartOfDay:Ljava/time/LocalDateTime;

    iget-object v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 232
    invoke-virtual {v2, v3}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v2

    iget-object v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mEndOfDay:Ljava/time/LocalDateTime;

    iget-object v5, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 234
    invoke-virtual {v4, v5}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v4

    iget-object v5, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    iget v6, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mPhase:I

    iget v7, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mDayOfCycle:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IIZLandroid/health/connect/datatypes/MenstrualCyclePhaseRecord-IA;)V

    .line 230
    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
    .registers 11

    .line 214
    new-instance v0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mStartOfDay:Ljava/time/LocalDateTime;

    iget-object v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 216
    invoke-virtual {v2, v3}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v2

    iget-object v3, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mEndOfDay:Ljava/time/LocalDateTime;

    iget-object v5, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 218
    invoke-virtual {v4, v5}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v4

    iget-object v5, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    iget v6, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mPhase:I

    iget v7, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mDayOfCycle:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IIZLandroid/health/connect/datatypes/MenstrualCyclePhaseRecord-IA;)V

    .line 214
    return-object v0
.end method

.method public blacklist clearDayOfCycle()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    .registers 2

    .line 184
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mDayOfCycle:I

    .line 185
    return-object p0
.end method

.method public blacklist clearStartZoneOffset()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    .registers 3

    .line 204
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mStartOfDay:Ljava/time/LocalDateTime;

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 205
    return-object p0
.end method

.method public blacklist setDayOfCycle(I)Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    .registers 5
    .param p1, "dayOfCycle"    # I

    .line 175
    iput p1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mDayOfCycle:I

    .line 176
    const/16 v0, 0xb4

    const-string v1, "dayOfCycle"

    const/4 v2, 0x1

    invoke-static {p1, v2, v0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(IIILjava/lang/String;)V

    .line 178
    return-object p0
.end method

.method public blacklist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    .registers 2
    .param p1, "zoneOffset"    # Ljava/time/ZoneOffset;

    .line 195
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    iput-object p1, p0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 197
    return-object p0
.end method
