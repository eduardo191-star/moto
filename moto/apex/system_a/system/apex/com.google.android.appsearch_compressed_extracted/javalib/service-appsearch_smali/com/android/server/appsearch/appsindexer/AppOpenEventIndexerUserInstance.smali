.class public final Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

.field public mAppOpenEventIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;

.field public mContext:Landroid/content/Context;

.field public mDataDir:Ljava/io/File;

.field public mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

.field public mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

.field public mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

.field public mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static createInstance(Landroid/content/Context;Ljava/io/File;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    new-instance p3, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;

    .line 17
    .line 18
    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p0, p3, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 24
    .line 25
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;-><init>(Landroid/content/Context;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p3, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 29
    .line 30
    iput-object p2, p3, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 36
    .line 37
    new-instance v1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 38
    .line 39
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object p1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 46
    .line 47
    iput-object p4, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 48
    .line 49
    iput-object p0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 50
    .line 51
    invoke-static {p4, p0}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getConfigInstance(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 52
    .line 53
    .line 54
    move-result-object p4

    .line 55
    new-instance v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 56
    .line 57
    invoke-direct {v2, p0, p4}, Lcom/android/server/appsearch/stats/PlatformLogger;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 58
    .line 59
    .line 60
    iput-object v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 61
    .line 62
    iput-object p3, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;

    .line 63
    .line 64
    iput-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 65
    .line 66
    iput-object p2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 67
    .line 68
    new-instance p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 69
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p1, p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->mBaseDir:Ljava/io/File;

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    iput-object p0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;

    .line 84
    .line 85
    const/4 p1, 0x0

    .line 86
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;-><init>(I)V

    .line 87
    .line 88
    .line 89
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 95
    .line 96
    .line 97
    return-object v0
.end method


# virtual methods
.method public doUpdate(Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V
    .registers 14

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 2
    .line 3
    const-string v1, "AppSearchAppOpenEventIn"

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 6
    .line 7
    :try_start_6
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 11
    .line 12
    .line 13
    move-result-wide v3

    .line 14
    iget-wide v5, v2, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 15
    .line 16
    sub-long v5, v3, v5

    .line 17
    .line 18
    const-wide/16 v7, 0x0

    .line 19
    .line 20
    cmp-long v7, v5, v7

    .line 21
    .line 22
    const-wide/32 v8, 0x36ee80

    .line 23
    .line 24
    .line 25
    if-ltz v7, :cond_32

    .line 26
    .line 27
    iget-object v7, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 28
    .line 29
    check-cast v7, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 30
    .line 31
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    const-string v7, "appsearch"

    .line 35
    .line 36
    const-string v10, "min_time_between_syncs_millis"

    .line 37
    .line 38
    invoke-static {v7, v10, v8, v9}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v10

    .line 42
    cmp-long v5, v5, v10

    .line 43
    .line 44
    if-gez v5, :cond_32

    .line 45
    .line 46
    goto :goto_5c

    .line 47
    :catch_2e
    move-exception p0

    .line 48
    goto :goto_51

    .line 49
    :catch_30
    move-exception p0

    .line 50
    goto :goto_57

    .line 51
    :cond_32
    iput-wide v3, v2, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 52
    .line 53
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->persist(Lcom/android/server/appsearch/indexer/BaseSettings;)V

    .line 54
    .line 55
    .line 56
    iget-wide v3, v2, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 57
    .line 58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 59
    .line 60
    .line 61
    move-result-wide v5

    .line 62
    sub-long/2addr v5, v3

    .line 63
    cmp-long v3, v5, v8

    .line 64
    .line 65
    if-gez v3, :cond_48

    .line 66
    .line 67
    const-string p0, "Skipping update because last update was too recent"

    .line 68
    .line 69
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :cond_48
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;

    .line 74
    .line 75
    invoke-virtual {p0, v2, p1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->doUpdate(Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->persist(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_50} :catch_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_6 .. :try_end_50} :catch_2e

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :goto_51
    const-string p1, "Failed to sync app open events to AppSearch"

    .line 83
    .line 84
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    .line 86
    .line 87
    goto :goto_5c

    .line 88
    :goto_57
    const-string p1, "Failed to save settings to disk"

    .line 89
    .line 90
    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    .line 92
    .line 93
    :goto_5c
    return-void
.end method

.method public final executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_16

    .line 11
    .line 12
    const-string p0, "AppSearchAppOpenEventIn"

    .line 13
    .line 14
    const-string p1, "Executor is shutdown, not executing task"

    .line 15
    .line 16
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    monitor-exit v0

    .line 20
    return-void

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    goto :goto_28

    .line 23
    :cond_16
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 24
    .line 25
    new-instance v1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;-><init>(I)V

    .line 29
    .line 30
    .line 31
    iput-object p1, v1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 34
    .line 35
    .line 36
    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 37
    .line 38
    .line 39
    monitor-exit v0

    .line 40
    return-void

    .line 41
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_14

    .line 42
    throw p0
.end method

.method public getSettings()Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public final schedulePeriodicUpdate()V
    .registers 7

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 11
    .line 12
    check-cast p0, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    const-string p0, "app_open_event_update_interval_millis"

    .line 18
    .line 19
    const-wide/32 v2, 0x5265c00

    .line 20
    .line 21
    .line 22
    const-string v4, "appsearch"

    .line 23
    .line 24
    invoke-static {v4, p0, v2, v3}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 25
    .line 26
    .line 27
    move-result-wide v4

    .line 28
    const/4 v2, 0x2

    .line 29
    const/4 v3, 0x1

    .line 30
    invoke-static/range {v0 .. v5}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final shutdown()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mAppOpenEventIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->close()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 10
    .line 11
    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const/4 v2, 0x2

    .line 16
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 20
    .line 21
    monitor-enter v0

    .line 22
    :try_start_15
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 23
    .line 24
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 25
    .line 26
    .line 27
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_25

    .line 28
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 29
    .line 30
    const-wide/16 v0, 0x1e

    .line 31
    .line 32
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 33
    .line 34
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :catchall_25
    move-exception p0

    .line 39
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    .line 40
    throw p0
.end method

.method public startAsync(Ljava/lang/Runnable;)V
    .registers 2

    .line 1
    return-void
.end method

.method public updateAsync(Ljava/lang/Runnable;Z)V
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Landroid/util/ArraySet;

    .line 7
    .line 8
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStatusCodes:Ljava/util/Set;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mNumberOfAppOpenEventsAdded:I

    .line 15
    .line 16
    const-wide/16 v2, 0x0

    .line 17
    .line 18
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mTotalLatencyMillis:J

    .line 19
    .line 20
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUsageStatsManagerReadLatencyMillis:J

    .line 21
    .line 22
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchSetSchemaLatencyMillis:J

    .line 23
    .line 24
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchPutLatencyMillis:J

    .line 25
    .line 26
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStartTimestampMillis:J

    .line 27
    .line 28
    iput-wide v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mLastAppUpdateTimestampMillis:J

    .line 29
    .line 30
    iput-boolean v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mForceUpdateTriggered:Z

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 33
    .line 34
    .line 35
    move-result-wide v1

    .line 36
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStartTimestampMillis:J

    .line 37
    .line 38
    iput-boolean p2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mForceUpdateTriggered:Z

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 41
    .line 42
    .line 43
    move-result-wide v1

    .line 44
    new-instance p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;

    .line 45
    .line 46
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 47
    .line 48
    .line 49
    iput-object p0, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 50
    .line 51
    iput-object v0, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;

    .line 52
    .line 53
    iput-wide v1, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$2:J

    .line 54
    .line 55
    iput-object p1, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Runnable;

    .line 56
    .line 57
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 61
    .line 62
    .line 63
    return-void
.end method
