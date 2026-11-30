.class public final Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;
.super Landroid/os/ProxyFileDescriptorCallback;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/ProxyFileDescriptorCallback;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final checkRevoked()V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 2
    .line 3
    iget-boolean p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 4
    .line 5
    if-nez p0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance p0, Landroid/system/ErrnoException;

    .line 9
    .line 10
    const-string v0, "TAG"

    .line 11
    .line 12
    sget v1, Landroid/system/OsConstants;->EPERM:I

    .line 13
    .line 14
    invoke-direct {p0, v0, v1}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public final onFsync()V
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->checkRevoked()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 7
    .line 8
    invoke-static {p0}, Landroid/system/Os;->fsync(Ljava/io/FileDescriptor;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final onGetSize()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->checkRevoked()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 7
    .line 8
    invoke-static {p0}, Landroid/system/Os;->fstat(Ljava/io/FileDescriptor;)Landroid/system/StructStat;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    iget-wide v0, p0, Landroid/system/StructStat;->st_size:J

    .line 13
    .line 14
    return-wide v0
.end method

.method public final onRead(JI[B)I
    .registers 12

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->checkRevoked()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    move v3, v0

    .line 6
    :goto_5
    if-ge v3, p3, :cond_21

    .line 7
    .line 8
    :try_start_7
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 9
    .line 10
    iget-object v1, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;
    :try_end_b
    .catch Ljava/io/InterruptedIOException; {:try_start_7 .. :try_end_b} :catch_19

    .line 11
    .line 12
    sub-int v4, p3, v3

    .line 13
    .line 14
    int-to-long v5, v3

    .line 15
    add-long/2addr v5, p1

    .line 16
    move-object v2, p4

    .line 17
    :try_start_10
    invoke-static/range {v1 .. v6}, Landroid/system/Os;->pread(Ljava/io/FileDescriptor;[BIIJ)I

    .line 18
    .line 19
    .line 20
    move-result p0
    :try_end_14
    .catch Ljava/io/InterruptedIOException; {:try_start_10 .. :try_end_14} :catch_16

    .line 21
    add-int/2addr v3, p0

    .line 22
    goto :goto_21

    .line 23
    :catch_16
    move-exception v0

    .line 24
    :goto_17
    move-object p4, v0

    .line 25
    goto :goto_1c

    .line 26
    :catch_19
    move-exception v0

    .line 27
    move-object v2, p4

    .line 28
    goto :goto_17

    .line 29
    :goto_1c
    iget p4, p4, Ljava/io/InterruptedIOException;->bytesTransferred:I

    .line 30
    .line 31
    add-int/2addr v3, p4

    .line 32
    move-object p4, v2

    .line 33
    goto :goto_5

    .line 34
    :cond_21
    :goto_21
    return v3
.end method

.method public final onRelease()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mRevoked:Z

    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 7
    .line 8
    iget-object v0, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;

    .line 9
    .line 10
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 14
    .line 15
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mOnCloseListener:Landroid/os/ParcelFileDescriptor$OnCloseListener;

    .line 16
    .line 17
    if-eqz p0, :cond_16

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    invoke-interface {p0, v0}, Landroid/os/ParcelFileDescriptor$OnCloseListener;->onClose(Ljava/io/IOException;)V

    .line 21
    .line 22
    .line 23
    :cond_16
    return-void
.end method

.method public final onWrite(JI[B)I
    .registers 12

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->checkRevoked()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    move v3, v0

    .line 6
    :goto_5
    if-ge v3, p3, :cond_21

    .line 7
    .line 8
    :try_start_7
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor$1;->this$0:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;

    .line 9
    .line 10
    iget-object v1, v0, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptor;->mInner:Ljava/io/FileDescriptor;
    :try_end_b
    .catch Ljava/io/InterruptedIOException; {:try_start_7 .. :try_end_b} :catch_19

    .line 11
    .line 12
    sub-int v4, p3, v3

    .line 13
    .line 14
    int-to-long v5, v3

    .line 15
    add-long/2addr v5, p1

    .line 16
    move-object v2, p4

    .line 17
    :try_start_10
    invoke-static/range {v1 .. v6}, Landroid/system/Os;->pwrite(Ljava/io/FileDescriptor;[BIIJ)I

    .line 18
    .line 19
    .line 20
    move-result p0
    :try_end_14
    .catch Ljava/io/InterruptedIOException; {:try_start_10 .. :try_end_14} :catch_16

    .line 21
    add-int/2addr v3, p0

    .line 22
    goto :goto_21

    .line 23
    :catch_16
    move-exception v0

    .line 24
    :goto_17
    move-object p4, v0

    .line 25
    goto :goto_1c

    .line 26
    :catch_19
    move-exception v0

    .line 27
    move-object v2, p4

    .line 28
    goto :goto_17

    .line 29
    :goto_1c
    iget p4, p4, Ljava/io/InterruptedIOException;->bytesTransferred:I

    .line 30
    .line 31
    add-int/2addr v3, p4

    .line 32
    move-object p4, v2

    .line 33
    goto :goto_5

    .line 34
    :cond_21
    :goto_21
    return v3
.end method
