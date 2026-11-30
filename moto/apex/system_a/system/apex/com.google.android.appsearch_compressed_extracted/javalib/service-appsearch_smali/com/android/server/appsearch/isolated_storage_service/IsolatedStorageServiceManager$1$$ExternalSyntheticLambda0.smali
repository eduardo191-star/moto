.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;

.field public synthetic f$1:Landroid/os/IBinder;

.field public synthetic f$2:Ljava/util/function/Consumer;

.field public synthetic f$3:Landroid/content/Context;


# virtual methods
.method public final run()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$1$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    .line 8
    .line 9
    const-string v3, "IsolatedStorageServiceM"

    .line 10
    .line 11
    :try_start_a
    sget v4, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub;->$r8$clinit:I

    .line 12
    .line 13
    const/4 v4, 0x0

    .line 14
    if-nez v1, :cond_11

    .line 15
    .line 16
    move-object v5, v4

    .line 17
    goto :goto_27

    .line 18
    :cond_11
    const-string v5, "com.android.server.appsearch.isolated_storage_service.IIsolatedStorageService"

    .line 19
    .line 20
    invoke-interface {v1, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 21
    .line 22
    .line 23
    move-result-object v5

    .line 24
    if-eqz v5, :cond_20

    .line 25
    .line 26
    instance-of v6, v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 27
    .line 28
    if-eqz v6, :cond_20

    .line 29
    .line 30
    check-cast v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 31
    .line 32
    goto :goto_27

    .line 33
    :cond_20
    new-instance v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 34
    .line 35
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v1, v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 39
    .line 40
    :goto_27
    check-cast v5, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 41
    .line 42
    invoke-virtual {v5}, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->deleteVm()Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-eqz v1, :cond_3a

    .line 47
    .line 48
    const-string v1, "Deleted the VM"

    .line 49
    .line 50
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    invoke-interface {v2, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    goto :goto_45

    .line 57
    :catch_38
    move-exception v1

    .line 58
    goto :goto_40

    .line 59
    :cond_3a
    const-string v1, "VM not deleted"

    .line 60
    .line 61
    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3f} :catch_38

    .line 62
    .line 63
    .line 64
    goto :goto_45

    .line 65
    :goto_40
    const-string v2, "Unable to delete VM"

    .line 66
    .line 67
    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .line 69
    .line 70
    :goto_45
    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 71
    .line 72
    .line 73
    return-void
.end method
