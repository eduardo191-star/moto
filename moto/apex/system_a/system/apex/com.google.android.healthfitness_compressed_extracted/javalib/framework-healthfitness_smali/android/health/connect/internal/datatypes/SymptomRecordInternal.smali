.class public Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "SymptomRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2c
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/SymptomRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mCount:I

.field private blacklist mNotes:Ljava/lang/String;

.field private blacklist mSeverity:I

.field private blacklist mSymptomType:I

.field private blacklist mTemporalType:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 36
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 28
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    .line 29
    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    .line 30
    const/4 v1, 0x1

    iput v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    .line 32
    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    .line 37
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 40
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 28
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    .line 29
    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    .line 30
    const/4 v1, 0x1

    iput v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    .line 32
    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    .line 46
    return-void
.end method


# virtual methods
.method public blacklist getCount()I
    .registers 2

    .line 86
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    return v0
.end method

.method public blacklist getNotes()Ljava/lang/String;
    .registers 2

    .line 63
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSeverity()I
    .registers 2

    .line 75
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    return v0
.end method

.method public blacklist getSymptomType()I
    .registers 2

    .line 51
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    return v0
.end method

.method public blacklist getTemporalType()I
    .registers 2

    .line 98
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    return v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "dest"    # Landroid/os/Parcel;

    .line 146
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 147
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 148
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 149
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget v0, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 151
    return-void
.end method

.method public blacklist setCount(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 2
    .param p1, "count"    # I

    .line 91
    iput p1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    .line 92
    return-object p0
.end method

.method public blacklist setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 2
    .param p1, "notes"    # Ljava/lang/String;

    .line 68
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    .line 69
    return-object p0
.end method

.method public blacklist setSeverity(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 2
    .param p1, "severity"    # I

    .line 80
    iput p1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    .line 81
    return-object p0
.end method

.method public blacklist setSymptomType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 2
    .param p1, "symptomType"    # I

    .line 56
    iput p1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 57
    return-object p0
.end method

.method public blacklist setTemporalType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;
    .registers 2
    .param p1, "temporalType"    # I

    .line 104
    iput p1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    .line 105
    return-object p0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 25
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/SymptomRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/SymptomRecord;
    .registers 6

    .line 114
    nop

    .line 115
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getTemporalType()I

    move-result v0

    packed-switch v0, :pswitch_data_94

    .line 128
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :pswitch_23
    new-instance v0, Landroid/health/connect/datatypes/SymptomRecord$Builder;

    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 125
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v2

    .line 126
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/SymptomRecord$Builder;-><init>(ILjava/time/LocalDate;Landroid/health/connect/datatypes/Metadata;)V

    goto :goto_62

    .line 120
    :pswitch_3f
    new-instance v0, Landroid/health/connect/datatypes/SymptomRecord$Builder;

    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 121
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/SymptomRecord$Builder;-><init>(ILjava/time/Instant;Ljava/time/Instant;Landroid/health/connect/datatypes/Metadata;)V

    goto :goto_62

    .line 117
    :pswitch_53
    new-instance v0, Landroid/health/connect/datatypes/SymptomRecord$Builder;

    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSymptomType:I

    .line 118
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/SymptomRecord$Builder;-><init>(ILjava/time/Instant;Landroid/health/connect/datatypes/Metadata;)V

    .line 128
    :goto_62
    nop

    .line 130
    .local v0, "builder":Landroid/health/connect/datatypes/SymptomRecord$Builder;
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getNotes()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6e

    .line 131
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->setNotes(Ljava/lang/String;)Landroid/health/connect/datatypes/SymptomRecord$Builder;

    .line 133
    :cond_6e
    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mSeverity:I

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->setSeverity(I)Landroid/health/connect/datatypes/SymptomRecord$Builder;

    .line 134
    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    if-eqz v1, :cond_7c

    .line 135
    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mCount:I

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->setCount(I)Landroid/health/connect/datatypes/SymptomRecord$Builder;

    .line 137
    :cond_7c
    iget v1, p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->mTemporalType:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_8f

    .line 138
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SymptomRecord$Builder;

    .line 139
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SymptomRecord$Builder;

    .line 141
    :cond_8f
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/SymptomRecord;

    move-result-object v1

    return-object v1

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_53
        :pswitch_3f
        :pswitch_23
    .end packed-switch
.end method
