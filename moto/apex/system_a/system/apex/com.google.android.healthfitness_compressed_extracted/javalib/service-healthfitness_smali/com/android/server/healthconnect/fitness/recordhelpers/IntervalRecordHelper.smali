.class public abstract Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final applyGeneratedLocalTimeUpgrade(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 9

    .line 1
    const-string v0, " ADD COLUMN local_date_time_end_time INTEGER GENERATED ALWAYS AS (end_time + 1000 * end_zone_offset)"

    .line 2
    .line 3
    const-string v1, " ADD COLUMN local_date_time_start_time INTEGER GENERATED ALWAYS AS (start_time + 1000 * start_zone_offset)"

    .line 4
    .line 5
    const-string v2, "Alter table generated: "

    .line 6
    .line 7
    const-string v3, "HealthConnectAlter"

    .line 8
    .line 9
    const-string v4, "ALTER TABLE "

    .line 10
    .line 11
    :try_start_a
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v5

    .line 15
    new-instance v6, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    invoke-static {v3, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-static {v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_44
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_44} :catch_44

    .line 67
    .line 68
    .line 69
    :catch_44
    return-void
.end method

.method public final getEndTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "end_time"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getGeneratedColumnInfo()Ljava/util/List;
    .registers 4

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;

    .line 2
    .line 3
    const-string v0, "local_date_time_start_time"

    .line 4
    .line 5
    const-string v1, "start_time + 1000 * start_zone_offset"

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    new-instance v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;

    .line 11
    .line 12
    const-string v1, "local_date_time_end_time"

    .line 13
    .line 14
    const-string v2, "end_time + 1000 * end_zone_offset"

    .line 15
    .line 16
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0, v0}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public abstract getIntervalRecordColumnInfo()Ljava/util/List;
.end method

.method public final getLocalEndTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "local_date_time_end_time"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getLocalStartTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "local_date_time_start_time"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getSpecificColumnInfo()Ljava/util/List;
    .registers 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Landroid/util/Pair;

    .line 7
    .line 8
    const-string v2, "start_time"

    .line 9
    .line 10
    const-string v3, "INTEGER"

    .line 11
    .line 12
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    new-instance v1, Landroid/util/Pair;

    .line 19
    .line 20
    const-string v2, "start_zone_offset"

    .line 21
    .line 22
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    new-instance v1, Landroid/util/Pair;

    .line 29
    .line 30
    const-string v2, "end_time"

    .line 31
    .line 32
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    new-instance v1, Landroid/util/Pair;

    .line 39
    .line 40
    const-string v2, "end_zone_offset"

    .line 41
    .line 42
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    new-instance v1, Landroid/util/Pair;

    .line 49
    .line 50
    const-string v2, "local_date"

    .line 51
    .line 52
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getIntervalRecordColumnInfo()Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 63
    .line 64
    .line 65
    return-object v0
.end method

.method public final getStartTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "start_time"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;
    .registers 4

    .line 1
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-lez p0, :cond_1c

    .line 6
    .line 7
    const-string p0, "start_zone_offset"

    .line 8
    .line 9
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, -0x1

    .line 14
    if-eq v0, v1, :cond_1c

    .line 15
    .line 16
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getInt(I)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-static {p0}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0

    .line 29
    :cond_1c
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method

.method public final getZoneOffsetColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "start_zone_offset"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/RecordInternal;)V
    .registers 7

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartTimeInMillis()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "start_time"

    .line 12
    .line 13
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartZoneOffsetInSeconds()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v1, "start_zone_offset"

    .line 25
    .line 26
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndTimeInMillis()J

    .line 30
    .line 31
    .line 32
    move-result-wide v0

    .line 33
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    const-string v1, "end_time"

    .line 38
    .line 39
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndZoneOffsetInSeconds()I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v1, "end_zone_offset"

    .line 51
    .line 52
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 53
    .line 54
    .line 55
    sget-object v0, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 56
    .line 57
    const-wide/16 v1, 0x0

    .line 58
    .line 59
    invoke-static {v1, v2}, Ljava/time/LocalDate;->ofEpochDay(J)Ljava/time/LocalDate;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartTimeInMillis()J

    .line 64
    .line 65
    .line 66
    move-result-wide v2

    .line 67
    invoke-static {v2, v3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartZoneOffsetInSeconds()I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    invoke-static {v3}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    invoke-static {v2, v3}, Ljava/time/LocalDate;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDate;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    invoke-virtual {v0, v1, v2}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    .line 84
    .line 85
    .line 86
    move-result-wide v0

    .line 87
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    const-string v1, "local_date"

    .line 92
    .line 93
    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V

    .line 97
    .line 98
    .line 99
    return-void
.end method

.method public final populateRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "start_time"

    .line 6
    .line 7
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLong(Landroid/database/Cursor;Ljava/lang/String;)J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 12
    .line 13
    .line 14
    const-string v0, "start_zone_offset"

    .line 15
    .line 16
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 25
    .line 26
    .line 27
    const-string v0, "end_time"

    .line 28
    .line 29
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 34
    .line 35
    .line 36
    move-result-wide v0

    .line 37
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 38
    .line 39
    .line 40
    const-string v0, "end_zone_offset"

    .line 41
    .line 42
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 51
    .line 52
    .line 53
    return-object p0
.end method

.method public abstract populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
.end method

.method public abstract populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.end method
