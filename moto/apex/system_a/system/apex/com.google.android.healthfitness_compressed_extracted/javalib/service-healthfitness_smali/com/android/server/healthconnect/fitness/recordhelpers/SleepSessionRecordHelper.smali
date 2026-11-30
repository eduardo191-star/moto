.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/SleepSessionRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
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
    const/16 p1, 0x42

    .line 6
    .line 7
    if-ne p0, p1, :cond_41

    .line 8
    .line 9
    new-instance p0, Ljava/util/ArrayList;

    .line 10
    .line 11
    const-string p1, "uuid"

    .line 12
    .line 13
    const-string v0, "start_zone_offset"

    .line 14
    .line 15
    const-string v1, "app_info_id"

    .line 16
    .line 17
    const-string v2, "last_modified_time"

    .line 18
    .line 19
    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 28
    .line 29
    .line 30
    const-string p1, "stage_start_time"

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    const-string v0, "stage_end_time"

    .line 36
    .line 37
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    new-instance v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 41
    .line 42
    const/4 v2, 0x1

    .line 43
    const-string v3, "sleep_session_record_table"

    .line 44
    .line 45
    invoke-direct {v1, v3, p0, v2}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 46
    .line 47
    .line 48
    invoke-static {}, Lcom/android/server/healthconnect/fitness/recordhelpers/SleepStageRecordHelper;->getJoinForDurationAggregation()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 53
    .line 54
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 55
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalStartColumnName:Ljava/lang/String;

    .line 60
    .line 61
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalEndColumnName:Ljava/lang/String;

    .line 62
    .line 63
    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mPriorityAggregationExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 64
    .line 65
    return-object v1

    .line 66
    :cond_41
    const/4 p0, 0x0

    .line 67
    return-object p0
.end method

.method public final getChildTableCreateRequests()Ljava/util/List;
    .registers 6

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    new-instance v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v1, Landroid/util/Pair;

    .line 9
    .line 10
    const-string v2, "parent_key"

    .line 11
    .line 12
    const-string v3, "INTEGER NOT NULL"

    .line 13
    .line 14
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    new-instance v1, Landroid/util/Pair;

    .line 21
    .line 22
    const-string v4, "stage_start_time"

    .line 23
    .line 24
    invoke-direct {v1, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    new-instance v1, Landroid/util/Pair;

    .line 31
    .line 32
    const-string v4, "stage_end_time"

    .line 33
    .line 34
    invoke-direct {v1, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    new-instance v1, Landroid/util/Pair;

    .line 41
    .line 42
    const-string v4, "stage_type"

    .line 43
    .line 44
    invoke-direct {v1, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    const-string v1, "sleep_stages_table"

    .line 51
    .line 52
    invoke-direct {p0, v1, v0}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 53
    .line 54
    .line 55
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    const-string v1, "row_id"

    .line 60
    .line 61
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    const-string v2, "sleep_session_record_table"

    .line 66
    .line 67
    invoke-virtual {p0, v2, v0, v1}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 68
    .line 69
    .line 70
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0
.end method

.method public final getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 3

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getSleepStages()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_23

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getSleepStages()Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    new-instance p1, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .line 21
    .line 22
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SleepStageRecordHelper$$ExternalSyntheticLambda0;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SleepStageRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 28
    .line 29
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 30
    .line 31
    .line 32
    invoke-interface {p0, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :cond_23
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 37
    .line 38
    return-object p0
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 4

    .line 1
    const/4 p0, 0x2

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "notes"

    .line 7
    .line 8
    const-string v2, "TEXT"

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
    new-instance v0, Landroid/util/Pair;

    .line 17
    .line 18
    const-string v1, "title"

    .line 19
    .line 20
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    aput-object v0, p0, v1

    .line 25
    .line 26
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public final getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    const-string v0, "row_id"

    .line 4
    .line 5
    const-string v1, "parent_key"

    .line 6
    .line 7
    const-string v2, "sleep_session_record_table"

    .line 8
    .line 9
    const-string v3, "sleep_stages_table"

    .line 10
    .line 11
    invoke-direct {p0, v2, v3, v0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "LEFT"

    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 17
    .line 18
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "sleep_session_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 2
    .line 3
    const-string p0, "notes"

    .line 4
    .line 5
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string p0, "title"

    .line 13
    .line 14
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p1, p0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 7

    .line 1
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;-><init>()V

    .line 8
    .line 9
    .line 10
    const-string v1, "notes"

    .line 11
    .line 12
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 21
    .line 22
    .line 23
    const-string v1, "title"

    .line 24
    .line 25
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 34
    .line 35
    .line 36
    :cond_23
    const-string v1, "stage_start_time"

    .line 37
    .line 38
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    invoke-interface {p1, v2}, Landroid/database/Cursor;->isNull(I)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_31

    .line 47
    .line 48
    const/4 v1, 0x0

    .line 49
    goto :goto_5e

    .line 50
    :cond_31
    new-instance v2, Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 51
    .line 52
    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/SleepStageInternal;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 60
    .line 61
    .line 62
    move-result-wide v3

    .line 63
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    const-string v2, "stage_end_time"

    .line 68
    .line 69
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const-string v2, "stage_type"

    .line 82
    .line 83
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setStageType(I)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    :goto_5e
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->addSleepStage(Landroid/health/connect/internal/datatypes/SleepStageInternal;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 96
    .line 97
    .line 98
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-eqz v1, :cond_7b

    .line 103
    .line 104
    const-string v1, "uuid"

    .line 105
    .line 106
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    if-nez v1, :cond_23

    .line 123
    .line 124
    :cond_7b
    invoke-interface {p1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 125
    .line 126
    .line 127
    return-object v0
.end method
