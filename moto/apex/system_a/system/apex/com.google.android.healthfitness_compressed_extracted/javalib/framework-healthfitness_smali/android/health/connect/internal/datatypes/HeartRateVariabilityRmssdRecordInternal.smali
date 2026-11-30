.class public final Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;
.super Landroid/health/connect/internal/datatypes/InstantRecordInternal;
.source "HeartRateVariabilityRmssdRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x23
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/InstantRecordInternal<",
        "Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mHeartRateVariabilityMillis:D


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>()V

    .line 29
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    .line 33
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 36
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 29
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    .line 37
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    .line 38
    return-void
.end method


# virtual methods
.method public blacklist getHeartRateVariabilityMillis()D
    .registers 3

    .line 46
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    return-wide v0
.end method

.method blacklist populateInstantRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 42
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 43
    return-void
.end method

.method public blacklist setHeartRateVariabilityMillis(D)Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;
    .registers 3
    .param p1, "heartRateVariabilityMillis"    # D

    .line 51
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->mHeartRateVariabilityMillis:D

    .line 52
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;
    .registers 6

    .line 58
    new-instance v0, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;

    .line 59
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->getTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->getHeartRateVariabilityMillis()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;D)V

    .line 60
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;->setZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;

    move-result-object v0

    .line 58
    return-object v0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 26
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/HeartRateVariabilityRmssdRecord;

    move-result-object v0

    return-object v0
.end method
