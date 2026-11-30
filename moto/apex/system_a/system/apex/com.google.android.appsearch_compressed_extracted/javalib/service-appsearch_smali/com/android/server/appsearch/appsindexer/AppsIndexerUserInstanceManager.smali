.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static volatile sAppsIndexerUserInstanceManager:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;


# instance fields
.field public mInstancesLocked:Ljava/util/Map;


# direct methods
.method public static getInstance()Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->sAppsIndexerUserInstanceManager:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 2
    .line 3
    if-nez v0, :cond_23

    .line 4
    .line 5
    const-class v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_7
    sget-object v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->sAppsIndexerUserInstanceManager:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 9
    .line 10
    if-nez v1, :cond_1f

    .line 11
    .line 12
    new-instance v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    new-instance v2, Landroid/util/ArrayMap;

    .line 18
    .line 19
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v2, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    sput-object v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->sAppsIndexerUserInstanceManager:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 28
    .line 29
    goto :goto_1f

    .line 30
    :catchall_1d
    move-exception v1

    .line 31
    goto :goto_21

    .line 32
    :cond_1f
    :goto_1f
    monitor-exit v0

    .line 33
    goto :goto_23

    .line 34
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_1d

    .line 35
    throw v1

    .line 36
    :cond_23
    :goto_23
    sget-object v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->sAppsIndexerUserInstanceManager:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 37
    .line 38
    return-object v0
.end method


# virtual methods
.method public final handleUserUnlock(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;)V
    .registers 14

    .line 1
    const-string v0, "Created Apps Indexer instance for user "

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 16
    .line 17
    monitor-enter v1

    .line 18
    :try_start_11
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 19
    .line 20
    check-cast v2, Landroid/util/ArrayMap;

    .line 21
    .line 22
    invoke-virtual {v2, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 27
    .line 28
    if-nez v2, :cond_76

    .line 29
    .line 30
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-interface {v2, p1, p2}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-interface {v2, v3, p2}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    const-string v4, "apps"

    .line 47
    .line 48
    invoke-interface {v2, p1, v4}, Landroid/app/appsearch/AppSearchEnvironment;->getFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    invoke-virtual {v3}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-interface {p1}, Landroid/app/appsearch/AppSearchEnvironment;->createSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    move-object v6, p3

    .line 71
    move-object v7, p4

    .line 72
    invoke-static/range {v3 .. v8}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->createInstance(Landroid/content/Context;Landroid/os/UserHandle;Ljava/io/File;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    new-instance p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda1;

    .line 80
    .line 81
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v2, p1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->startAsync(Ljava/lang/Runnable;)V

    .line 85
    .line 86
    .line 87
    sget-boolean p1, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 88
    .line 89
    if-eqz p1, :cond_6f

    .line 90
    .line 91
    const-string p1, "AppsIndexerUserInstMgr"

    .line 92
    .line 93
    new-instance p3, Ljava/lang/StringBuilder;

    .line 94
    .line 95
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p3

    .line 105
    invoke-static {p1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    goto :goto_6f

    .line 109
    :catchall_6c
    move-exception v0

    .line 110
    move-object p0, v0

    .line 111
    goto :goto_7c

    .line 112
    :cond_6f
    :goto_6f
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 113
    .line 114
    check-cast p0, Landroid/util/ArrayMap;

    .line 115
    .line 116
    invoke-virtual {p0, p2, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    :cond_76
    const/4 p0, 0x1

    .line 120
    invoke-virtual {v2, p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->updateAsync(Z)V

    .line 121
    .line 122
    .line 123
    monitor-exit v1

    .line 124
    return-void

    .line 125
    :goto_7c
    monitor-exit v1
    :try_end_7d
    .catchall {:try_start_11 .. :try_end_7d} :catchall_6c

    .line 126
    throw p0
.end method

.method public final removeInstance(Landroid/os/UserHandle;)V
    .registers 6

    .line 1
    const-string v0, "Failed to shutdown apps indexer for "

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    :try_start_8
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 10
    .line 11
    check-cast v2, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 18
    .line 19
    if-eqz v2, :cond_33

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 22
    .line 23
    check-cast p0, Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_1f

    .line 26
    .line 27
    .line 28
    :try_start_1b
    invoke-virtual {v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->shutdown()V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_21
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 29
    .line 30
    .line 31
    goto :goto_33

    .line 32
    :catchall_1f
    move-exception p0

    .line 33
    goto :goto_35

    .line 34
    :catch_21
    move-exception p0

    .line 35
    :try_start_22
    const-string v2, "AppsIndexerUserInstMgr"

    .line 36
    .line 37
    new-instance v3, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .line 51
    .line 52
    :cond_33
    :goto_33
    monitor-exit v1

    .line 53
    return-void

    .line 54
    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_1f

    .line 55
    throw p0
.end method
