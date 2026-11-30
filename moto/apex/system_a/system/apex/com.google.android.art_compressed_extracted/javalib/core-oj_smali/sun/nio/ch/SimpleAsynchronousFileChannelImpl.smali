.class public Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
.super Lsun/nio/ch/AsynchronousFileChannelImpl;
.source "SimpleAsynchronousFileChannelImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$DefaultExecutorHolder;
    }
.end annotation


# static fields
.field private static final blacklist nd:Lsun/nio/ch/FileDispatcher;


# instance fields
.field private final blacklist threads:Lsun/nio/ch/NativeThreadSet;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetthreads(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;)Lsun/nio/ch/NativeThreadSet;
    .registers 1

    .line 0
    iget-object p0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetnd()Lsun/nio/ch/FileDispatcher;
    .registers 1

    .line 0
    sget-object v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Lsun/nio/ch/FileDispatcherImpl;

    invoke-direct {v0}, Lsun/nio/ch/FileDispatcherImpl;-><init>()V

    sput-object v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    return-void
.end method

.method constructor blacklist <init>(Ljava/io/FileDescriptor;ZZLjava/util/concurrent/ExecutorService;)V
    .registers 7
    .param p1, "fdObj"    # Ljava/io/FileDescriptor;
    .param p2, "reading"    # Z
    .param p3, "writing"    # Z
    .param p4, "executor"    # Ljava/util/concurrent/ExecutorService;

    .line 62
    invoke-direct {p0, p1, p2, p3, p4}, Lsun/nio/ch/AsynchronousFileChannelImpl;-><init>(Ljava/io/FileDescriptor;ZZLjava/util/concurrent/ExecutorService;)V

    .line 54
    new-instance v0, Lsun/nio/ch/NativeThreadSet;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lsun/nio/ch/NativeThreadSet;-><init>(I)V

    iput-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    .line 63
    return-void
.end method

.method public static blacklist open(Ljava/io/FileDescriptor;ZZLsun/nio/ch/ThreadPool;)Ljava/nio/channels/AsynchronousFileChannel;
    .registers 6
    .param p0, "fdo"    # Ljava/io/FileDescriptor;
    .param p1, "reading"    # Z
    .param p2, "writing"    # Z
    .param p3, "pool"    # Lsun/nio/ch/ThreadPool;

    .line 71
    if-nez p3, :cond_5

    .line 72
    sget-object v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$DefaultExecutorHolder;->defaultExecutor:Ljava/util/concurrent/ExecutorService;

    goto :goto_9

    :cond_5
    invoke-virtual {p3}, Lsun/nio/ch/ThreadPool;->executor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 73
    .local v0, "executor":Ljava/util/concurrent/ExecutorService;
    :goto_9
    new-instance v1, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-direct {v1, p0, p1, p2, v0}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;-><init>(Ljava/io/FileDescriptor;ZZLjava/util/concurrent/ExecutorService;)V

    return-object v1
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    monitor-enter v0

    .line 80
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->closed:Z

    if-eqz v1, :cond_b

    .line 81
    monitor-exit v0

    return-void

    .line 85
    :catchall_9
    move-exception v1

    goto :goto_31

    .line 82
    :cond_b
    const/4 v1, 0x1

    iput-boolean v1, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->closed:Z

    .line 85
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_9

    .line 88
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->invalidateAllLocks()V

    .line 91
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->signalAndWait()V

    .line 94
    iget-object v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->closeLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 98
    iget-object v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->closeLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 102
    sget-object v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v1, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 103
    return-void

    .line 85
    :goto_31
    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_9

    throw v1
.end method

.method public whitelist test-api force(Z)V
    .registers 8
    .param p1, "metaData"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0

    .line 158
    .local v0, "ti":I
    const/4 v1, 0x0

    .line 160
    .local v1, "n":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_9
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->begin()V

    .line 162
    :cond_c
    sget-object v4, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v5, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {v4, v5, p1}, Lsun/nio/ch/FileDispatcher;->force(Ljava/io/FileDescriptor;Z)I

    move-result v4

    move v1, v4

    .line 163
    const/4 v4, -0x3

    if-ne v1, v4, :cond_1e

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v4
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_1f

    if-nez v4, :cond_c

    :cond_1e
    goto :goto_21

    .line 165
    :catchall_1f
    move-exception v4

    goto :goto_31

    :goto_21
    if-ltz v1, :cond_24

    move v2, v3

    :cond_24
    :try_start_24
    invoke-virtual {p0, v2}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_2f

    .line 166
    nop

    .line 168
    .end local v1    # "n":I
    iget-object v1, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v1, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 169
    nop

    .line 170
    return-void

    .line 168
    :catchall_2f
    move-exception v1

    goto :goto_39

    .line 165
    .restart local v1    # "n":I
    :goto_31
    if-ltz v1, :cond_34

    move v2, v3

    :cond_34
    :try_start_34
    invoke-virtual {p0, v2}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V

    .line 166
    nop

    .end local v0    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .end local p1    # "metaData":Z
    throw v4
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_2f

    .line 168
    .end local v1    # "n":I
    .restart local v0    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .restart local p1    # "metaData":Z
    :goto_39
    iget-object v2, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 169
    throw v1
.end method

.method blacklist implLock(JJZLjava/lang/Object;Ljava/nio/channels/CompletionHandler;)Ljava/util/concurrent/Future;
    .registers 19
    .param p1, "position"    # J
    .param p3, "size"    # J
    .param p5, "shared"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">(JJZTA;",
            "Ljava/nio/channels/CompletionHandler<",
            "Ljava/nio/channels/FileLock;",
            "-TA;>;)",
            "Ljava/util/concurrent/Future<",
            "Ljava/nio/channels/FileLock;",
            ">;"
        }
    .end annotation

    .line 179
    .local p6, "attachment":Ljava/lang/Object;, "TA;"
    .local p7, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/FileLock;-TA;>;"
    move-object/from16 v8, p7

    if-eqz p5, :cond_8

    iget-boolean v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->reading:Z

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_f

    .line 180
    :cond_9
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 181
    :goto_f
    if-nez p5, :cond_15

    iget-boolean v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->writing:Z

    if-eqz v0, :cond_16

    :cond_15
    goto :goto_1c

    .line 182
    :cond_16
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 185
    :goto_1c
    invoke-virtual/range {p0 .. p5}, Lsun/nio/ch/AsynchronousFileChannelImpl;->addToFileLockTable(JJZ)Lsun/nio/ch/FileLockImpl;

    move-result-object v7

    .line 186
    .local v7, "fli":Lsun/nio/ch/FileLockImpl;
    const/4 v0, 0x0

    if-nez v7, :cond_37

    .line 187
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .line 188
    .local v1, "exc":Ljava/lang/Throwable;
    if-nez v8, :cond_2f

    .line 189
    invoke-static {v1}, Lsun/nio/ch/CompletedFuture;->withFailure(Ljava/lang/Throwable;)Lsun/nio/ch/CompletedFuture;

    move-result-object v0

    return-object v0

    .line 190
    :cond_2f
    iget-object v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    move-object/from16 v10, p6

    invoke-static {v8, v10, v0, v1, v2}, Lsun/nio/ch/Invoker;->invokeIndirectly(Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;Ljava/util/concurrent/Executor;)V

    .line 191
    return-object v0

    .line 194
    .end local v1    # "exc":Ljava/lang/Throwable;
    :cond_37
    move-object/from16 v10, p6

    if-nez v8, :cond_42

    .line 195
    new-instance v0, Lsun/nio/ch/PendingFuture;

    invoke-direct {v0, p0}, Lsun/nio/ch/PendingFuture;-><init>(Ljava/nio/channels/AsynchronousChannel;)V

    :goto_40
    move-object v9, v0

    goto :goto_43

    :cond_42
    goto :goto_40

    .line 196
    .local v9, "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/FileLock;TA;>;"
    :goto_43
    new-instance v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move/from16 v6, p5

    invoke-direct/range {v0 .. v10}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;-><init>(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;JJZLsun/nio/ch/FileLockImpl;Ljava/nio/channels/CompletionHandler;Lsun/nio/ch/PendingFuture;Ljava/lang/Object;)V

    move-object v2, v0

    .line 229
    .local v2, "task":Ljava/lang/Runnable;
    const/4 v3, 0x0

    .line 231
    .local v3, "executed":Z
    :try_start_4f
    iget-object v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_54
    .catchall {:try_start_4f .. :try_end_54} :catchall_5b

    .line 232
    const/4 v0, 0x1

    .line 234
    .end local v3    # "executed":Z
    .local v0, "executed":Z
    if-nez v0, :cond_5a

    .line 236
    invoke-virtual {p0, v7}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 239
    :cond_5a
    return-object v9

    .line 234
    .end local v0    # "executed":Z
    .restart local v3    # "executed":Z
    :catchall_5b
    move-exception v0

    if-nez v3, :cond_61

    .line 236
    invoke-virtual {p0, v7}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 238
    :cond_61
    throw v0
.end method

.method blacklist implRead(Ljava/nio/ByteBuffer;JLjava/lang/Object;Ljava/nio/channels/CompletionHandler;)Ljava/util/concurrent/Future;
    .registers 14
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/nio/ByteBuffer;",
            "JTA;",
            "Ljava/nio/channels/CompletionHandler<",
            "Ljava/lang/Integer;",
            "-TA;>;)",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 293
    .local p4, "attachment":Ljava/lang/Object;, "TA;"
    .local p5, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/lang/Integer;-TA;>;"
    const/4 v0, 0x0

    .line 304
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 293
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-ltz v2, :cond_65

    .line 295
    iget-boolean v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->reading:Z

    if-eqz v2, :cond_5f

    .line 297
    invoke-virtual {p1}, Ljava/nio/Buffer;->isReadOnly()Z

    move-result v2

    if-nez v2, :cond_57

    .line 301
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_22

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    if-nez v2, :cond_23

    :cond_22
    goto :goto_3d

    .line 309
    :cond_23
    if-nez p5, :cond_2c

    .line 310
    new-instance v3, Lsun/nio/ch/PendingFuture;

    invoke-direct {v3, p0}, Lsun/nio/ch/PendingFuture;-><init>(Ljava/nio/channels/AsynchronousChannel;)V

    :goto_2a
    move-object v6, v3

    goto :goto_2d

    :cond_2c
    goto :goto_2a

    .line 311
    .local v6, "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/lang/Integer;TA;>;"
    :goto_2d
    new-instance v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$2;

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v7, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v7}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$2;-><init>(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;Ljava/nio/ByteBuffer;JLjava/nio/channels/CompletionHandler;Lsun/nio/ch/PendingFuture;Ljava/lang/Object;)V

    .line 339
    .local v0, "task":Ljava/lang/Runnable;
    iget-object v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 340
    return-object v6

    .line 302
    .end local v0    # "task":Ljava/lang/Runnable;
    .end local v6    # "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/lang/Integer;TA;>;"
    :goto_3d
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_45

    move-object v2, v3

    goto :goto_4a

    :cond_45
    new-instance v2, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v2}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .line 303
    .local v2, "exc":Ljava/lang/Throwable;
    :goto_4a
    if-nez p5, :cond_51

    .line 304
    invoke-static {v0, v2}, Lsun/nio/ch/CompletedFuture;->withResult(Ljava/lang/Object;Ljava/lang/Throwable;)Lsun/nio/ch/CompletedFuture;

    move-result-object v0

    return-object v0

    .line 305
    :cond_51
    iget-object v4, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-static {p5, p4, v0, v2, v4}, Lsun/nio/ch/Invoker;->invokeIndirectly(Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;Ljava/util/concurrent/Executor;)V

    .line 306
    return-object v3

    .line 298
    .end local v2    # "exc":Ljava/lang/Throwable;
    :cond_57
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Read-only buffer"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 296
    :cond_5f
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 294
    :cond_65
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Negative position"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist implRelease(Lsun/nio/ch/FileLockImpl;)V
    .registers 8
    .param p1, "fli"    # Lsun/nio/ch/FileLockImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    sget-object v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v1, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {p1}, Ljava/nio/channels/FileLock;->position()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/nio/channels/FileLock;->size()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lsun/nio/ch/FileDispatcher;->release(Ljava/io/FileDescriptor;JJ)V

    .line 285
    return-void
.end method

.method blacklist implWrite(Ljava/nio/ByteBuffer;JLjava/lang/Object;Ljava/nio/channels/CompletionHandler;)Ljava/util/concurrent/Future;
    .registers 14
    .param p1, "src"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/nio/ByteBuffer;",
            "JTA;",
            "Ljava/nio/channels/CompletionHandler<",
            "Ljava/lang/Integer;",
            "-TA;>;)",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 349
    .local p4, "attachment":Ljava/lang/Object;, "TA;"
    .local p5, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/lang/Integer;-TA;>;"
    const/4 v0, 0x0

    .line 358
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 349
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-ltz v2, :cond_57

    .line 351
    iget-boolean v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->writing:Z

    if-eqz v2, :cond_51

    .line 355
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1c

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    if-nez v2, :cond_1d

    :cond_1c
    goto :goto_37

    .line 363
    :cond_1d
    if-nez p5, :cond_26

    .line 364
    new-instance v3, Lsun/nio/ch/PendingFuture;

    invoke-direct {v3, p0}, Lsun/nio/ch/PendingFuture;-><init>(Ljava/nio/channels/AsynchronousChannel;)V

    :goto_24
    move-object v6, v3

    goto :goto_27

    :cond_26
    goto :goto_24

    .line 365
    .local v6, "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/lang/Integer;TA;>;"
    :goto_27
    new-instance v0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$3;

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v7, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v7}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$3;-><init>(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;Ljava/nio/ByteBuffer;JLjava/nio/channels/CompletionHandler;Lsun/nio/ch/PendingFuture;Ljava/lang/Object;)V

    .line 393
    .local v0, "task":Ljava/lang/Runnable;
    iget-object v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 394
    return-object v6

    .line 356
    .end local v0    # "task":Ljava/lang/Runnable;
    .end local v6    # "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/lang/Integer;TA;>;"
    :goto_37
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_3f

    move-object v2, v3

    goto :goto_44

    :cond_3f
    new-instance v2, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v2}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .line 357
    .local v2, "exc":Ljava/lang/Throwable;
    :goto_44
    if-nez p5, :cond_4b

    .line 358
    invoke-static {v0, v2}, Lsun/nio/ch/CompletedFuture;->withResult(Ljava/lang/Object;Ljava/lang/Throwable;)Lsun/nio/ch/CompletedFuture;

    move-result-object v0

    return-object v0

    .line 359
    :cond_4b
    iget-object v4, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-static {p5, p4, v0, v2, v4}, Lsun/nio/ch/Invoker;->invokeIndirectly(Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;Ljava/util/concurrent/Executor;)V

    .line 360
    return-object v3

    .line 352
    .end local v2    # "exc":Ljava/lang/Throwable;
    :cond_51
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 350
    :cond_57
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Negative position"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api size()J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0

    .line 109
    .local v0, "ti":I
    const-wide/16 v1, 0x0

    .line 111
    .local v1, "n":J
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    :try_start_c
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->begin()V

    .line 113
    :cond_f
    sget-object v7, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v8, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {v7, v8}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v7

    move-wide v1, v7

    .line 114
    const-wide/16 v7, -0x3

    cmp-long v7, v1, v7

    if-nez v7, :cond_24

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v7
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_25

    if-nez v7, :cond_f

    :cond_24
    goto :goto_27

    .line 117
    :catchall_25
    move-exception v7

    goto :goto_38

    .line 115
    :goto_27
    nop

    .line 117
    cmp-long v5, v1, v5

    if-ltz v5, :cond_2d

    move v3, v4

    :cond_2d
    :try_start_2d
    invoke-virtual {p0, v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_36

    .line 120
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v3, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 115
    return-wide v1

    .line 120
    .end local v1    # "n":J
    :catchall_36
    move-exception v1

    goto :goto_42

    .line 117
    .restart local v1    # "n":J
    :goto_38
    cmp-long v5, v1, v5

    if-ltz v5, :cond_3d

    move v3, v4

    :cond_3d
    :try_start_3d
    invoke-virtual {p0, v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V

    .line 118
    nop

    .end local v0    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    throw v7
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_36

    .line 120
    .end local v1    # "n":J
    .restart local v0    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    :goto_42
    iget-object v2, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 121
    throw v1
.end method

.method public whitelist test-api truncate(J)Ljava/nio/channels/AsynchronousFileChannel;
    .registers 14
    .param p1, "size"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_73

    .line 128
    iget-boolean v2, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->writing:Z

    if-eqz v2, :cond_6d

    .line 130
    iget-object v2, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v2

    .line 132
    .local v2, "ti":I
    const-wide/16 v3, 0x0

    .line 134
    .local v3, "n":J
    const/4 v5, 0x0

    const/4 v6, 0x1

    :try_start_14
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->begin()V

    .line 136
    :cond_17
    sget-object v7, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v8, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {v7, v8}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v7

    move-wide v3, v7

    .line 137
    const-wide/16 v7, -0x3

    cmp-long v9, v3, v7

    if-nez v9, :cond_2c

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v9

    if-nez v9, :cond_17

    :cond_2c
    goto :goto_2f

    .line 147
    :catchall_2d
    move-exception v7

    goto :goto_5d

    .line 140
    :goto_2f
    cmp-long v9, p1, v3

    if-gez v9, :cond_4c

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v9

    if-eqz v9, :cond_4c

    .line 142
    :cond_39
    sget-object v9, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v10, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    invoke-virtual {v9, v10, p1, p2}, Lsun/nio/ch/FileDispatcher;->truncate(Ljava/io/FileDescriptor;J)I

    move-result v9

    int-to-long v3, v9

    .line 143
    cmp-long v9, v3, v7

    if-nez v9, :cond_4c

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v9
    :try_end_4a
    .catchall {:try_start_14 .. :try_end_4a} :catchall_2d

    if-nez v9, :cond_39

    .line 145
    :cond_4c
    nop

    .line 147
    cmp-long v0, v3, v0

    if-lez v0, :cond_52

    move v5, v6

    :cond_52
    :try_start_52
    invoke-virtual {p0, v5}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_5b

    .line 150
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 145
    return-object p0

    .line 150
    .end local v3    # "n":J
    :catchall_5b
    move-exception v0

    goto :goto_67

    .line 147
    .restart local v3    # "n":J
    :goto_5d
    cmp-long v0, v3, v0

    if-lez v0, :cond_62

    move v5, v6

    :cond_62
    :try_start_62
    invoke-virtual {p0, v5}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end(Z)V

    .line 148
    nop

    .end local v2    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .end local p1    # "size":J
    throw v7
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_5b

    .line 150
    .end local v3    # "n":J
    .restart local v2    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .restart local p1    # "size":J
    :goto_67
    iget-object v1, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v1, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 151
    throw v0

    .line 129
    .end local v2    # "ti":I
    :cond_6d
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 127
    :cond_73
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Negative size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api tryLock(JJZ)Ljava/nio/channels/FileLock;
    .registers 18
    .param p1, "position"    # J
    .param p3, "size"    # J
    .param p5, "shared"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    if-eqz p5, :cond_6

    iget-boolean v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->reading:Z

    if-eqz v0, :cond_7

    :cond_6
    goto :goto_d

    .line 247
    :cond_7
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 248
    :goto_d
    if-nez p5, :cond_13

    iget-boolean v0, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->writing:Z

    if-eqz v0, :cond_14

    :cond_13
    goto :goto_1a

    .line 249
    :cond_14
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 252
    :goto_1a
    invoke-virtual/range {p0 .. p5}, Lsun/nio/ch/AsynchronousFileChannelImpl;->addToFileLockTable(JJZ)Lsun/nio/ch/FileLockImpl;

    move-result-object v1

    .line 253
    .local v1, "fli":Lsun/nio/ch/FileLockImpl;
    if-eqz v1, :cond_8a

    .line 256
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v2

    .line 257
    .local v2, "ti":I
    const/4 v3, 0x0

    .line 259
    .local v3, "gotLock":Z
    :try_start_27
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->begin()V

    .line 262
    :cond_2a
    sget-object v4, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v5, p0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    const/4 v6, 0x0

    move-wide v7, p1

    move-wide v9, p3

    move/from16 v11, p5

    invoke-virtual/range {v4 .. v11}, Lsun/nio/ch/FileDispatcher;->lock(Ljava/io/FileDescriptor;ZJJZ)I

    move-result v0

    .line 263
    .local v0, "n":I
    const/4 v4, 0x2

    if-ne v0, v4, :cond_40

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v5

    if-nez v5, :cond_2a

    :cond_40
    goto :goto_43

    .line 275
    .end local v0    # "n":I
    :catchall_41
    move-exception v0

    goto :goto_7c

    .line 264
    .restart local v0    # "n":I
    :goto_43
    if-nez v0, :cond_5b

    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v5
    :try_end_49
    .catchall {:try_start_27 .. :try_end_49} :catchall_41

    if-eqz v5, :cond_5b

    .line 265
    const/4 v3, 0x1

    .line 266
    nop

    .line 275
    if-nez v3, :cond_52

    .line 276
    invoke-virtual {p0, v1}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 277
    :cond_52
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V

    .line 278
    iget-object v4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 266
    return-object v1

    .line 268
    :cond_5b
    const/4 v5, -0x1

    if-ne v0, v5, :cond_6e

    .line 269
    nop

    .line 275
    if-nez v3, :cond_64

    .line 276
    invoke-virtual {p0, v1}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 277
    :cond_64
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V

    .line 278
    iget-object v4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 269
    const/4 v4, 0x0

    return-object v4

    .line 270
    :cond_6e
    if-ne v0, v4, :cond_76

    .line 271
    :try_start_70
    new-instance v4, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v4}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .end local v2    # "ti":I
    .end local v3    # "gotLock":Z
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .end local p1    # "position":J
    .end local p3    # "size":J
    .end local p5    # "shared":Z
    throw v4

    .line 273
    .restart local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .restart local v2    # "ti":I
    .restart local v3    # "gotLock":Z
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .restart local p1    # "position":J
    .restart local p3    # "size":J
    .restart local p5    # "shared":Z
    :cond_76
    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4}, Ljava/lang/AssertionError;-><init>()V

    .end local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .end local v2    # "ti":I
    .end local v3    # "gotLock":Z
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .end local p1    # "position":J
    .end local p3    # "size":J
    .end local p5    # "shared":Z
    throw v4
    :try_end_7c
    .catchall {:try_start_70 .. :try_end_7c} :catchall_41

    .line 275
    .end local v0    # "n":I
    .restart local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .restart local v2    # "ti":I
    .restart local v3    # "gotLock":Z
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .restart local p1    # "position":J
    .restart local p3    # "size":J
    .restart local p5    # "shared":Z
    :goto_7c
    if-nez v3, :cond_81

    .line 276
    invoke-virtual {p0, v1}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 277
    :cond_81
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V

    .line 278
    iget-object v4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 279
    throw v0

    .line 254
    .end local v2    # "ti":I
    .end local v3    # "gotLock":Z
    :cond_8a
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw v0
.end method
