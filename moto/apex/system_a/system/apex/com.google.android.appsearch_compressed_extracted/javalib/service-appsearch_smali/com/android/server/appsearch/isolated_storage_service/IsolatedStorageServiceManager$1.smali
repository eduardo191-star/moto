.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public synthetic val$context:Landroid/content/Context;

.field public synthetic val$executorService:Ljava/util/concurrent/ExecutorService;

.field public synthetic val$onSuccess:Ljava/util/function/Consumer;


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    .line 1
    iget-object p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$executorService:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$onSuccess:Ljava/util/function/Consumer;

    .line 4
    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;->val$context:Landroid/content/Context;

    .line 6
    .line 7
    new-instance v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object p0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;

    .line 13
    .line 14
    iput-object p2, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    .line 15
    .line 16
    iput-object v0, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    .line 17
    .line 18
    iput-object v1, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    .line 1
    return-void
.end method
