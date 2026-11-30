.class public Landroid/health/connect/internal/datatypes/PowerRecordInternal;
.super Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
.source "PowerRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0xd
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/SeriesRecordInternal<",
        "Landroid/health/connect/datatypes/PowerRecord;",
        "Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mPowerRecordSamples:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 10
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 58
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 45
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/internal/datatypes/PowerRecordInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$$ExternalSyntheticLambda0;-><init>()V

    .line 46
    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 60
    .local v0, "size":I
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v1

    if-nez v1, :cond_24

    .line 61
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(I)V

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    .line 63
    :cond_24
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_25
    if-ge v1, v0, :cond_3c

    .line 64
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    new-instance v3, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v4

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;-><init>(DJ)V

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 66
    .end local v1    # "i":I
    :cond_3c
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;",
            ">;)V"
        }
    .end annotation

    .line 49
    .local p1, "powerRecordSamples":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>()V

    .line 45
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/internal/datatypes/PowerRecordInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$$ExternalSyntheticLambda0;-><init>()V

    .line 46
    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    .line 50
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 51
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_21

    .line 53
    :cond_1f
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    .line 55
    :goto_21
    return-void
.end method

.method private blacklist getExternalSamples()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    .line 95
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 96
    .local v0, "powerRecords":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;>;"
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;

    .line 97
    .local v2, "powerRecordSample":Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;
    new-instance v3, Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;

    .line 99
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getPower()D

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    move-result-object v4

    .line 100
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getEpochMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v5

    const/4 v6, 0x1

    invoke-direct {v3, v4, v5, v6}, Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;-><init>(Landroid/health/connect/datatypes/units/Power;Ljava/time/Instant;Z)V

    .line 97
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    .end local v2    # "powerRecordSample":Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;
    goto :goto_11

    .line 103
    :cond_37
    return-object v0
.end method


# virtual methods
.method public blacklist getSamples()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    return-object v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 86
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->mPowerRecordSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;

    .line 88
    .local v1, "powerRecordSample":Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getPower()D

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeDouble(D)V

    .line 89
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getEpochMillis()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 90
    .end local v1    # "powerRecordSample":Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;
    goto :goto_f

    .line 91
    :cond_2a
    return-void
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/PowerRecord;
    .registers 6

    .line 77
    new-instance v0, Landroid/health/connect/datatypes/PowerRecord$Builder;

    .line 78
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getExternalSamples()Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/PowerRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)V

    .line 79
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PowerRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PowerRecord$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/PowerRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PowerRecord$Builder;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Landroid/health/connect/datatypes/PowerRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/PowerRecord;

    move-result-object v0

    .line 77
    return-object v0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 42
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/PowerRecord;

    move-result-object v0

    return-object v0
.end method
