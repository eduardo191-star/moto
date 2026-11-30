.class public final Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;
.super Landroid/health/connect/internal/datatypes/InstantRecordInternal;
.source "RespiratoryRateRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x1f
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/InstantRecordInternal<",
        "Landroid/health/connect/datatypes/RespiratoryRateRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mRate:D


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>()V

    .line 35
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 38
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->mRate:D

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist getRate()D
    .registers 3

    .line 43
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->mRate:D

    return-wide v0
.end method

.method blacklist populateInstantRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 63
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->mRate:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 64
    return-void
.end method

.method public blacklist setRate(D)Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;
    .registers 3
    .param p1, "rate"    # D

    .line 49
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->mRate:D

    .line 50
    return-object p0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 28
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/RespiratoryRateRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/RespiratoryRateRecord;
    .registers 6

    .line 56
    new-instance v0, Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->getTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->getRate()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;D)V

    .line 57
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;->setZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Landroid/health/connect/datatypes/RespiratoryRateRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/RespiratoryRateRecord;

    move-result-object v0

    .line 56
    return-object v0
.end method
