.class public final synthetic Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

.field public synthetic f$1:Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;

.field public synthetic f$2:Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;

.field public synthetic f$3:Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;

.field public synthetic f$4:Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;

.field public synthetic f$5:Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;

.field public synthetic f$6:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

.field public synthetic f$7:Landroid/app/job/JobParameters;


# virtual methods
.method public final run()V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;

    .line 6
    .line 7
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;

    .line 8
    .line 9
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;

    .line 10
    .line 11
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;

    .line 12
    .line 13
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;

    .line 14
    .line 15
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$6:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 16
    .line 17
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda0;->f$7:Landroid/app/job/JobParameters;

    .line 18
    .line 19
    sget v0, Lcom/android/server/healthconnect/HealthConnectDailyService;->$r8$clinit:I

    .line 20
    .line 21
    check-cast v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 22
    .line 23
    iget-object v9, v7, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthFitnesssStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 24
    .line 25
    sget v0, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->MIN_JOB_ID:I

    .line 26
    .line 27
    :try_start_1a
    invoke-virtual {v4}, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->deleteStaleRecordEntries()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v4}, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->deleteStaleChangeLogEntries()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v4}, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->deleteStaleAccessLogEntries()V

    .line 34
    .line 35
    .line 36
    iget-object v0, v4, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 37
    .line 38
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed()V

    .line 39
    .line 40
    .line 41
    iget-object v0, v4, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mActivityDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    invoke-virtual {v7}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    invoke-interface {v7}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    invoke-interface {v7}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->reSyncByRecordTypeIds(Ljava/util/List;)V

    .line 67
    .line 68
    .line 69
    iget-object v0, v4, Lcom/android/server/healthconnect/common/jobs/DailyCleanupJob;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->reSyncHealthDataPriorityTable()V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_49} :catch_4a

    .line 72
    .line 73
    .line 74
    goto :goto_52

    .line 75
    :catch_4a
    move-exception v0

    .line 76
    const-string v4, "HealthConnectAutoDelete"

    .line 77
    .line 78
    const-string v7, "Auto delete run failed"

    .line 79
    .line 80
    invoke-static {v4, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    :goto_52
    const-string v4, "HealthConnectDailyLoggingService"

    .line 84
    .line 85
    new-instance v7, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;

    .line 86
    .line 87
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    iput-object v9, v7, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 91
    .line 92
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 93
    .line 94
    .line 95
    new-instance v0, Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;

    .line 96
    .line 97
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 98
    .line 99
    .line 100
    iput-object v9, v0, Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 101
    .line 102
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 103
    .line 104
    .line 105
    new-instance v10, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;

    .line 106
    .line 107
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 108
    .line 109
    .line 110
    iput-object v9, v10, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 113
    .line 114
    .line 115
    :try_start_72
    invoke-virtual {v0, v3, v2}, Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;->log(Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;)V
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_75} :catch_76

    .line 116
    .line 117
    .line 118
    goto :goto_7c

    .line 119
    :catch_76
    move-exception v0

    .line 120
    const-string v3, "Failed to log database stats"

    .line 121
    .line 122
    invoke-static {v4, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 123
    .line 124
    .line 125
    :goto_7c
    :try_start_7c
    invoke-virtual {v7, v2}, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->log(Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;)V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_7f} :catch_80

    .line 126
    .line 127
    .line 128
    goto :goto_86

    .line 129
    :catch_80
    move-exception v0

    .line 130
    const-string v2, "Failed to log usage stats"

    .line 131
    .line 132
    invoke-static {v4, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    .line 134
    .line 135
    :goto_86
    :try_start_86
    invoke-virtual {v10, v5}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->log(Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_89} :catch_8a

    .line 136
    .line 137
    .line 138
    goto :goto_90

    .line 139
    :catch_8a
    move-exception v0

    .line 140
    const-string v2, "Failed to log ecosystem stats"

    .line 141
    .line 142
    invoke-static {v4, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 143
    .line 144
    .line 145
    :goto_90
    :try_start_90
    invoke-virtual {v6}, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->processStats()V

    .line 146
    .line 147
    .line 148
    iget-object v11, v6, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesActive:[I

    .line 149
    .line 150
    iget-object v12, v6, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesDisabled:[I

    .line 151
    .line 152
    iget v13, v6, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNumberOfWrites:I

    .line 153
    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 155
    .line 156
    .line 157
    move-result-wide v2

    .line 158
    long-to-int v0, v2

    .line 159
    div-int/lit16 v14, v0, 0x3e8

    .line 160
    .line 161
    iget v0, v6, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsReadersCount:I

    .line 162
    .line 163
    iget v2, v6, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsWritersCount:I

    .line 164
    .line 165
    const/16 v10, 0x48f

    .line 166
    .line 167
    const/4 v15, 0x0

    .line 168
    move/from16 v16, v0

    .line 169
    .line 170
    move/from16 v17, v2

    .line 171
    .line 172
    invoke-virtual/range {v9 .. v17}, Landroid/health/HealthFitnessStatsLog;->write(I[I[IIIIII)V
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_ae} :catch_af

    .line 173
    .line 174
    .line 175
    goto :goto_b5

    .line 176
    :catch_af
    move-exception v0

    .line 177
    const-string v2, "Failed to log native tracking stats"

    .line 178
    .line 179
    invoke-static {v4, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    .line 181
    .line 182
    :goto_b5
    const/4 v0, 0x0

    .line 183
    invoke-virtual {v1, v8, v0}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 184
    .line 185
    .line 186
    return-void
.end method
