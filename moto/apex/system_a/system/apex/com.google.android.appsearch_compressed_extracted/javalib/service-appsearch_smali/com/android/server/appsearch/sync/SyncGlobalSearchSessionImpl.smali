.class public final Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;
.super Lcom/android/server/appsearch/sync/SyncAppSearchBase;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public mAppSearchManager:Landroid/app/appsearch/AppSearchManager;

.field public volatile mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;


# virtual methods
.method public final close()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mSessionLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;

    .line 5
    .line 6
    if-eqz v1, :cond_f

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/appsearch/GlobalSearchSession;->close()V

    .line 11
    .line 12
    .line 13
    goto :goto_f

    .line 14
    :catchall_d
    move-exception p0

    .line 15
    goto :goto_11

    .line 16
    :cond_f
    :goto_f
    monitor-exit v0

    .line 17
    return-void

    .line 18
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    .line 19
    throw p0
.end method

.method public final search(Landroid/app/appsearch/SearchSpec;)Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;
    .registers 5

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mSessionLock:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    :try_start_8
    iget-object v2, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;

    .line 10
    .line 11
    if-eqz v2, :cond_10

    .line 12
    .line 13
    monitor-exit v1

    .line 14
    goto :goto_23

    .line 15
    :catchall_e
    move-exception p0

    .line 16
    goto :goto_31

    .line 17
    :cond_10
    new-instance v2, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl$$ExternalSyntheticLambda0;

    .line 18
    .line 19
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p0, v2, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchResultOperation(Ljava/util/function/Consumer;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Landroid/app/appsearch/GlobalSearchSession;

    .line 32
    .line 33
    iput-object v2, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;

    .line 34
    .line 35
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_e

    .line 36
    :goto_23
    new-instance v1, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;

    .line 37
    .line 38
    iget-object v2, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mGlobalSession:Landroid/app/appsearch/GlobalSearchSession;

    .line 39
    .line 40
    invoke-virtual {v2, v0, p1}, Landroid/app/appsearch/GlobalSearchSession;->search(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchResults;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 45
    .line 46
    invoke-direct {v1, p1, p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;-><init>(Landroid/app/appsearch/SearchResults;Ljava/util/concurrent/Executor;)V

    .line 47
    .line 48
    .line 49
    return-object v1

    .line 50
    :goto_31
    :try_start_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_e

    .line 51
    throw p0
.end method
