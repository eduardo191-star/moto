.class public final synthetic Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/ParcelFileDescriptor$OnCloseListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Landroid/app/appsearch/AppSearchBlobHandle;

.field public synthetic f$3:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;


# virtual methods
.method public final onClose(Ljava/io/IOException;)V
    .registers 7

    .line 1
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$2:Landroid/app/appsearch/AppSearchBlobHandle;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 8
    .line 9
    iget-object v2, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 10
    .line 11
    monitor-enter v2

    .line 12
    :try_start_b
    iget-object v3, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 13
    .line 14
    check-cast v3, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    check-cast v3, Ljava/util/Map;

    .line 21
    .line 22
    if-eqz v3, :cond_3a

    .line 23
    .line 24
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    check-cast v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_2b

    .line 29
    .line 30
    if-ne v4, p0, :cond_2d

    .line 31
    .line 32
    :try_start_1f
    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x1

    .line 36
    iput-boolean p0, v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 37
    .line 38
    iget-object p0, v4, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 39
    .line 40
    invoke-static {p0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_2a} :catch_2d
    .catchall {:try_start_1f .. :try_end_2a} :catchall_2b

    .line 41
    .line 42
    .line 43
    goto :goto_2d

    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto :goto_3c

    .line 46
    :catch_2d
    :cond_2d
    :goto_2d
    :try_start_2d
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    if-eqz p0, :cond_3a

    .line 51
    .line 52
    iget-object p0, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForWriteLocked:Ljava/util/Map;

    .line 53
    .line 54
    check-cast p0, Landroid/util/ArrayMap;

    .line 55
    .line 56
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    :cond_3a
    monitor-exit v2

    .line 60
    return-void

    .line 61
    :goto_3c
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_2d .. :try_end_3d} :catchall_2b

    .line 62
    throw p0
.end method
