.class public final Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "PlannedExerciseSessionRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x28
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/PlannedExerciseSessionRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mCompletedExerciseSessionId:Ljava/util/UUID;

.field private blacklist mExerciseBlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mExerciseType:I

.field private blacklist mHasExplicitTime:Z

.field private blacklist mNotes:Ljava/lang/String;

.field private blacklist mTitle:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 134
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseType:I

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mHasExplicitTime:Z

    .line 139
    invoke-static {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->readFromParcel(Landroid/os/Parcel;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 141
    .local v0, "uuid":Ljava/lang/String;
    if-nez v0, :cond_29

    const/4 v1, 0x0

    goto :goto_2d

    :cond_29
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    :goto_2d
    iput-object v1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    .line 142
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;",
            ">;)V"
        }
    .end annotation

    .line 52
    .local p1, "exerciseBlocks":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 53
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    .line 54
    return-void
.end method


# virtual methods
.method public blacklist getCompletedExerciseSessionId()Ljava/util/UUID;
    .registers 2

    .line 112
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    return-object v0
.end method

.method public blacklist getExerciseBlocks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getExerciseType()I
    .registers 2

    .line 123
    iget v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseType:I

    return v0
.end method

.method public blacklist getHasExplicitTime()Z
    .registers 2

    .line 117
    iget-boolean v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mHasExplicitTime:Z

    return v0
.end method

.method public blacklist getNotes()Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getTitle()Ljava/lang/String;
    .registers 2

    .line 71
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 146
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 147
    iget v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 149
    iget-boolean v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mHasExplicitTime:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 150
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    invoke-static {v0, p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->writeToParcel(Ljava/util/List;Landroid/os/Parcel;)V

    .line 151
    nop

    .line 152
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    if-nez v0, :cond_20

    .line 153
    const/4 v0, 0x0

    goto :goto_26

    .line 154
    :cond_20
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 151
    :goto_26
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 155
    return-void
.end method

.method public blacklist setCompletedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .param p1, "id"    # Ljava/util/UUID;

    .line 99
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    .line 100
    return-object p0
.end method

.method public blacklist setExerciseBlocks(Ljava/util/List;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;",
            ">;)",
            "Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;"
        }
    .end annotation

    .line 92
    .local p1, "blocks":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;>;"
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    .line 93
    return-object p0
.end method

.method public blacklist setExerciseType(I)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .param p1, "exerciseType"    # I

    .line 129
    iput p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseType:I

    .line 130
    return-object p0
.end method

.method public blacklist setHasExplicitTime(Z)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .param p1, "hasExplicitTime"    # Z

    .line 84
    iput-boolean p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mHasExplicitTime:Z

    .line 85
    return-object p0
.end method

.method public blacklist setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .param p1, "notes"    # Ljava/lang/String;

    .line 64
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mNotes:Ljava/lang/String;

    .line 65
    return-object p0
.end method

.method public blacklist setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;
    .registers 2
    .param p1, "title"    # Ljava/lang/String;

    .line 77
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mTitle:Ljava/lang/String;

    .line 78
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/PlannedExerciseSessionRecord;
    .registers 7

    .line 161
    iget-boolean v0, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mHasExplicitTime:Z

    if-eqz v0, :cond_1a

    .line 162
    new-instance v0, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 163
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseType()I

    move-result v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;ILjava/time/Instant;Ljava/time/Instant;)V

    goto :goto_43

    .line 164
    :cond_1a
    new-instance v0, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 165
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    .line 166
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseType()I

    move-result v2

    .line 167
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v3

    .line 168
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;ILjava/time/LocalDate;Ljava/time/Duration;)V

    :goto_43
    nop

    .line 170
    .local v0, "builder":Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_51

    .line 171
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 173
    :cond_51
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_5e

    .line 174
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 176
    :cond_5e
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6b

    .line 177
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 179
    :cond_6b
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_78

    .line 180
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 182
    :cond_78
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mExerciseBlocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_92

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;

    .line 183
    .local v2, "block":Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->toExternalObject()Landroid/health/connect/datatypes/PlannedExerciseBlock;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->addBlock(Landroid/health/connect/datatypes/PlannedExerciseBlock;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 184
    .end local v2    # "block":Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;
    goto :goto_7e

    .line 185
    :cond_92
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    if-eqz v1, :cond_9f

    .line 186
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->mCompletedExerciseSessionId:Ljava/util/UUID;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->setCompletedExerciseSessionId(Ljava/lang/String;)Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;

    .line 188
    :cond_9f
    invoke-virtual {v0}, Landroid/health/connect/datatypes/PlannedExerciseSessionRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/PlannedExerciseSessionRecord;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 36
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/PlannedExerciseSessionRecord;

    move-result-object v0

    return-object v0
.end method
