.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

.field public mAppsIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;

.field public mContext:Landroid/content/Context;

.field public mDataDir:Ljava/io/File;

.field public mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

.field public mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

.field public mSettings:Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

.field public mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

.field public mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

.field public mUserHandle:Landroid/os/UserHandle;


# direct methods
.method public static createInstance(Landroid/content/Context;Landroid/os/UserHandle;Ljava/io/File;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;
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
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    new-instance p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 20
    .line 21
    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    new-instance v0, Ljava/util/concurrent/Semaphore;

    .line 25
    .line 26
    const/4 v1, 0x2

    .line 27
    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

    .line 31
    .line 32
    iput-object p2, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 33
    .line 34
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 35
    .line 36
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    new-instance v1, Ljava/util/ArrayDeque;

    .line 40
    .line 41
    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 45
    .line 46
    invoke-virtual {v0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->reset()V

    .line 47
    .line 48
    .line 49
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 50
    .line 51
    .line 52
    iput-object v0, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 53
    .line 54
    iput-object p5, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 55
    .line 56
    iput-object p0, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 57
    .line 58
    iput-object p1, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mUserHandle:Landroid/os/UserHandle;

    .line 59
    .line 60
    iput-object p3, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 61
    .line 62
    invoke-static {p5, p0}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getConfigInstance(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    new-instance p5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 67
    .line 68
    invoke-direct {p5, p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 69
    .line 70
    .line 71
    iput-object p5, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mLogger:Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 72
    .line 73
    new-instance p1, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 74
    .line 75
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 76
    .line 77
    .line 78
    iput-object p2, p1, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->mBaseDir:Ljava/io/File;

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    iput-object p1, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 84
    .line 85
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 86
    .line 87
    .line 88
    new-instance p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;

    .line 89
    .line 90
    const/4 p2, 0x0

    .line 91
    invoke-direct {p1, p2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;-><init>(I)V

    .line 92
    .line 93
    .line 94
    iput-object p4, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 95
    .line 96
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p4, p1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 100
    .line 101
    .line 102
    new-instance p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;

    .line 103
    .line 104
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 105
    .line 106
    .line 107
    iput-object p0, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mContext:Landroid/content/Context;

    .line 108
    .line 109
    new-instance p2, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 110
    .line 111
    invoke-direct {p2, p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;-><init>(Landroid/content/Context;)V

    .line 112
    .line 113
    .line 114
    iput-object p2, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 115
    .line 116
    iput-object p3, p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 117
    .line 118
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 119
    .line 120
    .line 121
    iput-object p1, p4, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mAppsIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;

    .line 122
    .line 123
    return-object p4
.end method


# virtual methods
.method public final checkForOtaUpdate(Ljava/util/List;)Z
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastPartitionFingerprints:[Ljava/lang/String;

    .line 4
    .line 5
    if-eqz p0, :cond_2f

    .line 6
    .line 7
    check-cast p1, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    array-length v1, p0

    .line 14
    if-eq v0, v1, :cond_10

    .line 15
    .line 16
    goto :goto_2f

    .line 17
    :cond_10
    const/4 v0, 0x0

    .line 18
    move v1, v0

    .line 19
    :goto_12
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-ge v1, v2, :cond_2e

    .line 24
    .line 25
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Landroid/os/Build$Partition;

    .line 30
    .line 31
    invoke-virtual {v2}, Landroid/os/Build$Partition;->getFingerprint()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    aget-object v3, p0, v1

    .line 36
    .line 37
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_2b

    .line 42
    .line 43
    goto :goto_2f

    .line 44
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    .line 45
    .line 46
    goto :goto_12

    .line 47
    :cond_2e
    return v0

    .line 48
    :cond_2f
    :goto_2f
    const/4 p0, 0x1

    .line 49
    return p0
.end method

.method public doUpdate(ZLcom/android/server/appsearch/appsindexer/AppsUpdateStats;)V
    .registers 12

    .line 1
    const-string v0, "AppSearchAppIndxrUsrInst"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 4
    .line 5
    :try_start_4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    iget v2, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousIndexerVersionCode:I

    .line 9
    .line 10
    sget v3, Lcom/android/server/appsearch/appsindexer/AppIndexerVersions;->CURR_APP_INDEXER_VERSION:I

    .line 11
    .line 12
    const/4 v4, 0x1

    .line 13
    const/4 v5, 0x0

    .line 14
    if-ne v2, v3, :cond_11

    .line 15
    .line 16
    move v2, v5

    .line 17
    goto :goto_14

    .line 18
    :cond_11
    iput v3, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousIndexerVersionCode:I

    .line 19
    .line 20
    move v2, v4

    .line 21
    :goto_14
    invoke-static {}, Landroid/os/Build;->getFingerprintedPartitions()Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    new-instance v6, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {v6, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 28
    .line 29
    .line 30
    new-instance v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda1;

    .line 31
    .line 32
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-static {v3}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v6}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->checkForOtaUpdate(Ljava/util/List;)Z

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    if-nez v2, :cond_34

    .line 47
    .line 48
    if-eqz v3, :cond_32

    .line 49
    .line 50
    goto :goto_34

    .line 51
    :cond_32
    move v2, v5

    .line 52
    goto :goto_35

    .line 53
    :cond_34
    :goto_34
    move v2, v4

    .line 54
    :goto_35
    iget-object v7, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 55
    .line 56
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    invoke-virtual {v7}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    invoke-virtual {v7}, Landroid/os/LocaleList;->isEmpty()Z

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    if-nez v8, :cond_6c

    .line 73
    .line 74
    invoke-virtual {v7, v5}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    .line 75
    .line 76
    .line 77
    move-result-object v5

    .line 78
    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    iget-object v7, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousLocaleCode:Ljava/lang/String;

    .line 83
    .line 84
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 85
    .line 86
    .line 87
    move-result v8

    .line 88
    if-nez v8, :cond_66

    .line 89
    .line 90
    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v7

    .line 94
    if-nez v7, :cond_66

    .line 95
    .line 96
    goto :goto_67

    .line 97
    :catchall_60
    move-exception p1

    .line 98
    goto :goto_a0

    .line 99
    :catch_62
    move-exception p1

    .line 100
    goto :goto_8e

    .line 101
    :catch_64
    move-exception p1

    .line 102
    goto :goto_99

    .line 103
    :cond_66
    move v4, v2

    .line 104
    :goto_67
    if-eqz v5, :cond_6b

    .line 105
    .line 106
    iput-object v5, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousLocaleCode:Ljava/lang/String;

    .line 107
    .line 108
    :cond_6b
    move v2, v4

    .line 109
    :cond_6c
    if-eqz p1, :cond_7e

    .line 110
    .line 111
    iget-wide v4, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_70} :catch_64
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_4 .. :try_end_70} :catch_62
    .catchall {:try_start_4 .. :try_end_70} :catchall_60

    .line 112
    .line 113
    const-wide/16 v7, 0x0

    .line 114
    .line 115
    cmp-long p1, v4, v7

    .line 116
    .line 117
    if-eqz p1, :cond_7e

    .line 118
    .line 119
    if-nez v2, :cond_7e

    .line 120
    .line 121
    :goto_78
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

    .line 122
    .line 123
    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 124
    .line 125
    .line 126
    return-void

    .line 127
    :cond_7e
    :try_start_7e
    iget-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mAppsIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;

    .line 128
    .line 129
    invoke-virtual {p1, v1, p2, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->doUpdateIncrementalPut(Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;Z)V

    .line 130
    .line 131
    .line 132
    if-eqz v3, :cond_88

    .line 133
    .line 134
    invoke-virtual {v1, v6}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->setLastPartitionFingerprintsSortedByPartitionName(Ljava/util/List;)V

    .line 135
    .line 136
    .line 137
    :cond_88
    iget-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 138
    .line 139
    invoke-virtual {p1, v1}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->persist(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_8d} :catch_64
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_7e .. :try_end_8d} :catch_62
    .catchall {:try_start_7e .. :try_end_8d} :catchall_60

    .line 140
    .line 141
    .line 142
    goto :goto_78

    .line 143
    :goto_8e
    :try_start_8e
    const-string p2, "Failed to sync Apps to AppSearch"

    .line 144
    .line 145
    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_93
    .catchall {:try_start_8e .. :try_end_93} :catchall_60

    .line 146
    .line 147
    .line 148
    :goto_93
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

    .line 149
    .line 150
    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 151
    .line 152
    .line 153
    goto :goto_9f

    .line 154
    :goto_99
    :try_start_99
    const-string p2, "Failed to save settings to disk"

    .line 155
    .line 156
    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9e
    .catchall {:try_start_99 .. :try_end_9e} :catchall_60

    .line 157
    .line 158
    .line 159
    goto :goto_93

    .line 160
    :goto_9f
    return-void

    .line 161
    :goto_a0
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

    .line 162
    .line 163
    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 164
    .line 165
    .line 166
    throw p1
.end method

.method public final executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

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
    const-string p0, "AppSearchAppIndxrUsrInst"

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
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 24
    .line 25
    new-instance v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;-><init>(I)V

    .line 29
    .line 30
    .line 31
    iput-object p1, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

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

.method public getSettings()Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public final shutdown()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mAppsIndexerImpl:Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->close()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mUserHandle:Landroid/os/UserHandle;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 18
    .line 19
    monitor-enter v0

    .line 20
    :try_start_13
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 21
    .line 22
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 23
    .line 24
    .line 25
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_23

    .line 26
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 27
    .line 28
    const-wide/16 v0, 0x1e

    .line 29
    .line 30
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 31
    .line 32
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :catchall_23
    move-exception p0

    .line 37
    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    .line 38
    throw p0
.end method

.method public startAsync(Ljava/lang/Runnable;)V
    .registers 2

    .line 1
    return-void
.end method

.method public final updateAsync(Z)V
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput v1, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateType:I

    .line 8
    .line 9
    new-instance v1, Landroid/util/ArraySet;

    .line 10
    .line 11
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 15
    .line 16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v1

    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 21
    .line 22
    .line 23
    move-result-wide v3

    .line 24
    iput-wide v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStartTimestampMillis:J

    .line 25
    .line 26
    const/4 v3, 0x1

    .line 27
    iput v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateType:I

    .line 28
    .line 29
    iget-object v3, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->mRunningOrScheduledSemaphore:Ljava/util/concurrent/Semaphore;

    .line 30
    .line 31
    invoke-virtual {v3}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    if-nez v3, :cond_25

    .line 36
    .line 37
    return-void

    .line 38
    :cond_25
    new-instance v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;

    .line 39
    .line 40
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p0, v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 44
    .line 45
    iput-boolean p1, v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$1:Z

    .line 46
    .line 47
    iput-object v0, v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$2:Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;

    .line 48
    .line 49
    iput-wide v1, v3, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda3;->f$3:J

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method
