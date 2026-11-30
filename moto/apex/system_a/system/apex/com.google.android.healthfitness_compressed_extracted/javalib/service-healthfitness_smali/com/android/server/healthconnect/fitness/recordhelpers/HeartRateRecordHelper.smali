.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/HeartRateRecordHelper;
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
    const/4 p1, 0x1

    .line 6
    if-eqz p0, :cond_12

    .line 7
    .line 8
    if-eq p0, p1, :cond_12

    .line 9
    .line 10
    const/4 v0, 0x7

    .line 11
    if-eq p0, v0, :cond_12

    .line 12
    .line 13
    const/16 v0, 0x40

    .line 14
    .line 15
    if-eq p0, v0, :cond_12

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0

    .line 19
    :cond_12
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 20
    .line 21
    const-string v0, "beats_per_minute"

    .line 22
    .line 23
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    const-string v1, "heart_rate_record_series_table"

    .line 28
    .line 29
    invoke-direct {p0, v1, v0, p1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 30
    .line 31
    .line 32
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 33
    .line 34
    const-string v0, "parent_key"

    .line 35
    .line 36
    const-string v2, "row_id"

    .line 37
    .line 38
    const-string v3, "heart_rate_record_table"

    .line 39
    .line 40
    invoke-direct {p1, v1, v3, v0, v2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 44
    .line 45
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "heart_rate_record_table"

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
    if-eqz p2, :cond_12

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    if-eq p2, v0, :cond_12

    .line 9
    .line 10
    const/4 v0, 0x7

    .line 11
    if-eq p2, v0, :cond_12

    .line 12
    .line 13
    const/16 v0, 0x40

    .line 14
    .line 15
    if-eq p2, v0, :cond_12

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0

    .line 19
    :cond_12
    new-instance p2, Landroid/health/connect/AggregateResult;

    .line 20
    .line 21
    const-string v0, "beats_per_minute"

    .line 22
    .line 23
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-direct {p2, v0, p0, p3}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 40
    .line 41
    .line 42
    return-object p2
.end method

.method public final getSeriesDataTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "heart_rate_record_series_table"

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
    const/4 v0, 0x2

    .line 4
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v0, Landroid/util/Pair;

    .line 8
    .line 9
    const-string v1, "beats_per_minute"

    .line 10
    .line 11
    const-string v2, "INTEGER"

    .line 12
    .line 13
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    new-instance v0, Landroid/util/Pair;

    .line 20
    .line 21
    const-string v1, "epoch_millis"

    .line 22
    .line 23
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    return-object p0
.end method

.method public final populateSampleTo(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getBeatsPerMinute()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string v0, "beats_per_minute"

    .line 12
    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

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
    .registers 7

    .line 1
    new-instance p0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    :cond_9
    new-instance v1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 11
    .line 12
    const-string v2, "beats_per_minute"

    .line 13
    .line 14
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    const-string v3, "epoch_millis"

    .line 23
    .line 24
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    invoke-direct {v1, v2, v3, v4}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;-><init>(IJ)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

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
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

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
    new-instance p1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;

    .line 68
    .line 69
    invoke-direct {p1, p0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;-><init>(Ljava/util/Set;)V

    .line 70
    .line 71
    .line 72
    return-object p1
.end method
