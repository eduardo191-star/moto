.class public abstract Lcom/android/server/appsearch/AppSearchComponentFactory;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static volatile sConfigInstance:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public static volatile sIndexerJobHandlerInstance:Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;


# direct methods
.method public static getConfigInstance(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/ServiceAppSearchConfig;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sConfigInstance:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 2
    .line 3
    if-nez v0, :cond_31

    .line 4
    .line 5
    const-class v1, Lcom/android/server/appsearch/AppSearchComponentFactory;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_7
    sget-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sConfigInstance:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 9
    .line 10
    if-nez v0, :cond_2d

    .line 11
    .line 12
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    sget-object v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->sConfig:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 16
    .line 17
    if-nez v0, :cond_26

    .line 18
    .line 19
    const-class v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 20
    .line 21
    monitor-enter v0
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_2b

    .line 22
    :try_start_15
    sget-object v2, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->sConfig:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 23
    .line 24
    if-nez v2, :cond_22

    .line 25
    .line 26
    invoke-static {p0, p1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->create(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    sput-object p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->sConfig:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 31
    .line 32
    goto :goto_22

    .line 33
    :catchall_20
    move-exception p0

    .line 34
    goto :goto_24

    .line 35
    :cond_22
    :goto_22
    monitor-exit v0

    .line 36
    goto :goto_26

    .line 37
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_15 .. :try_end_25} :catchall_20

    .line 38
    :try_start_25
    throw p0

    .line 39
    :cond_26
    :goto_26
    sget-object v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->sConfig:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 40
    .line 41
    sput-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sConfigInstance:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 42
    .line 43
    goto :goto_2d

    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit v1

    .line 47
    return-object v0

    .line 48
    :goto_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_2b

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object v0
.end method

.method public static getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sIndexerJobHandlerInstance:Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 2
    .line 3
    if-nez v0, :cond_19

    .line 4
    .line 5
    const-class v1, Lcom/android/server/appsearch/AppSearchComponentFactory;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_7
    sget-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sIndexerJobHandlerInstance:Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 9
    .line 10
    if-nez v0, :cond_15

    .line 11
    .line 12
    new-instance v0, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sIndexerJobHandlerInstance:Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 18
    .line 19
    goto :goto_15

    .line 20
    :catchall_13
    move-exception v0

    .line 21
    goto :goto_17

    .line 22
    :cond_15
    :goto_15
    monitor-exit v1

    .line 23
    return-object v0

    .line 24
    :goto_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_13

    .line 25
    throw v0

    .line 26
    :cond_19
    return-object v0
.end method

.method public static setConfigInstanceForTest(Lcom/android/server/appsearch/ServiceAppSearchConfig;)V
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/AppSearchComponentFactory;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sput-object p0, Lcom/android/server/appsearch/AppSearchComponentFactory;->sConfigInstance:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    return-void

    .line 8
    :catchall_7
    move-exception p0

    .line 9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    .line 10
    throw p0
.end method
