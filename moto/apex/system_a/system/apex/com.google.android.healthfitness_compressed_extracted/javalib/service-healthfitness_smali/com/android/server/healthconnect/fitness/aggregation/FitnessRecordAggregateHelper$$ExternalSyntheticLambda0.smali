.class public final synthetic Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

.field public synthetic f$1:Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

.field public synthetic f$2:Z

.field public synthetic f$3:Ljava/lang/String;

.field public synthetic f$4:J

.field public synthetic f$5:Landroid/health/connect/TimeRangeFilter;

.field public synthetic f$6:Ljava/util/Set;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v9, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    .line 6
    .line 7
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

    .line 8
    .line 9
    iget-boolean v10, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$2:Z

    .line 10
    .line 11
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    .line 12
    .line 13
    move-object v5, v3

    .line 14
    iget-wide v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$4:J

    .line 15
    .line 16
    iget-object v6, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$5:Landroid/health/connect/TimeRangeFilter;

    .line 17
    .line 18
    iget-object v11, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$6:Ljava/util/Set;

    .line 19
    .line 20
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->getAggregationCommand()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const/4 v7, 0x0

    .line 25
    invoke-virtual {v1, v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 26
    .line 27
    .line 28
    move-result-object v12

    .line 29
    :try_start_1c
    new-instance v0, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v8, "SELECT DISTINCT "

    .line 32
    .line 33
    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string v8, "app_info_id, "

    .line 37
    .line 38
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const/4 v8, 0x1

    .line 42
    invoke-virtual {v2, v0, v8}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->appendAggregateCommand(Ljava/lang/StringBuilder;Z)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {v1, v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 47
    .line 48
    .line 49
    move-result-object v13
    :try_end_31
    .catchall {:try_start_1c .. :try_end_31} :catchall_61

    .line 50
    :try_start_31
    invoke-virtual {v2, v13}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->getDataOriginPackageNames(Landroid/database/Cursor;)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object v8

    .line 54
    invoke-virtual {v2, v12, v8}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->processResults(Landroid/database/Cursor;Ljava/util/List;)Ljava/util/List;

    .line 55
    .line 56
    .line 57
    move-result-object v14

    .line 58
    if-eqz v10, :cond_4f

    .line 59
    .line 60
    iget-object v0, v9, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 61
    .line 62
    iget-object v2, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 63
    .line 64
    iget v2, v2, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 65
    .line 66
    invoke-static {v6}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    .line 67
    .line 68
    .line 69
    move-result-wide v6

    .line 70
    move-object v15, v5

    .line 71
    move v5, v2

    .line 72
    move-object v2, v15

    .line 73
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->recordAccessLogForAggregationReads(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;JIJLjava/util/List;)V
    :try_end_4b
    .catchall {:try_start_31 .. :try_end_4b} :catchall_4c

    .line 74
    .line 75
    .line 76
    goto :goto_50

    .line 77
    :catchall_4c
    move-exception v0

    .line 78
    move-object v1, v0

    .line 79
    goto :goto_64

    .line 80
    :cond_4f
    move-object v2, v5

    .line 81
    :goto_50
    :try_start_50
    invoke-interface {v13}, Landroid/database/Cursor;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_61

    .line 82
    .line 83
    .line 84
    if-eqz v12, :cond_58

    .line 85
    .line 86
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 87
    .line 88
    .line 89
    :cond_58
    if-eqz v10, :cond_60

    .line 90
    .line 91
    iget-object v0, v9, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 92
    .line 93
    const/4 v3, 0x2

    .line 94
    invoke-virtual {v0, v1, v2, v11, v3}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->recordAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;I)V

    .line 95
    .line 96
    .line 97
    :cond_60
    return-object v14

    .line 98
    :catchall_61
    move-exception v0

    .line 99
    move-object v1, v0

    .line 100
    goto :goto_6f

    .line 101
    :goto_64
    if-eqz v13, :cond_6e

    .line 102
    .line 103
    :try_start_66
    invoke-interface {v13}, Landroid/database/Cursor;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    .line 104
    .line 105
    .line 106
    goto :goto_6e

    .line 107
    :catchall_6a
    move-exception v0

    .line 108
    :try_start_6b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    :cond_6e
    :goto_6e
    throw v1
    :try_end_6f
    .catchall {:try_start_6b .. :try_end_6f} :catchall_61

    .line 112
    :goto_6f
    if-eqz v12, :cond_79

    .line 113
    .line 114
    :try_start_71
    invoke-interface {v12}, Landroid/database/Cursor;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    .line 115
    .line 116
    .line 117
    goto :goto_79

    .line 118
    :catchall_75
    move-exception v0

    .line 119
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 120
    .line 121
    .line 122
    :cond_79
    :goto_79
    throw v1
.end method
