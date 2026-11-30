.class public final synthetic Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

.field public synthetic f$1:Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;

.field public synthetic f$2:J

.field public synthetic f$3:Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$2:J

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Runnable;

    .line 8
    .line 9
    :try_start_8
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->doUpdate(Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->schedulePeriodicUpdate()V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 16
    .line 17
    .line 18
    move-result-wide v4

    .line 19
    sub-long/2addr v4, v2

    .line 20
    iput-wide v4, v1, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mTotalLatencyMillis:J

    .line 21
    .line 22
    iget-object v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 23
    .line 24
    check-cast v2, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    const-string v2, "appsearch"

    .line 30
    .line 31
    const-string v3, "app_open_event_indexer_stats_logging_enabled"

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    invoke-static {v2, v3, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz v2, :cond_56

    .line 39
    .line 40
    iget-object v0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->build()Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    iget-object v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 50
    .line 51
    monitor-enter v2
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_54

    .line 52
    :try_start_33
    const-string v3, "AppSearchPlatformLogger"

    .line 53
    .line 54
    const-string v4, "AppOpenEventStats="

    .line 55
    .line 56
    iget-wide v5, v1, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mTotalLatencyMillis:J

    .line 57
    .line 58
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    invoke-static {v3, v4, v5, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    const/16 v3, 0x26

    .line 66
    .line 67
    const-wide/16 v4, 0x0

    .line 68
    .line 69
    invoke-virtual {v0, v3, v4, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_50

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;)V

    .line 76
    .line 77
    .line 78
    goto :goto_50

    .line 79
    :catchall_4e
    move-exception v0

    .line 80
    goto :goto_52

    .line 81
    :cond_50
    :goto_50
    monitor-exit v2

    .line 82
    goto :goto_56

    .line 83
    :goto_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_33 .. :try_end_53} :catchall_4e

    .line 84
    :try_start_53
    throw v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_54

    .line 85
    :catchall_54
    move-exception v0

    .line 86
    goto :goto_5a

    .line 87
    :cond_56
    :goto_56
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :goto_5a
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 92
    .line 93
    .line 94
    throw v0
.end method
