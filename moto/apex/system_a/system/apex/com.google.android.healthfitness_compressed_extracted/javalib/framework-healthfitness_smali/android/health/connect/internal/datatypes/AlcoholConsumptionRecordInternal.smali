.class public Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "AlcoholConsumptionRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2d
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/AlcoholConsumptionRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mAlcoholByVolume:D

.field private blacklist mBeverageType:I

.field private blacklist mNotes:Ljava/lang/String;

.field private blacklist mServingVolumeLiters:D

.field private blacklist mTemporalType:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 49
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 44
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    .line 45
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    .line 50
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 53
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 44
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    .line 45
    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    .line 59
    return-void
.end method


# virtual methods
.method public blacklist getAlcoholByVolume()D
    .registers 3

    .line 121
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    return-wide v0
.end method

.method public blacklist getBeverageType()I
    .registers 2

    .line 113
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    return v0
.end method

.method public blacklist getNotes()Ljava/lang/CharSequence;
    .registers 2

    .line 126
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getServingVolumeLiters()D
    .registers 3

    .line 117
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    return-wide v0
.end method

.method public blacklist getTemporalType()I
    .registers 2

    .line 132
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    return v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 63
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 65
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 66
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 67
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    return-void
.end method

.method public blacklist setAlcoholByVolume(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 3
    .param p1, "alcoholByVolume"    # D

    .line 153
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    .line 154
    return-object p0
.end method

.method public blacklist setBeverageType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 2
    .param p1, "beverageType"    # I

    .line 139
    iput p1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    .line 140
    return-object p0
.end method

.method public blacklist setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 3
    .param p1, "notes"    # Ljava/lang/CharSequence;

    .line 160
    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iput-object v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    .line 161
    return-object p0
.end method

.method public blacklist setServingVolumeLiters(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 3
    .param p1, "servingVolume"    # D

    .line 146
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    .line 147
    return-object p0
.end method

.method public blacklist setTemporalType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;
    .registers 2
    .param p1, "temporalType"    # I

    .line 168
    iput p1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    .line 169
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
    .registers 6

    .line 73
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    if-nez v0, :cond_14

    .line 74
    new-instance v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 76
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    iget v3, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;I)V

    .local v0, "builder":Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    goto :goto_48

    .line 77
    .end local v0    # "builder":Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    :cond_14
    iget v0, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mTemporalType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2d

    .line 78
    new-instance v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 80
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    .line 81
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    .line 82
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    iget v4, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;I)V

    .restart local v0    # "builder":Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    goto :goto_48

    .line 85
    .end local v0    # "builder":Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    :cond_2d
    new-instance v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 87
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    .line 88
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v2

    iget v3, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mBeverageType:I

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/LocalDate;I)V

    .line 92
    .restart local v0    # "builder":Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    :goto_48
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_55

    .line 93
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 95
    :cond_55
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_62

    .line 96
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 98
    :cond_62
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mServingVolumeLiters:D

    const-wide/16 v3, 0x1

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_75

    .line 99
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getServingVolumeLiters()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Volume;->fromLiters(D)Landroid/health/connect/datatypes/units/Volume;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->setServingVolume(Landroid/health/connect/datatypes/units/Volume;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 101
    :cond_75
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mAlcoholByVolume:D

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_86

    .line 102
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getAlcoholByVolume()D

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Percentage;->fromValue(D)Landroid/health/connect/datatypes/units/Percentage;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->setAlcoholByVolume(Landroid/health/connect/datatypes/units/Percentage;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 104
    :cond_86
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    if-eqz v1, :cond_8f

    .line 105
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;

    .line 108
    :cond_8f
    invoke-virtual {v0}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 37
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    move-result-object v0

    return-object v0
.end method
