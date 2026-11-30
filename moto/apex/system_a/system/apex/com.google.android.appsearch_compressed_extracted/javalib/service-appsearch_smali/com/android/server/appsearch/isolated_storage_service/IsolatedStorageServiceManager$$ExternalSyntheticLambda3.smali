.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;

.field public synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->$r8$classId:I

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
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_74

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Landroid/os/IBinder;

    .line 14
    .line 15
    const-string v2, "IsolatedStorageServiceM"

    .line 16
    .line 17
    iget-object v3, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 18
    .line 19
    sget v4, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub;->$r8$clinit:I

    .line 20
    .line 21
    const/4 v4, 0x0

    .line 22
    if-nez p0, :cond_19

    .line 23
    .line 24
    move-object v5, v4

    .line 25
    goto :goto_2f

    .line 26
    :cond_19
    const-string v5, "com.android.server.appsearch.isolated_storage_service.IIsolatedStorageService"

    .line 27
    .line 28
    invoke-interface {p0, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    if-eqz v5, :cond_28

    .line 33
    .line 34
    instance-of v6, v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 35
    .line 36
    if-eqz v6, :cond_28

    .line 37
    .line 38
    check-cast v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 39
    .line 40
    goto :goto_2f

    .line 41
    :cond_28
    new-instance v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 42
    .line 43
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object p0, v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 47
    .line 48
    :goto_2f
    iput-object v5, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 49
    .line 50
    iget-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 51
    .line 52
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 53
    .line 54
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 55
    .line 56
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 57
    .line 58
    :try_start_39
    iget-object v3, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 59
    .line 60
    iget-object v3, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageServiceDeathRecipient:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 61
    .line 62
    invoke-interface {p0, v3, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_40} :catch_41

    .line 63
    .line 64
    .line 65
    goto :goto_47

    .line 66
    :catch_41
    move-exception p0

    .line 67
    const-string v1, "failed to register a recipient of died IsolatedStorageService binder"

    .line 68
    .line 69
    invoke-static {v2, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    .line 71
    .line 72
    :goto_47
    const-string p0, "IsolatedStorageService connected"

    .line 73
    .line 74
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    iget-object p0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceConnection;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 78
    .line 79
    invoke-virtual {p0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :pswitch_52
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 86
    .line 87
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 88
    .line 89
    check-cast p0, Ljava/util/concurrent/CompletableFuture;

    .line 90
    .line 91
    iget-object v2, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 92
    .line 93
    monitor-enter v2

    .line 94
    const/4 v3, 0x3

    .line 95
    const/4 v4, 0x1

    .line 96
    :try_start_5f
    invoke-virtual {v0, v1, v3, v4, v4}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V
    :try_end_62
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5f .. :try_end_62} :catch_6b
    .catchall {:try_start_5f .. :try_end_62} :catchall_69

    .line 97
    .line 98
    .line 99
    :try_start_62
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 100
    .line 101
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    monitor-exit v2

    .line 105
    goto :goto_70

    .line 106
    :catchall_69
    move-exception p0

    .line 107
    goto :goto_71

    .line 108
    :catch_6b
    move-exception v0

    .line 109
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 110
    .line 111
    .line 112
    monitor-exit v2

    .line 113
    :goto_70
    return-void

    .line 114
    :goto_71
    monitor-exit v2
    :try_end_72
    .catchall {:try_start_62 .. :try_end_72} :catchall_69

    .line 115
    throw p0

    .line 116
    nop

    .line 117
    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_52
    .end packed-switch
.end method
