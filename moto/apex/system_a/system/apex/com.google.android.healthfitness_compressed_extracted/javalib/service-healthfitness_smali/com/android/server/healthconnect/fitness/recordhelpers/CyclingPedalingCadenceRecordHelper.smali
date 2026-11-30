.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/CyclingPedalingCadenceRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    packed-switch p0, :pswitch_data_26

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :pswitch_9
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 11
    .line 12
    const-string p1, "revolutions_per_minute"

    .line 13
    .line 14
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const/4 v0, 0x1

    .line 19
    const-string v1, "cycling_pedaling_cadence_record_table"

    .line 20
    .line 21
    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 22
    .line 23
    .line 24
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 25
    .line 26
    const-string v0, "parent_key"

    .line 27
    .line 28
    const-string v2, "row_id"

    .line 29
    .line 30
    const-string v3, "CyclingPedalingCadenceRecordTable"

    .line 31
    .line 32
    invoke-direct {p1, v1, v3, v0, v2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 36
    .line 37
    return-object p0

    .line 38
    nop

    .line 39
    :pswitch_data_26
    .packed-switch 0x4b
        :pswitch_9
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "CyclingPedalingCadenceRecordTable"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getNoPriorityAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;Ljava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 6

    .line 1
    invoke-virtual {p2}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    packed-switch p2, :pswitch_data_22

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :pswitch_9
    new-instance p2, Landroid/health/connect/AggregateResult;

    .line 11
    .line 12
    const-string v0, "revolutions_per_minute"

    .line 13
    .line 14
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 19
    .line 20
    .line 21
    move-result-wide v0

    .line 22
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-direct {p2, v0, p0, p3}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 31
    .line 32
    .line 33
    return-object p2

    .line 34
    nop

    .line 35
    :pswitch_data_22
    .packed-switch 0x4b
        :pswitch_9
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method public final getSeriesDataTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "cycling_pedaling_cadence_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getSeriesRecordColumnInfo()Ljava/util/List;
    .registers 4

    .line 1
    new-instance p0, Ljava/util/ArrayList;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v0, Landroid/util/Pair;

    .line 8
    .line 9
    const-string v1, "epoch_millis"

    .line 10
    .line 11
    const-string v2, "INTEGER"

    .line 12
    .line 13
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    new-instance v0, Landroid/util/Pair;

    .line 20
    .line 21
    const-string v1, "revolutions_per_minute"

    .line 22
    .line 23
    const-string v2, "REAL"

    .line 24
    .line 25
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    return-object p0
.end method

.method public final populateSampleTo(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;->getRevolutionsPerMinute()D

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
    const-string v0, "revolutions_per_minute"

    .line 12
    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;->getEpochMillis()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-string p2, "epoch_millis"

    .line 25
    .line 26
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public final populateSpecificValues(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
    .registers 8

    .line 1
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Ljava/util/HashSet;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 8
    .line 9
    .line 10
    :cond_9
    new-instance v1, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;

    .line 11
    .line 12
    const-string v2, "revolutions_per_minute"

    .line 13
    .line 14
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getDouble(I)D

    .line 19
    .line 20
    .line 21
    move-result-wide v2

    .line 22
    const-string v4, "epoch_millis"

    .line 23
    .line 24
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 29
    .line 30
    .line 31
    move-result-wide v4

    .line 32
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;-><init>(DJ)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-eqz v1, :cond_3f

    .line 43
    .line 44
    const-string v1, "uuid"

    .line 45
    .line 46
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-nez v1, :cond_9

    .line 63
    .line 64
    :cond_3f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 65
    .line 66
    .line 67
    new-instance p0, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;

    .line 68
    .line 69
    invoke-direct {p0, v0}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;-><init>(Ljava/util/Set;)V

    .line 70
    .line 71
    .line 72
    return-object p0
.end method
