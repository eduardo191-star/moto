.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_32

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 11
    .line 12
    monitor-enter v0

    .line 13
    :try_start_c
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    iput-object v2, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 17
    .line 18
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_19

    .line 19
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->cancel(Z)Z

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :catchall_19
    move-exception p0

    .line 27
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    .line 28
    throw p0

    .line 29
    :pswitch_1c
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 30
    .line 31
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 32
    .line 33
    monitor-enter v0

    .line 34
    :try_start_21
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    iput-object v2, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 38
    .line 39
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_2e

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 41
    .line 42
    const/4 v0, 0x1

    .line 43
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->cancel(Z)Z

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :catchall_2e
    move-exception p0

    .line 48
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    .line 49
    throw p0

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method
