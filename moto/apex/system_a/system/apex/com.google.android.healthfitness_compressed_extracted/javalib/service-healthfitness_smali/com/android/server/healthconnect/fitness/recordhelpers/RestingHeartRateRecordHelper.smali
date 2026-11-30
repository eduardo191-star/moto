.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/RestingHeartRateRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;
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
    const/16 p1, 0x39

    .line 6
    .line 7
    if-eq p0, p1, :cond_12

    .line 8
    .line 9
    const/16 p1, 0x3a

    .line 10
    .line 11
    if-eq p0, p1, :cond_12

    .line 12
    .line 13
    const/16 p1, 0x41

    .line 14
    .line 15
    if-eq p0, p1, :cond_12

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0

    .line 19
    :cond_12
    const-string p0, "beats_per_minute"

    .line 20
    .line 21
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    new-instance p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 26
    .line 27
    const-string v0, "resting_heart_rate_record_table"

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    invoke-direct {p1, v0, p0, v1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 31
    .line 32
    .line 33
    return-object p1
.end method

.method public final getInstantRecordColumnInfo()Ljava/util/List;
    .registers 4

    .line 1
    const/4 p0, 0x1

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "beats_per_minute"

    .line 7
    .line 8
    const-string v2, "INTEGER"

    .line 9
    .line 10
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    aput-object v0, p0, v1

    .line 15
    .line 16
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "resting_heart_rate_record_table"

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
    const/16 v0, 0x39

    .line 6
    .line 7
    if-eq p2, v0, :cond_12

    .line 8
    .line 9
    const/16 v0, 0x3a

    .line 10
    .line 11
    if-eq p2, v0, :cond_12

    .line 12
    .line 13
    const/16 v0, 0x41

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
    const-string p2, "beats_per_minute"

    .line 20
    .line 21
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    .line 26
    .line 27
    .line 28
    move-result-wide v0

    .line 29
    new-instance p2, Landroid/health/connect/AggregateResult;

    .line 30
    .line 31
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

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

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/InstantRecordInternal;)V
    .registers 3

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;->getBeatsPerMinute()I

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
    const-string p2, "beats_per_minute"

    .line 12
    .line 13
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/InstantRecordInternal;
    .registers 3

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "beats_per_minute"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;->setBeatsPerMinute(I)Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
