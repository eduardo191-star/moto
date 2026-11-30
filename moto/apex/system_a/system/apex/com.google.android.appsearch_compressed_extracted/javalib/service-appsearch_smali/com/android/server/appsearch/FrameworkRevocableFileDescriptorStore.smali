.class public final Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public mContext:Landroid/content/Context;

.field public mLock:Ljava/lang/Object;

.field public mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

.field public mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;


# virtual methods
.method public final checkBlobStoreLimit(Ljava/lang/String;)V
    .registers 6

    .line 1
    const-string v0, "Package \""

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_5
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v2, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    check-cast v2, Ljava/util/List;

    .line 15
    .line 16
    if-eqz v2, :cond_18

    .line 17
    .line 18
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    goto :goto_19

    .line 23
    :catchall_16
    move-exception p0

    .line 24
    goto :goto_5e

    .line 25
    :cond_18
    const/4 v2, 0x0

    .line 26
    :goto_19
    iget-object v3, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 27
    .line 28
    check-cast v3, Landroid/util/ArrayMap;

    .line 29
    .line 30
    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    check-cast v3, Ljava/util/Map;

    .line 35
    .line 36
    if-eqz v3, :cond_2a

    .line 37
    .line 38
    invoke-interface {v3}, Ljava/util/Map;->size()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    add-int/2addr v2, v3

    .line 43
    :cond_2a
    iget-object v3, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 44
    .line 45
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 46
    .line 47
    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxOpenBlobCount()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-ge v2, v3, :cond_36

    .line 52
    .line 53
    monitor-exit v1

    .line 54
    return-void

    .line 55
    :cond_36
    new-instance v2, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 56
    .line 57
    new-instance v3, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p1, "\" exceeded limit of "

    .line 66
    .line 67
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 71
    .line 72
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 73
    .line 74
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxOpenBlobCount()I

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    const-string p0, " opened file descriptors. Some file descriptors must be closed to open additional ones."

    .line 82
    .line 83
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    const/4 p1, 0x5

    .line 91
    invoke-direct {v2, p1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v2

    .line 95
    :goto_5e
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_5 .. :try_end_5f} :catchall_16

    .line 96
    throw p0
.end method

.method public final getOpenedRevocableFileDescriptorForWrite(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)Landroid/os/ParcelFileDescriptor;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Ljava/util/Map;

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    if-nez p0, :cond_14

    .line 16
    .line 17
    monitor-exit v0

    .line 18
    return-object p1

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    goto :goto_3b

    .line 21
    :cond_14
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 26
    .line 27
    if-nez v1, :cond_1e

    .line 28
    .line 29
    monitor-exit v0

    .line 30
    return-object p1

    .line 31
    :cond_1e
    iget-object v2, v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mOuter:Landroid/os/ParcelFileDescriptor;

    .line 32
    .line 33
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {v2}, Ljava/io/FileDescriptor;->valid()Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_37

    .line 42
    .line 43
    const/4 v2, 0x1

    .line 44
    iput-boolean v2, v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 45
    .line 46
    iget-object v1, v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 47
    .line 48
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 49
    .line 50
    .line 51
    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    monitor-exit v0

    .line 55
    return-object p1

    .line 56
    :cond_37
    iget-object p0, v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mOuter:Landroid/os/ParcelFileDescriptor;

    .line 57
    .line 58
    monitor-exit v0

    .line 59
    return-object p0

    .line 60
    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_12

    .line 61
    throw p0
.end method

.method public final revokeAll()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    new-instance v1, Landroid/util/ArraySet;

    .line 5
    .line 6
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v2, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 15
    .line 16
    .line 17
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 18
    .line 19
    check-cast v2, Landroid/util/ArrayMap;

    .line 20
    .line 21
    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_31

    .line 37
    .line 38
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    check-cast v2, Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeForPackage(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1f

    .line 48
    :catchall_2f
    move-exception p0

    .line 49
    goto :goto_33

    .line 50
    :cond_31
    monitor-exit v0

    .line 51
    return-void

    .line 52
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_2f

    .line 53
    throw p0
.end method

.method public final revokeFdForWrite(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/Map;

    .line 13
    .line 14
    if-nez v1, :cond_13

    .line 15
    .line 16
    monitor-exit v0

    .line 17
    return-void

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    goto :goto_34

    .line 20
    :cond_13
    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    check-cast p2, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 25
    .line 26
    if-nez p2, :cond_1d

    .line 27
    .line 28
    monitor-exit v0

    .line 29
    return-void

    .line 30
    :cond_1d
    const/4 v2, 0x1

    .line 31
    iput-boolean v2, p2, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 32
    .line 33
    iget-object p2, p2, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 34
    .line 35
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 36
    .line 37
    .line 38
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    if-eqz p2, :cond_32

    .line 43
    .line 44
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 45
    .line 46
    check-cast p0, Landroid/util/ArrayMap;

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    :cond_32
    monitor-exit v0

    .line 52
    return-void

    .line 53
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_11

    .line 54
    throw p0
.end method

.method public final revokeForPackage(Ljava/lang/String;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/List;

    .line 13
    .line 14
    const/4 v2, 0x1

    .line 15
    if-eqz v1, :cond_29

    .line 16
    .line 17
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    sub-int/2addr v3, v2

    .line 22
    :goto_15
    if-ltz v3, :cond_29

    .line 23
    .line 24
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    check-cast v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 29
    .line 30
    iput-boolean v2, v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 31
    .line 32
    iget-object v4, v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 33
    .line 34
    invoke-static {v4}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 35
    .line 36
    .line 37
    add-int/lit8 v3, v3, -0x1

    .line 38
    .line 39
    goto :goto_15

    .line 40
    :catchall_27
    move-exception p0

    .line 41
    goto :goto_53

    .line 42
    :cond_29
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 43
    .line 44
    check-cast p0, Landroid/util/ArrayMap;

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    check-cast p0, Ljava/util/Map;

    .line 51
    .line 52
    if-eqz p0, :cond_51

    .line 53
    .line 54
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    :goto_3d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eqz p1, :cond_51

    .line 67
    .line 68
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    check-cast p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 73
    .line 74
    iput-boolean v2, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 75
    .line 76
    iget-object p1, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 77
    .line 78
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 79
    .line 80
    .line 81
    goto :goto_3d

    .line 82
    :cond_51
    monitor-exit v0

    .line 83
    return-void

    .line 84
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_27

    .line 85
    throw p0
.end method

.method public final wrapToRevocableFileDescriptor(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;
    .registers 10

    .line 1
    new-instance v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 6
    .line 7
    .line 8
    move-result-object p3

    .line 9
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v2, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;

    .line 13
    .line 14
    invoke-direct {v2, v0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;-><init>(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 18
    .line 19
    const-class p3, Landroid/os/storage/StorageManager;

    .line 20
    .line 21
    invoke-virtual {v1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p3

    .line 25
    check-cast p3, Landroid/os/storage/StorageManager;

    .line 26
    .line 27
    sget-object v1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sLock:Ljava/lang/Object;

    .line 28
    .line 29
    monitor-enter v1

    .line 30
    :try_start_1d
    sget-object v3, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sRevocableFdHandler:Landroid/os/Handler;

    .line 31
    .line 32
    if-eqz v3, :cond_28

    .line 33
    .line 34
    sget-object v3, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sRevocableFdHandler:Landroid/os/Handler;

    .line 35
    .line 36
    monitor-exit v1

    .line 37
    goto :goto_40

    .line 38
    :catchall_25
    move-exception p0

    .line 39
    goto/16 :goto_dd

    .line 40
    .line 41
    :cond_28
    new-instance v3, Landroid/os/HandlerThread;

    .line 42
    .line 43
    const-string v4, "AppSearchBlobCloseListener"

    .line 44
    .line 45
    invoke-direct {v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 49
    .line 50
    .line 51
    new-instance v4, Landroid/os/Handler;

    .line 52
    .line 53
    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-direct {v4, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 58
    .line 59
    .line 60
    sput-object v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sRevocableFdHandler:Landroid/os/Handler;

    .line 61
    .line 62
    sget-object v3, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->sRevocableFdHandler:Landroid/os/Handler;

    .line 63
    .line 64
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_1d .. :try_end_40} :catchall_25

    .line 65
    :goto_40
    const/high16 v1, 0x30000000

    .line 66
    .line 67
    invoke-virtual {p3, v1, v2, v3}, Landroid/os/storage/StorageManager;->openProxyFileDescriptor(ILandroid/os/ProxyFileDescriptorCallback;Landroid/os/Handler;)Landroid/os/ParcelFileDescriptor;

    .line 68
    .line 69
    .line 70
    move-result-object p3

    .line 71
    iput-object p3, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mOuter:Landroid/os/ParcelFileDescriptor;

    .line 72
    .line 73
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 74
    .line 75
    .line 76
    const/high16 v2, 0x10000000

    .line 77
    .line 78
    if-eq p4, v2, :cond_71

    .line 79
    .line 80
    if-ne p4, v1, :cond_65

    .line 81
    .line 82
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;

    .line 86
    .line 87
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    iput-object p0, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 91
    .line 92
    iput-object p1, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 93
    .line 94
    iput-object p2, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$2:Landroid/app/appsearch/AppSearchBlobHandle;

    .line 95
    .line 96
    iput-object v0, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 97
    .line 98
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 99
    .line 100
    .line 101
    goto :goto_7f

    .line 102
    :cond_65
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 103
    .line 104
    const-string p1, "Cannot support the AppSearchRevocableFileDescriptor mode: "

    .line 105
    .line 106
    invoke-static {p1, p4}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw p0

    .line 114
    :cond_71
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;

    .line 115
    .line 116
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    iput-object p0, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 120
    .line 121
    iput-object p1, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    .line 122
    .line 123
    iput-object v0, v3, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 124
    .line 125
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 126
    .line 127
    .line 128
    :goto_7f
    iput-object v3, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mOnCloseListener:Landroid/os/ParcelFileDescriptor$OnCloseListener;

    .line 129
    .line 130
    const-string v3, "Cannot support the AppSearchRevocableFileDescriptor mode: "

    .line 131
    .line 132
    iget-object v4, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 133
    .line 134
    monitor-enter v4

    .line 135
    if-eq p4, v2, :cond_be

    .line 136
    .line 137
    if-ne p4, v1, :cond_ac

    .line 138
    .line 139
    :try_start_8a
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    iget-object p4, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 143
    .line 144
    check-cast p4, Landroid/util/ArrayMap;

    .line 145
    .line 146
    invoke-virtual {p4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object p4

    .line 150
    check-cast p4, Ljava/util/Map;

    .line 151
    .line 152
    if-nez p4, :cond_a8

    .line 153
    .line 154
    new-instance p4, Landroid/util/ArrayMap;

    .line 155
    .line 156
    invoke-direct {p4}, Landroid/util/ArrayMap;-><init>()V

    .line 157
    .line 158
    .line 159
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 160
    .line 161
    check-cast p0, Landroid/util/ArrayMap;

    .line 162
    .line 163
    invoke-virtual {p0, p1, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    goto :goto_a8

    .line 167
    :catchall_a6
    move-exception p0

    .line 168
    goto :goto_db

    .line 169
    :cond_a8
    :goto_a8
    invoke-interface {p4, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    goto :goto_d9

    .line 173
    :cond_ac
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 174
    .line 175
    new-instance p1, Ljava/lang/StringBuilder;

    .line 176
    .line 177
    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object p1

    .line 187
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    throw p0

    .line 191
    :cond_be
    iget-object p2, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 192
    .line 193
    check-cast p2, Landroid/util/ArrayMap;

    .line 194
    .line 195
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object p2

    .line 199
    check-cast p2, Ljava/util/List;

    .line 200
    .line 201
    if-nez p2, :cond_d6

    .line 202
    .line 203
    new-instance p2, Ljava/util/ArrayList;

    .line 204
    .line 205
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 206
    .line 207
    .line 208
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 209
    .line 210
    check-cast p0, Landroid/util/ArrayMap;

    .line 211
    .line 212
    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    :cond_d6
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    :goto_d9
    monitor-exit v4

    .line 219
    return-object p3

    .line 220
    :goto_db
    monitor-exit v4
    :try_end_dc
    .catchall {:try_start_8a .. :try_end_dc} :catchall_a6

    .line 221
    throw p0

    .line 222
    :goto_dd
    :try_start_dd
    monitor-exit v1
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_25

    .line 223
    throw p0
.end method
