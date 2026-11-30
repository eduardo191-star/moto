.class public Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;
.super Ljava/lang/Object;
.source "DelayedDiskWrite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;,
        Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;
    }
.end annotation


# instance fields
.field private final mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

.field private mDiskWriteHandler:Landroid/os/Handler;

.field private mDiskWriteHandlerThread:Landroid/os/HandlerThread;

.field private mWriteSequence:I


# direct methods
.method static bridge synthetic -$$Nest$mdoWrite(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->doWrite(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 45
    new-instance v0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;-><init>()V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;-><init>(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    .line 50
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    return-void
.end method

.method private doWrite(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V
    .registers 8

    .line 116
    const-string v0, "Error writing data file "

    const/4 v1, 0x0

    if-eqz p3, :cond_1a

    .line 119
    :try_start_5
    new-instance p3, Ljava/io/DataOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p3, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_14} :catch_18
    .catchall {:try_start_5 .. :try_end_14} :catchall_15

    goto :goto_1b

    :catchall_15
    move-exception p1

    move-object p3, v1

    goto :goto_6f

    :catch_18
    move-object p3, v1

    goto :goto_40

    :cond_1a
    move-object p3, v1

    .line 122
    :goto_1b
    :try_start_1b
    invoke-interface {p2, p3}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;->onWriteCalled(Ljava/io/DataOutputStream;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_40
    .catchall {:try_start_1b .. :try_end_1e} :catchall_3e

    if-eqz p3, :cond_23

    .line 128
    :try_start_20
    invoke-virtual {p3}, Ljava/io/DataOutputStream;->close()V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_23} :catch_23

    .line 133
    :catch_23
    :cond_23
    monitor-enter p0

    .line 134
    :try_start_24
    iget p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    if-nez p1, :cond_3a

    .line 135
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;->quitHandlerThread(Landroid/os/HandlerThread;)V

    .line 136
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    .line 137
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandler:Landroid/os/Handler;

    goto :goto_3a

    :catchall_38
    move-exception p1

    goto :goto_3c

    .line 139
    :cond_3a
    :goto_3a
    monitor-exit p0

    goto :goto_6c

    :goto_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_24 .. :try_end_3d} :catchall_38

    throw p1

    :catchall_3e
    move-exception p1

    goto :goto_6f

    .line 124
    :catch_40
    :goto_40
    :try_start_40
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->loge(Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_40 .. :try_end_4f} :catchall_3e

    if-eqz p3, :cond_54

    .line 128
    :try_start_51
    invoke-virtual {p3}, Ljava/io/DataOutputStream;->close()V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_54} :catch_54

    .line 133
    :catch_54
    :cond_54
    monitor-enter p0

    .line 134
    :try_start_55
    iget p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    if-nez p1, :cond_6b

    .line 135
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;->quitHandlerThread(Landroid/os/HandlerThread;)V

    .line 136
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    .line 137
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandler:Landroid/os/Handler;

    goto :goto_6b

    :catchall_69
    move-exception p1

    goto :goto_6d

    .line 139
    :cond_6b
    :goto_6b
    monitor-exit p0

    :goto_6c
    return-void

    :goto_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_55 .. :try_end_6e} :catchall_69

    throw p1

    :goto_6f
    if-eqz p3, :cond_74

    .line 128
    :try_start_71
    invoke-virtual {p3}, Ljava/io/DataOutputStream;->close()V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_74} :catch_74

    .line 133
    :catch_74
    :cond_74
    monitor-enter p0

    .line 134
    :try_start_75
    iget p2, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    if-nez p2, :cond_8b

    .line 135
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    iget-object p3, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p2, p3}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;->quitHandlerThread(Landroid/os/HandlerThread;)V

    .line 136
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    .line 137
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandler:Landroid/os/Handler;

    goto :goto_8b

    :catchall_89
    move-exception p1

    goto :goto_8d

    .line 139
    :cond_8b
    :goto_8b
    monitor-exit p0
    :try_end_8c
    .catchall {:try_start_75 .. :try_end_8c} :catchall_89

    .line 140
    throw p1

    .line 139
    :goto_8d
    :try_start_8d
    monitor-exit p0
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_89

    throw p1
.end method

.method private loge(Ljava/lang/String;)V
    .registers 2

    .line 144
    const-string p0, "DelayedDiskWrite"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public write(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;)V
    .registers 4

    const/4 v0, 0x1

    .line 87
    invoke-virtual {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->write(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V

    return-void
.end method

.method public write(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V
    .registers 6

    .line 94
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 99
    monitor-enter p0

    .line 100
    :try_start_7
    iget v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mWriteSequence:I

    if-ne v0, v1, :cond_2a

    .line 101
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDeps:Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Dependencies;->makeHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    .line 102
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 103
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandler:Landroid/os/Handler;

    goto :goto_2a

    :catchall_28
    move-exception p1

    goto :goto_36

    .line 105
    :cond_2a
    :goto_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_28

    .line 107
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;->mDiskWriteHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$1;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$1;-><init>(Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 105
    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_28

    throw p1

    .line 95
    :cond_38
    const-string p0, "empty file path"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
