.class public final Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;
.super Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.source "MenstrualCyclePhaseRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0x2e
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
        "Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mDayOfCycle:I

.field private blacklist mPhase:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    .line 44
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 47
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    .line 50
    return-void
.end method


# virtual methods
.method public blacklist getDayOfCycle()I
    .registers 2

    .line 58
    iget v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    return v0
.end method

.method public blacklist getPhase()I
    .registers 2

    .line 54
    iget v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    return v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 76
    iget v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    iget v0, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    return-void
.end method

.method public blacklist setDayOfCycle(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;
    .registers 2
    .param p1, "dayOfCycle"    # I

    .line 70
    iput p1, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    .line 71
    return-object p0
.end method

.method public blacklist setPhase(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;
    .registers 2
    .param p1, "phase"    # I

    .line 64
    iput p1, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    .line 65
    return-object p0
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;
    .registers 5

    .line 82
    new-instance v0, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;

    .line 83
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getLocalDate()Ljava/time/LocalDate;

    move-result-object v2

    iget v3, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mPhase:I

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/LocalDate;I)V

    .line 84
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;

    move-result-object v0

    .line 85
    .local v0, "builder":Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;
    iget v1, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_21

    .line 86
    iget v1, p0, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->mDayOfCycle:I

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->setDayOfCycle(I)Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;

    .line 88
    :cond_21
    invoke-virtual {v0}, Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 35
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/MenstrualCyclePhaseRecord;

    move-result-object v0

    return-object v0
.end method
