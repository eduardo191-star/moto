.class public Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;
.super Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
.source "HeartRateRecordInternal.java"


# annotations
.annotation runtime Landroid/health/connect/datatypes/Identifier;
    recordIdentifier = 0xb
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/health/connect/internal/datatypes/SeriesRecordInternal<",
        "Landroid/health/connect/datatypes/HeartRateRecord;",
        "Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;",
        ">;"
    }
.end annotation


# instance fields
.field private blacklist mHeartRateHeartRateSamples:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 9
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 98
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 84
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$$ExternalSyntheticLambda0;-><init>()V

    .line 85
    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 100
    .local v0, "size":I
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v1

    if-nez v1, :cond_24

    .line 101
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    .line 103
    :cond_24
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_25
    if-ge v1, v0, :cond_3c

    .line 104
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    new-instance v3, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    invoke-direct {v3, v4, v5, v6}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;-><init>(IJ)V

    .line 104
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 103
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 107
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
            "Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;",
            ">;)V"
        }
    .end annotation

    .line 88
    .local p1, "heartRateHeartRateSamples":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;-><init>()V

    .line 84
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$$ExternalSyntheticLambda0;-><init>()V

    .line 85
    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    .line 89
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 90
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_21

    .line 92
    :cond_1f
    iput-object p1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    .line 94
    :goto_21
    return-void
.end method

.method private blacklist getExternalSamples()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;",
            ">;"
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    .line 135
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 137
    .local v0, "heartRateRecords":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;>;"
    iget-object v1, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 138
    .local v2, "heartRateSample":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    new-instance v3, Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;

    .line 140
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getBeatsPerMinute()I

    move-result v4

    int-to-long v4, v4

    .line 141
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v6

    const/4 v7, 0x1

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;-><init>(JLjava/time/Instant;Z)V

    .line 138
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    .end local v2    # "heartRateSample":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    goto :goto_11

    .line 145
    :cond_34
    return-object v0
.end method


# virtual methods
.method public blacklist getSamples()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;",
            ">;"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    return-object v0
.end method

.method blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 126
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->mHeartRateHeartRateSamples:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 128
    .local v1, "heartRateSample":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getBeatsPerMinute()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    .line 130
    .end local v1    # "heartRateSample":Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;
    goto :goto_f

    .line 131
    :cond_2a
    return-void
.end method

.method public blacklist toExternalRecord()Landroid/health/connect/datatypes/HeartRateRecord;
    .registers 6

    .line 117
    new-instance v0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;

    .line 118
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->buildMetaData()Landroid/health/connect/datatypes/Metadata;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getExternalSamples()Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/health/connect/datatypes/HeartRateRecord$Builder;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)V

    .line 119
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/HeartRateRecord$Builder;

    move-result-object v0

    .line 120
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/HeartRateRecord$Builder;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->buildWithoutValidation()Landroid/health/connect/datatypes/HeartRateRecord;

    move-result-object v0

    .line 117
    return-object v0
.end method

.method public bridge synthetic blacklist toExternalRecord()Landroid/health/connect/datatypes/Record;
    .registers 2

    .line 41
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/HeartRateRecord;

    move-result-object v0

    return-object v0
.end method
