.class public final synthetic Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/telemetry/TelemetryJobService;

.field public synthetic f$1:Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

.field public synthetic f$2:Landroid/app/job/JobParameters;


# virtual methods
.method public final run()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/telemetry/TelemetryJobService;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    .line 6
    .line 7
    sget v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;->$r8$clinit:I

    .line 8
    .line 9
    const-string v2, "DataQualityTelemetryJobScheduler"

    .line 10
    .line 11
    :try_start_a
    iget-object v3, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

    .line 12
    .line 13
    iget-object v4, v3, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->mLatencyMetricsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;

    .line 14
    .line 15
    const-string v5, "exercise_session_record_table"

    .line 16
    .line 17
    invoke-virtual {v4, v5}, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->readLastWeekSessions(Ljava/lang/String;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    const-string v6, "sleep_session_record_table"

    .line 22
    .line 23
    invoke-virtual {v4, v6}, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->readLastWeekSessions(Ljava/lang/String;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    const/4 v6, 0x1

    .line 28
    invoke-virtual {v3, v6, v5}, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->logLatency(ILjava/util/List;)V

    .line 29
    .line 30
    .line 31
    const/4 v5, 0x2

    .line 32
    invoke-virtual {v3, v5, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->logLatency(ILjava/util/List;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_22} :catch_23

    .line 33
    .line 34
    .line 35
    goto :goto_29

    .line 36
    :catch_23
    move-exception v3

    .line 37
    const-string v4, "Failed to log latency metrics"

    .line 38
    .line 39
    invoke-static {v2, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 40
    .line 41
    .line 42
    :goto_29
    iget-object v3, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mCompletenessStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 43
    .line 44
    iget-object v4, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

    .line 45
    .line 46
    :try_start_2d
    invoke-virtual {v3}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->readRecordingMethodStats()Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    :goto_38
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    if-eqz v6, :cond_60

    .line 62
    .line 63
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    check-cast v6, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;

    .line 68
    .line 69
    iget-object v7, v6, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->packageName:Ljava/lang/String;

    .line 70
    .line 71
    iget v8, v6, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordTypeId:I

    .line 72
    .line 73
    iget v6, v6, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$RecordingMethodStat;->recordingMethod:I

    .line 74
    .line 75
    iget-object v9, v4, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 76
    .line 77
    sget-object v10, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 78
    .line 79
    invoke-virtual {v10, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 80
    .line 81
    .line 82
    move-result-object v8

    .line 83
    iget v8, v8, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 84
    .line 85
    const/16 v10, 0x485

    .line 86
    .line 87
    invoke-virtual {v9, v10, v7, v8, v6}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;II)V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_59} :catch_5a

    .line 88
    .line 89
    .line 90
    goto :goto_38

    .line 91
    :catch_5a
    move-exception v5

    .line 92
    const-string v6, "Failed to log recording method stats"

    .line 93
    .line 94
    invoke-static {v2, v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 95
    .line 96
    .line 97
    :cond_60
    :try_start_60
    invoke-virtual {v3}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->readDeviceInfoStats()Ljava/util/Set;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->logDeviceInfoStats(Ljava/util/Set;)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_67} :catch_68

    .line 102
    .line 103
    .line 104
    goto :goto_6e

    .line 105
    :catch_68
    move-exception v3

    .line 106
    const-string v4, "Failed to log device info stats"

    .line 107
    .line 108
    invoke-static {v2, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    .line 110
    .line 111
    :goto_6e
    :try_start_6e
    iget-object v1, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

    .line 112
    .line 113
    invoke-virtual {v1}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->logGranularityStats()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_73} :catch_74

    .line 114
    .line 115
    .line 116
    goto :goto_7a

    .line 117
    :catch_74
    move-exception v1

    .line 118
    const-string v3, "Failed to log active data granularity stats"

    .line 119
    .line 120
    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    :goto_7a
    const/4 v1, 0x0

    .line 124
    invoke-virtual {v0, p0, v1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 125
    .line 126
    .line 127
    return-void
.end method
