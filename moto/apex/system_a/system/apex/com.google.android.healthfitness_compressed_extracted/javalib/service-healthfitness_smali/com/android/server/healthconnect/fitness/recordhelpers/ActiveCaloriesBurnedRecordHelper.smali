.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/ActiveCaloriesBurnedRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 p1, 0x3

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
    const-string v0, "energy"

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
    const-string v1, "active_calories_burned_record_table"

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
    const/4 v0, 0x3

    .line 6
    if-eq p2, v0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :cond_9
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance p1, Landroid/health/connect/AggregateResult;

    .line 18
    .line 19
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    invoke-direct {p1, p2, p0, p5}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 24
    .line 25
    .line 26
    return-object p1
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 3

    .line 1
    new-instance p0, Landroid/util/Pair;

    .line 2
    .line 3
    const-string v0, "energy"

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
    const-string p0, "active_calories_burned_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;->getEnergy()D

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
    const-string p2, "energy"

    .line 12
    .line 13
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "energy"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorDouble(Landroid/database/Cursor;Ljava/lang/String;)D

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
