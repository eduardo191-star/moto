.class Lsun/nio/ch/SocketChannelImpl;
.super Ljava/nio/channels/SocketChannel;
.source "SocketChannelImpl.java"

# interfaces
.implements Lsun/nio/ch/SelChImpl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/ch/SocketChannelImpl$DefaultOptionsHolder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist ST_CONNECTED:I = 0x2

.field private static final blacklist ST_KILLED:I = 0x4

.field private static final blacklist ST_KILLPENDING:I = 0x3

.field private static final blacklist ST_PENDING:I = 0x1

.field private static final blacklist ST_UNCONNECTED:I = 0x0

.field private static final blacklist ST_UNINITIALIZED:I = -0x1

.field private static blacklist nd:Lsun/nio/ch/NativeDispatcher;


# instance fields
.field private final blacklist fd:Ljava/io/FileDescriptor;

.field private final blacklist fdVal:I

.field private final blacklist guard:Ldalvik/system/CloseGuard;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private blacklist isInputOpen:Z

.field private blacklist isOutputOpen:Z

.field private blacklist isReuseAddress:Z

.field private blacklist localAddress:Ljava/net/InetSocketAddress;

.field private final blacklist readLock:Ljava/lang/Object;

.field private volatile blacklist readerThread:J

.field private blacklist readyToConnect:Z

.field private blacklist remoteAddress:Ljava/net/InetSocketAddress;

.field private blacklist socket:Ljava/net/Socket;

.field private blacklist state:I

.field private final blacklist stateLock:Ljava/lang/Object;

.field private final blacklist writeLock:Ljava/lang/Object;

.field private volatile blacklist writerThread:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    nop

    .line 1097
    new-instance v0, Lsun/nio/ch/SocketDispatcher;

    invoke-direct {v0}, Lsun/nio/ch/SocketDispatcher;-><init>()V

    sput-object v0, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    .line 1098
    return-void
.end method

.method constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;)V
    .registers 5
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1}, Ljava/nio/channels/SocketChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 81
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 82
    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    .line 88
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    .line 106
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    .line 114
    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    .line 115
    const/4 v1, 0x0

    iput-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    .line 123
    nop

    .line 124
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v2

    iput-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 130
    invoke-static {v0}, Lsun/nio/ch/Net;->socket(Z)Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 131
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v0

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->fdVal:I

    .line 132
    iput v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 136
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_53

    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 137
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 139
    :cond_53
    return-void
.end method

.method constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;)V
    .registers 6
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .param p2, "fd"    # Ljava/io/FileDescriptor;
    .param p3, "remote"    # Ljava/net/InetSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-direct {p0, p1}, Ljava/nio/channels/SocketChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 81
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 82
    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    .line 88
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    .line 106
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    .line 114
    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    .line 115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    .line 123
    nop

    .line 124
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 167
    iput-object p2, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 168
    invoke-static {p2}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v0

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->fdVal:I

    .line 169
    const/4 v0, 0x2

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 170
    invoke-static {p2}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 171
    iput-object p3, p0, Lsun/nio/ch/SocketChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    .line 173
    if-eqz p2, :cond_52

    invoke-virtual {p2}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_52

    .line 174
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 176
    :cond_52
    return-void
.end method

.method constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;Ljava/io/FileDescriptor;Z)V
    .registers 6
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .param p2, "fd"    # Ljava/io/FileDescriptor;
    .param p3, "bound"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    invoke-direct {p0, p1}, Ljava/nio/channels/SocketChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 81
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 82
    iput-wide v0, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    .line 88
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    .line 106
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    .line 114
    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    .line 115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    .line 123
    nop

    .line 124
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v1

    iput-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 147
    iput-object p2, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 148
    invoke-static {p2}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v1

    iput v1, p0, Lsun/nio/ch/SocketChannelImpl;->fdVal:I

    .line 149
    iput v0, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 152
    if-eqz p2, :cond_49

    invoke-virtual {p2}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 153
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 156
    :cond_49
    if-eqz p3, :cond_51

    .line 157
    invoke-static {p2}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 158
    :cond_51
    return-void
.end method

.method private static native blacklist checkConnect(Ljava/io/FileDescriptor;ZZ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist ensureReadOpen()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 297
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 299
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 301
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v1, :cond_18

    .line 302
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 305
    :catchall_16
    move-exception v1

    goto :goto_27

    .line 304
    :cond_18
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 300
    :cond_1b
    new-instance v1, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v1}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 298
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_21
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 305
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_16

    throw v1
.end method

.method private blacklist ensureWriteOpen()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 310
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 312
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v1, :cond_1d

    .line 314
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 316
    monitor-exit v0

    .line 317
    return-void

    .line 316
    :catchall_15
    move-exception v1

    goto :goto_29

    .line 315
    :cond_17
    new-instance v1, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v1}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 313
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_1d
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 311
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_23
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 316
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_15

    throw v1
.end method

.method private blacklist readerCleanup()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 321
    const-wide/16 v1, 0x0

    :try_start_5
    iput-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 322
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_12

    .line 323
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    goto :goto_12

    .line 324
    :catchall_10
    move-exception v1

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit v0

    .line 325
    return-void

    .line 324
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    throw v1
.end method

.method private static native blacklist sendOutOfBandData(Ljava/io/FileDescriptor;B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist writerCleanup()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    const-wide/16 v1, 0x0

    :try_start_5
    iput-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 330
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_12

    .line 331
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    goto :goto_12

    .line 332
    :catchall_10
    move-exception v1

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit v0

    .line 333
    return-void

    .line 332
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    throw v1
.end method


# virtual methods
.method public bridge synthetic whitelist test-api bind(Ljava/net/SocketAddress;)Ljava/nio/channels/NetworkChannel;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p0, p1}, Lsun/nio/ch/SocketChannelImpl;->bind(Ljava/net/SocketAddress;)Ljava/nio/channels/SocketChannel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api bind(Ljava/net/SocketAddress;)Ljava/nio/channels/SocketChannel;
    .registers 10
    .param p1, "local"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 611
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_5b

    .line 612
    :try_start_6
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_5d

    .line 613
    :try_start_9
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 615
    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_65

    .line 617
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-nez v3, :cond_5f

    .line 619
    if-nez p1, :cond_23

    .line 620
    new-instance v3, Ljava/net/InetSocketAddress;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/net/InetSocketAddress;-><init>(I)V

    goto :goto_27

    .line 628
    :catchall_21
    move-exception v3

    goto :goto_71

    .line 620
    :cond_23
    invoke-static {p1}, Lsun/nio/ch/Net;->checkAddress(Ljava/net/SocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v3

    :goto_27
    nop

    .line 621
    .local v3, "isa":Ljava/net/InetSocketAddress;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v4

    .line 622
    .local v4, "sm":Ljava/lang/SecurityManager;
    if-eqz v4, :cond_35

    .line 623
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/SecurityManager;->checkListen(I)V

    .line 625
    :cond_35
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v7

    invoke-static {v5, v6, v7}, Lsun/net/NetHooks;->beforeTcpBind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 626
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v7

    invoke-static {v5, v6, v7}, Lsun/nio/ch/Net;->bind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 627
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v5}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v5

    iput-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 628
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_9 .. :try_end_58} :catchall_21

    .line 629
    :try_start_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_5d

    .line 630
    :try_start_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_5b

    .line 631
    return-object p0

    .line 630
    :catchall_5b
    move-exception v1

    goto :goto_75

    .line 629
    :catchall_5d
    move-exception v2

    goto :goto_73

    .line 618
    :cond_5f
    :try_start_5f
    new-instance v3, Ljava/nio/channels/AlreadyBoundException;

    invoke-direct {v3}, Ljava/nio/channels/AlreadyBoundException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    throw v3

    .line 616
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :cond_65
    new-instance v3, Ljava/nio/channels/ConnectionPendingException;

    invoke-direct {v3}, Ljava/nio/channels/ConnectionPendingException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    throw v3

    .line 614
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :cond_6b
    new-instance v3, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v3}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    throw v3

    .line 628
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_71
    monitor-exit v2
    :try_end_72
    .catchall {:try_start_5f .. :try_end_72} :catchall_21

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    :try_start_72
    throw v3

    .line 629
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_72 .. :try_end_74} :catchall_5d

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    :try_start_74
    throw v2

    .line 630
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_75
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_74 .. :try_end_76} :catchall_5b

    throw v1
.end method

.method public whitelist test-api connect(Ljava/net/SocketAddress;)Z
    .registers 16
    .param p1, "sa"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    const/4 v0, 0x0

    .line 660
    .local v0, "localPort":I
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v1

    .line 661
    :try_start_4
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_4d

    .line 662
    :try_start_7
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->ensureOpenAndUnconnected()V

    .line 663
    invoke-static {p1}, Lsun/nio/ch/Net;->checkAddress(Ljava/net/SocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v3

    .line 664
    .local v3, "isa":Ljava/net/InetSocketAddress;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v4

    .line 665
    .local v4, "sm":Ljava/lang/SecurityManager;
    if-eqz v4, :cond_27

    .line 666
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    .line 667
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v6

    .line 666
    invoke-virtual {v4, v5, v6}, Ljava/lang/SecurityManager;->checkConnect(Ljava/lang/String;I)V

    goto :goto_27

    .line 732
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    :catchall_24
    move-exception v3

    goto/16 :goto_fe

    .line 668
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    :cond_27
    :goto_27
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->blockingLock()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_24

    .line 669
    const/4 v6, 0x0

    .line 672
    .local v6, "n":I
    const/4 v7, -0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    :try_start_30
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 673
    iget-object v10, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_81

    .line 674
    :try_start_36
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v11

    if-nez v11, :cond_59

    .line 675
    monitor-exit v10
    :try_end_3d
    .catchall {:try_start_36 .. :try_end_3d} :catchall_56

    .line 699
    :try_start_3d
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 700
    if-gtz v6, :cond_44

    if-ne v6, v7, :cond_45

    :cond_44
    goto :goto_46

    :cond_45
    move v8, v9

    :goto_46
    invoke-virtual {p0, v8}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_49} :catch_53
    .catchall {:try_start_3d .. :try_end_49} :catchall_50

    .line 701
    :try_start_49
    monitor-exit v5
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_50

    :try_start_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_24

    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4d

    .line 675
    return v9

    .line 733
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    :catchall_4d
    move-exception v2

    goto/16 :goto_100

    .line 730
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    :catchall_50
    move-exception v6

    goto/16 :goto_fc

    .line 703
    .restart local v6    # "n":I
    :catch_53
    move-exception v7

    goto/16 :goto_f6

    .line 684
    :catchall_56
    move-exception v11

    goto/16 :goto_e5

    .line 678
    :cond_59
    :try_start_59
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-nez v11, :cond_6a

    .line 679
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 680
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v12

    .line 681
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v13

    .line 679
    invoke-static {v11, v12, v13}, Lsun/net/NetHooks;->beforeTcpConnect(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 683
    :cond_6a
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v11

    iput-wide v11, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 684
    monitor-exit v10
    :try_end_71
    .catchall {:try_start_59 .. :try_end_71} :catchall_56

    .line 686
    :goto_71
    :try_start_71
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v10

    .line 687
    .local v10, "ia":Ljava/net/InetAddress;
    invoke-virtual {v10}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v11

    if-eqz v11, :cond_83

    .line 688
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v11

    move-object v10, v11

    goto :goto_83

    .line 699
    .end local v10    # "ia":Ljava/net/InetAddress;
    :catchall_81
    move-exception v10

    goto :goto_e7

    .line 689
    .restart local v10    # "ia":Ljava/net/InetAddress;
    :cond_83
    :goto_83
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 691
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v12

    .line 689
    invoke-static {v11, v10, v12}, Lsun/nio/ch/Net;->connect(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)I

    move-result v11

    move v6, v11

    .line 692
    const/4 v11, -0x3

    if-ne v6, v11, :cond_98

    .line 693
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v11
    :try_end_95
    .catchall {:try_start_71 .. :try_end_95} :catchall_81

    if-eqz v11, :cond_98

    .line 694
    goto :goto_71

    .line 699
    .end local v10    # "ia":Ljava/net/InetAddress;
    :cond_98
    :try_start_98
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 700
    if-gtz v6, :cond_9f

    if-ne v6, v7, :cond_a0

    :cond_9f
    goto :goto_a2

    :cond_a0
    move v7, v9

    goto :goto_a3

    :goto_a2
    move v7, v8

    :goto_a3
    invoke-virtual {p0, v7}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_a6
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_a6} :catch_53
    .catchall {:try_start_98 .. :try_end_a6} :catchall_50

    .line 701
    nop

    .line 709
    nop

    .line 710
    :try_start_a8
    iget-object v7, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v7
    :try_end_ab
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_50

    .line 711
    :try_start_ab
    iput-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    .line 712
    if-lez v6, :cond_c8

    .line 716
    const/4 v9, 0x2

    iput v9, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 717
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-eqz v9, :cond_c3

    .line 718
    iget-object v9, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v9}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v9

    iput-object v9, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    goto :goto_c3

    .line 729
    :catchall_c1
    move-exception v8

    goto :goto_e3

    .line 719
    :cond_c3
    :goto_c3
    monitor-exit v7
    :try_end_c4
    .catchall {:try_start_ab .. :try_end_c4} :catchall_c1

    :try_start_c4
    monitor-exit v5
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_50

    :try_start_c5
    monitor-exit v2
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_24

    :try_start_c6
    monitor-exit v1
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_4d

    return v8

    .line 723
    :cond_c8
    :try_start_c8
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isBlocking()Z

    move-result v10

    if-nez v10, :cond_de

    .line 724
    iput v8, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 725
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8

    if-eqz v8, :cond_de

    .line 726
    iget-object v8, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v8}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v8

    iput-object v8, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 729
    :cond_de
    monitor-exit v7
    :try_end_df
    .catchall {:try_start_c8 .. :try_end_df} :catchall_c1

    .line 730
    .end local v6    # "n":I
    :try_start_df
    monitor-exit v5
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_50

    .line 731
    :try_start_e0
    monitor-exit v2
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_24

    :try_start_e1
    monitor-exit v1
    :try_end_e2
    .catchall {:try_start_e1 .. :try_end_e2} :catchall_4d

    return v9

    .line 729
    .restart local v6    # "n":I
    :goto_e3
    :try_start_e3
    monitor-exit v7
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_c1

    .end local v0    # "localPort":I
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_e4
    throw v8
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_50

    .line 684
    .restart local v0    # "localPort":I
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_e5
    :try_start_e5
    monitor-exit v10
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_56

    .end local v0    # "localPort":I
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_e6
    throw v11
    :try_end_e7
    .catchall {:try_start_e6 .. :try_end_e7} :catchall_81

    .line 699
    .restart local v0    # "localPort":I
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    .restart local v6    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_e7
    :try_start_e7
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 700
    if-gtz v6, :cond_ee

    if-ne v6, v7, :cond_ef

    :cond_ee
    goto :goto_f0

    :cond_ef
    move v8, v9

    :goto_f0
    invoke-virtual {p0, v8}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 701
    nop

    .line 702
    nop

    .end local v0    # "localPort":I
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    throw v10
    :try_end_f6
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_f6} :catch_53
    .catchall {:try_start_e7 .. :try_end_f6} :catchall_50

    .line 703
    .restart local v0    # "localPort":I
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    .restart local v6    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_f6
    nop

    .line 707
    .local v7, "x":Ljava/io/IOException;
    :try_start_f7
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 708
    nop

    .end local v0    # "localPort":I
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    throw v7

    .line 730
    .end local v6    # "n":I
    .end local v7    # "x":Ljava/io/IOException;
    .restart local v0    # "localPort":I
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_fc
    monitor-exit v5
    :try_end_fd
    .catchall {:try_start_f7 .. :try_end_fd} :catchall_50

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_fd
    throw v6

    .line 732
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_fe
    monitor-exit v2
    :try_end_ff
    .catchall {:try_start_fd .. :try_end_ff} :catchall_24

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_ff
    throw v3

    .line 733
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_100
    monitor-exit v1
    :try_end_101
    .catchall {:try_start_ff .. :try_end_101} :catchall_4d

    throw v2
.end method

.method blacklist ensureOpenAndUnconnected()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 647
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 650
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    .line 652
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_17

    .line 654
    monitor-exit v0

    .line 655
    return-void

    .line 654
    :catchall_15
    move-exception v1

    goto :goto_29

    .line 653
    :cond_17
    new-instance v1, Ljava/nio/channels/ConnectionPendingException;

    invoke-direct {v1}, Ljava/nio/channels/ConnectionPendingException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 651
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_1d
    new-instance v1, Ljava/nio/channels/AlreadyConnectedException;

    invoke-direct {v1}, Ljava/nio/channels/AlreadyConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 649
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_23
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 654
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_15

    throw v1
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 936
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    if-eqz v0, :cond_9

    .line 937
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    .line 943
    :cond_9
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_10

    .line 944
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 947
    :cond_10
    return-void
.end method

.method public whitelist test-api finishConnect()Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 737
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_19

    .line 739
    :try_start_6
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_1c

    .line 740
    :try_start_9
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_119

    .line 742
    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne v3, v4, :cond_22

    .line 743
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_1f

    :try_start_16
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_1c

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_19

    return v5

    .line 818
    :catchall_19
    move-exception v1

    goto/16 :goto_123

    .line 817
    :catchall_1c
    move-exception v2

    goto/16 :goto_121

    .line 746
    :catchall_1f
    move-exception v3

    goto/16 :goto_11f

    .line 744
    :cond_22
    :try_start_22
    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v3, v5, :cond_113

    .line 746
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_1f

    .line 747
    const/4 v2, 0x0

    .line 750
    .local v2, "n":I
    const/4 v3, -0x2

    const/4 v6, 0x3

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    :try_start_2d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 751
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->blockingLock()Ljava/lang/Object;

    move-result-object v10

    monitor-enter v10
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_ec

    .line 752
    :try_start_35
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v11
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_62

    .line 753
    :try_start_38
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v12

    if-nez v12, :cond_68

    .line 754
    monitor-exit v11
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_65

    :try_start_3f
    monitor-exit v10
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_62

    .line 786
    :try_start_40
    iget-object v4, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_43} :catch_5d
    .catchall {:try_start_40 .. :try_end_43} :catchall_1c

    .line 787
    :try_start_43
    iput-wide v7, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 788
    iget v7, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v7, v6, :cond_50

    .line 789
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    .line 795
    const/4 v2, 0x0

    goto :goto_50

    .line 797
    :catchall_4e
    move-exception v3

    goto :goto_60

    :cond_50
    :goto_50
    monitor-exit v4
    :try_end_51
    .catchall {:try_start_43 .. :try_end_51} :catchall_4e

    .line 798
    if-gtz v2, :cond_55

    if-ne v2, v3, :cond_56

    :cond_55
    goto :goto_57

    :cond_56
    move v5, v9

    :goto_57
    :try_start_57
    invoke-virtual {p0, v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5a} :catch_5d
    .catchall {:try_start_57 .. :try_end_5a} :catchall_1c

    .line 799
    :try_start_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_1c

    :try_start_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_19

    .line 754
    return v9

    .line 801
    :catch_5d
    move-exception v3

    goto/16 :goto_10d

    .line 797
    :goto_60
    :try_start_60
    monitor-exit v4
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_4e

    .end local v2    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_61
    :try_start_61
    throw v3
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_62} :catch_5d
    .catchall {:try_start_61 .. :try_end_62} :catchall_1c

    .line 784
    .restart local v2    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :catchall_62
    move-exception v4

    goto/16 :goto_ea

    .line 757
    :catchall_65
    move-exception v4

    goto/16 :goto_e8

    .line 756
    :cond_68
    :try_start_68
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v12

    iput-wide v12, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 757
    monitor-exit v11
    :try_end_6f
    .catchall {:try_start_68 .. :try_end_6f} :catchall_65

    .line 759
    :try_start_6f
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v11

    invoke-interface {v11}, Ldalvik/system/BlockGuard$Policy;->onNetwork()V

    .line 760
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isBlocking()Z

    move-result v11

    const/4 v12, -0x3

    nop

    if-nez v11, :cond_90

    .line 762
    :goto_7e
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-boolean v13, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    invoke-static {v11, v9, v13}, Lsun/nio/ch/SocketChannelImpl;->checkConnect(Ljava/io/FileDescriptor;ZZ)I

    move-result v11

    move v2, v11

    .line 764
    if-ne v2, v12, :cond_a5

    .line 765
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v11

    if-eqz v11, :cond_a5

    .line 766
    goto :goto_7e

    .line 771
    :cond_90
    :goto_90
    iget-object v11, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-boolean v13, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    invoke-static {v11, v5, v13}, Lsun/nio/ch/SocketChannelImpl;->checkConnect(Ljava/io/FileDescriptor;ZZ)I

    move-result v11

    move v2, v11

    .line 773
    if-nez v2, :cond_9c

    .line 776
    goto :goto_90

    .line 778
    :cond_9c
    if-ne v2, v12, :cond_a5

    .line 779
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v11

    if-eqz v11, :cond_a5

    .line 780
    goto :goto_90

    .line 784
    :cond_a5
    monitor-exit v10
    :try_end_a6
    .catchall {:try_start_6f .. :try_end_a6} :catchall_62

    .line 786
    :try_start_a6
    iget-object v10, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_a6 .. :try_end_a9} :catch_5d
    .catchall {:try_start_a6 .. :try_end_a9} :catchall_1c

    .line 787
    :try_start_a9
    iput-wide v7, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 788
    iget v7, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v7, v6, :cond_b6

    .line 789
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    .line 795
    const/4 v2, 0x0

    goto :goto_b6

    .line 797
    :catchall_b4
    move-exception v3

    goto :goto_e5

    :cond_b6
    :goto_b6
    monitor-exit v10
    :try_end_b7
    .catchall {:try_start_a9 .. :try_end_b7} :catchall_b4

    .line 798
    if-gtz v2, :cond_bb

    if-ne v2, v3, :cond_bc

    :cond_bb
    goto :goto_be

    :cond_bc
    move v3, v9

    goto :goto_bf

    :goto_be
    move v3, v5

    :goto_bf
    :try_start_bf
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bf .. :try_end_c2} :catch_5d
    .catchall {:try_start_bf .. :try_end_c2} :catchall_1c

    .line 799
    nop

    .line 807
    nop

    .line 808
    if-lez v2, :cond_e2

    .line 809
    :try_start_c6
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_1c

    .line 810
    :try_start_c9
    iput v4, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 811
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v4

    if-eqz v4, :cond_dc

    .line 812
    iget-object v4, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v4}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v4

    iput-object v4, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    goto :goto_dc

    .line 813
    :catchall_da
    move-exception v4

    goto :goto_e0

    :cond_dc
    :goto_dc
    monitor-exit v3
    :try_end_dd
    .catchall {:try_start_c9 .. :try_end_dd} :catchall_da

    .line 814
    :try_start_dd
    monitor-exit v1
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_1c

    :try_start_de
    monitor-exit v0
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_19

    return v5

    .line 813
    :goto_e0
    :try_start_e0
    monitor-exit v3
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_da

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :try_start_e1
    throw v4

    .line 816
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_e2
    monitor-exit v1
    :try_end_e3
    .catchall {:try_start_e1 .. :try_end_e3} :catchall_1c

    :try_start_e3
    monitor-exit v0
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_19

    return v9

    .line 797
    :goto_e5
    :try_start_e5
    monitor-exit v10
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_b4

    goto/16 :goto_61

    .line 757
    :goto_e8
    :try_start_e8
    monitor-exit v11
    :try_end_e9
    .catchall {:try_start_e8 .. :try_end_e9} :catchall_65

    .end local v2    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :try_start_e9
    throw v4

    .line 784
    .restart local v2    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_ea
    monitor-exit v10
    :try_end_eb
    .catchall {:try_start_e9 .. :try_end_eb} :catchall_62

    .end local v2    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :try_start_eb
    throw v4
    :try_end_ec
    .catchall {:try_start_eb .. :try_end_ec} :catchall_ec

    .line 786
    .restart local v2    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :catchall_ec
    move-exception v4

    :try_start_ed
    iget-object v10, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_ed .. :try_end_f0} :catch_5d
    .catchall {:try_start_ed .. :try_end_f0} :catchall_1c

    .line 787
    :try_start_f0
    iput-wide v7, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 788
    iget v7, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v7, v6, :cond_fd

    .line 789
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    .line 795
    const/4 v2, 0x0

    goto :goto_fd

    .line 797
    :catchall_fb
    move-exception v3

    goto :goto_10a

    :cond_fd
    :goto_fd
    monitor-exit v10
    :try_end_fe
    .catchall {:try_start_f0 .. :try_end_fe} :catchall_fb

    .line 798
    if-gtz v2, :cond_102

    if-ne v2, v3, :cond_103

    :cond_102
    goto :goto_104

    :cond_103
    move v5, v9

    :goto_104
    :try_start_104
    invoke-virtual {p0, v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 799
    nop

    .line 800
    nop

    .end local v2    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v4
    :try_end_10a
    .catch Ljava/io/IOException; {:try_start_104 .. :try_end_10a} :catch_5d
    .catchall {:try_start_104 .. :try_end_10a} :catchall_1c

    .line 797
    .restart local v2    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_10a
    :try_start_10a
    monitor-exit v10
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_fb

    goto/16 :goto_61

    .line 801
    :goto_10d
    nop

    .line 805
    .local v3, "x":Ljava/io/IOException;
    :try_start_10e
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 806
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v3
    :try_end_113
    .catchall {:try_start_10e .. :try_end_113} :catchall_1c

    .line 745
    .end local v2    # "n":I
    .end local v3    # "x":Ljava/io/IOException;
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_113
    :try_start_113
    new-instance v3, Ljava/nio/channels/NoConnectionPendingException;

    invoke-direct {v3}, Ljava/nio/channels/NoConnectionPendingException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v3

    .line 741
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_119
    new-instance v3, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v3}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v3

    .line 746
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_11f
    monitor-exit v2
    :try_end_120
    .catchall {:try_start_113 .. :try_end_120} :catchall_1f

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :try_start_120
    throw v3

    .line 817
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_121
    monitor-exit v1
    :try_end_122
    .catchall {:try_start_120 .. :try_end_122} :catchall_1c

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :try_start_122
    throw v2

    .line 818
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_123
    monitor-exit v0
    :try_end_124
    .catchall {:try_start_122 .. :try_end_124} :catchall_19

    throw v1
.end method

.method public blacklist getFD()Ljava/io/FileDescriptor;
    .registers 2

    .line 1040
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    return-object v0
.end method

.method public blacklist getFDVal()I
    .registers 2

    .line 1044
    iget v0, p0, Lsun/nio/ch/SocketChannelImpl;->fdVal:I

    return v0
.end method

.method public whitelist test-api getLocalAddress()Ljava/net/SocketAddress;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 189
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 191
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    invoke-static {v1}, Lsun/nio/ch/Net;->getRevealedLocalAddress(Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 192
    :catchall_11
    move-exception v1

    goto :goto_19

    .line 190
    :cond_13
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 192
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_11

    throw v1
.end method

.method public whitelist test-api getOption(Ljava/net/SocketOption;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/SocketOption<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    .local p1, "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    if-eqz p1, :cond_6f

    .line 243
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->supportedOptions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 246
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 247
    :try_start_f
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 250
    sget-object v1, Ljava/net/StandardSocketOptions;->SO_REUSEADDR:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_29

    .line 251
    invoke-static {}, Lsun/nio/ch/Net;->useExclusiveBind()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 254
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isReuseAddress:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 266
    :catchall_27
    move-exception v1

    goto :goto_51

    .line 258
    :cond_29
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_TOS:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_41

    .line 259
    invoke-static {}, Lsun/nio/ch/Net;->isIPv6Available()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 260
    sget-object v1, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    goto :goto_38

    :cond_36
    sget-object v1, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    :goto_38
    nop

    .line 261
    .local v1, "family":Ljava/net/ProtocolFamily;
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v2, v1, p1}, Lsun/nio/ch/Net;->getSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;)Ljava/lang/Object;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 265
    .end local v1    # "family":Ljava/net/ProtocolFamily;
    :cond_41
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v2, Lsun/nio/ch/Net;->UNSPEC:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1}, Lsun/nio/ch/Net;->getSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;)Ljava/lang/Object;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 248
    :cond_4b
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    throw v1

    .line 266
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    :goto_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_f .. :try_end_52} :catchall_27

    throw v1

    .line 244
    :cond_53
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' not supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 242
    :cond_6f
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api getRemoteAddress()Ljava/net/SocketAddress;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 198
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 200
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 201
    :catchall_d
    move-exception v1

    goto :goto_15

    .line 199
    :cond_f
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 201
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method protected whitelist test-api implCloseSelectableChannel()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 873
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 874
    const/4 v1, 0x0

    :try_start_4
    iput-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    .line 875
    iput-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    .line 882
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1c

    .line 884
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v1}, Ldalvik/system/CloseGuard;->close()V

    .line 885
    sget-object v1, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, v2}, Lsun/nio/ch/NativeDispatcher;->preClose(Ljava/io/FileDescriptor;)V

    goto :goto_1c

    .line 910
    :catchall_1a
    move-exception v1

    goto :goto_3f

    .line 892
    :cond_1c
    :goto_1c
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_29

    .line 893
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    invoke-static {v1, v2}, Lsun/nio/ch/NativeThread;->signal(J)V

    .line 895
    :cond_29
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_34

    .line 896
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    invoke-static {v1, v2}, Lsun/nio/ch/NativeThread;->signal(J)V

    .line 908
    :cond_34
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isRegistered()Z

    move-result v1

    if-nez v1, :cond_3d

    .line 909
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->kill()V

    .line 910
    :cond_3d
    monitor-exit v0

    .line 911
    return-void

    .line 910
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_4 .. :try_end_40} :catchall_1a

    throw v1
.end method

.method protected whitelist test-api implConfigureBlocking(Z)V
    .registers 3
    .param p1, "block"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 593
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0, p1}, Lsun/nio/ch/IOUtil;->configureBlocking(Ljava/io/FileDescriptor;Z)V

    .line 594
    return-void
.end method

.method public whitelist test-api isConnected()Z
    .registers 4

    .line 635
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 636
    :try_start_3
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    monitor-exit v0

    return v1

    .line 637
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public whitelist test-api isConnectionPending()Z
    .registers 4

    .line 641
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 642
    :try_start_3
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_9

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    monitor-exit v0

    return v2

    .line 643
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public blacklist isInputOpen()Z
    .registers 3

    .line 856
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 857
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    monitor-exit v0

    return v1

    .line 858
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist isOutputOpen()Z
    .registers 3

    .line 862
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 863
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    monitor-exit v0

    return v1

    .line 864
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist kill()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 914
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 915
    :try_start_3
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_c

    .line 916
    monitor-exit v0

    return-void

    .line 932
    :catchall_a
    move-exception v1

    goto :goto_33

    .line 917
    :cond_c
    iget v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_15

    .line 918
    iput v2, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 919
    monitor-exit v0

    return-void

    .line 921
    :cond_15
    nop

    .line 926
    iget-wide v3, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_2e

    iget-wide v3, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_2e

    .line 927
    sget-object v1, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, v3}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 928
    iput v2, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    goto :goto_31

    .line 930
    :cond_2e
    const/4 v1, 0x3

    iput v1, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    .line 932
    :goto_31
    monitor-exit v0

    .line 933
    return-void

    .line 932
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_a

    throw v1
.end method

.method public blacklist localAddress()Ljava/net/InetSocketAddress;
    .registers 3

    .line 597
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 598
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 599
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method blacklist poll(IJ)I
    .registers 11
    .param p1, "events"    # I
    .param p2, "timeout"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1005
    nop

    .line 1007
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1008
    const/4 v1, 0x0

    .line 1010
    .local v1, "n":I
    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_7
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 1011
    iget-object v4, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_3e

    .line 1012
    :try_start_d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5

    if-nez v5, :cond_24

    .line 1013
    monitor-exit v4
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_22

    .line 1018
    :try_start_14
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 1019
    if-lez v1, :cond_1a

    goto :goto_1b

    :cond_1a
    move v2, v3

    :goto_1b
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_20

    .line 1013
    return v3

    .line 1022
    .end local v1    # "n":I
    :catchall_20
    move-exception v1

    goto :goto_4e

    .line 1015
    .restart local v1    # "n":I
    :catchall_22
    move-exception v5

    goto :goto_40

    .line 1014
    :cond_24
    :try_start_24
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v5

    iput-wide v5, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 1015
    monitor-exit v4
    :try_end_2b
    .catchall {:try_start_24 .. :try_end_2b} :catchall_22

    .line 1016
    :try_start_2b
    iget-object v4, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v4, p1, p2, p3}, Lsun/nio/ch/Net;->poll(Ljava/io/FileDescriptor;IJ)I

    move-result v4
    :try_end_31
    .catchall {:try_start_2b .. :try_end_31} :catchall_3e

    .line 1018
    .end local v1    # "n":I
    .local v4, "n":I
    :try_start_31
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 1019
    if-lez v4, :cond_37

    goto :goto_38

    :cond_37
    move v2, v3

    :goto_38
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1020
    nop

    .line 1021
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_31 .. :try_end_3d} :catchall_20

    return v4

    .line 1018
    .end local v4    # "n":I
    .restart local v1    # "n":I
    :catchall_3e
    move-exception v4

    goto :goto_42

    .line 1015
    :goto_40
    :try_start_40
    monitor-exit v4
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_22

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "events":I
    .end local p2    # "timeout":J
    :try_start_41
    throw v5
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_3e

    .line 1018
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "events":I
    .restart local p2    # "timeout":J
    :goto_42
    :try_start_42
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 1019
    if-lez v1, :cond_48

    goto :goto_49

    :cond_48
    move v2, v3

    :goto_49
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1020
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "events":I
    .end local p2    # "timeout":J
    throw v4

    .line 1022
    .end local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "events":I
    .restart local p2    # "timeout":J
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_42 .. :try_end_4f} :catchall_20

    throw v1
.end method

.method public whitelist test-api read(Ljava/nio/ByteBuffer;)I
    .registers 12
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    if-eqz p1, :cond_a8

    .line 340
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 341
    :try_start_5
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->ensureReadOpen()Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_11

    .line 342
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_e

    return v2

    .line 460
    :catchall_e
    move-exception v1

    goto/16 :goto_a6

    .line 343
    :cond_11
    const/4 v1, 0x0

    .line 349
    .local v1, "n":I
    const/4 v3, 0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    :try_start_15
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 351
    iget-object v6, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_5f

    .line 352
    :try_start_1b
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7

    if-nez v7, :cond_43

    .line 360
    monitor-exit v6
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_41

    .line 431
    :try_start_22
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 448
    if-gtz v1, :cond_29

    if-ne v1, v4, :cond_2a

    :cond_29
    goto :goto_2b

    :cond_2a
    move v3, v5

    :goto_2b
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 452
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_e

    .line 453
    if-gtz v1, :cond_3c

    :try_start_33
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v4, :cond_3c

    .line 454
    monitor-exit v3
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_3a

    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_e

    return v2

    .line 455
    :catchall_3a
    move-exception v2

    goto :goto_3f

    :cond_3c
    :try_start_3c
    monitor-exit v3
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3a

    .line 457
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_e

    .line 360
    return v5

    .line 455
    :goto_3f
    :try_start_3f
    monitor-exit v3
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3a

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_40
    :try_start_40
    throw v2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_e

    .line 368
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_41
    move-exception v7

    goto :goto_84

    .line 367
    :cond_43
    :try_start_43
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v7

    iput-wide v7, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 368
    monitor-exit v6
    :try_end_4a
    .catchall {:try_start_43 .. :try_end_4a} :catchall_41

    .line 421
    :goto_4a
    :try_start_4a
    iget-object v6, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v7, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    const-wide/16 v8, -0x1

    invoke-static {v6, p1, v8, v9, v7}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v6

    move v1, v6

    .line 422
    const/4 v6, -0x3

    if-ne v1, v6, :cond_61

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v6

    if-eqz v6, :cond_61

    .line 425
    goto :goto_4a

    .line 431
    :catchall_5f
    move-exception v6

    goto :goto_86

    .line 427
    :cond_61
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v6
    :try_end_65
    .catchall {:try_start_4a .. :try_end_65} :catchall_5f

    .line 431
    :try_start_65
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 448
    if-gtz v1, :cond_6c

    if-ne v1, v4, :cond_6d

    :cond_6c
    goto :goto_6e

    :cond_6d
    move v3, v5

    :goto_6e
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 452
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_74
    .catchall {:try_start_65 .. :try_end_74} :catchall_e

    .line 453
    if-gtz v1, :cond_7f

    :try_start_76
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v4, :cond_7f

    .line 454
    monitor-exit v3
    :try_end_7b
    .catchall {:try_start_76 .. :try_end_7b} :catchall_7d

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_e

    return v2

    .line 455
    :catchall_7d
    move-exception v2

    goto :goto_82

    :cond_7f
    :try_start_7f
    monitor-exit v3
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7d

    .line 457
    :try_start_80
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_e

    .line 427
    return v6

    .line 455
    :goto_82
    :try_start_82
    monitor-exit v3
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_7d

    goto :goto_40

    .line 368
    :goto_84
    :try_start_84
    monitor-exit v6
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_41

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_85
    throw v7
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_5f

    .line 431
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_86
    :try_start_86
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 448
    if-gtz v1, :cond_8d

    if-ne v1, v4, :cond_8e

    :cond_8d
    goto :goto_8f

    :cond_8e
    move v3, v5

    :goto_8f
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 452
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_95
    .catchall {:try_start_86 .. :try_end_95} :catchall_e

    .line 453
    if-gtz v1, :cond_a0

    :try_start_97
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v4, :cond_a0

    .line 454
    monitor-exit v3
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_9e

    :try_start_9c
    monitor-exit v0
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_e

    return v2

    .line 455
    :catchall_9e
    move-exception v2

    goto :goto_a4

    :cond_a0
    :try_start_a0
    monitor-exit v3
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9e

    .line 457
    nop

    .line 459
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_a3
    throw v6
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_e

    .line 455
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_a4
    :try_start_a4
    monitor-exit v3
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_9e

    goto :goto_40

    .line 460
    .end local v1    # "n":I
    :goto_a6
    :try_start_a6
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_e

    throw v1

    .line 338
    :cond_a8
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api read([Ljava/nio/ByteBuffer;II)J
    .registers 22
    .param p1, "dsts"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 466
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    if-ltz v3, :cond_d7

    if-ltz v4, :cond_d7

    array-length v0, v2

    sub-int/2addr v0, v4

    if-gt v3, v0, :cond_d7

    .line 468
    iget-object v5, v1, Lsun/nio/ch/SocketChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v5

    .line 469
    :try_start_13
    invoke-direct {v1}, Lsun/nio/ch/SocketChannelImpl;->ensureReadOpen()Z

    move-result v0

    const-wide/16 v6, -0x1

    if-nez v0, :cond_20

    .line 470
    monitor-exit v5
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1d

    return-wide v6

    .line 495
    :catchall_1d
    move-exception v0

    goto/16 :goto_d5

    .line 471
    :cond_20
    const-wide/16 v8, 0x0

    .line 473
    .local v8, "n":J
    const-wide/16 v12, -0x2

    const-wide/16 v14, 0x0

    :try_start_26
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_aa

    .line 474
    move-wide/from16 v16, v6

    :try_start_2b
    iget-object v6, v1, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_7b

    .line 475
    :try_start_2e
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 476
    monitor-exit v6
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_5c

    .line 487
    :try_start_35
    invoke-direct {v1}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 488
    cmp-long v0, v8, v14

    if-gtz v0, :cond_40

    cmp-long v0, v8, v12

    if-nez v0, :cond_41

    :cond_40
    goto :goto_43

    :cond_41
    const/4 v10, 0x0

    goto :goto_44

    :goto_43
    const/4 v10, 0x1

    :goto_44
    invoke-virtual {v1, v10}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 489
    iget-object v6, v1, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_1d

    .line 490
    cmp-long v0, v8, v14

    if-gtz v0, :cond_57

    :try_start_4e
    iget-boolean v0, v1, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v0, :cond_57

    .line 491
    monitor-exit v6
    :try_end_53
    .catchall {:try_start_4e .. :try_end_53} :catchall_55

    :try_start_53
    monitor-exit v5
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_1d

    return-wide v16

    .line 492
    :catchall_55
    move-exception v0

    goto :goto_5a

    :cond_57
    :try_start_57
    monitor-exit v6
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_55

    .line 493
    :try_start_58
    monitor-exit v5
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_1d

    .line 476
    return-wide v14

    .line 492
    :goto_5a
    :try_start_5a
    monitor-exit v6
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_55

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :goto_5b
    :try_start_5b
    throw v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_1d

    .line 478
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_5c
    move-exception v0

    goto :goto_a8

    .line 477
    :cond_5e
    :try_start_5e
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v10

    iput-wide v10, v1, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    .line 478
    monitor-exit v6
    :try_end_65
    .catchall {:try_start_5e .. :try_end_65} :catchall_5c

    .line 481
    :goto_65
    :try_start_65
    iget-object v0, v1, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v6, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    invoke-static {v0, v2, v3, v4, v6}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v10

    move-wide v8, v10

    .line 482
    const-wide/16 v10, -0x3

    cmp-long v0, v8, v10

    if-nez v0, :cond_7d

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 483
    goto :goto_65

    .line 487
    :catchall_7b
    move-exception v0

    goto :goto_ad

    .line 484
    :cond_7d
    invoke-static {v8, v9}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v10
    :try_end_81
    .catchall {:try_start_65 .. :try_end_81} :catchall_7b

    .line 487
    :try_start_81
    invoke-direct {v1}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 488
    cmp-long v0, v8, v14

    if-gtz v0, :cond_8c

    cmp-long v0, v8, v12

    if-nez v0, :cond_8d

    :cond_8c
    goto :goto_8f

    :cond_8d
    const/4 v7, 0x0

    goto :goto_90

    :goto_8f
    const/4 v7, 0x1

    :goto_90
    invoke-virtual {v1, v7}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 489
    iget-object v6, v1, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_96
    .catchall {:try_start_81 .. :try_end_96} :catchall_1d

    .line 490
    cmp-long v0, v8, v14

    if-gtz v0, :cond_a3

    :try_start_9a
    iget-boolean v0, v1, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v0, :cond_a3

    .line 491
    monitor-exit v6
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_a1

    :try_start_9f
    monitor-exit v5
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_1d

    return-wide v16

    .line 492
    :catchall_a1
    move-exception v0

    goto :goto_a6

    :cond_a3
    :try_start_a3
    monitor-exit v6
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a1

    .line 493
    :try_start_a4
    monitor-exit v5
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_1d

    .line 484
    return-wide v10

    .line 492
    :goto_a6
    :try_start_a6
    monitor-exit v6
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a1

    goto :goto_5b

    .line 478
    :goto_a8
    :try_start_a8
    monitor-exit v6
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_5c

    .end local v8    # "n":J
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_a9
    throw v0
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_7b

    .line 487
    .restart local v8    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_aa
    move-exception v0

    move-wide/from16 v16, v6

    :goto_ad
    :try_start_ad
    invoke-direct {v1}, Lsun/nio/ch/SocketChannelImpl;->readerCleanup()V

    .line 488
    cmp-long v6, v8, v14

    if-gtz v6, :cond_b8

    cmp-long v6, v8, v12

    if-nez v6, :cond_b9

    :cond_b8
    goto :goto_bb

    :cond_b9
    const/4 v10, 0x0

    goto :goto_bc

    :goto_bb
    const/4 v10, 0x1

    :goto_bc
    invoke-virtual {v1, v10}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 489
    iget-object v6, v1, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_c2
    .catchall {:try_start_ad .. :try_end_c2} :catchall_1d

    .line 490
    cmp-long v7, v8, v14

    if-gtz v7, :cond_cf

    :try_start_c6
    iget-boolean v7, v1, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v7, :cond_cf

    .line 491
    monitor-exit v6
    :try_end_cb
    .catchall {:try_start_c6 .. :try_end_cb} :catchall_cd

    :try_start_cb
    monitor-exit v5
    :try_end_cc
    .catchall {:try_start_cb .. :try_end_cc} :catchall_1d

    return-wide v16

    .line 492
    :catchall_cd
    move-exception v0

    goto :goto_d3

    :cond_cf
    :try_start_cf
    monitor-exit v6
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_cd

    .line 493
    nop

    .line 494
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_d2
    throw v0
    :try_end_d3
    .catchall {:try_start_d2 .. :try_end_d3} :catchall_1d

    .line 492
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_d3
    :try_start_d3
    monitor-exit v6
    :try_end_d4
    .catchall {:try_start_d3 .. :try_end_d4} :catchall_cd

    goto :goto_5b

    .line 495
    .end local v8    # "n":J
    :goto_d5
    :try_start_d5
    monitor-exit v5
    :try_end_d6
    .catchall {:try_start_d5 .. :try_end_d6} :catchall_1d

    throw v0

    .line 467
    :cond_d7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public blacklist remoteAddress()Ljava/net/SocketAddress;
    .registers 3

    .line 603
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 604
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 605
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method blacklist sendOutOfBandData(B)I
    .registers 10
    .param p1, "b"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 565
    :try_start_3
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->ensureWriteOpen()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_38

    .line 566
    const/4 v1, 0x0

    .line 568
    .local v1, "n":I
    const/4 v2, 0x1

    const/4 v3, -0x2

    const/4 v4, 0x0

    :try_start_a
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 569
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_57

    .line 570
    :try_start_10
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v6

    if-nez v6, :cond_3f

    .line 571
    monitor-exit v5
    :try_end_17
    .catchall {:try_start_10 .. :try_end_17} :catchall_3d

    .line 581
    :try_start_17
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 582
    if-gtz v1, :cond_1e

    if-ne v1, v3, :cond_1f

    :cond_1e
    goto :goto_20

    :cond_1f
    move v2, v4

    :goto_20
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 583
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_26
    .catchall {:try_start_17 .. :try_end_26} :catchall_38

    .line 584
    if-gtz v1, :cond_2c

    :try_start_28
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_2d

    :cond_2c
    goto :goto_35

    .line 585
    :cond_2d
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    throw v3

    .line 586
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :catchall_33
    move-exception v3

    goto :goto_3b

    :goto_35
    monitor-exit v2
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_33

    .line 587
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_38

    .line 571
    return v4

    .line 589
    .end local v1    # "n":I
    :catchall_38
    move-exception v1

    goto/16 :goto_a6

    .line 586
    .restart local v1    # "n":I
    :goto_3b
    :try_start_3b
    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_33

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    :goto_3c
    :try_start_3c
    throw v3
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_38

    .line 573
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :catchall_3d
    move-exception v6

    goto :goto_80

    .line 572
    :cond_3f
    :try_start_3f
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v6

    iput-wide v6, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 573
    monitor-exit v5
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_3d

    .line 575
    :goto_46
    :try_start_46
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v5, p1}, Lsun/nio/ch/SocketChannelImpl;->sendOutOfBandData(Ljava/io/FileDescriptor;B)I

    move-result v5

    move v1, v5

    .line 576
    const/4 v5, -0x3

    if-ne v1, v5, :cond_59

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5

    if-eqz v5, :cond_59

    .line 577
    goto :goto_46

    .line 581
    :catchall_57
    move-exception v5

    goto :goto_82

    .line 578
    :cond_59
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v5
    :try_end_5d
    .catchall {:try_start_46 .. :try_end_5d} :catchall_57

    .line 581
    :try_start_5d
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 582
    if-gtz v1, :cond_64

    if-ne v1, v3, :cond_65

    :cond_64
    goto :goto_66

    :cond_65
    move v2, v4

    :goto_66
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 583
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_6c
    .catchall {:try_start_5d .. :try_end_6c} :catchall_38

    .line 584
    if-gtz v1, :cond_72

    :try_start_6e
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_73

    :cond_72
    goto :goto_7b

    .line 585
    :cond_73
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    throw v3

    .line 586
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :catchall_79
    move-exception v3

    goto :goto_7e

    :goto_7b
    monitor-exit v2
    :try_end_7c
    .catchall {:try_start_6e .. :try_end_7c} :catchall_79

    .line 587
    :try_start_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_38

    .line 578
    return v5

    .line 586
    :goto_7e
    :try_start_7e
    monitor-exit v2
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_79

    goto :goto_3c

    .line 573
    :goto_80
    :try_start_80
    monitor-exit v5
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_3d

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    :try_start_81
    throw v6
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_57

    .line 581
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :goto_82
    :try_start_82
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 582
    if-gtz v1, :cond_89

    if-ne v1, v3, :cond_8a

    :cond_89
    goto :goto_8b

    :cond_8a
    move v2, v4

    :goto_8b
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 583
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_91
    .catchall {:try_start_82 .. :try_end_91} :catchall_38

    .line 584
    if-gtz v1, :cond_97

    :try_start_93
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_98

    :cond_97
    goto :goto_a0

    .line 585
    :cond_98
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    throw v3

    .line 586
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :catchall_9e
    move-exception v3

    goto :goto_a4

    :goto_a0
    monitor-exit v2
    :try_end_a1
    .catchall {:try_start_93 .. :try_end_a1} :catchall_9e

    .line 587
    nop

    .line 588
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "b":B
    :try_start_a3
    throw v5
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_38

    .line 586
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "b":B
    :goto_a4
    :try_start_a4
    monitor-exit v2
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_9e

    goto :goto_3c

    .line 589
    .end local v1    # "n":I
    :goto_a6
    :try_start_a6
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_38

    throw v1
.end method

.method public bridge synthetic whitelist test-api setOption(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/nio/channels/NetworkChannel;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p0, p1, p2}, Lsun/nio/ch/SocketChannelImpl;->setOption(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/nio/channels/SocketChannel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api setOption(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/nio/channels/SocketChannel;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/SocketOption<",
            "TT;>;TT;)",
            "Ljava/nio/channels/SocketChannel;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    .local p1, "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .local p2, "value":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_70

    .line 210
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->supportedOptions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 213
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 214
    :try_start_f
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 217
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_TOS:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_2e

    .line 218
    invoke-static {}, Lsun/nio/ch/Net;->isIPv6Available()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 219
    sget-object v1, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    goto :goto_26

    .line 233
    :catchall_22
    move-exception v1

    goto :goto_52

    .line 219
    :cond_24
    sget-object v1, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    :goto_26
    nop

    .line 220
    .local v1, "family":Ljava/net/ProtocolFamily;
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v2, v1, p1, p2}, Lsun/nio/ch/Net;->setSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;Ljava/lang/Object;)V

    .line 221
    monitor-exit v0

    return-object p0

    .line 224
    .end local v1    # "family":Ljava/net/ProtocolFamily;
    :cond_2e
    sget-object v1, Ljava/net/StandardSocketOptions;->SO_REUSEADDR:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_43

    invoke-static {}, Lsun/nio/ch/Net;->useExclusiveBind()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 226
    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isReuseAddress:Z

    .line 227
    monitor-exit v0

    return-object p0

    .line 231
    :cond_43
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v2, Lsun/nio/ch/Net;->UNSPEC:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1, p2}, Lsun/nio/ch/Net;->setSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;Ljava/lang/Object;)V

    .line 232
    monitor-exit v0

    return-object p0

    .line 215
    :cond_4c
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .end local p2    # "value":Ljava/lang/Object;, "TT;"
    throw v1

    .line 233
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .restart local p2    # "value":Ljava/lang/Object;, "TT;"
    :goto_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_f .. :try_end_53} :catchall_22

    throw v1

    .line 211
    :cond_54
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' not supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_70
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api shutdownInput()Ljava/nio/channels/SocketChannel;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 823
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 824
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 826
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 828
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-eqz v1, :cond_2b

    .line 829
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lsun/nio/ch/Net;->shutdown(Ljava/io/FileDescriptor;I)V

    .line 830
    iget-wide v3, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_29

    .line 831
    iget-wide v3, p0, Lsun/nio/ch/SocketChannelImpl;->readerThread:J

    invoke-static {v3, v4}, Lsun/nio/ch/NativeThread;->signal(J)V

    goto :goto_29

    .line 835
    :catchall_27
    move-exception v1

    goto :goto_39

    .line 832
    :cond_29
    :goto_29
    iput-boolean v2, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    .line 834
    :cond_2b
    monitor-exit v0

    return-object p0

    .line 827
    :cond_2d
    new-instance v1, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v1}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 825
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_33
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 835
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_27

    throw v1
.end method

.method public whitelist test-api shutdownOutput()Ljava/nio/channels/SocketChannel;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 840
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 841
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 843
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 845
    iget-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v1, :cond_2c

    .line 846
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lsun/nio/ch/Net;->shutdown(Ljava/io/FileDescriptor;I)V

    .line 847
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_29

    .line 848
    iget-wide v1, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    invoke-static {v1, v2}, Lsun/nio/ch/NativeThread;->signal(J)V

    goto :goto_29

    .line 852
    :catchall_27
    move-exception v1

    goto :goto_3a

    .line 849
    :cond_29
    :goto_29
    const/4 v1, 0x0

    iput-boolean v1, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    .line 851
    :cond_2c
    monitor-exit v0

    return-object p0

    .line 844
    :cond_2e
    new-instance v1, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v1}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 842
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :cond_34
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    throw v1

    .line 852
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_27

    throw v1
.end method

.method public whitelist test-api socket()Ljava/net/Socket;
    .registers 3

    .line 179
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 180
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->socket:Ljava/net/Socket;

    if-nez v1, :cond_10

    .line 181
    invoke-static {p0}, Lsun/nio/ch/SocketAdaptor;->create(Lsun/nio/ch/SocketChannelImpl;)Ljava/net/Socket;

    move-result-object v1

    iput-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->socket:Ljava/net/Socket;

    goto :goto_10

    .line 183
    :catchall_e
    move-exception v1

    goto :goto_14

    .line 182
    :cond_10
    :goto_10
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->socket:Ljava/net/Socket;

    monitor-exit v0

    return-object v1

    .line 183
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    throw v1
.end method

.method public final whitelist test-api supportedOptions()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/net/SocketOption<",
            "*>;>;"
        }
    .end annotation

    .line 292
    sget-object v0, Lsun/nio/ch/SocketChannelImpl$DefaultOptionsHolder;->defaultOptions:Ljava/util/Set;

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 1049
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1050
    .local v0, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1051
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1052
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-nez v1, :cond_25

    .line 1053
    const-string v1, "closed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_7e

    .line 1055
    :cond_25
    iget-object v1, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1056
    :try_start_28
    iget v2, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    packed-switch v2, :pswitch_data_8a

    goto :goto_55

    .line 1064
    :pswitch_2e
    const-string v2, "connected"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1065
    iget-boolean v2, p0, Lsun/nio/ch/SocketChannelImpl;->isInputOpen:Z

    if-nez v2, :cond_3f

    .line 1066
    const-string v2, " ishut"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3f

    .line 1080
    :catchall_3d
    move-exception v2

    goto :goto_88

    .line 1067
    :cond_3f
    :goto_3f
    iget-boolean v2, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-nez v2, :cond_55

    .line 1068
    const-string v2, " oshut"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_55

    .line 1061
    :pswitch_49
    const-string v2, "connection-pending"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1062
    goto :goto_55

    .line 1058
    :pswitch_4f
    const-string v2, "unconnected"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1059
    nop

    .line 1071
    :cond_55
    :goto_55
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->localAddress()Ljava/net/InetSocketAddress;

    move-result-object v2

    .line 1072
    .local v2, "addr":Ljava/net/InetSocketAddress;
    if-eqz v2, :cond_67

    .line 1073
    const-string v3, " local="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1074
    invoke-static {v2}, Lsun/nio/ch/Net;->getRevealedLocalAddressAsString(Ljava/net/InetSocketAddress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1076
    :cond_67
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->remoteAddress()Ljava/net/SocketAddress;

    move-result-object v3

    if-eqz v3, :cond_7d

    .line 1077
    const-string v3, " remote="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1078
    invoke-virtual {p0}, Lsun/nio/ch/SocketChannelImpl;->remoteAddress()Ljava/net/SocketAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1080
    .end local v2    # "addr":Ljava/net/InetSocketAddress;
    :cond_7d
    monitor-exit v1
    :try_end_7e
    .catchall {:try_start_28 .. :try_end_7e} :catchall_3d

    .line 1082
    :goto_7e
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1083
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1080
    :goto_88
    :try_start_88
    monitor-exit v1
    :try_end_89
    .catchall {:try_start_88 .. :try_end_89} :catchall_3d

    throw v2

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_4f
        :pswitch_49
        :pswitch_2e
    .end packed-switch
.end method

.method public blacklist translateAndSetInterestOps(ILsun/nio/ch/SelectionKeyImpl;)V
    .registers 5
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1029
    const/4 v0, 0x0

    .line 1030
    .local v0, "newOps":I
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_8

    .line 1031
    sget-short v1, Lsun/nio/ch/Net;->POLLIN:S

    or-int/2addr v0, v1

    .line 1032
    :cond_8
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_f

    .line 1033
    sget-short v1, Lsun/nio/ch/Net;->POLLOUT:S

    or-int/2addr v0, v1

    .line 1034
    :cond_f
    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_16

    .line 1035
    sget-short v1, Lsun/nio/ch/Net;->POLLCONN:S

    or-int/2addr v0, v1

    .line 1036
    :cond_16
    iget-object v1, p2, Lsun/nio/ch/SelectionKeyImpl;->selector:Lsun/nio/ch/SelectorImpl;

    invoke-virtual {v1, p2, v0}, Lsun/nio/ch/SelectorImpl;->putEventOps(Lsun/nio/ch/SelectionKeyImpl;I)V

    .line 1037
    return-void
.end method

.method public blacklist translateAndSetReadyOps(ILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 4
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1000
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lsun/nio/ch/SocketChannelImpl;->translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z

    move-result v0

    return v0
.end method

.method public blacklist translateAndUpdateReadyOps(ILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 4
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 996
    invoke-virtual {p2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lsun/nio/ch/SocketChannelImpl;->translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z

    move-result v0

    return v0
.end method

.method public blacklist translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 11
    .param p1, "ops"    # I
    .param p2, "initialOps"    # I
    .param p3, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 954
    invoke-virtual {p3}, Lsun/nio/ch/SelectionKeyImpl;->nioInterestOps()I

    move-result v0

    .line 955
    .local v0, "intOps":I
    invoke-virtual {p3}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps()I

    move-result v1

    .line 956
    .local v1, "oldOps":I
    move v2, p2

    .line 958
    .local v2, "newOps":I
    sget-short v3, Lsun/nio/ch/Net;->POLLNVAL:S

    and-int/2addr v3, p1

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    .line 962
    return v4

    .line 965
    :cond_10
    sget-short v3, Lsun/nio/ch/Net;->POLLERR:S

    sget-short v5, Lsun/nio/ch/Net;->POLLHUP:S

    or-int/2addr v3, v5

    and-int/2addr v3, p1

    const/4 v5, 0x1

    if-eqz v3, :cond_25

    .line 966
    move v2, v0

    .line 967
    invoke-virtual {p3, v2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps(I)V

    .line 970
    iput-boolean v5, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    .line 971
    not-int v3, v1

    and-int/2addr v3, v2

    if-eqz v3, :cond_24

    move v4, v5

    :cond_24
    return v4

    .line 974
    :cond_25
    sget-short v3, Lsun/nio/ch/Net;->POLLIN:S

    and-int/2addr v3, p1

    const/4 v6, 0x2

    if-eqz v3, :cond_35

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_35

    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v3, v6, :cond_35

    .line 977
    or-int/lit8 v2, v2, 0x1

    .line 979
    :cond_35
    sget-short v3, Lsun/nio/ch/Net;->POLLCONN:S

    and-int/2addr v3, p1

    if-eqz v3, :cond_4a

    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_4a

    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-eqz v3, :cond_46

    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v3, v5, :cond_4a

    .line 982
    :cond_46
    or-int/lit8 v2, v2, 0x8

    .line 983
    iput-boolean v5, p0, Lsun/nio/ch/SocketChannelImpl;->readyToConnect:Z

    .line 986
    :cond_4a
    sget-short v3, Lsun/nio/ch/Net;->POLLOUT:S

    and-int/2addr v3, p1

    if-eqz v3, :cond_59

    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_59

    iget v3, p0, Lsun/nio/ch/SocketChannelImpl;->state:I

    if-ne v3, v6, :cond_59

    .line 989
    or-int/lit8 v2, v2, 0x4

    .line 991
    :cond_59
    invoke-virtual {p3, v2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps(I)V

    .line 992
    not-int v3, v1

    and-int/2addr v3, v2

    if-eqz v3, :cond_61

    move v4, v5

    :cond_61
    return v4
.end method

.method public whitelist test-api write(Ljava/nio/ByteBuffer;)I
    .registers 11
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 499
    if-eqz p1, :cond_ae

    .line 501
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 502
    :try_start_5
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->ensureWriteOpen()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_3a

    .line 503
    const/4 v1, 0x0

    .line 505
    .local v1, "n":I
    const/4 v2, 0x1

    const/4 v3, -0x2

    const/4 v4, 0x0

    :try_start_c
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 506
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_5d

    .line 507
    :try_start_12
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v6

    if-nez v6, :cond_41

    .line 508
    monitor-exit v5
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_3f

    .line 518
    :try_start_19
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 519
    if-gtz v1, :cond_20

    if-ne v1, v3, :cond_21

    :cond_20
    goto :goto_22

    :cond_21
    move v2, v4

    :goto_22
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 520
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_3a

    .line 521
    if-gtz v1, :cond_2e

    :try_start_2a
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_2f

    :cond_2e
    goto :goto_37

    .line 522
    :cond_2f
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v3

    .line 523
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_35
    move-exception v3

    goto :goto_3d

    :goto_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_35

    .line 524
    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_3a

    .line 508
    return v4

    .line 526
    .end local v1    # "n":I
    :catchall_3a
    move-exception v1

    goto/16 :goto_ac

    .line 523
    .restart local v1    # "n":I
    :goto_3d
    :try_start_3d
    monitor-exit v2
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_35

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_3e
    :try_start_3e
    throw v3
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3a

    .line 510
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_3f
    move-exception v6

    goto :goto_86

    .line 509
    :cond_41
    :try_start_41
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v6

    iput-wide v6, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 510
    monitor-exit v5
    :try_end_48
    .catchall {:try_start_41 .. :try_end_48} :catchall_3f

    .line 512
    :goto_48
    :try_start_48
    iget-object v5, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v6, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    const-wide/16 v7, -0x1

    invoke-static {v5, p1, v7, v8, v6}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v5

    move v1, v5

    .line 513
    const/4 v5, -0x3

    if-ne v1, v5, :cond_5f

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5

    if-eqz v5, :cond_5f

    .line 514
    goto :goto_48

    .line 518
    :catchall_5d
    move-exception v5

    goto :goto_88

    .line 515
    :cond_5f
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v5
    :try_end_63
    .catchall {:try_start_48 .. :try_end_63} :catchall_5d

    .line 518
    :try_start_63
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 519
    if-gtz v1, :cond_6a

    if-ne v1, v3, :cond_6b

    :cond_6a
    goto :goto_6c

    :cond_6b
    move v2, v4

    :goto_6c
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 520
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_72
    .catchall {:try_start_63 .. :try_end_72} :catchall_3a

    .line 521
    if-gtz v1, :cond_78

    :try_start_74
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_79

    :cond_78
    goto :goto_81

    .line 522
    :cond_79
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v3

    .line 523
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_7f
    move-exception v3

    goto :goto_84

    :goto_81
    monitor-exit v2
    :try_end_82
    .catchall {:try_start_74 .. :try_end_82} :catchall_7f

    .line 524
    :try_start_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_3a

    .line 515
    return v5

    .line 523
    :goto_84
    :try_start_84
    monitor-exit v2
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_7f

    goto :goto_3e

    .line 510
    :goto_86
    :try_start_86
    monitor-exit v5
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_3f

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_87
    throw v6
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_5d

    .line 518
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_88
    :try_start_88
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 519
    if-gtz v1, :cond_8f

    if-ne v1, v3, :cond_90

    :cond_8f
    goto :goto_91

    :cond_90
    move v2, v4

    :goto_91
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 520
    iget-object v2, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_97
    .catchall {:try_start_88 .. :try_end_97} :catchall_3a

    .line 521
    if-gtz v1, :cond_9d

    :try_start_99
    iget-boolean v3, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v3, :cond_9e

    :cond_9d
    goto :goto_a6

    .line 522
    :cond_9e
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v3

    .line 523
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_a4
    move-exception v3

    goto :goto_aa

    :goto_a6
    monitor-exit v2
    :try_end_a7
    .catchall {:try_start_99 .. :try_end_a7} :catchall_a4

    .line 524
    nop

    .line 525
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_a9
    throw v5
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_3a

    .line 523
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_aa
    :try_start_aa
    monitor-exit v2
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_a4

    goto :goto_3e

    .line 526
    .end local v1    # "n":I
    :goto_ac
    :try_start_ac
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_3a

    throw v1

    .line 500
    :cond_ae
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api write([Ljava/nio/ByteBuffer;II)J
    .registers 16
    .param p1, "srcs"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 532
    if-ltz p2, :cond_cb

    if-ltz p3, :cond_cb

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_cb

    .line 534
    iget-object v0, p0, Lsun/nio/ch/SocketChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 535
    :try_start_b
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->ensureWriteOpen()V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_4a

    .line 536
    const-wide/16 v1, 0x0

    .line 538
    .local v1, "n":J
    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, -0x2

    const-wide/16 v7, 0x0

    :try_start_16
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 539
    iget-object v9, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v9
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_6e

    .line 540
    :try_start_1c
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v10

    if-nez v10, :cond_51

    .line 541
    monitor-exit v9
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_4f

    .line 551
    :try_start_23
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 552
    cmp-long v9, v1, v7

    if-gtz v9, :cond_2e

    cmp-long v5, v1, v5

    if-nez v5, :cond_2f

    :cond_2e
    goto :goto_30

    :cond_2f
    move v3, v4

    :goto_30
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 553
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_36
    .catchall {:try_start_23 .. :try_end_36} :catchall_4a

    .line 554
    cmp-long v4, v1, v7

    if-gtz v4, :cond_3e

    :try_start_3a
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v4, :cond_3f

    :cond_3e
    goto :goto_47

    .line 555
    :cond_3f
    new-instance v4, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v4}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":J
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v4

    .line 556
    .restart local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_45
    move-exception v4

    goto :goto_4d

    :goto_47
    monitor-exit v3
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_45

    .line 557
    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_4a

    .line 541
    return-wide v7

    .line 559
    .end local v1    # "n":J
    :catchall_4a
    move-exception v1

    goto/16 :goto_c9

    .line 556
    .restart local v1    # "n":J
    :goto_4d
    :try_start_4d
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_45

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :goto_4e
    :try_start_4e
    throw v4
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4a

    .line 543
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_4f
    move-exception v10

    goto :goto_9d

    .line 542
    :cond_51
    :try_start_51
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v10

    iput-wide v10, p0, Lsun/nio/ch/SocketChannelImpl;->writerThread:J

    .line 543
    monitor-exit v9
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_4f

    .line 545
    :goto_58
    :try_start_58
    iget-object v9, p0, Lsun/nio/ch/SocketChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v10, Lsun/nio/ch/SocketChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    invoke-static {v9, p1, p2, p3, v10}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v9

    move-wide v1, v9

    .line 546
    const-wide/16 v9, -0x3

    cmp-long v9, v1, v9

    if-nez v9, :cond_70

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-eqz v9, :cond_70

    .line 547
    goto :goto_58

    .line 551
    :catchall_6e
    move-exception v9

    goto :goto_9f

    .line 548
    :cond_70
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v9
    :try_end_74
    .catchall {:try_start_58 .. :try_end_74} :catchall_6e

    .line 551
    :try_start_74
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 552
    cmp-long v11, v1, v7

    if-gtz v11, :cond_7f

    cmp-long v5, v1, v5

    if-nez v5, :cond_80

    :cond_7f
    goto :goto_81

    :cond_80
    move v3, v4

    :goto_81
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 553
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_87
    .catchall {:try_start_74 .. :try_end_87} :catchall_4a

    .line 554
    cmp-long v4, v1, v7

    if-gtz v4, :cond_8f

    :try_start_8b
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v4, :cond_90

    :cond_8f
    goto :goto_98

    .line 555
    :cond_90
    new-instance v4, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v4}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":J
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v4

    .line 556
    .restart local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_96
    move-exception v4

    goto :goto_9b

    :goto_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_8b .. :try_end_99} :catchall_96

    .line 557
    :try_start_99
    monitor-exit v0
    :try_end_9a
    .catchall {:try_start_99 .. :try_end_9a} :catchall_4a

    .line 548
    return-wide v9

    .line 556
    :goto_9b
    :try_start_9b
    monitor-exit v3
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_96

    goto :goto_4e

    .line 543
    :goto_9d
    :try_start_9d
    monitor-exit v9
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_4f

    .end local v1    # "n":J
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_9e
    throw v10
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_6e

    .line 551
    .restart local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_9f
    :try_start_9f
    invoke-direct {p0}, Lsun/nio/ch/SocketChannelImpl;->writerCleanup()V

    .line 552
    cmp-long v10, v1, v7

    if-gtz v10, :cond_aa

    cmp-long v5, v1, v5

    if-nez v5, :cond_ab

    :cond_aa
    goto :goto_ac

    :cond_ab
    move v3, v4

    :goto_ac
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 553
    iget-object v3, p0, Lsun/nio/ch/SocketChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_b2
    .catchall {:try_start_9f .. :try_end_b2} :catchall_4a

    .line 554
    cmp-long v4, v1, v7

    if-gtz v4, :cond_ba

    :try_start_b6
    iget-boolean v4, p0, Lsun/nio/ch/SocketChannelImpl;->isOutputOpen:Z

    if-eqz v4, :cond_bb

    :cond_ba
    goto :goto_c3

    .line 555
    :cond_bb
    new-instance v4, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v4}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "n":J
    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v4

    .line 556
    .restart local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_c1
    move-exception v4

    goto :goto_c7

    :goto_c3
    monitor-exit v3
    :try_end_c4
    .catchall {:try_start_b6 .. :try_end_c4} :catchall_c1

    .line 557
    nop

    .line 558
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_c6
    throw v9
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_4a

    .line 556
    .restart local p0    # "this":Lsun/nio/ch/SocketChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_c7
    :try_start_c7
    monitor-exit v3
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c1

    goto :goto_4e

    .line 559
    .end local v1    # "n":J
    :goto_c9
    :try_start_c9
    monitor-exit v0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_4a

    throw v1

    .line 533
    :cond_cb
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method
