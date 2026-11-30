.class public final synthetic Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/ParcelFileDescriptor$OnCloseListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;


# virtual methods
.method public final onClose(Ljava/io/IOException;)V
    .registers 5

    .line 1
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/RevocableFileDescriptorStore$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 6
    .line 7
    iget-object v1, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mLock:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v1

    .line 10
    :try_start_9
    iget-object v2, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 11
    .line 12
    check-cast v2, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    check-cast v2, Ljava/util/List;

    .line 19
    .line 20
    if-eqz v2, :cond_28

    .line 21
    .line 22
    invoke-interface {v2, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_28

    .line 30
    .line 31
    iget-object p0, p1, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->mSentRevocableFileDescriptorsForReadLocked:Ljava/util/Map;

    .line 32
    .line 33
    check-cast p0, Landroid/util/ArrayMap;

    .line 34
    .line 35
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    goto :goto_28

    .line 39
    :catchall_26
    move-exception p0

    .line 40
    goto :goto_2a

    .line 41
    :cond_28
    :goto_28
    monitor-exit v1

    .line 42
    return-void

    .line 43
    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_26

    .line 44
    throw p0
.end method
