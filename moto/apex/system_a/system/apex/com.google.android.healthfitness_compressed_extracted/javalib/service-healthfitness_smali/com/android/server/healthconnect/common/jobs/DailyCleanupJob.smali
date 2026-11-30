.class public final Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mActivityDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final deleteStaleAccessLogEntries()V
    .registers 15

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    new-instance v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 4
    .line 5
    const-string v1, "access_logs_table"

    .line 6
    .line 7
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const-string v1, "access_time"

    .line 11
    .line 12
    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 13
    .line 14
    invoke-virtual {v6}, Ljava/time/Instant;->toEpochMilli()J

    .line 15
    .line 16
    .line 17
    move-result-wide v2

    .line 18
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    sget-object v7, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 23
    .line 24
    const-wide/16 v8, 0x7

    .line 25
    .line 26
    invoke-virtual {v4, v8, v9, v7}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    .line 31
    .line 32
    .line 33
    move-result-wide v4

    .line 34
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 35
    .line 36
    .line 37
    new-instance v8, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 38
    .line 39
    const-string v1, "read_access_logs_table"

    .line 40
    .line 41
    invoke-direct {v8, v1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    const-string v9, "read_time"

    .line 45
    .line 46
    invoke-virtual {v6}, Ljava/time/Instant;->toEpochMilli()J

    .line 47
    .line 48
    .line 49
    move-result-wide v10

    .line 50
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    const-wide/16 v2, 0x1f

    .line 55
    .line 56
    invoke-virtual {v1, v2, v3, v7}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    .line 61
    .line 62
    .line 63
    move-result-wide v12

    .line 64
    invoke-virtual/range {v8 .. v13}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 65
    .line 66
    .line 67
    invoke-static {v0, v8}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->deleteAll(Ljava/util/List;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_49} :catch_4a

    .line 72
    .line 73
    .line 74
    return-void

    .line 75
    :catch_4a
    move-exception v0

    .line 76
    move-object p0, v0

    .line 77
    const-string v0, "HealthConnectAutoDelete"

    .line 78
    .line 79
    const-string v1, "Auto delete for Access logs failed"

    .line 80
    .line 81
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    .line 83
    .line 84
    return-void
.end method

.method public final deleteStaleChangeLogEntries()V
    .registers 14

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    new-instance v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 4
    .line 5
    const-string v1, "change_logs_table"

    .line 6
    .line 7
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const-string v1, "time"

    .line 11
    .line 12
    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 13
    .line 14
    invoke-virtual {v6}, Ljava/time/Instant;->toEpochMilli()J

    .line 15
    .line 16
    .line 17
    move-result-wide v2

    .line 18
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    sget-object v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 23
    .line 24
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    if-eqz v5, :cond_20

    .line 29
    .line 30
    sget-object v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->NEW_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 31
    .line 32
    goto :goto_22

    .line 33
    :cond_20
    sget-object v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 34
    .line 35
    :goto_22
    invoke-virtual {v4, v5}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    .line 40
    .line 41
    .line 42
    move-result-wide v4

    .line 43
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 44
    .line 45
    .line 46
    new-instance v7, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 47
    .line 48
    const-string v1, "change_log_request_table"

    .line 49
    .line 50
    invoke-direct {v7, v1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const-string v8, "time"

    .line 54
    .line 55
    invoke-virtual {v6}, Ljava/time/Instant;->toEpochMilli()J

    .line 56
    .line 57
    .line 58
    move-result-wide v9

    .line 59
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_47

    .line 68
    .line 69
    sget-object v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->NEW_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 70
    .line 71
    goto :goto_49

    .line 72
    :cond_47
    sget-object v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 73
    .line 74
    :goto_49
    invoke-virtual {v1, v2}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    .line 79
    .line 80
    .line 81
    move-result-wide v11

    .line 82
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 83
    .line 84
    .line 85
    invoke-static {v0, v7}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->deleteAll(Ljava/util/List;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5b} :catch_5c

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :catch_5c
    move-exception v0

    .line 94
    move-object p0, v0

    .line 95
    const-string v0, "HealthConnectAutoDelete"

    .line 96
    .line 97
    const-string v1, "Auto delete for Change logs failed"

    .line 98
    .line 99
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    .line 101
    .line 102
    return-void
.end method

.method public final deleteStaleRecordEntries()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    const-string v1, "auto_delete_duration_records_key"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-nez v0, :cond_e

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    goto :goto_12

    .line 15
    :cond_e
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    :goto_12
    if-eqz v0, :cond_43

    .line 20
    .line 21
    new-instance v3, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 31
    .line 32
    new-instance v2, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;

    .line 33
    .line 34
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 35
    .line 36
    .line 37
    iput v0, v2, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;->f$0:I

    .line 38
    .line 39
    iput-object v3, v2, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    check-cast v1, Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 47
    .line 48
    .line 49
    :try_start_30
    iget-object v1, p0, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 50
    .line 51
    const/4 v5, 0x0

    .line 52
    const/4 v6, 0x0

    .line 53
    const/4 v2, 0x0

    .line 54
    const/4 v4, 0x0

    .line 55
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->delete(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)I
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_39} :catch_3a

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :catch_3a
    move-exception v0

    .line 60
    move-object p0, v0

    .line 61
    const-string v0, "HealthConnectAutoDelete"

    .line 62
    .line 63
    const-string v1, "Auto delete for records failed"

    .line 64
    .line 65
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    .line 67
    .line 68
    :cond_43
    return-void
.end method
