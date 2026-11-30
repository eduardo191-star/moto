.class public final Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;
.super Landroid/health/connect/internal/datatypes/InstantRecordInternal;
.source "OxygenSaturationRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x16
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/InstantRecordInternal<",
        "Landroid/health/connect/datatypes/OxygenSaturationRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mPercentage:D


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>()V

    .line 36
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 39
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->mPercentage:D

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist getPercentage()D
    .registers 3

    .line 44
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->mPercentage:D

    return-wide v0
.end method

.method blacklist populateInstantRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 65
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->mPercentage:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 66
    return-void
.end method

.method public blacklist setPercentage(D)Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;
    .registers 3
    .param p1, "percentage"    # D

    .line 50
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->mPercentage:D

    .line 51
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/OxygenSaturationRecord;
    .registers 6

    .line 57
    new-instance v0, Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;

    .line 58
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->getTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->getPercentage()D

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/health/connect/datatypes/units/Percentage;->fromValue(D)Landroid/health/connect/datatypes/units/Percentage;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Landroid/health/connect/datatypes/units/Percentage;)V

    .line 59
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;->setZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Landroid/health/connect/datatypes/OxygenSaturationRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/OxygenSaturationRecord;

    move-result-object v0

    .line 57
    return-object v0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 29
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/OxygenSaturationRecord;

    move-result-object v0

    return-object v0
.end method
