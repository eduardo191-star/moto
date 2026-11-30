.class public Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "NicotineIntakeRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2b
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/NicotineIntakeRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mNicotineIntakeGrams:D

.field private blacklist mNicotineIntakeType:I

.field private blacklist mQuantity:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 43
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 38
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    .line 44
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 47
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 38
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mQuantity:I

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeType:I

    .line 51
    return-void
.end method


# virtual methods
.method public blacklist getNicotineIntakeGrams()D
    .registers 3

    .line 86
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    return-wide v0
.end method

.method public blacklist getNicotineIntakeType()I
    .registers 2

    .line 95
    iget v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeType:I

    return v0
.end method

.method public blacklist getQuantity()I
    .registers 2

    .line 90
    iget v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mQuantity:I

    return v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 55
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 56
    iget v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mQuantity:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    iget v0, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    return-void
.end method

.method public blacklist setNicotineIntakeGrams(D)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
    .registers 3
    .param p1, "nicotineIntakeGrams"    # D

    .line 108
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    .line 109
    return-object p0
.end method

.method public blacklist setNicotineIntakeType(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
    .registers 2
    .param p1, "nicotineIntakeType"    # I

    .line 115
    iput p1, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeType:I

    .line 116
    return-object p0
.end method

.method public blacklist setQuantity(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;
    .registers 2
    .param p1, "quantity"    # I

    .line 101
    iput p1, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mQuantity:I

    .line 102
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/NicotineIntakeRecord;
    .registers 7

    .line 62
    new-instance v0, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;

    .line 64
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    .line 65
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    .line 66
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    iget v4, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mQuantity:I

    iget v5, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeType:I

    invoke-direct/range {v0 .. v5}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;II)V

    .line 70
    .local v0, "builder":Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    const-wide/16 v3, 0x1

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_26

    .line 71
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->mNicotineIntakeGrams:D

    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->setNicotineIntake(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;

    .line 74
    :cond_26
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 75
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;

    .line 78
    :cond_33
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    if-eqz v1, :cond_40

    .line 79
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;

    .line 82
    :cond_40
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/NicotineIntakeRecord$Builder;->build(Z)Landroid/health/connect/datatypes/NicotineIntakeRecord;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 34
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/NicotineIntakeRecord;

    move-result-object v0

    return-object v0
.end method
