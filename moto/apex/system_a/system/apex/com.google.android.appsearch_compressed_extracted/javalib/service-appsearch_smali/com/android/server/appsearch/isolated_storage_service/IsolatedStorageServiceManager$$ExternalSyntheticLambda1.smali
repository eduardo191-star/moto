.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/system/virtualmachine/VirtualMachine$VsockConnectionProvider;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;


# virtual methods
.method public final addConnection()Landroid/os/ParcelFileDescriptor;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->getVmConnectionLocked()Landroid/os/ParcelFileDescriptor;

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_9} :catch_a

    .line 10
    return-object p0

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "IsolatedStorageServiceM"

    .line 13
    .line 14
    const-string v1, "Unable to get vm connection"

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    new-instance v0, Ljava/lang/RuntimeException;

    .line 20
    .line 21
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 22
    .line 23
    .line 24
    throw v0
.end method
