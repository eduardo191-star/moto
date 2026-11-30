.class public Landroid/os/incremental/IIncrementalService$Default;
.super Ljava/lang/Object;
.source "IIncrementalService.java"

# interfaces
.implements Landroid/os/incremental/IIncrementalService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/incremental/IIncrementalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 156
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist configureNativeBinaries(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 7
    .param p1, "storageId"    # I
    .param p2, "apkFullPath"    # Ljava/lang/String;
    .param p3, "libDirRelativePath"    # Ljava/lang/String;
    .param p4, "abi"    # Ljava/lang/String;
    .param p5, "extractNativeLibs"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 132
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist createLinkedStorage(Ljava/lang/String;II)I
    .registers 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "otherStorageId"    # I
    .param p3, "createMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist createStorage(Ljava/lang/String;Landroid/content/pm/DataLoaderParamsParcel;I)I
    .registers 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "params"    # Landroid/content/pm/DataLoaderParamsParcel;
    .param p3, "createMode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 19
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist deleteBindMount(ILjava/lang/String;)I
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "targetFullPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 41
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist deleteStorage(I)V
    .registers 2
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 124
    return-void
.end method

.method public blacklist disallowReadLogs(I)V
    .registers 2
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 128
    return-void
.end method

.method public blacklist getLoadingProgress(I)F
    .registers 3
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 110
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getMetadataById(I[B)[B
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "fileId"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getMetadataByPath(ILjava/lang/String;)[B
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 115
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getMetrics(I)Landroid/os/PersistableBundle;
    .registers 3
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 152
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist isFileFullyLoaded(ILjava/lang/String;)I
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 92
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isFullyLoaded(I)I
    .registers 3
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeBindMount(ILjava/lang/String;Ljava/lang/String;I)I
    .registers 6
    .param p1, "storageId"    # I
    .param p2, "sourcePath"    # Ljava/lang/String;
    .param p3, "targetFullPath"    # Ljava/lang/String;
    .param p4, "bindType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeDirectories(ILjava/lang/String;)I
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeDirectory(ILjava/lang/String;)I
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 46
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeFile(ILjava/lang/String;ILandroid/os/incremental/IncrementalNewFileParams;[B)I
    .registers 7
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "mode"    # I
    .param p4, "params"    # Landroid/os/incremental/IncrementalNewFileParams;
    .param p5, "content"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeFileFromRange(ILjava/lang/String;Ljava/lang/String;JJ)I
    .registers 9
    .param p1, "storageId"    # I
    .param p2, "targetPath"    # Ljava/lang/String;
    .param p3, "sourcePath"    # Ljava/lang/String;
    .param p4, "start"    # J
    .param p6, "end"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 67
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist makeLink(ILjava/lang/String;ILjava/lang/String;)I
    .registers 6
    .param p1, "sourceStorageId"    # I
    .param p2, "sourcePath"    # Ljava/lang/String;
    .param p3, "destStorageId"    # I
    .param p4, "destPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onInstallationComplete(I)V
    .registers 2
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    return-void
.end method

.method public blacklist openStorage(Ljava/lang/String;)I
    .registers 3
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 15
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist registerLoadingProgressListener(ILandroid/os/incremental/IStorageLoadingProgressListener;)Z
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "listener"    # Landroid/os/incremental/IStorageLoadingProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 142
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist startLoading(ILandroid/content/pm/DataLoaderParamsParcel;Landroid/content/pm/IDataLoaderStatusListener;Landroid/os/incremental/StorageHealthCheckParams;Landroid/os/incremental/IStorageHealthListener;[Landroid/os/incremental/PerUidReadTimeouts;)Z
    .registers 8
    .param p1, "storageId"    # I
    .param p2, "params"    # Landroid/content/pm/DataLoaderParamsParcel;
    .param p3, "statusListener"    # Landroid/content/pm/IDataLoaderStatusListener;
    .param p4, "healthCheckParams"    # Landroid/os/incremental/StorageHealthCheckParams;
    .param p5, "healthListener"    # Landroid/os/incremental/IStorageHealthListener;
    .param p6, "perUidReadTimeouts"    # [Landroid/os/incremental/PerUidReadTimeouts;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist unlink(ILjava/lang/String;)I
    .registers 4
    .param p1, "storageId"    # I
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 82
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist unregisterLoadingProgressListener(I)Z
    .registers 3
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 147
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist waitForNativeBinariesExtraction(I)Z
    .registers 3
    .param p1, "storageId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 137
    const/4 v0, 0x0

    return v0
.end method
