.class public final Landroid/health/connect/datatypes/MenstruationFlowRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "MenstruationFlowRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x15
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/MenstruationFlowRecord$MenstruationFlowType;,
        Landroid/health/connect/datatypes/MenstruationFlowRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mFlow:I


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZ)V
    .registers 8
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "flow"    # I
    .param p5, "skipValidation"    # Z

    .line 54
    invoke-direct {p0, p1, p2, p3, p5}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 55
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Landroid/health/connect/datatypes/MenstruationFlowRecord$MenstruationFlowType;->VALID_TYPES:Ljava/util/Set;

    const-class v1, Landroid/health/connect/datatypes/MenstruationFlowRecord$MenstruationFlowType;

    .line 59
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-static {p4, v0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 60
    iput p4, p0, Landroid/health/connect/datatypes/MenstruationFlowRecord;->mFlow:I

    .line 61
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZLandroid/health/connect/datatypes/MenstruationFlowRecord-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/datatypes/MenstruationFlowRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;IZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 102
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 103
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return v2

    .line 104
    :cond_c
    instance-of v1, p1, Landroid/health/connect/datatypes/MenstruationFlowRecord;

    if-eqz v1, :cond_20

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/MenstruationFlowRecord;

    .line 105
    .local v1, "that":Landroid/health/connect/datatypes/MenstruationFlowRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getFlow()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getFlow()I

    move-result v4

    if-ne v3, v4, :cond_1e

    goto :goto_1f

    :cond_1e
    move v0, v2

    :goto_1f
    return v0

    .line 104
    .end local v1    # "that":Landroid/health/connect/datatypes/MenstruationFlowRecord;
    :cond_20
    return v2
.end method

.method public whitelist getFlow()I
    .registers 2

    .line 67
    iget v0, p0, Landroid/health/connect/datatypes/MenstruationFlowRecord;->mFlow:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 111
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getFlow()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;
    .registers 4

    .line 175
    new-instance v0, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;-><init>()V

    .line 177
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 178
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 179
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 180
    iget v1, p0, Landroid/health/connect/datatypes/MenstruationFlowRecord;->mFlow:I

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->setFlow(I)Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 181
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 36
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MenstruationFlowRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    move-result-object v0

    return-object v0
.end method
