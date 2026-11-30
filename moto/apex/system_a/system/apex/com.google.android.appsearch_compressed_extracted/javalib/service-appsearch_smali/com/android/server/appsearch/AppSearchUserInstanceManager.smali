.class public final Lcom/android/server/appsearch/AppSearchUserInstanceManager;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static volatile sAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;


# instance fields
.field public final mAppSearchUserInstanceExecutorService:Ljava/util/concurrent/ExecutorService;

.field public final mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

.field public final mFutureInstancesLocked:Ljava/util/Map;

.field public final mPerUserMigrationFutureLocked:Ljava/util/Map;

.field public final mStorageInfoLocked:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/android/server/appsearch/util/ExecutorManager;->createDefaultExecutorService()Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mAppSearchUserInstanceExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 9
    .line 10
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 21
    .line 22
    new-instance v0, Landroid/util/ArrayMap;

    .line 23
    .line 24
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 25
    .line 26
    .line 27
    new-instance v0, Landroid/util/ArrayMap;

    .line 28
    .line 29
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 33
    .line 34
    new-instance v0, Landroid/util/ArrayMap;

    .line 35
    .line 36
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 40
    .line 41
    new-instance v0, Landroid/util/ArrayMap;

    .line 42
    .line 43
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    .line 47
    .line 48
    return-void
.end method

.method public static getInstance()Lcom/android/server/appsearch/AppSearchUserInstanceManager;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->sAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    if-nez v0, :cond_19

    .line 4
    .line 5
    const-class v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_7
    sget-object v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->sAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 9
    .line 10
    if-nez v1, :cond_15

    .line 11
    .line 12
    new-instance v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 13
    .line 14
    invoke-direct {v1}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->sAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 18
    .line 19
    goto :goto_15

    .line 20
    :catchall_13
    move-exception v1

    .line 21
    goto :goto_17

    .line 22
    :cond_15
    :goto_15
    monitor-exit v0

    .line 23
    goto :goto_19

    .line 24
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_13

    .line 25
    throw v1

    .line 26
    :cond_19
    :goto_19
    sget-object v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->sAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 27
    .line 28
    return-object v0
.end method


# virtual methods
.method public final cancelUserCreation(Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v0, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Ljava/util/concurrent/Future;
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_65

    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 19
    .line 20
    .line 21
    const-string p0, "Unable to cancel user instance creation for: "

    .line 22
    .line 23
    const-string v1, "AppSearchUserInstanceMa"

    .line 24
    .line 25
    if-nez v0, :cond_2f

    .line 26
    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p0, ". Instance does not exist."

    .line 36
    .line 37
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_2f
    const/4 v2, 0x1

    .line 49
    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    if-nez v2, :cond_64

    .line 54
    .line 55
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_55

    .line 60
    .line 61
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 62
    .line 63
    if-eqz v0, :cond_64

    .line 64
    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string p0, ". Future creation has already been stopped."

    .line 74
    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :cond_55
    new-instance v0, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    .line 100
    .line 101
    :cond_64
    return-void

    .line 102
    :catchall_65
    move-exception p1

    .line 103
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 104
    .line 105
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 106
    .line 107
    .line 108
    throw p1
.end method

.method public final closeAndRemoveUserInstance(Landroid/os/UserHandle;Z)V
    .registers 6

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 7
    .line 8
    .line 9
    :try_start_8
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 10
    .line 11
    check-cast v0, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ljava/util/concurrent/Future;
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_5d

    .line 18
    .line 19
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 22
    .line 23
    .line 24
    if-eqz v0, :cond_4e

    .line 25
    .line 26
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_4e

    .line 31
    .line 32
    :try_start_1f
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 42
    .line 43
    if-eqz p2, :cond_32

    .line 44
    .line 45
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->clearAndDestroy()V

    .line 46
    .line 47
    .line 48
    goto :goto_4e

    .line 49
    :catch_30
    move-exception p2

    .line 50
    goto :goto_36

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->close()V
    :try_end_35
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_35} :catch_30
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f .. :try_end_35} :catch_30
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1f .. :try_end_35} :catch_30

    .line 52
    .line 53
    .line 54
    goto :goto_4e

    .line 55
    :goto_36
    const-string v0, "AppSearchUserInstanceMa"

    .line 56
    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    const-string v2, "No AppSearchImpl to close for "

    .line 60
    .line 61
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string v2, ". User instance failed to be created."

    .line 68
    .line 69
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    .line 78
    .line 79
    :cond_4e
    :goto_4e
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 80
    .line 81
    monitor-enter p2

    .line 82
    :try_start_51
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 83
    .line 84
    check-cast p0, Landroid/util/ArrayMap;

    .line 85
    .line 86
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    monitor-exit p2

    .line 90
    return-void

    .line 91
    :catchall_5a
    move-exception p0

    .line 92
    monitor-exit p2
    :try_end_5c
    .catchall {:try_start_51 .. :try_end_5c} :catchall_5a

    .line 93
    throw p0

    .line 94
    :catchall_5d
    move-exception p1

    .line 95
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 96
    .line 97
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 98
    .line 99
    .line 100
    throw p1
.end method

.method public final createUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;
    .registers 31

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v9, p3

    move-object/from16 v3, p4

    move-object/from16 v0, p5

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 2
    new-instance v10, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;

    .line 3
    invoke-direct {v10}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 4
    new-instance v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-direct {v13, v2, v9}, Lcom/android/server/appsearch/stats/PlatformLogger;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 5
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    move-result-object v5

    .line 6
    invoke-interface {v5, v2, v4}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v5

    .line 7
    new-instance v14, Ljava/io/File;

    const-string v6, "icing"

    invoke-direct {v14, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p6, :cond_2e

    if-eqz p7, :cond_3a

    goto :goto_30

    :cond_2e
    if-eqz v0, :cond_3a

    .line 8
    :goto_30
    sget-object v7, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3a

    const/4 v7, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v7, 0x0

    .line 9
    :goto_3b
    sget-object v8, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    invoke-virtual {v8, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_4e

    .line 10
    invoke-static {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->migrationStatusFileExists(Landroid/os/UserHandle;Ljava/io/File;)Z

    move-result v16

    if-eqz v16, :cond_4e

    const/16 v16, 0x1

    :goto_4b
    move/from16 p7, v7

    goto :goto_51

    :cond_4e
    const/16 v16, 0x0

    goto :goto_4b

    :goto_51
    if-nez p7, :cond_ac

    if-eqz p6, :cond_58

    if-eqz v16, :cond_58

    goto :goto_ac

    :cond_58
    if-nez p6, :cond_a1

    .line 11
    sget-boolean v6, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    if-eqz v6, :cond_79

    .line 12
    const-string v6, "AppSearchUserInstanceMa"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v15, "Creating new AppSearch instance for "

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v15, " at: "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_79
    if-nez v0, :cond_9e

    .line 13
    invoke-virtual {v8, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 14
    invoke-static {v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->deviceSupportsVmsAndNewApis(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 15
    invoke-static {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->migrationStatusFileExists(Landroid/os/UserHandle;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 16
    new-instance v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;

    const/4 v6, 0x0

    invoke-direct {v0, v6}, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;-><init>(I)V

    iput-object v4, v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$0:Landroid/os/UserHandle;

    iput-object v5, v0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {v2, v0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->cleanUp(Landroid/content/Context;Ljava/util/function/Consumer;)V

    goto :goto_a1

    .line 17
    :cond_9e
    invoke-static {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->deleteMigrationStatus(Landroid/os/UserHandle;Ljava/io/File;)V

    :cond_a1
    :goto_a1
    move-object/from16 v19, v10

    move-wide/from16 v21, v11

    const/4 v0, 0x0

    const/16 v17, 0x0

    move/from16 v11, p7

    goto/16 :goto_20e

    .line 18
    :cond_ac
    :goto_ac
    sget-boolean v5, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    if-eqz v5, :cond_c8

    .line 19
    const-string v5, "AppSearchUserInstanceMa"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Creating new AppSearch instance for "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " in isolated storage."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    :cond_c8
    const-string v15, "Data migration for "

    .line 21
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    move-result-object v5

    .line 25
    invoke-interface {v5, v2, v4}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v5

    .line 26
    invoke-static {v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->migrationStatusFileExists(Landroid/os/UserHandle;Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_100

    .line 27
    const-string v8, "appsearch"

    const-string v6, "isolated_storage_enable_unfreezing_migration"

    move/from16 v18, v7

    const/4 v7, 0x0

    invoke-static {v8, v6, v7}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_102

    .line 28
    const-string v0, "AppSearchUserInstanceMa"

    const-string v5, "Device has not migrated to isolated storage and migration is disabled. Falling back to regular AppSearch."

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v19, v10

    move-wide/from16 v21, v11

    const/4 v7, 0x0

    const/16 v17, 0x0

    move/from16 v11, p7

    goto/16 :goto_20d

    :cond_100
    move/from16 v18, v7

    .line 29
    :cond_102
    new-instance v6, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;

    const-string v7, "appsearch"

    .line 30
    invoke-interface {v9, v7}, Lcom/android/server/appsearch/ServiceAppSearchConfig;->toIcingSearchEngineOptions(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    move-result-object v7

    .line 31
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v8, "IcingSearchEngine"

    move-object/from16 v19, v10

    const-string v10, "constructing"

    invoke-static {v8, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    iput-object v0, v6, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 34
    iput-object v4, v6, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mUserHandle:Landroid/os/UserHandle;

    .line 35
    iput-object v7, v6, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;->mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 36
    iget-object v8, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    monitor-enter v8

    .line 37
    :try_start_11f
    iget-object v10, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    move-object/from16 v20, v10

    new-instance v10, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 38
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iput-object v0, v10, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    move-wide/from16 v21, v11

    .line 39
    new-instance v11, Ljava/lang/Object;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput-object v11, v10, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    const/4 v11, 0x0

    .line 40
    iput-boolean v11, v10, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mRequiresReInitializationLocked:Z

    .line 41
    iput-object v7, v10, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mOptions:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    move-object/from16 v7, v20

    check-cast v7, Landroid/util/ArrayMap;

    invoke-virtual {v7, v4, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    monitor-exit v8

    .line 44
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V
    :try_end_146
    .catchall {:try_start_11f .. :try_end_146} :catchall_355

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v11, 0x0

    .line 45
    :try_start_149
    invoke-virtual {v0, v11, v7, v8, v8}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V
    :try_end_14c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_149 .. :try_end_14c} :catch_14d

    goto :goto_155

    :catch_14d
    move-exception v0

    .line 46
    const-string v7, "AppSearchUserInstanceMa"

    const-string v8, "Failed to initialize IsolatedStorageService"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_155
    const/4 v7, 0x0

    if-nez v18, :cond_15b

    .line 47
    invoke-static {v5, v7}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->writeMigrationStatus(Ljava/io/File;Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V

    .line 48
    :cond_15b
    const-string v0, "IcingDataMigration"

    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    move-result-object v5

    .line 49
    invoke-interface {v5, v2, v4}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v5

    .line 50
    new-instance v8, Ljava/io/File;

    const-string v10, "icing/version"

    invoke-direct {v8, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1d7

    .line 52
    const-string v5, "Migration is needed."

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p6, :cond_180

    if-nez p7, :cond_180

    move/from16 v11, p7

    move-object/from16 v17, v7

    goto :goto_1e0

    .line 53
    :cond_180
    iget-object v10, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    monitor-enter v10

    .line 54
    :try_start_183
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledFuture;

    if-nez v0, :cond_1cd

    .line 55
    new-instance v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/appsearch/util/ExecutorManager;

    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$2:Landroid/os/UserHandle;

    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$3:Landroid/content/Context;

    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$4:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v17, v7

    const-wide/16 v6, 0x1

    move/from16 v11, p7

    .line 56
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/appsearch/util/ExecutorManager;->scheduleLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    .line 57
    iget-object v5, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    check-cast v5, Landroid/util/ArrayMap;

    invoke-virtual {v5, v4, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-string v0, "AppSearchUserInstanceMa"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " scheduled."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d1

    :catchall_1cb
    move-exception v0

    goto :goto_1d5

    :cond_1cd
    move/from16 v11, p7

    move-object/from16 v17, v7

    .line 59
    :goto_1d1
    monitor-exit v10

    move-object/from16 v7, v17

    goto :goto_20d

    :goto_1d5
    monitor-exit v10
    :try_end_1d6
    .catchall {:try_start_183 .. :try_end_1d6} :catchall_1cb

    throw v0

    :cond_1d7
    move/from16 v11, p7

    move-object/from16 v17, v7

    .line 60
    const-string v5, "Migration has already been performed."

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1e0
    if-nez v18, :cond_205

    .line 61
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 62
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    const/4 v7, 0x0

    .line 63
    iput v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 64
    iput v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 65
    iput v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    const/16 v5, 0x27

    .line 66
    iput v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    const/4 v8, 0x1

    .line 67
    invoke-virtual {v0, v8}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 68
    iput v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 69
    iput v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 70
    new-instance v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    invoke-direct {v5, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 71
    invoke-virtual {v13, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 72
    :cond_205
    const-string v0, "AppSearchUserInstanceMa"

    const-string v5, "Data migration is not needed."

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v7, v6

    :goto_20d
    move-object v0, v7

    :goto_20e
    if-eqz p6, :cond_27b

    if-nez v11, :cond_27b

    if-eqz v16, :cond_27b

    .line 73
    const-string v5, "AppSearchUserInstanceMa"

    const-string v6, "Schedule reverse migration."

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_27b

    .line 74
    const-string v10, "Reverse Data migration for "

    new-instance v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;

    .line 75
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->this$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userHandle:Landroid/os/UserHandle;

    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userContext:Landroid/content/Context;

    iput-object v9, v5, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$config:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 76
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 77
    iget-object v12, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    monitor-enter v12

    .line 78
    :try_start_232
    iget-object v6, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    check-cast v6, Landroid/util/ArrayMap;

    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/concurrent/ScheduledFuture;

    if-nez v6, :cond_276

    .line 79
    new-instance v6, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/util/ExecutorManager;

    iput-object v4, v6, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    iput-object v5, v6, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    move-object v5, v6

    const-wide/16 v6, 0x1

    .line 80
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/appsearch/util/ExecutorManager;->scheduleLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v3

    move-object v15, v4

    .line 81
    iget-object v4, v1, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mPerUserMigrationFutureLocked:Ljava/util/Map;

    check-cast v4, Landroid/util/ArrayMap;

    invoke-virtual {v4, v15, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    const-string v3, "AppSearchUserInstanceMa"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " scheduled."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_277

    :catchall_274
    move-exception v0

    goto :goto_279

    :cond_276
    move-object v15, v4

    .line 83
    :goto_277
    monitor-exit v12

    goto :goto_27c

    :goto_279
    monitor-exit v12
    :try_end_27a
    .catchall {:try_start_232 .. :try_end_27a} :catchall_274

    throw v0

    :cond_27b
    move-object v15, v4

    .line 84
    :goto_27c
    new-instance v7, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 85
    new-instance v3, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;

    .line 86
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object v2, v3, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;->mUserContext:Landroid/content/Context;

    .line 88
    const-class v4, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/admin/DevicePolicyManager;

    iput-object v4, v3, Lcom/android/server/appsearch/visibilitystore/PolicyCheckerImpl;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    .line 89
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-direct {v7, v2, v3}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/visibilitystore/PolicyChecker;)V

    .line 90
    new-instance v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 91
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 93
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    iput-object v3, v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 94
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    iput-object v3, v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 95
    iput-object v9, v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 96
    iput-object v2, v8, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mContext:Landroid/content/Context;

    .line 97
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 98
    :try_start_2b6
    new-instance v10, Lcom/android/server/appsearch/ServiceOptimizeStrategy;

    invoke-direct {v10, v9, v11}, Lcom/android/server/appsearch/ServiceOptimizeStrategy;-><init>(Lcom/android/server/appsearch/ServiceAppSearchConfig;Z)V
    :try_end_2bb
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2b6 .. :try_end_2bb} :catch_314
    .catch Ljava/lang/Exception; {:try_start_2b6 .. :try_end_2bb} :catch_30f
    .catchall {:try_start_2b6 .. :try_end_2bb} :catchall_30b

    .line 99
    :try_start_2bb
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_2bd
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2bb .. :try_end_2bd} :catch_304
    .catch Ljava/lang/Exception; {:try_start_2bb .. :try_end_2bd} :catch_2fd
    .catchall {:try_start_2bb .. :try_end_2bd} :catchall_2f9

    move-object v5, v9

    move-object v4, v14

    move-object/from16 v6, v19

    move-object v9, v0

    :try_start_2c2
    invoke-direct/range {v3 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;-><init>(Ljava/io/File;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;Lcom/android/server/appsearch/ServiceOptimizeStrategy;)V
    :try_end_2c5
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2c2 .. :try_end_2c5} :catch_2f7
    .catch Ljava/lang/Exception; {:try_start_2c2 .. :try_end_2c5} :catch_2f5
    .catchall {:try_start_2c2 .. :try_end_2c5} :catchall_2f3

    .line 100
    :try_start_2c5
    invoke-virtual/range {p0 .. p2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserStorageInfoInstance(Landroid/content/Context;Landroid/os/UserHandle;)Lcom/android/server/appsearch/UserStorageInfo;

    move-result-object v0

    .line 101
    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/UserStorageInfo;->updateStorageInfoFile(Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;)V

    .line 102
    new-instance v0, Lcom/android/server/appsearch/AppSearchUserInstance;

    invoke-direct {v0, v13, v3, v7}, Lcom/android/server/appsearch/AppSearchUserInstance;-><init>(Lcom/android/server/appsearch/stats/PlatformLogger;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    :try_end_2d1
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2c5 .. :try_end_2d1} :catch_2ef
    .catch Ljava/lang/Exception; {:try_start_2c5 .. :try_end_2d1} :catch_2eb
    .catchall {:try_start_2c5 .. :try_end_2d1} :catchall_2e6

    .line 103
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, v21

    long-to-int v1, v1

    .line 104
    iput v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mTotalLatencyMillis:I

    const/4 v11, 0x0

    .line 105
    iput v11, v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 106
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;

    invoke-direct {v1, v6}, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V

    .line 107
    invoke-virtual {v13, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;)V

    return-object v0

    :catchall_2e6
    move-exception v0

    :goto_2e7
    const/4 v11, 0x0

    :goto_2e8
    move v15, v11

    goto/16 :goto_341

    :catch_2eb
    move-exception v0

    const/4 v11, 0x0

    move-object v7, v3

    goto :goto_319

    :catch_2ef
    move-exception v0

    const/4 v11, 0x0

    move-object v7, v3

    goto :goto_329

    :catchall_2f3
    move-exception v0

    goto :goto_2e7

    :catch_2f5
    move-exception v0

    goto :goto_312

    :catch_2f7
    move-exception v0

    goto :goto_317

    :catchall_2f9
    move-exception v0

    move-object/from16 v6, v19

    goto :goto_2e7

    :catch_2fd
    move-exception v0

    move-object/from16 v6, v19

    goto :goto_312

    :goto_301
    move-object/from16 v7, v17

    goto :goto_319

    :catch_304
    move-exception v0

    move-object/from16 v6, v19

    goto :goto_317

    :goto_308
    move-object/from16 v7, v17

    goto :goto_329

    :catchall_30b
    move-exception v0

    move-object/from16 v6, v19

    goto :goto_2e7

    :catch_30f
    move-exception v0

    move-object/from16 v6, v19

    :goto_312
    const/4 v11, 0x0

    goto :goto_301

    :catch_314
    move-exception v0

    move-object/from16 v6, v19

    :goto_317
    const/4 v11, 0x0

    goto :goto_308

    .line 108
    :goto_319
    :try_start_319
    const-string v1, "AppSearchUserInstanceMa"

    const-string v2, "Failed to create AppSearch instance: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v7, :cond_328

    .line 109
    invoke-virtual {v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->close()V

    goto :goto_328

    :catchall_326
    move-exception v0

    goto :goto_2e8

    .line 110
    :cond_328
    :goto_328
    throw v0

    .line 111
    :goto_329
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v1

    .line 112
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v15
    :try_end_331
    .catchall {:try_start_319 .. :try_end_331} :catchall_326

    .line 113
    :try_start_331
    const-string v1, "AppSearchUserInstanceMa"

    const-string v2, "Failed to create AppSearch instance: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v7, :cond_340

    .line 114
    invoke-virtual {v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->close()V

    goto :goto_340

    :catchall_33e
    move-exception v0

    goto :goto_341

    .line 115
    :cond_340
    :goto_340
    throw v0
    :try_end_341
    .catchall {:try_start_331 .. :try_end_341} :catchall_33e

    .line 116
    :goto_341
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v1, v1, v21

    long-to-int v1, v1

    .line 117
    iput v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mTotalLatencyMillis:I

    .line 118
    iput v15, v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 119
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;

    invoke-direct {v1, v6}, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V

    .line 120
    invoke-virtual {v13, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;)V

    .line 121
    throw v0

    :catchall_355
    move-exception v0

    .line 122
    :try_start_356
    monitor-exit v8
    :try_end_357
    .catchall {:try_start_356 .. :try_end_357} :catchall_355

    throw v0
.end method

.method public final getOrCreateUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;
    .registers 11

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    const-string v0, "User Instance creation for: "

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 15
    .line 16
    .line 17
    :try_start_10
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getValidUserInstanceFutureLocked(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    if-nez v1, :cond_3e

    .line 22
    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mAppSearchUserInstanceExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 24
    .line 25
    new-instance v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;

    .line 26
    .line 27
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object p0, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 31
    .line 32
    iput-object p1, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    .line 33
    .line 34
    iput-object p2, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    .line 35
    .line 36
    iput-object p3, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 37
    .line 38
    iput-object p4, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 39
    .line 40
    iput-object p5, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 41
    .line 42
    iput-boolean p6, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$6:Z

    .line 43
    .line 44
    iput-boolean p7, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$7:Z

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 47
    .line 48
    .line 49
    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 54
    .line 55
    check-cast p1, Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-virtual {p1, p2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catchall {:try_start_10 .. :try_end_3b} :catchall_3c

    .line 58
    .line 59
    .line 60
    goto :goto_3e

    .line 61
    :catchall_3c
    move-exception p1

    .line 62
    goto :goto_7e

    .line 63
    :cond_3e
    :goto_3e
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 66
    .line 67
    .line 68
    const/16 p0, 0xd

    .line 69
    .line 70
    :try_start_45
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    check-cast p1, Lcom/android/server/appsearch/AppSearchUserInstance;
    :try_end_4b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_45 .. :try_end_4b} :catch_4e
    .catch Ljava/lang/InterruptedException; {:try_start_45 .. :try_end_4b} :catch_4e
    .catch Ljava/util/concurrent/CancellationException; {:try_start_45 .. :try_end_4b} :catch_4c

    .line 75
    .line 76
    return-object p1

    .line 77
    :catch_4c
    move-exception p1

    .line 78
    goto :goto_50

    .line 79
    :catch_4e
    move-exception p1

    .line 80
    goto :goto_67

    .line 81
    :goto_50
    new-instance p3, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 82
    .line 83
    new-instance p4, Ljava/lang/StringBuilder;

    .line 84
    .line 85
    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    const-string p2, " was cancelled."

    .line 92
    .line 93
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    invoke-direct {p3, p0, p2, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    throw p3

    .line 104
    :goto_67
    new-instance p3, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 105
    .line 106
    new-instance p4, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string p2, " failed to complete."

    .line 115
    .line 116
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p2

    .line 123
    invoke-direct {p3, p0, p2, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 124
    .line 125
    .line 126
    throw p3

    .line 127
    :goto_7e
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 128
    .line 129
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 130
    .line 131
    .line 132
    throw p1
.end method

.method public final getOrCreateUserStorageInfoInstance(Landroid/content/Context;Landroid/os/UserHandle;)Lcom/android/server/appsearch/UserStorageInfo;
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 8
    .line 9
    monitor-enter v0

    .line 10
    :try_start_9
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 11
    .line 12
    check-cast v1, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lcom/android/server/appsearch/UserStorageInfo;

    .line 19
    .line 20
    if-nez v1, :cond_48

    .line 21
    .line 22
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-interface {v1, p1, p2}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    new-instance v1, Lcom/android/server/appsearch/UserStorageInfo;

    .line 31
    .line 32
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    new-instance v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-direct {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object v2, v1, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 41
    .line 42
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const-string v3, "appsearch_storage"

    .line 50
    .line 51
    invoke-interface {v2, p1, v3}, Landroid/app/appsearch/AppSearchEnvironment;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    iput-object p1, v1, Lcom/android/server/appsearch/UserStorageInfo;->mStorageInfoFile:Ljava/io/File;

    .line 56
    .line 57
    invoke-virtual {v1}, Lcom/android/server/appsearch/UserStorageInfo;->readStorageInfoFromFile()V

    .line 58
    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 64
    .line 65
    check-cast p0, Landroid/util/ArrayMap;

    .line 66
    .line 67
    invoke-virtual {p0, p2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    goto :goto_48

    .line 71
    :catchall_46
    move-exception p0

    .line 72
    goto :goto_4a

    .line 73
    :cond_48
    :goto_48
    monitor-exit v0

    .line 74
    return-object v1

    .line 75
    :goto_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_9 .. :try_end_4b} :catchall_46

    .line 76
    throw p0
.end method

.method public final getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const-string v0, "AppSearchUserInstanceFuture has never been created for: "

    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 9
    .line 10
    .line 11
    :try_start_a
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 12
    .line 13
    check-cast v1, Landroid/util/ArrayMap;

    .line 14
    .line 15
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Ljava/util/concurrent/Future;
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_92

    .line 20
    .line 21
    if-eqz v1, :cond_80

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 26
    .line 27
    .line 28
    :try_start_1b
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    check-cast p0, Lcom/android/server/appsearch/AppSearchUserInstance;
    :try_end_21
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1b .. :try_end_21} :catch_26
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_21} :catch_24
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1b .. :try_end_21} :catch_22

    .line 33
    .line 34
    return-object p0

    .line 35
    :catch_22
    move-exception p0

    .line 36
    goto :goto_28

    .line 37
    :catch_24
    move-exception p0

    .line 38
    goto :goto_48

    .line 39
    :catch_26
    move-exception p0

    .line 40
    goto :goto_68

    .line 41
    :goto_28
    new-instance v0, Ljava/util/concurrent/CancellationException;

    .line 42
    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-string v2, "AppSearchUserInstance creation for: "

    .line 46
    .line 47
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/util/concurrent/CancellationException;->getMessage()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    const-string p1, " was cancelled with cause: "

    .line 58
    .line 59
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-direct {v0, p0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw v0

    .line 73
    :goto_48
    new-instance v0, Ljava/lang/InterruptedException;

    .line 74
    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v2, "An interrupt occurred during AppSearchUserInstance creation for userHandle: "

    .line 78
    .line 79
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    const-string p1, " with cause: "

    .line 90
    .line 91
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-direct {v0, p0}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw v0

    .line 105
    :goto_68
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    .line 106
    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    const-string v2, "An exception occurred during AppSearchUserInstance creation for userHandle: "

    .line 110
    .line 111
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-direct {v0, p1, p0}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    .line 127
    .line 128
    throw v0

    .line 129
    :cond_80
    :try_start_80
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 130
    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    .line 132
    .line 133
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    throw v1
    :try_end_92
    .catchall {:try_start_80 .. :try_end_92} :catchall_92

    .line 147
    :catchall_92
    move-exception p1

    .line 148
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 149
    .line 150
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 151
    .line 152
    .line 153
    throw p1
.end method

.method public getUserInstanceCreationFuture(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Lcom/android/server/appsearch/AppSearchUserInstance;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v0, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Ljava/util/concurrent/Future;
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_15

    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :catchall_15
    move-exception p1

    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 26
    .line 27
    .line 28
    throw p1
.end method

.method public final getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_23

    .line 12
    .line 13
    :try_start_c
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 14
    .line 15
    check-cast v0, Landroid/util/ArrayMap;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Ljava/util/concurrent/Future;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_1c

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 26
    .line 27
    .line 28
    goto :goto_24

    .line 29
    :catchall_1c
    move-exception p1

    .line 30
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 33
    .line 34
    .line 35
    throw p1

    .line 36
    :cond_23
    move-object p1, v1

    .line 37
    :goto_24
    if-eqz p1, :cond_3a

    .line 38
    .line 39
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-eqz p0, :cond_3a

    .line 44
    .line 45
    :try_start_2c
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    check-cast p0, Lcom/android/server/appsearch/AppSearchUserInstance;
    :try_end_32
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2c .. :try_end_32} :catch_33
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_32} :catch_33
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2c .. :try_end_32} :catch_33

    .line 50
    .line 51
    return-object p0

    .line 52
    :catch_33
    const-string p0, "AppSearchUserInstanceMa"

    .line 53
    .line 54
    const-string p1, "User instance creation encountered an issue or was cancelled. Returning null."

    .line 55
    .line 56
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    :cond_3a
    return-object v1
.end method

.method public final getValidUserInstanceFutureLocked(Landroid/os/UserHandle;)Ljava/util/concurrent/Future;
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 2
    .line 3
    check-cast p0, Landroid/util/ArrayMap;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ljava/util/concurrent/Future;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    const-string v1, "AppSearchUserInstanceMa"

    .line 13
    .line 14
    if-nez p0, :cond_25

    .line 15
    .line 16
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 17
    .line 18
    if-eqz p0, :cond_24

    .line 19
    .line 20
    new-instance p0, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v2, "Future was not created. Creating instance for userHandle: "

    .line 23
    .line 24
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    :cond_24
    return-object v0

    .line 38
    :cond_25
    invoke-interface {p0}, Ljava/util/concurrent/Future;->isDone()Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-nez v2, :cond_41

    .line 43
    .line 44
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 45
    .line 46
    if-eqz v0, :cond_40

    .line 47
    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    const-string v2, "User instance creation is ongoing for userHandle: "

    .line 51
    .line 52
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    :cond_40
    return-object p0

    .line 66
    :cond_41
    :try_start_41
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_44
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_41 .. :try_end_44} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_41 .. :try_end_44} :catch_58
    .catch Ljava/util/concurrent/CancellationException; {:try_start_41 .. :try_end_44} :catch_45

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :catch_45
    move-exception p0

    .line 71
    new-instance v2, Ljava/lang/StringBuilder;

    .line 72
    .line 73
    const-string v3, "User instance creation was cancelled for userHandle: "

    .line 74
    .line 75
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    .line 87
    .line 88
    return-object v0

    .line 89
    :catch_58
    move-exception p0

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v3, "User instance creation encountered an error for userHandle: "

    .line 93
    .line 94
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    .line 106
    .line 107
    return-object v0
.end method

.method public lockInstanceMap()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public unlockInstanceMap()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
