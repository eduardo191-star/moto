.class public final Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "HeartRateVariabilityRmssdRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x23
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mHeartRateVariabilityMillis:D


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZ)V
    .registers 14
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "heartRateVariabilityMillis"    # D
    .param p6, "skipValidation"    # Z

    .line 49
    invoke-direct {p0, p1, p2, p3, p6}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 50
    if-nez p6, :cond_10

    .line 51
    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    const-string v6, "heartRateVariabilityMillis"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move-wide v0, p4

    .end local p4    # "heartRateVariabilityMillis":D
    .local v0, "heartRateVariabilityMillis":D
    invoke-static/range {v0 .. v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    goto :goto_11

    .line 50
    .end local v0    # "heartRateVariabilityMillis":D
    .restart local p4    # "heartRateVariabilityMillis":D
    :cond_10
    move-wide v0, p4

    .line 54
    .end local p4    # "heartRateVariabilityMillis":D
    .restart local v0    # "heartRateVariabilityMillis":D
    :goto_11
    iput-wide v0, p0, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->mHeartRateVariabilityMillis:D

    .line 55
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZLandroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord-IA;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 65
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 66
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return v2

    .line 67
    :cond_c
    instance-of v1, p1, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;

    if-eqz v1, :cond_22

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;

    .line 68
    .local v1, "that":Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getHeartRateVariabilityMillis()D

    move-result-wide v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getHeartRateVariabilityMillis()D

    move-result-wide v5

    cmpl-double v3, v3, v5

    if-nez v3, :cond_20

    goto :goto_21

    :cond_20
    move v0, v2

    :goto_21
    return v0

    .line 67
    .end local v1    # "that":Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;
    :cond_22
    return v2
.end method

.method public whitelist getHeartRateVariabilityMillis()D
    .registers 3

    .line 79
    iget-wide v0, p0, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->mHeartRateVariabilityMillis:D

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 74
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getHeartRateVariabilityMillis()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;
    .registers 4

    .line 143
    new-instance v0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;-><init>()V

    .line 145
    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 146
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 147
    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 148
    iget-wide v1, p0, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->mHeartRateVariabilityMillis:D

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->setHeartRateVariabilityMillis(D)Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 149
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 32
    invoke-virtual {p0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    move-result-object v0

    return-object v0
.end method
