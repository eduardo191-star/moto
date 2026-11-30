.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public mFuture:Ljava/util/concurrent/CompletableFuture;

.field public synthetic this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;


# virtual methods
.method public final onBindingDied(Landroid/content/ComponentName;)V
    .registers 4

    .line 1
    const-string p1, "IsolatedStorageServiceM"

    .line 2
    .line 3
    const-string v0, "IsolatedStorageService binding died"

    .line 4
    .line 5
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    iget-object p1, p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 11
    .line 12
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-interface {p1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final onNullBinding(Landroid/content/ComponentName;)V
    .registers 3

    .line 1
    const-string p1, "IsolatedStorageServiceM"

    .line 2
    .line 3
    const-string v0, "IsolatedStorageService null binding"

    .line 4
    .line 5
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->cancel(Z)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5

    .line 1
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    iget-object p1, p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 4
    .line 5
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p2, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 16
    .line 17
    .line 18
    invoke-interface {p1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 1
    const-string p1, "IsolatedStorageServiceM"

    .line 2
    .line 3
    const-string v0, "IsolatedStorageService disconnected"

    .line 4
    .line 5
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    iget-object p1, p1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 11
    .line 12
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-interface {p1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method
