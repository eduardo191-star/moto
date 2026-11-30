.class public final Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "TotalCaloriesBurnedRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x9
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mEnergy:D


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 36
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 39
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->mEnergy:D

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist getEnergy()D
    .registers 3

    .line 44
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->mEnergy:D

    return-wide v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 69
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->mEnergy:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 70
    return-void
.end method

.method public blacklist setEnergy(D)Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;
    .registers 3
    .param p1, "energy"    # D

    .line 50
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->mEnergy:D

    .line 51
    return-object p0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 29
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;
    .registers 7

    .line 57
    new-instance v0, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;

    .line 58
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    .line 59
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    .line 60
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    .line 61
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getEnergy()D

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;Landroid/health/connect/datatypes/units/Energy;)V

    .line 62
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;

    move-result-object v0

    .line 63
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;

    move-result-object v0

    .line 57
    return-object v0
.end method
