.class Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;
.super Lsun/nio/ch/AsynchronousServerSocketChannelImpl;
.source "UnixAsynchronousServerSocketChannelImpl.java"

# interfaces
.implements Lsun/nio/ch/Port$PollableChannel;


# static fields
.field private static final blacklist nd:Lsun/nio/ch/NativeDispatcher;


# instance fields
.field private blacklist acceptAcc:Ljava/security/AccessControlContext;

.field private blacklist acceptAttachment:Ljava/lang/Object;

.field private blacklist acceptFuture:Lsun/nio/ch/PendingFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsun/nio/ch/PendingFuture<",
            "Ljava/nio/channels/AsynchronousSocketChannel;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist acceptHandler:Ljava/nio/channels/CompletionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/nio/channels/CompletionHandler<",
            "Ljava/nio/channels/AsynchronousSocketChannel;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist acceptPending:Z

.field private final blacklist accepting:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist fdVal:I

.field private final blacklist guard:Ldalvik/system/CloseGuard;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private final blacklist port:Lsun/nio/ch/Port;

.field private final blacklist updateLock:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 49
    new-instance v0, Lsun/nio/ch/SocketDispatcher;

    invoke-direct {v0}, Lsun/nio/ch/SocketDispatcher;-><init>()V

    sput-object v0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    .line 385
    invoke-static {}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->initIDs()V

    .line 386
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/ch/Port;)V
    .registers 5
    .param p1, "port"    # Lsun/nio/ch/Port;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-direct {p0, p1}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;-><init>(Lsun/nio/ch/AsynchronousChannelGroupImpl;)V

    .line 55
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accepting:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 62
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->updateLock:Ljava/lang/Object;

    .line 74
    nop

    .line 75
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 84
    :try_start_18
    iget-object v0, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lsun/nio/ch/IOUtil;->configureBlocking(Ljava/io/FileDescriptor;Z)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1e} :catch_36

    .line 88
    nop

    .line 89
    iput-object p1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    .line 90
    iget-object v0, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v0

    iput v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->fdVal:I

    .line 93
    iget v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->fdVal:I

    invoke-virtual {p1, v0, p0}, Lsun/nio/ch/Port;->register(ILsun/nio/ch/Port$PollableChannel;)V

    .line 95
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 96
    return-void

    .line 85
    :catch_36
    move-exception v0

    .line 86
    .local v0, "x":Ljava/io/IOException;
    sget-object v1, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v2, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, v2}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 87
    throw v0
.end method

.method private blacklist accept(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/net/InetSocketAddress;)I
    .registers 5
    .param p1, "ssfd"    # Ljava/io/FileDescriptor;
    .param p2, "newfd"    # Ljava/io/FileDescriptor;
    .param p3, "isaa"    # [Ljava/net/InetSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 367
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accept0(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/net/InetSocketAddress;)I

    move-result v0

    return v0
.end method

.method private native blacklist accept0(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/net/InetSocketAddress;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist enableAccept()V
    .registers 3

    .line 57
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accepting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 58
    return-void
.end method

.method private blacklist finishAccept(Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;Ljava/security/AccessControlContext;)Ljava/nio/channels/AsynchronousSocketChannel;
    .registers 8
    .param p1, "newfd"    # Ljava/io/FileDescriptor;
    .param p2, "remote"    # Ljava/net/InetSocketAddress;
    .param p3, "acc"    # Ljava/security/AccessControlContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 231
    const/4 v0, 0x0

    .line 233
    .local v0, "ch":Ljava/nio/channels/AsynchronousSocketChannel;
    :try_start_1
    new-instance v1, Lsun/nio/ch/UnixAsynchronousSocketChannelImpl;

    iget-object v2, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    invoke-direct {v1, v2, p1, p2}, Lsun/nio/ch/UnixAsynchronousSocketChannelImpl;-><init>(Lsun/nio/ch/Port;Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_8} :catch_37

    .line 237
    .end local v0    # "ch":Ljava/nio/channels/AsynchronousSocketChannel;
    .local v1, "ch":Ljava/nio/channels/AsynchronousSocketChannel;
    nop

    .line 241
    if-eqz p3, :cond_16

    .line 242
    :try_start_b
    new-instance v0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl$1;

    invoke-direct {v0, p0, p2}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl$1;-><init>(Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;Ljava/net/InetSocketAddress;)V

    invoke-static {v0, p3}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;Ljava/security/AccessControlContext;)Ljava/lang/Object;

    goto :goto_2b

    .line 259
    :catch_14
    move-exception v0

    goto :goto_2d

    .line 253
    :cond_16
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 254
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_2b

    .line 255
    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    .line 256
    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v3

    .line 255
    invoke-virtual {v0, v2, v3}, Ljava/lang/SecurityManager;->checkAccept(Ljava/lang/String;I)V
    :try_end_2b
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_2b} :catch_14

    .line 266
    .end local v0    # "sm":Ljava/lang/SecurityManager;
    :cond_2b
    :goto_2b
    nop

    .line 267
    return-object v1

    .line 259
    :goto_2d
    nop

    .line 261
    .local v0, "x":Ljava/lang/SecurityException;
    :try_start_2e
    invoke-interface {v1}, Ljava/nio/channels/AsynchronousChannel;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    .line 264
    goto :goto_36

    .line 262
    :catchall_32
    move-exception v2

    .line 263
    .local v2, "suppressed":Ljava/lang/Throwable;
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 265
    .end local v2    # "suppressed":Ljava/lang/Throwable;
    :goto_36
    throw v0

    .line 234
    .end local v1    # "ch":Ljava/nio/channels/AsynchronousSocketChannel;
    .local v0, "ch":Ljava/nio/channels/AsynchronousSocketChannel;
    :catch_37
    move-exception v1

    .line 235
    .local v1, "x":Ljava/io/IOException;
    sget-object v2, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    invoke-virtual {v2, p1}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 236
    throw v1
.end method

.method private static native blacklist initIDs()V
.end method


# virtual methods
.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 136
    :try_start_0
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    if-eqz v0, :cond_c

    .line 137
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    goto :goto_c

    .line 141
    :catchall_a
    move-exception v0

    goto :goto_14

    .line 139
    :cond_c
    :goto_c
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->close()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_a

    .line 141
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 142
    nop

    .line 143
    return-void

    .line 141
    :goto_14
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 142
    throw v0
.end method

.method public blacklist group()Lsun/nio/ch/AsynchronousChannelGroupImpl;
    .registers 2

    .line 147
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    return-object v0
.end method

.method blacklist implAccept(Ljava/lang/Object;Ljava/nio/channels/CompletionHandler;)Ljava/util/concurrent/Future;
    .registers 13
    .param p1, "att"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/nio/channels/CompletionHandler<",
            "Ljava/nio/channels/AsynchronousSocketChannel;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/concurrent/Future<",
            "Ljava/nio/channels/AsynchronousSocketChannel;",
            ">;"
        }
    .end annotation

    .line 275
    .local p2, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->isOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 276
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .line 277
    .local v0, "e":Ljava/lang/Throwable;
    if-nez p2, :cond_13

    .line 278
    invoke-static {v0}, Lsun/nio/ch/CompletedFuture;->withFailure(Ljava/lang/Throwable;)Lsun/nio/ch/CompletedFuture;

    move-result-object v1

    return-object v1

    .line 280
    :cond_13
    invoke-static {p0, p2, p1, v1, v0}, Lsun/nio/ch/Invoker;->invoke(Ljava/nio/channels/AsynchronousChannel;Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 281
    return-object v1

    .line 284
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_17
    iget-object v0, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-eqz v0, :cond_bb

    .line 289
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->isAcceptKilled()Z

    move-result v0

    if-nez v0, :cond_b3

    .line 293
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accepting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 297
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    .line 298
    .local v0, "newfd":Ljava/io/FileDescriptor;
    new-array v4, v3, [Ljava/net/InetSocketAddress;

    .line 299
    .local v4, "isaa":[Ljava/net/InetSocketAddress;
    const/4 v5, 0x0

    .line 301
    .local v5, "exc":Ljava/lang/Throwable;
    :try_start_33
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->begin()V

    .line 303
    iget-object v6, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v6, v0, v4}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accept(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/net/InetSocketAddress;)I

    move-result v6

    .line 304
    .local v6, "n":I
    const/4 v7, -0x2

    if-ne v6, v7, :cond_79

    .line 309
    const/4 v7, 0x0

    .line 310
    .local v7, "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    iget-object v8, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->updateLock:Ljava/lang/Object;

    monitor-enter v8
    :try_end_43
    .catchall {:try_start_33 .. :try_end_43} :catchall_75

    .line 311
    if-nez p2, :cond_52

    .line 312
    :try_start_45
    iput-object v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptHandler:Ljava/nio/channels/CompletionHandler;

    .line 313
    new-instance v9, Lsun/nio/ch/PendingFuture;

    invoke-direct {v9, p0}, Lsun/nio/ch/PendingFuture;-><init>(Ljava/nio/channels/AsynchronousChannel;)V

    move-object v7, v9

    .line 314
    iput-object v7, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptFuture:Lsun/nio/ch/PendingFuture;

    goto :goto_56

    .line 322
    :catchall_50
    move-exception v3

    goto :goto_77

    .line 316
    :cond_52
    iput-object p2, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptHandler:Ljava/nio/channels/CompletionHandler;

    .line 317
    iput-object p1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptAttachment:Ljava/lang/Object;

    .line 319
    :goto_56
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v9

    if-nez v9, :cond_5e

    .line 320
    move-object v9, v1

    goto :goto_62

    :cond_5e
    invoke-static {}, Ljava/security/AccessController;->getContext()Ljava/security/AccessControlContext;

    move-result-object v9

    :goto_62
    iput-object v9, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptAcc:Ljava/security/AccessControlContext;

    .line 321
    iput-boolean v3, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    .line 322
    monitor-exit v8
    :try_end_67
    .catchall {:try_start_45 .. :try_end_67} :catchall_50

    .line 325
    :try_start_67
    iget-object v3, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    iget v8, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->fdVal:I

    sget-short v9, Lsun/nio/ch/Net;->POLLIN:S

    invoke-virtual {v3, v8, v9}, Lsun/nio/ch/Port;->startPoll(II)V
    :try_end_70
    .catchall {:try_start_67 .. :try_end_70} :catchall_75

    .line 326
    nop

    .line 334
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 326
    return-object v7

    .line 328
    .end local v6    # "n":I
    .end local v7    # "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :catchall_75
    move-exception v3

    goto :goto_7e

    .line 322
    .restart local v6    # "n":I
    .restart local v7    # "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :goto_77
    :try_start_77
    monitor-exit v8
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_50

    .end local v0    # "newfd":Ljava/io/FileDescriptor;
    .end local v4    # "isaa":[Ljava/net/InetSocketAddress;
    .end local v5    # "exc":Ljava/lang/Throwable;
    .end local p0    # "this":Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;
    .end local p1    # "att":Ljava/lang/Object;
    .end local p2    # "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :try_start_78
    throw v3
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_75

    .line 304
    .end local v7    # "result":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    .restart local v0    # "newfd":Ljava/io/FileDescriptor;
    .restart local v4    # "isaa":[Ljava/net/InetSocketAddress;
    .restart local v5    # "exc":Ljava/lang/Throwable;
    .restart local p0    # "this":Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;
    .restart local p1    # "att":Ljava/lang/Object;
    .restart local p2    # "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :cond_79
    nop

    .line 334
    .end local v6    # "n":I
    :goto_7a
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 335
    goto :goto_8e

    .line 328
    :goto_7e
    nop

    .line 330
    .local v3, "x":Ljava/lang/Throwable;
    :try_start_7f
    instance-of v6, v3, Ljava/nio/channels/ClosedChannelException;

    if-eqz v6, :cond_8c

    .line 331
    new-instance v6, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v6}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V
    :try_end_88
    .catchall {:try_start_7f .. :try_end_88} :catchall_8a

    move-object v3, v6

    goto :goto_8c

    .line 334
    .end local v3    # "x":Ljava/lang/Throwable;
    :catchall_8a
    move-exception v1

    goto :goto_a9

    .line 332
    .restart local v3    # "x":Ljava/lang/Throwable;
    :cond_8c
    :goto_8c
    move-object v5, v3

    .end local v3    # "x":Ljava/lang/Throwable;
    goto :goto_7a

    .line 337
    :goto_8e
    const/4 v3, 0x0

    .line 338
    .local v3, "child":Ljava/nio/channels/AsynchronousSocketChannel;
    if-nez v5, :cond_9b

    .line 341
    :try_start_91
    aget-object v2, v4, v2

    invoke-direct {p0, v0, v2, v1}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->finishAccept(Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;Ljava/security/AccessControlContext;)Ljava/nio/channels/AsynchronousSocketChannel;

    move-result-object v2
    :try_end_97
    .catchall {:try_start_91 .. :try_end_97} :catchall_99

    move-object v3, v2

    .line 344
    goto :goto_9b

    .line 342
    :catchall_99
    move-exception v2

    .line 343
    .local v2, "x":Ljava/lang/Throwable;
    move-object v5, v2

    .line 348
    .end local v2    # "x":Ljava/lang/Throwable;
    :cond_9b
    :goto_9b
    invoke-direct {p0}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->enableAccept()V

    .line 350
    if-nez p2, :cond_a5

    .line 351
    invoke-static {v3, v5}, Lsun/nio/ch/CompletedFuture;->withResult(Ljava/lang/Object;Ljava/lang/Throwable;)Lsun/nio/ch/CompletedFuture;

    move-result-object v1

    return-object v1

    .line 353
    :cond_a5
    invoke-static {p0, p2, p1, v3, v5}, Lsun/nio/ch/Invoker;->invokeIndirectly(Ljava/nio/channels/AsynchronousChannel;Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 354
    return-object v1

    .line 334
    .end local v3    # "child":Ljava/nio/channels/AsynchronousSocketChannel;
    :goto_a9
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 335
    throw v1

    .line 294
    .end local v0    # "newfd":Ljava/io/FileDescriptor;
    .end local v4    # "isaa":[Ljava/net/InetSocketAddress;
    .end local v5    # "exc":Ljava/lang/Throwable;
    :cond_ad
    new-instance v0, Ljava/nio/channels/AcceptPendingException;

    invoke-direct {v0}, Ljava/nio/channels/AcceptPendingException;-><init>()V

    throw v0

    .line 290
    :cond_b3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Accept not allowed due cancellation"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 285
    :cond_bb
    new-instance v0, Ljava/nio/channels/NotYetBoundException;

    invoke-direct {v0}, Ljava/nio/channels/NotYetBoundException;-><init>()V

    throw v0
.end method

.method blacklist implClose()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->close()V

    .line 103
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    iget v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->fdVal:I

    invoke-virtual {v0, v1}, Lsun/nio/ch/Port;->unregister(I)V

    .line 106
    sget-object v0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v1, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 112
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->updateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_16
    iget-boolean v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    if-nez v1, :cond_1e

    .line 114
    monitor-exit v0

    return-void

    .line 119
    :catchall_1c
    move-exception v1

    goto :goto_3d

    .line 115
    :cond_1e
    const/4 v1, 0x0

    iput-boolean v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    .line 116
    iget-object v2, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptHandler:Ljava/nio/channels/CompletionHandler;

    .line 117
    .local v2, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    iget-object v3, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptAttachment:Ljava/lang/Object;

    .line 118
    .local v3, "att":Ljava/lang/Object;
    iget-object v4, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptFuture:Lsun/nio/ch/PendingFuture;

    .line 119
    .local v4, "future":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_16 .. :try_end_28} :catchall_1c

    .line 123
    new-instance v0, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v0}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .line 124
    .local v0, "x":Ljava/nio/channels/AsynchronousCloseException;
    new-array v1, v1, [Ljava/lang/StackTraceElement;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 125
    if-nez v2, :cond_38

    .line 126
    invoke-virtual {v4, v0}, Lsun/nio/ch/PendingFuture;->setFailure(Ljava/lang/Throwable;)V

    goto :goto_3c

    .line 129
    :cond_38
    const/4 v1, 0x0

    invoke-static {p0, v2, v3, v1, v0}, Lsun/nio/ch/Invoker;->invokeIndirectly(Ljava/nio/channels/AsynchronousChannel;Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 131
    :goto_3c
    return-void

    .line 119
    .end local v0    # "x":Ljava/nio/channels/AsynchronousCloseException;
    .end local v2    # "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    .end local v3    # "att":Ljava/lang/Object;
    .end local v4    # "future":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :goto_3d
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_1c

    throw v1
.end method

.method public blacklist onEvent(IZ)V
    .registers 11
    .param p1, "events"    # I
    .param p2, "mayInvokeDirect"    # Z

    .line 155
    iget-object v0, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->updateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 156
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    if-nez v1, :cond_c

    .line 157
    monitor-exit v0

    return-void

    .line 159
    :catchall_9
    move-exception v1

    goto/16 :goto_93

    .line 158
    :cond_c
    const/4 v1, 0x0

    iput-boolean v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    .line 159
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_9

    .line 162
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    .line 163
    .local v0, "newfd":Ljava/io/FileDescriptor;
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/net/InetSocketAddress;

    .line 164
    .local v3, "isaa":[Ljava/net/InetSocketAddress;
    const/4 v4, 0x0

    .line 166
    .local v4, "exc":Ljava/lang/Throwable;
    :try_start_19
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->begin()V

    .line 167
    iget-object v5, p0, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v5, v0, v3}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->accept(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/net/InetSocketAddress;)I

    move-result v5

    .line 170
    .local v5, "n":I
    const/4 v6, -0x2

    if-ne v5, v6, :cond_3d

    .line 171
    iget-object v6, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->updateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_38

    .line 172
    :try_start_28
    iput-boolean v2, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptPending:Z

    .line 173
    monitor-exit v6
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_3a

    .line 174
    :try_start_2b
    iget-object v2, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->port:Lsun/nio/ch/Port;

    iget v6, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->fdVal:I

    sget-short v7, Lsun/nio/ch/Net;->POLLIN:S

    invoke-virtual {v2, v6, v7}, Lsun/nio/ch/Port;->startPoll(II)V
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_38

    .line 183
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 175
    return-void

    .line 178
    .end local v5    # "n":I
    :catchall_38
    move-exception v2

    goto :goto_42

    .line 173
    .restart local v5    # "n":I
    :catchall_3a
    move-exception v2

    :try_start_3b
    monitor-exit v6
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    .end local v0    # "newfd":Ljava/io/FileDescriptor;
    .end local v3    # "isaa":[Ljava/net/InetSocketAddress;
    .end local v4    # "exc":Ljava/lang/Throwable;
    .end local p0    # "this":Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;
    .end local p1    # "events":I
    .end local p2    # "mayInvokeDirect":Z
    :try_start_3c
    throw v2
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_38

    .line 170
    .restart local v0    # "newfd":Ljava/io/FileDescriptor;
    .restart local v3    # "isaa":[Ljava/net/InetSocketAddress;
    .restart local v4    # "exc":Ljava/lang/Throwable;
    .restart local p0    # "this":Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;
    .restart local p1    # "events":I
    .restart local p2    # "mayInvokeDirect":Z
    :cond_3d
    nop

    .line 183
    .end local v5    # "n":I
    :goto_3e
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 184
    goto :goto_52

    .line 178
    :goto_42
    nop

    .line 179
    .local v2, "x":Ljava/lang/Throwable;
    :try_start_43
    instance-of v5, v2, Ljava/nio/channels/ClosedChannelException;

    if-eqz v5, :cond_50

    .line 180
    new-instance v5, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v5}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V
    :try_end_4c
    .catchall {:try_start_43 .. :try_end_4c} :catchall_4e

    move-object v2, v5

    goto :goto_50

    .line 183
    .end local v2    # "x":Ljava/lang/Throwable;
    :catchall_4e
    move-exception v1

    goto :goto_8f

    .line 181
    .restart local v2    # "x":Ljava/lang/Throwable;
    :cond_50
    :goto_50
    move-object v4, v2

    .end local v2    # "x":Ljava/lang/Throwable;
    goto :goto_3e

    .line 187
    :goto_52
    const/4 v2, 0x0

    .line 188
    .local v2, "child":Ljava/nio/channels/AsynchronousSocketChannel;
    if-nez v4, :cond_6f

    .line 190
    :try_start_55
    aget-object v1, v3, v1

    iget-object v5, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptAcc:Ljava/security/AccessControlContext;

    invoke-direct {p0, v0, v1, v5}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->finishAccept(Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;Ljava/security/AccessControlContext;)Ljava/nio/channels/AsynchronousSocketChannel;

    move-result-object v1
    :try_end_5d
    .catchall {:try_start_55 .. :try_end_5d} :catchall_5f

    move-object v2, v1

    .line 195
    goto :goto_6f

    .line 191
    :catchall_5f
    move-exception v1

    .line 192
    .local v1, "x":Ljava/lang/Throwable;
    instance-of v5, v1, Ljava/io/IOException;

    if-nez v5, :cond_6e

    instance-of v5, v1, Ljava/lang/SecurityException;

    if-nez v5, :cond_6e

    .line 193
    new-instance v5, Ljava/io/IOException;

    invoke-direct {v5, v1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    move-object v1, v5

    .line 194
    :cond_6e
    move-object v4, v1

    .line 199
    .end local v1    # "x":Ljava/lang/Throwable;
    :cond_6f
    :goto_6f
    iget-object v1, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptHandler:Ljava/nio/channels/CompletionHandler;

    .line 200
    .local v1, "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    iget-object v5, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptAttachment:Ljava/lang/Object;

    .line 201
    .local v5, "att":Ljava/lang/Object;
    iget-object v6, p0, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->acceptFuture:Lsun/nio/ch/PendingFuture;

    .line 204
    .local v6, "future":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    invoke-direct {p0}, Lsun/nio/ch/UnixAsynchronousServerSocketChannelImpl;->enableAccept()V

    .line 206
    if-nez v1, :cond_8b

    .line 207
    invoke-virtual {v6, v2, v4}, Lsun/nio/ch/PendingFuture;->setResult(Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 210
    if-eqz v2, :cond_8e

    invoke-virtual {v6}, Lsun/nio/ch/PendingFuture;->isCancelled()Z

    move-result v7

    if-eqz v7, :cond_8e

    .line 212
    :try_start_85
    invoke-interface {v2}, Ljava/nio/channels/AsynchronousChannel;->close()V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_89

    .line 213
    :goto_88
    goto :goto_8e

    :catch_89
    move-exception v7

    goto :goto_88

    .line 216
    :cond_8b
    invoke-static {p0, v1, v5, v2, v4}, Lsun/nio/ch/Invoker;->invoke(Ljava/nio/channels/AsynchronousChannel;Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 218
    :cond_8e
    :goto_8e
    return-void

    .line 183
    .end local v1    # "handler":Ljava/nio/channels/CompletionHandler;, "Ljava/nio/channels/CompletionHandler<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    .end local v2    # "child":Ljava/nio/channels/AsynchronousSocketChannel;
    .end local v5    # "att":Ljava/lang/Object;
    .end local v6    # "future":Lsun/nio/ch/PendingFuture;, "Lsun/nio/ch/PendingFuture<Ljava/nio/channels/AsynchronousSocketChannel;Ljava/lang/Object;>;"
    :goto_8f
    invoke-virtual {p0}, Lsun/nio/ch/AsynchronousServerSocketChannelImpl;->end()V

    .line 184
    throw v1

    .line 159
    .end local v0    # "newfd":Ljava/io/FileDescriptor;
    .end local v3    # "isaa":[Ljava/net/InetSocketAddress;
    .end local v4    # "exc":Ljava/lang/Throwable;
    :goto_93
    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_9

    throw v1
.end method
