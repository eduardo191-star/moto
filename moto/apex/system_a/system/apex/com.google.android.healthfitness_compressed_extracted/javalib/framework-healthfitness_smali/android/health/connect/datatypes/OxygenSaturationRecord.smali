.class public final Landroid/health/connect/datatypes/OxygenSaturationRecord;
.super Landroid/health/connect/datatypes/InstantRecord;
.source "OxygenSaturationRecord.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x16
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mPercentage:Landroid/health/connect/datatypes/units/Percentage;


# direct methods
.method private constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Percentage;Z)V
    .registers 13
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "zoneOffset"    # Ljava/time/ZoneOffset;
    .param p4, "percentage"    # Landroid/health/connect/datatypes/units/Percentage;
    .param p5, "skipValidation"    # Z

    .line 51
    invoke-direct {p0, p1, p2, p3, p5}, Landroid/health/connect/datatypes/InstantRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Z)V

    .line 52
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    if-nez p5, :cond_1e

    .line 57
    invoke-virtual {p4}, Landroid/health/connect/datatypes/units/Percentage;->getValue()D

    move-result-wide v0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    const-string v6, "percentage"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    .line 59
    :cond_1e
    iput-object p4, p0, Landroid/health/connect/datatypes/OxygenSaturationRecord;->mPercentage:Landroid/health/connect/datatypes/units/Percentage;

    .line 60
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Percentage;ZLandroid/health/connect/datatypes/OxygenSaturationRecord-IA;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Landroid/health/connect/datatypes/OxygenSaturationRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/units/Percentage;Z)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 78
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 79
    :cond_4
    invoke-super {p0, p1}, Landroid/health/connect/datatypes/InstantRecord;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 80
    :cond_c
    instance-of v0, p1, Landroid/health/connect/datatypes/OxygenSaturationRecord;

    if-eqz v0, :cond_20

    move-object v0, p1

    check-cast v0, Landroid/health/connect/datatypes/OxygenSaturationRecord;

    .line 81
    .local v0, "that":Landroid/health/connect/datatypes/OxygenSaturationRecord;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getPercentage()Landroid/health/connect/datatypes/units/Percentage;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getPercentage()Landroid/health/connect/datatypes/units/Percentage;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 80
    .end local v0    # "that":Landroid/health/connect/datatypes/OxygenSaturationRecord;
    :cond_20
    return v1
.end method

.method public whitelist getPercentage()Landroid/health/connect/datatypes/units/Percentage;
    .registers 2

    .line 67
    iget-object v0, p0, Landroid/health/connect/datatypes/OxygenSaturationRecord;->mPercentage:Landroid/health/connect/datatypes/units/Percentage;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 87
    invoke-super {p0}, Landroid/health/connect/datatypes/InstantRecord;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getPercentage()Landroid/health/connect/datatypes/units/Percentage;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;
    .registers 4

    .line 150
    new-instance v0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;-><init>()V

    .line 152
    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->setMetaData(Landroid/health/connect/datatypes/Metadata;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 153
    .local v0, "recordInternal":Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 154
    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 155
    iget-object v1, p0, Landroid/health/connect/datatypes/OxygenSaturationRecord;->mPercentage:Landroid/health/connect/datatypes/units/Percentage;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Percentage;->getValue()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->setPercentage(D)Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 156
    return-object v0
.end method

.method public bridge synthetic blacklist toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    .line 33
    invoke-virtual {p0}, Landroid/health/connect/datatypes/OxygenSaturationRecord;->toRecordInternal()Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    move-result-object v0

    return-object v0
.end method
