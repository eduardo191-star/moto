.class public final Landroid/health/connect/datatypes/RespiratoryRateRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "RespiratoryRateRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x1f
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mRate:D


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZ)V
    .registers 14
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "rate"    # D
    .param p6, "skipValidation"    # Z

    .line 49
    invoke-direct {p0, p1, p2, p3, p6}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 50
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    if-nez p6, :cond_1c

    .line 54
    const-wide v4, 0x408f400000000000L    # 1000.0

    const-string v6, "rate"

    const-wide/16 v2, 0x0

    move-wide v0, p4

    .end local p4    # "rate":D
    .local v0, "rate":D
    invoke-static/range {v0 .. v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    goto :goto_1d

    .line 53
    .end local v0    # "rate":D
    .restart local p4    # "rate":D
    :cond_1c
    move-wide v0, p4

    .line 56
    .end local p4    # "rate":D
    .restart local v0    # "rate":D
    :goto_1d
    iput-wide v0, p0, Landroid/health/connect/datatypes/RespiratoryRateRecord;->mRate:D

    .line 57
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZLandroid/health/connect/datatypes/RespiratoryRateRecord-IA;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Landroid/health/connect/datatypes/RespiratoryRateRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;DZ)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 74
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 75
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return v2

    .line 76
    :cond_c
    instance-of v1, p1, Landroid/health/connect/datatypes/RespiratoryRateRecord;

    if-eqz v1, :cond_24

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/RespiratoryRateRecord;

    .line 77
    .local v1, "that":Landroid/health/connect/datatypes/RespiratoryRateRecord;
    invoke-virtual {v1}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getRate()D

    move-result-wide v3

    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getRate()D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_22

    goto :goto_23

    :cond_22
    move v0, v2

    :goto_23
    return v0

    .line 76
    .end local v1    # "that":Landroid/health/connect/datatypes/RespiratoryRateRecord;
    :cond_24
    return v2
.end method

.method public whitelist getRate()D
    .registers 3

    .line 63
    iget-wide v0, p0, Landroid/health/connect/datatypes/RespiratoryRateRecord;->mRate:D

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 83
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getRate()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 31
    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;
    .registers 4

    .line 146
    new-instance v0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;-><init>()V

    .line 148
    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 149
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 150
    invoke-virtual {p0}, Landroid/health/connect/datatypes/RespiratoryRateRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 151
    iget-wide v1, p0, Landroid/health/connect/datatypes/RespiratoryRateRecord;->mRate:D

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->setRate(D)Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 152
    return-object v0
.end method
