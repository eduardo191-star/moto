.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/indexer/IndexerLocalService;


# virtual methods
.method public final doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->getInstance()Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget-object p2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 12
    .line 13
    monitor-enter p2

    .line 14
    :try_start_d
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 15
    .line 16
    check-cast p0, Landroid/util/ArrayMap;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 23
    .line 24
    if-eqz p0, :cond_20

    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->updateAsync(Z)V

    .line 28
    .line 29
    .line 30
    goto :goto_20

    .line 31
    :catchall_1e
    move-exception p0

    .line 32
    goto :goto_22

    .line 33
    :cond_20
    :goto_20
    monitor-exit p2

    .line 34
    return-void

    .line 35
    :goto_22
    monitor-exit p2
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_1e

    .line 36
    throw p0
.end method
