.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/BasalMetabolicRateRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final deriveAggregate(Landroid/database/Cursor;Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;Lcom/android/server/healthconnect/storage/TransactionManager;)[D
    .registers 8

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;

    .line 2
    .line 3
    iget-object v0, p2, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeColumnName:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;-><init>(Landroid/database/Cursor;Ljava/lang/String;Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 6
    .line 7
    .line 8
    iget-object p1, p2, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 9
    .line 10
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->getIntervals()Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    new-array p2, p2, [D

    .line 21
    .line 22
    const/4 p3, 0x0

    .line 23
    :goto_16
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-ge p3, v0, :cond_41

    .line 28
    .line 29
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Landroid/util/Pair;

    .line 34
    .line 35
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Ljava/lang/Long;

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 40
    .line 41
    .line 42
    move-result-wide v0

    .line 43
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    check-cast v2, Landroid/util/Pair;

    .line 48
    .line 49
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v2, Ljava/lang/Long;

    .line 52
    .line 53
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 54
    .line 55
    .line 56
    move-result-wide v2

    .line 57
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getBasalCaloriesBurned(JJ)D

    .line 58
    .line 59
    .line 60
    move-result-wide v0

    .line 61
    aput-wide v0, p2, p3

    .line 62
    .line 63
    add-int/lit8 p3, p3, 0x1

    .line 64
    .line 65
    goto :goto_16

    .line 66
    :cond_41
    return-object p2
.end method

.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 p1, 0x4

    .line 6
    if-eq p0, p1, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 11
    .line 12
    new-instance p1, Ljava/util/ArrayList;

    .line 13
    .line 14
    const-string v0, "basal_metabolic_rate"

    .line 15
    .line 16
    filled-new-array {v0}, [Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 25
    .line 26
    .line 27
    const/4 v0, 0x1

    .line 28
    const-string v1, "basal_metabolic_rate_record_table"

    .line 29
    .line 30
    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 31
    .line 32
    .line 33
    return-object p0
.end method

.method public final getDerivedAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;DLjava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 7

    .line 1
    invoke-virtual {p2}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/4 v0, 0x4

    .line 6
    if-eq p2, v0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance p2, Landroid/health/connect/AggregateResult;

    .line 11
    .line 12
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 13
    .line 14
    .line 15
    move-result-object p3

    .line 16
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {p2, p3, p0, p5}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 21
    .line 22
    .line 23
    return-object p2
.end method

.method public final getInstantRecordColumnInfo()Ljava/util/List;
    .registers 3

    .line 1
    new-instance p0, Landroid/util/Pair;

    .line 2
    .line 3
    const-string v0, "basal_metabolic_rate"

    .line 4
    .line 5
    const-string v1, "REAL"

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "basal_metabolic_rate_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/InstantRecordInternal;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;->getBasalMetabolicRate()D

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string p2, "basal_metabolic_rate"

    .line 12
    .line 13
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/InstantRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "basal_metabolic_rate"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorDouble(Landroid/database/Cursor;Ljava/lang/String;)D

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;->setBasalMetabolicRate(D)Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
