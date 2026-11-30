.class public final synthetic Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

.field public synthetic f$1:Z

.field public synthetic f$2:Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;

.field public synthetic f$3:J


# virtual methods
.method public final run()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 2
    .line 3
    iget-boolean v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$1:Z

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$2:Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;

    .line 6
    .line 7
    iget-wide v3, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$3:J

    .line 8
    .line 9
    invoke-virtual {v0, v1, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->doUpdate(ZLcom/android/server/appsearch/appsindexer/AppsUpdateStats;)V

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 13
    .line 14
    .line 15
    iget-object v5, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 16
    .line 17
    iget-object v6, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mUserHandle:Landroid/os/UserHandle;

    .line 18
    .line 19
    iget-object p0, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 20
    .line 21
    check-cast p0, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerConfig;

    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    const-string p0, "appsearch"

    .line 27
    .line 28
    const-string v1, "apps_update_interval_millis"

    .line 29
    .line 30
    const-wide v7, 0x9a7ec800L

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    invoke-static {p0, v1, v7, v8}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 36
    .line 37
    .line 38
    move-result-wide v9

    .line 39
    const/4 v7, 0x0

    .line 40
    const/4 v8, 0x1

    .line 41
    invoke-static/range {v5 .. v10}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V

    .line 42
    .line 43
    .line 44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 45
    .line 46
    .line 47
    move-result-wide v5

    .line 48
    sub-long/2addr v5, v3

    .line 49
    iput-wide v5, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mTotalLatencyMillis:J

    .line 50
    .line 51
    iget-object p0, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 57
    .line 58
    monitor-enter v1

    .line 59
    :try_start_3a
    const-string v0, "AppSearchPlatformLogger"

    .line 60
    .line 61
    const-string v3, "AppsUpdateStats="

    .line 62
    .line 63
    iget-wide v4, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mTotalLatencyMillis:J

    .line 64
    .line 65
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-static {v0, v3, v4, v2}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    const/16 v0, 0x2f

    .line 73
    .line 74
    const-wide/16 v3, 0x0

    .line 75
    .line 76
    invoke-virtual {p0, v0, v3, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    if-eqz p0, :cond_58

    .line 81
    .line 82
    invoke-static {v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;)V

    .line 83
    .line 84
    .line 85
    goto :goto_58

    .line 86
    :catchall_55
    move-exception v0

    .line 87
    move-object p0, v0

    .line 88
    goto :goto_5a

    .line 89
    :cond_58
    :goto_58
    monitor-exit v1

    .line 90
    return-void

    .line 91
    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_3a .. :try_end_5b} :catchall_55

    .line 92
    throw p0
.end method
