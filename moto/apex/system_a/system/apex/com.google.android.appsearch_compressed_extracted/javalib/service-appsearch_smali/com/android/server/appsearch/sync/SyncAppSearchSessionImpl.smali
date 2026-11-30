.class public final Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;
.super Lcom/android/server/appsearch/sync/SyncAppSearchBase;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/sync/SyncAppSearchSession;


# instance fields
.field public final mAppSearchManager:Landroid/app/appsearch/AppSearchManager;

.field public final mSearchContext:Landroid/app/appsearch/AppSearchManager$SearchContext;

.field public volatile mSession:Landroid/app/appsearch/AppSearchSession;


# direct methods
.method public constructor <init>(Landroid/app/appsearch/AppSearchManager;Landroid/app/appsearch/AppSearchManager$SearchContext;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 1
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0, p3}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;-><init>(Ljava/util/concurrent/Executor;)V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mAppSearchManager:Landroid/app/appsearch/AppSearchManager;

    .line 8
    .line 9
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    iput-object p2, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSearchContext:Landroid/app/appsearch/AppSearchManager$SearchContext;

    .line 13
    .line 14
    return-void
.end method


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
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 5
    .line 6
    if-eqz v1, :cond_f

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSession;->close()V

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

.method public final ensureSessionInitializedLocked()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mSessionLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 5
    .line 6
    if-eqz v1, :cond_b

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :catchall_9
    move-exception p0

    .line 11
    goto :goto_1f

    .line 12
    :cond_b
    new-instance v1, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda2;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object p0, v1, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchResultOperation(Ljava/util/function/Consumer;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Landroid/app/appsearch/AppSearchSession;

    .line 27
    .line 28
    iput-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 29
    .line 30
    monitor-exit v0

    .line 31
    return-void

    .line 32
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_9

    .line 33
    throw p0
.end method

.method public final setSchema(Landroid/app/appsearch/SetSchemaRequest;)Landroid/app/appsearch/SetSchemaResponse;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->ensureSessionInitializedLocked()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iput-object p0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 14
    .line 15
    iput-object p1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchResultOperation(Ljava/util/function/Consumer;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Landroid/app/appsearch/SetSchemaResponse;

    .line 25
    .line 26
    return-object p0
.end method
