.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Ljava/util/concurrent/CompletableFuture;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/CompletableFuture;

    .line 6
    .line 7
    iget-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 8
    .line 9
    monitor-enter v2

    .line 10
    :try_start_9
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getOrCreateVmIcingInstanceLocked(Landroid/os/UserHandle;)Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 11
    .line 12
    .line 13
    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_14
    .catchall {:try_start_9 .. :try_end_d} :catchall_12

    .line 14
    :try_start_d
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    monitor-exit v2

    .line 18
    return-void

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    goto :goto_1a

    .line 21
    :catch_14
    move-exception v0

    .line 22
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 23
    .line 24
    .line 25
    monitor-exit v2

    .line 26
    return-void

    .line 27
    :goto_1a
    monitor-exit v2
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_12

    .line 28
    throw p0
.end method
