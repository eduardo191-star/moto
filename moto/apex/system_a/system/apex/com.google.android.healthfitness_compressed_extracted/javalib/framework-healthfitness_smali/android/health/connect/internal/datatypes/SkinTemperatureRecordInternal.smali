.class public final Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
.super Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
.source "SkinTemperatureRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x27
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/SeriesRecordInternal<",
        "Landroid/health/connect/datatypes/SkinTemperatureRecord;",
        "Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mBaseline:Landroid/health/connect/datatypes/units/Temperature;

.field private blacklist mDeltaSamples:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMeasurementLocation:I


# direct methods
.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 10
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 58
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 47
    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Temperature;->fromCelsius(D)Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mMeasurementLocation:I

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Temperature;->fromCelsius(D)Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 62
    .local v0, "size":I
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(I)V

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    .line 63
    const/4 v1, 0x0

    .local v1, "idx":I
    :goto_27
    if-ge v1, v0, :cond_3e

    .line 64
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    new-instance v3, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v4

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;-><init>(DJ)V

    .line 64
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 68
    .end local v1    # "idx":I
    :cond_3e
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;",
            ">;)V"
        }
    .end annotation

    .line 53
    .local p1, "deltaSamples":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>()V

    .line 47
    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Temperature;->fromCelsius(D)Landroid/health/connect/datatypes/units/Temperature;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    .line 54
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    .line 55
    return-void
.end method

.method private blacklist getExternalDeltas()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;",
            ">;"
        }
    .end annotation

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    .line 172
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 174
    .local v0, "skinTemperatureDeltas":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;>;"
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 175
    .local v2, "skinTemperatureDeltaSample":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    new-instance v3, Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;

    .line 178
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius()D

    move-result-wide v4

    .line 177
    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/TemperatureDelta;->fromCelsius(D)Landroid/health/connect/datatypes/units/TemperatureDelta;

    move-result-object v4

    .line 179
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v5

    const/4 v6, 0x1

    invoke-direct {v3, v4, v5, v6}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Delta;-><init>(Landroid/health/connect/datatypes/units/TemperatureDelta;Ljava/time/Instant;Z)V

    .line 175
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    .end local v2    # "skinTemperatureDeltaSample":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    goto :goto_11

    .line 182
    :cond_37
    return-object v0
.end method


# virtual methods
.method public blacklist getBaseline()Landroid/health/connect/datatypes/units/Temperature;
    .registers 2

    .line 102
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    return-object v0
.end method

.method public blacklist getMeasurementLocation()I
    .registers 2

    .line 117
    iget v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mMeasurementLocation:I

    return v0
.end method

.method public blacklist getSamples()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;",
            ">;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    return-object v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 72
    iget v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mMeasurementLocation:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Temperature;->getInCelsius()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 74
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 75
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mDeltaSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 76
    .local v1, "skinTemperatureDeltaSample":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius()D

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeDouble(D)V

    .line 77
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 78
    .end local v1    # "skinTemperatureDeltaSample":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    goto :goto_1d

    .line 79
    :cond_38
    return-void
.end method

.method public blacklist setBaseline(Landroid/health/connect/datatypes/units/Temperature;)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
    .registers 2
    .param p1, "baseline"    # Landroid/health/connect/datatypes/units/Temperature;

    .line 110
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    .line 112
    return-object p0
.end method

.method public blacklist setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
    .registers 2
    .param p1, "measurementLocation"    # I

    .line 125
    iput p1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mMeasurementLocation:I

    .line 126
    return-object p0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 43
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/SkinTemperatureRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/SkinTemperatureRecord;
    .registers 6

    .line 83
    new-instance v0, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    .line 84
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;)V

    .line 85
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getExternalDeltas()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->setDeltas(Ljava/util/List;)Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    move-result-object v0

    .line 86
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getMeasurementLocation()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->setMeasurementLocation(I)Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    move-result-object v0

    .line 89
    .local v0, "builder":Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Temperature;->getInCelsius()D

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_42

    .line 90
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->mBaseline:Landroid/health/connect/datatypes/units/Temperature;

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->setBaseline(Landroid/health/connect/datatypes/units/Temperature;)Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;

    .line 92
    :cond_42
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SkinTemperatureRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/SkinTemperatureRecord;

    move-result-object v1

    return-object v1
.end method
