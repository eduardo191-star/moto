.class Lsun/nio/ch/DatagramChannelImpl;
.super Ljava/nio/channels/DatagramChannel;
.source "DatagramChannelImpl.java"

# interfaces
.implements Lsun/nio/ch/SelChImpl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/ch/DatagramChannelImpl$DefaultOptionsHolder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist ST_CONNECTED:I = 0x1

.field private static final blacklist ST_KILLED:I = 0x2

.field private static final blacklist ST_UNCONNECTED:I = 0x0

.field private static final blacklist ST_UNINITIALIZED:I = -0x1

.field private static blacklist nd:Lsun/nio/ch/NativeDispatcher;


# instance fields
.field private blacklist cachedSenderInetAddress:Ljava/net/InetAddress;

.field private blacklist cachedSenderPort:I

.field private final blacklist family:Ljava/net/ProtocolFamily;

.field final blacklist fd:Ljava/io/FileDescriptor;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private final blacklist fdVal:I

.field private final blacklist guard:Ldalvik/system/CloseGuard;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private blacklist isReuseAddress:Z

.field private blacklist localAddress:Ljava/net/InetSocketAddress;

.field private final blacklist readLock:Ljava/lang/Object;

.field private volatile blacklist readerThread:J

.field private blacklist registry:Lsun/nio/ch/MembershipRegistry;

.field private blacklist remoteAddress:Ljava/net/InetSocketAddress;

.field private blacklist reuseAddressEmulated:Z

.field private blacklist sender:Ljava/net/SocketAddress;

.field private blacklist socket:Ljava/net/DatagramSocket;

.field private blacklist state:I

.field private final blacklist stateLock:Ljava/lang/Object;

.field private final blacklist writeLock:Ljava/lang/Object;

.field private volatile blacklist writerThread:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    nop

    .line 53
    new-instance v0, Lsun/nio/ch/DatagramDispatcher;

    invoke-direct {v0}, Lsun/nio/ch/DatagramDispatcher;-><init>()V

    sput-object v0, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    .line 1212
    invoke-static {}, Lsun/nio/ch/DatagramChannelImpl;->initIDs()V

    .line 1213
    return-void
.end method

.method public constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;)V
    .registers 4
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-direct {p0, p1}, Ljava/nio/channels/DatagramChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 70
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 71
    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    .line 95
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 116
    nop

    .line 117
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 123
    invoke-static {}, Lsun/net/ResourceManager;->beforeUdpCreate()V

    .line 125
    :try_start_2b
    invoke-static {}, Lsun/nio/ch/Net;->isIPv6Available()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 126
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    goto :goto_38

    .line 134
    :catch_34
    move-exception v0

    goto :goto_62

    .line 126
    :cond_36
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    :goto_38
    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    .line 127
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lsun/nio/ch/Net;->socket(Ljava/net/ProtocolFamily;Z)Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 128
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v0

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fdVal:I

    .line 129
    iput v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 131
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_60

    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_60

    .line 132
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_60} :catch_34

    .line 137
    :cond_60
    nop

    .line 138
    return-void

    .line 134
    :goto_62
    nop

    .line 135
    .local v0, "ioe":Ljava/io/IOException;
    invoke-static {}, Lsun/net/ResourceManager;->afterUdpClose()V

    .line 136
    throw v0
.end method

.method public constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;Ljava/io/FileDescriptor;)V
    .registers 5
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .param p2, "fd"    # Ljava/io/FileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    invoke-direct {p0, p1}, Ljava/nio/channels/DatagramChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 70
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 71
    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    .line 95
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 116
    nop

    .line 117
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 171
    invoke-static {}, Lsun/nio/ch/Net;->isIPv6Available()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 172
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    goto :goto_33

    :cond_31
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    :goto_33
    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    .line 173
    iput-object p2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 174
    invoke-static {p2}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v0

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fdVal:I

    .line 175
    const/4 v0, 0x0

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 176
    invoke-static {p2}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 178
    if-eqz p2, :cond_55

    invoke-virtual {p2}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 179
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 181
    :cond_55
    return-void
.end method

.method public constructor blacklist <init>(Ljava/nio/channels/spi/SelectorProvider;Ljava/net/ProtocolFamily;)V
    .registers 5
    .param p1, "sp"    # Ljava/nio/channels/spi/SelectorProvider;
    .param p2, "family"    # Ljava/net/ProtocolFamily;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    invoke-direct {p0, p1}, Ljava/nio/channels/DatagramChannel;-><init>(Ljava/nio/channels/spi/SelectorProvider;)V

    .line 70
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 71
    iput-wide v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 79
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    .line 95
    const/4 v0, -0x1

    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 116
    nop

    .line 117
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 144
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    if-eq p2, v0, :cond_42

    sget-object v0, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    if-eq p2, v0, :cond_42

    .line 147
    if-nez p2, :cond_3a

    .line 148
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "\'family\' is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 150
    :cond_3a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Protocol family not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_42
    sget-object v0, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    if-ne p2, v0, :cond_55

    .line 153
    invoke-static {}, Lsun/nio/ch/Net;->isIPv6Available()Z

    move-result v0

    if-eqz v0, :cond_4d

    goto :goto_55

    .line 154
    :cond_4d
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "IPv6 not available"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 157
    :cond_55
    :goto_55
    iput-object p2, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    .line 158
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lsun/nio/ch/Net;->socket(Ljava/net/ProtocolFamily;Z)Ljava/io/FileDescriptor;

    move-result-object v1

    iput-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 159
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v1}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v1

    iput v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fdVal:I

    .line 160
    iput v0, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 162
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 163
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 165
    :cond_7b
    return-void
.end method

.method private static native blacklist disconnect0(Ljava/io/FileDescriptor;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist ensureOpen()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 355
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 357
    return-void

    .line 356
    :cond_7
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw v0
.end method

.method private static native blacklist initIDs()V
.end method

.method private blacklist innerJoin(Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;)Ljava/nio/channels/MembershipKey;
    .registers 16
    .param p1, "group"    # Ljava/net/InetAddress;
    .param p2, "interf"    # Ljava/net/NetworkInterface;
    .param p3, "source"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 846
    invoke-virtual {p1}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v0

    if-eqz v0, :cond_127

    .line 850
    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_1f

    .line 851
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v3, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    if-ne v0, v3, :cond_16

    invoke-static {}, Lsun/nio/ch/Net;->canIPv6SocketJoinIPv4Group()Z

    move-result v0

    if-eqz v0, :cond_17

    :cond_16
    goto :goto_29

    .line 852
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "IPv6 socket cannot join IPv4 multicast group"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 853
    :cond_1f
    instance-of v0, p1, Ljava/net/Inet6Address;

    if-eqz v0, :cond_11f

    .line 854
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v3, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    if-ne v0, v3, :cond_117

    .line 861
    :goto_29
    if-eqz p3, :cond_5a

    .line 862
    invoke-virtual {p3}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v0

    if-nez v0, :cond_52

    .line 864
    invoke-virtual {p3}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v0

    if-nez v0, :cond_4a

    .line 866
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v0, v3, :cond_42

    goto :goto_5a

    .line 867
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Source address is different type to group"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 865
    :cond_4a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Source address is multicast address"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 863
    :cond_52
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Source address is a wildcard address"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 870
    :cond_5a
    :goto_5a
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v8

    .line 871
    .local v8, "sm":Ljava/lang/SecurityManager;
    if-eqz v8, :cond_63

    .line 872
    invoke-virtual {v8, p1}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    .line 874
    :cond_63
    iget-object v9, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v9

    .line 875
    :try_start_66
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_10f

    .line 879
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    if-nez v0, :cond_7b

    .line 880
    new-instance v0, Lsun/nio/ch/MembershipRegistry;

    invoke-direct {v0}, Lsun/nio/ch/MembershipRegistry;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    goto :goto_85

    .line 930
    :catchall_78
    move-exception v0

    goto/16 :goto_115

    .line 883
    :cond_7b
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    invoke-virtual {v0, p1, p2, p3}, Lsun/nio/ch/MembershipRegistry;->checkMembership(Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;)Ljava/nio/channels/MembershipKey;

    move-result-object v0

    .line 884
    .local v0, "key":Ljava/nio/channels/MembershipKey;
    if-eqz v0, :cond_85

    .line 885
    monitor-exit v9

    return-object v0

    .line 889
    .end local v0    # "key":Ljava/nio/channels/MembershipKey;
    :cond_85
    :goto_85
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v5, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    const/4 v6, -0x2

    if-ne v0, v5, :cond_cd

    instance-of v0, p1, Ljava/net/Inet6Address;

    if-nez v0, :cond_96

    .line 890
    invoke-static {}, Lsun/nio/ch/Net;->canJoin6WithIPv4Group()Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 892
    :cond_96
    invoke-virtual {p2}, Ljava/net/NetworkInterface;->getIndex()I

    move-result v0

    .line 893
    .local v0, "index":I
    const/4 v5, -0x1

    if-eq v0, v5, :cond_c4

    .line 897
    invoke-static {p1}, Lsun/nio/ch/Net;->inet6AsByteArray(Ljava/net/InetAddress;)[B

    move-result-object v5

    .line 898
    .local v5, "groupAddress":[B
    if-nez p3, :cond_a5

    const/4 v7, 0x0

    goto :goto_a9

    .line 899
    :cond_a5
    invoke-static {p3}, Lsun/nio/ch/Net;->inet6AsByteArray(Ljava/net/InetAddress;)[B

    move-result-object v7

    :goto_a9
    nop

    .line 902
    .local v7, "sourceAddress":[B
    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v10, v5, v0, v7}, Lsun/nio/ch/Net;->join6(Ljava/io/FileDescriptor;[BI[B)I

    move-result v10

    .line 903
    .local v10, "n":I
    if-eq v10, v6, :cond_bd

    .line 906
    move v6, v0

    .end local v0    # "index":I
    .local v6, "index":I
    new-instance v0, Lsun/nio/ch/MembershipKeyImpl$Type6;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v7}, Lsun/nio/ch/MembershipKeyImpl$Type6;-><init>(Ljava/nio/channels/MulticastChannel;Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;[BI[B)V

    .line 909
    .end local v5    # "groupAddress":[B
    .end local v6    # "index":I
    .end local v7    # "sourceAddress":[B
    .end local v10    # "n":I
    .local v0, "key":Lsun/nio/ch/MembershipKeyImpl;
    goto :goto_f9

    .line 904
    .local v0, "index":I
    .restart local v5    # "groupAddress":[B
    .restart local v7    # "sourceAddress":[B
    .restart local v10    # "n":I
    :cond_bd
    move v6, v0

    .end local v0    # "index":I
    .restart local v6    # "index":I
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .end local v8    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "group":Ljava/net/InetAddress;
    .end local p2    # "interf":Ljava/net/NetworkInterface;
    .end local p3    # "source":Ljava/net/InetAddress;
    throw v0

    .line 894
    .end local v5    # "groupAddress":[B
    .end local v6    # "index":I
    .end local v7    # "sourceAddress":[B
    .end local v10    # "n":I
    .restart local v0    # "index":I
    .restart local v8    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "group":Ljava/net/InetAddress;
    .restart local p2    # "interf":Ljava/net/NetworkInterface;
    .restart local p3    # "source":Ljava/net/InetAddress;
    :cond_c4
    move v6, v0

    .end local v0    # "index":I
    .restart local v6    # "index":I
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Network interface cannot be identified"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v8    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "group":Ljava/net/InetAddress;
    .end local p2    # "interf":Ljava/net/NetworkInterface;
    .end local p3    # "source":Ljava/net/InetAddress;
    throw v0

    .line 911
    .end local v6    # "index":I
    .restart local v8    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "group":Ljava/net/InetAddress;
    .restart local p2    # "interf":Ljava/net/NetworkInterface;
    .restart local p3    # "source":Ljava/net/InetAddress;
    :cond_cd
    invoke-static {p2}, Lsun/nio/ch/Net;->anyInet4Address(Ljava/net/NetworkInterface;)Ljava/net/Inet4Address;

    move-result-object v0

    move-object v10, v0

    .line 912
    .local v10, "target":Ljava/net/Inet4Address;
    if-eqz v10, :cond_107

    .line 915
    invoke-static {p1}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v5

    .line 916
    .local v5, "groupAddress":I
    invoke-static {v10}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v0

    .line 917
    .local v0, "targetAddress":I
    if-nez p3, :cond_e1

    const/4 v2, 0x0

    :goto_df
    move v7, v2

    goto :goto_e6

    :cond_e1
    invoke-static {p3}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v2

    goto :goto_df

    .line 920
    .local v7, "sourceAddress":I
    :goto_e6
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v2, v5, v0, v7}, Lsun/nio/ch/Net;->join4(Ljava/io/FileDescriptor;III)I

    move-result v2

    move v11, v2

    .line 921
    .local v11, "n":I
    if-eq v11, v6, :cond_100

    .line 924
    move v6, v0

    .end local v0    # "targetAddress":I
    .local v6, "targetAddress":I
    new-instance v0, Lsun/nio/ch/MembershipKeyImpl$Type4;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v7}, Lsun/nio/ch/MembershipKeyImpl$Type4;-><init>(Ljava/nio/channels/MulticastChannel;Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;III)V

    .line 928
    .end local v5    # "groupAddress":I
    .end local v6    # "targetAddress":I
    .end local v7    # "sourceAddress":I
    .end local v10    # "target":Ljava/net/Inet4Address;
    .end local v11    # "n":I
    .local v0, "key":Lsun/nio/ch/MembershipKeyImpl;
    :goto_f9
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    invoke-virtual {v2, v0}, Lsun/nio/ch/MembershipRegistry;->add(Lsun/nio/ch/MembershipKeyImpl;)V

    .line 929
    monitor-exit v9

    return-object v0

    .line 922
    .local v0, "targetAddress":I
    .restart local v5    # "groupAddress":I
    .restart local v7    # "sourceAddress":I
    .restart local v10    # "target":Ljava/net/Inet4Address;
    .restart local v11    # "n":I
    :cond_100
    move v6, v0

    .end local v0    # "targetAddress":I
    .restart local v6    # "targetAddress":I
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .end local v8    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "group":Ljava/net/InetAddress;
    .end local p2    # "interf":Ljava/net/NetworkInterface;
    .end local p3    # "source":Ljava/net/InetAddress;
    throw v0

    .line 913
    .end local v5    # "groupAddress":I
    .end local v6    # "targetAddress":I
    .end local v7    # "sourceAddress":I
    .end local v11    # "n":I
    .restart local v8    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "group":Ljava/net/InetAddress;
    .restart local p2    # "interf":Ljava/net/NetworkInterface;
    .restart local p3    # "source":Ljava/net/InetAddress;
    :cond_107
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Network interface not configured for IPv4"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v8    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "group":Ljava/net/InetAddress;
    .end local p2    # "interf":Ljava/net/NetworkInterface;
    .end local p3    # "source":Ljava/net/InetAddress;
    throw v0

    .line 876
    .end local v10    # "target":Ljava/net/Inet4Address;
    .restart local v8    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "group":Ljava/net/InetAddress;
    .restart local p2    # "interf":Ljava/net/NetworkInterface;
    .restart local p3    # "source":Ljava/net/InetAddress;
    :cond_10f
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local v8    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "group":Ljava/net/InetAddress;
    .end local p2    # "interf":Ljava/net/NetworkInterface;
    .end local p3    # "source":Ljava/net/InetAddress;
    throw v0

    .line 930
    .restart local v8    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "group":Ljava/net/InetAddress;
    .restart local p2    # "interf":Ljava/net/NetworkInterface;
    .restart local p3    # "source":Ljava/net/InetAddress;
    :goto_115
    monitor-exit v9
    :try_end_116
    .catchall {:try_start_66 .. :try_end_116} :catchall_78

    throw v0

    .line 855
    .end local v8    # "sm":Ljava/lang/SecurityManager;
    :cond_117
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Only IPv6 sockets can join IPv6 multicast group"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 857
    :cond_11f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Address type not supported"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 847
    :cond_127
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Group not a multicast address"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist receive(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I
    .registers 10
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "dst"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    invoke-virtual {p2}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 426
    .local v0, "pos":I
    invoke-virtual {p2}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 427
    .local v1, "lim":I
    nop

    .line 428
    const/4 v2, 0x0

    if-gt v0, v1, :cond_f

    sub-int v3, v1, v0

    goto :goto_10

    :cond_f
    move v3, v2

    .line 429
    .local v3, "rem":I
    :goto_10
    instance-of v4, p2, Lsun/nio/ch/DirectBuffer;

    if-eqz v4, :cond_1b

    if-lez v3, :cond_1b

    .line 430
    invoke-direct {p0, p1, p2, v3, v0}, Lsun/nio/ch/DatagramChannelImpl;->receiveIntoNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;II)I

    move-result v2

    return v2

    .line 435
    :cond_1b
    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 436
    .local v4, "newSize":I
    invoke-static {v4}, Lsun/nio/ch/Util;->getTemporaryDirectBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 439
    .local v5, "bb":Ljava/nio/ByteBuffer;
    :try_start_24
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v6

    invoke-interface {v6}, Ldalvik/system/BlockGuard$Policy;->onNetwork()V

    .line 441
    invoke-direct {p0, p1, v5, v4, v2}, Lsun/nio/ch/DatagramChannelImpl;->receiveIntoNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;II)I

    move-result v2

    .line 442
    .local v2, "n":I
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 443
    if-lez v2, :cond_3c

    if-lez v3, :cond_3c

    .line 444
    invoke-virtual {p2, v5}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_39
    .catchall {:try_start_24 .. :try_end_39} :catchall_3a

    goto :goto_3c

    .line 447
    .end local v2    # "n":I
    :catchall_3a
    move-exception v2

    goto :goto_41

    .line 445
    .restart local v2    # "n":I
    :cond_3c
    :goto_3c
    nop

    .line 447
    invoke-static {v5}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 445
    return v2

    .line 447
    .end local v2    # "n":I
    :goto_41
    invoke-static {v5}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 448
    throw v2
.end method

.method private native blacklist receive0(Ljava/io/FileDescriptor;JIZ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist receiveIntoNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;II)I
    .registers 15
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "bb"    # Ljava/nio/ByteBuffer;
    .param p3, "rem"    # I
    .param p4, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    move-object v0, p2

    check-cast v0, Lsun/nio/ch/DirectBuffer;

    invoke-interface {v0}, Lsun/nio/ch/DirectBuffer;->address()J

    move-result-wide v0

    int-to-long v2, p4

    add-long v6, v0, v2

    .line 456
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v9

    .line 455
    move-object v4, p0

    move-object v5, p1

    move v8, p3

    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .end local p3    # "rem":I
    .local v5, "fd":Ljava/io/FileDescriptor;
    .local v8, "rem":I
    invoke-direct/range {v4 .. v9}, Lsun/nio/ch/DatagramChannelImpl;->receive0(Ljava/io/FileDescriptor;JIZ)I

    move-result p1

    .line 457
    .local p1, "n":I
    if-lez p1, :cond_1c

    .line 458
    add-int p3, p4, p1

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 459
    :cond_1c
    return p1
.end method

.method private blacklist send(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;Ljava/net/InetSocketAddress;)I
    .registers 10
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "src"    # Ljava/nio/ByteBuffer;
    .param p3, "target"    # Ljava/net/InetSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 526
    instance-of v0, p2, Lsun/nio/ch/DirectBuffer;

    if-eqz v0, :cond_9

    .line 527
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/DatagramChannelImpl;->sendFromNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;Ljava/net/InetSocketAddress;)I

    move-result v0

    return v0

    .line 530
    :cond_9
    invoke-virtual {p2}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 531
    .local v0, "pos":I
    invoke-virtual {p2}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 532
    .local v1, "lim":I
    nop

    .line 533
    if-gt v0, v1, :cond_17

    sub-int v2, v1, v0

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    .line 535
    .local v2, "rem":I
    :goto_18
    invoke-static {v2}, Lsun/nio/ch/Util;->getTemporaryDirectBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 537
    .local v3, "bb":Ljava/nio/ByteBuffer;
    :try_start_1c
    invoke-virtual {v3, p2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 538
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 540
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 542
    invoke-direct {p0, p1, v3, p3}, Lsun/nio/ch/DatagramChannelImpl;->sendFromNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;Ljava/net/InetSocketAddress;)I

    move-result v4

    .line 543
    .local v4, "n":I
    if-lez v4, :cond_33

    .line 545
    add-int v5, v0, v4

    invoke-virtual {p2, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_31

    goto :goto_33

    .line 549
    .end local v4    # "n":I
    :catchall_31
    move-exception v4

    goto :goto_38

    .line 547
    .restart local v4    # "n":I
    :cond_33
    :goto_33
    nop

    .line 549
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 547
    return v4

    .line 549
    .end local v4    # "n":I
    :goto_38
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 550
    throw v4
.end method

.method private native blacklist send0(ZLjava/io/FileDescriptor;JILjava/net/InetAddress;I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private blacklist sendFromNativeBuffer(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;Ljava/net/InetSocketAddress;)I
    .registers 16
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "bb"    # Ljava/nio/ByteBuffer;
    .param p3, "target"    # Ljava/net/InetSocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 557
    invoke-virtual {p2}, Ljava/nio/Buffer;->position()I

    move-result v1

    .line 558
    .local v1, "pos":I
    invoke-virtual {p2}, Ljava/nio/Buffer;->limit()I

    move-result v2

    .line 559
    .local v2, "lim":I
    nop

    .line 560
    const/4 v0, 0x0

    if-gt v1, v2, :cond_f

    sub-int v3, v2, v1

    goto :goto_10

    :cond_f
    move v3, v0

    :goto_10
    move v9, v3

    .line 562
    .local v9, "rem":I
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v4, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    if-eq v3, v4, :cond_18

    const/4 v0, 0x1

    :cond_18
    move v5, v0

    .line 565
    .local v5, "preferIPv6":Z
    :try_start_19
    move-object v0, p2

    check-cast v0, Lsun/nio/ch/DirectBuffer;

    invoke-interface {v0}, Lsun/nio/ch/DirectBuffer;->address()J

    move-result-wide v3

    int-to-long v6, v1

    add-long v7, v3, v6

    .line 566
    invoke-virtual {p3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v10

    invoke-virtual {p3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v11
    :try_end_2b
    .catch Ljava/net/PortUnreachableException; {:try_start_19 .. :try_end_2b} :catch_35

    .line 565
    move-object v4, p0

    move-object v6, p1

    .end local p1    # "fd":Ljava/io/FileDescriptor;
    .local v6, "fd":Ljava/io/FileDescriptor;
    :try_start_2d
    invoke-direct/range {v4 .. v11}, Lsun/nio/ch/DatagramChannelImpl;->send0(ZLjava/io/FileDescriptor;JILjava/net/InetAddress;I)I

    move-result p1
    :try_end_31
    .catch Ljava/net/PortUnreachableException; {:try_start_2d .. :try_end_31} :catch_32

    .line 571
    .local p1, "written":I
    goto :goto_40

    .line 567
    .end local p1    # "written":I
    :catch_32
    move-exception v0

    move-object p1, v0

    goto :goto_38

    .end local v6    # "fd":Ljava/io/FileDescriptor;
    .local p1, "fd":Ljava/io/FileDescriptor;
    :catch_35
    move-exception v0

    move-object v6, p1

    move-object p1, v0

    .line 568
    .restart local v6    # "fd":Ljava/io/FileDescriptor;
    .local p1, "pue":Ljava/net/PortUnreachableException;
    :goto_38
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v0

    if-nez v0, :cond_48

    .line 570
    move v0, v9

    move p1, v0

    .line 572
    .local p1, "written":I
    :goto_40
    if-lez p1, :cond_47

    .line 573
    add-int v0, v1, p1

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 574
    :cond_47
    return p1

    .line 569
    .local p1, "pue":Ljava/net/PortUnreachableException;
    :cond_48
    throw p1
.end method


# virtual methods
.method public whitelist test-api bind(Ljava/net/SocketAddress;)Ljava/nio/channels/DatagramChannel;
    .registers 11
    .param p1, "local"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 708
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_6e

    .line 709
    :try_start_6
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_70

    .line 710
    :try_start_9
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 711
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-nez v3, :cond_72

    .line 714
    if-nez p1, :cond_2d

    .line 716
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v4, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_27

    .line 717
    new-instance v3, Ljava/net/InetSocketAddress;

    const-string v4, "0.0.0.0"

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .local v3, "isa":Ljava/net/InetSocketAddress;
    goto :goto_46

    .line 737
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    :catchall_25
    move-exception v3

    goto :goto_78

    .line 719
    :cond_27
    new-instance v3, Ljava/net/InetSocketAddress;

    invoke-direct {v3, v5}, Ljava/net/InetSocketAddress;-><init>(I)V

    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    goto :goto_46

    .line 722
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    :cond_2d
    invoke-static {p1}, Lsun/nio/ch/Net;->checkAddress(Ljava/net/SocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v3

    .line 725
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    iget-object v4, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v5, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    if-ne v4, v5, :cond_46

    .line 726
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    .line 727
    .local v4, "addr":Ljava/net/InetAddress;
    instance-of v5, v4, Ljava/net/Inet4Address;

    if-eqz v5, :cond_40

    goto :goto_46

    .line 728
    :cond_40
    new-instance v5, Ljava/nio/channels/UnsupportedAddressTypeException;

    invoke-direct {v5}, Ljava/nio/channels/UnsupportedAddressTypeException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    throw v5

    .line 731
    .end local v4    # "addr":Ljava/net/InetAddress;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :cond_46
    :goto_46
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v4

    .line 732
    .local v4, "sm":Ljava/lang/SecurityManager;
    if-eqz v4, :cond_53

    .line 733
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/SecurityManager;->checkListen(I)V

    .line 735
    :cond_53
    iget-object v5, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v8

    invoke-static {v5, v6, v7, v8}, Lsun/nio/ch/Net;->bind(Ljava/net/ProtocolFamily;Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 736
    iget-object v5, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v5}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v5

    iput-object v5, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 737
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    monitor-exit v2
    :try_end_6b
    .catchall {:try_start_9 .. :try_end_6b} :catchall_25

    .line 738
    :try_start_6b
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_70

    .line 739
    :try_start_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6e

    .line 740
    return-object p0

    .line 739
    :catchall_6e
    move-exception v1

    goto :goto_7c

    .line 738
    :catchall_70
    move-exception v2

    goto :goto_7a

    .line 712
    :cond_72
    :try_start_72
    new-instance v3, Ljava/nio/channels/AlreadyBoundException;

    invoke-direct {v3}, Ljava/nio/channels/AlreadyBoundException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    throw v3

    .line 737
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_78
    monitor-exit v2
    :try_end_79
    .catchall {:try_start_72 .. :try_end_79} :catchall_25

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    :try_start_79
    throw v3

    .line 738
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_7a
    monitor-exit v1
    :try_end_7b
    .catchall {:try_start_79 .. :try_end_7b} :catchall_70

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "local":Ljava/net/SocketAddress;
    :try_start_7b
    throw v2

    .line 739
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "local":Ljava/net/SocketAddress;
    :goto_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_7b .. :try_end_7d} :catchall_6e

    throw v1
.end method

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

    .line 47
    invoke-virtual {p0, p1}, Lsun/nio/ch/DatagramChannelImpl;->bind(Ljava/net/SocketAddress;)Ljava/nio/channels/DatagramChannel;

    move-result-object p1

    return-object p1
.end method

.method blacklist block(Lsun/nio/ch/MembershipKeyImpl;Ljava/net/InetAddress;)V
    .registers 9
    .param p1, "key"    # Lsun/nio/ch/MembershipKeyImpl;
    .param p2, "source"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 987
    nop

    .line 988
    nop

    .line 990
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 991
    :try_start_5
    invoke-virtual {p1}, Lsun/nio/ch/MembershipKeyImpl;->isValid()Z

    move-result v1

    if-eqz v1, :cond_79

    .line 993
    invoke-virtual {p2}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v1

    if-nez v1, :cond_71

    .line 995
    invoke-virtual {p2}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v1

    if-nez v1, :cond_69

    .line 997
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Lsun/nio/ch/MembershipKeyImpl;->group()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_61

    .line 1001
    instance-of v1, p1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    if-eqz v1, :cond_41

    .line 1002
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    .line 1004
    .local v1, "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->groupAddress()[B

    move-result-object v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->index()I

    move-result v4

    .line 1005
    invoke-static {p2}, Lsun/nio/ch/Net;->inet6AsByteArray(Ljava/net/InetAddress;)[B

    move-result-object v5

    .line 1004
    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->block6(Ljava/io/FileDescriptor;[BI[B)I

    move-result v2

    .line 1006
    .end local v1    # "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    .local v2, "n":I
    goto :goto_56

    .line 1016
    .end local v2    # "n":I
    :catchall_3f
    move-exception v1

    goto :goto_81

    .line 1007
    :cond_41
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type4;

    .line 1009
    .local v1, "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->groupAddress()I

    move-result v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->interfaceAddress()I

    move-result v4

    .line 1010
    invoke-static {p2}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v5

    .line 1009
    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->block4(Ljava/io/FileDescriptor;III)I

    move-result v2

    .line 1012
    .end local v1    # "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    .restart local v2    # "n":I
    :goto_56
    const/4 v1, -0x2

    if-eq v2, v1, :cond_5b

    .line 1016
    .end local v2    # "n":I
    monitor-exit v0

    .line 1017
    return-void

    .line 1014
    .restart local v2    # "n":I
    :cond_5b
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 998
    .end local v2    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :cond_61
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Source address is different type to group"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 996
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :cond_69
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Source address is multicast address"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 994
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :cond_71
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Source address is a wildcard address"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 992
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :cond_79
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "key is no longer valid"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 1016
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :goto_81
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_5 .. :try_end_82} :catchall_3f

    throw v1
.end method

.method public whitelist test-api connect(Ljava/net/SocketAddress;)Ljava/nio/channels/DatagramChannel;
    .registers 14
    .param p1, "sa"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 760
    const/4 v0, 0x0

    .line 762
    .local v0, "localPort":I
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v1

    .line 763
    :try_start_4
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_86

    .line 764
    :try_start_7
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_88

    .line 765
    :try_start_a
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpenAndUnconnected()V

    .line 766
    invoke-static {p1}, Lsun/nio/ch/Net;->checkAddress(Ljava/net/SocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v4

    .line 767
    .local v4, "isa":Ljava/net/InetSocketAddress;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v5

    .line 768
    .local v5, "sm":Ljava/lang/SecurityManager;
    if-eqz v5, :cond_2a

    .line 769
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    .line 770
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v7

    .line 769
    invoke-virtual {v5, v6, v7}, Ljava/lang/SecurityManager;->checkConnect(Ljava/lang/String;I)V

    goto :goto_2a

    .line 807
    .end local v4    # "isa":Ljava/net/InetSocketAddress;
    .end local v5    # "sm":Ljava/lang/SecurityManager;
    :catchall_27
    move-exception v4

    goto/16 :goto_99

    .line 771
    .restart local v4    # "isa":Ljava/net/InetSocketAddress;
    .restart local v5    # "sm":Ljava/lang/SecurityManager;
    :cond_2a
    :goto_2a
    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    iget-object v7, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 773
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v8

    .line 774
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v9

    .line 771
    invoke-static {v6, v7, v8, v9}, Lsun/nio/ch/Net;->connect(Ljava/net/ProtocolFamily;Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)I

    move-result v6

    .line 775
    .local v6, "n":I
    if-lez v6, :cond_93

    .line 779
    const/4 v7, 0x1

    iput v7, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 780
    iput-object v4, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    .line 781
    iput-object v4, p0, Lsun/nio/ch/DatagramChannelImpl;->sender:Ljava/net/SocketAddress;

    .line 782
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v8

    iput-object v8, p0, Lsun/nio/ch/DatagramChannelImpl;->cachedSenderInetAddress:Ljava/net/InetAddress;

    .line 783
    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v8

    iput v8, p0, Lsun/nio/ch/DatagramChannelImpl;->cachedSenderPort:I

    .line 786
    iget-object v8, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v8}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v8

    iput-object v8, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 789
    const/4 v8, 0x0

    .line 790
    .local v8, "blocking":Z
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->blockingLock()Ljava/lang/Object;

    move-result-object v9

    monitor-enter v9
    :try_end_5d
    .catchall {:try_start_a .. :try_end_5d} :catchall_27

    .line 792
    :try_start_5d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isBlocking()Z

    move-result v10

    move v8, v10

    .line 794
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 795
    .local v10, "tmpBuf":Ljava/nio/ByteBuffer;
    if-eqz v8, :cond_6f

    .line 796
    const/4 v11, 0x0

    invoke-virtual {p0, v11}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    goto :goto_6f

    .line 802
    .end local v10    # "tmpBuf":Ljava/nio/ByteBuffer;
    :catchall_6d
    move-exception v10

    goto :goto_8a

    .line 799
    .restart local v10    # "tmpBuf":Ljava/nio/ByteBuffer;
    :cond_6f
    :goto_6f
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 800
    invoke-virtual {p0, v10}, Lsun/nio/ch/DatagramChannelImpl;->receive(Ljava/nio/ByteBuffer;)Ljava/net/SocketAddress;

    move-result-object v11
    :try_end_76
    .catchall {:try_start_5d .. :try_end_76} :catchall_6d

    nop

    if-nez v11, :cond_6f

    .line 802
    .end local v10    # "tmpBuf":Ljava/nio/ByteBuffer;
    if-eqz v8, :cond_81

    .line 803
    :try_start_7b
    invoke-virtual {p0, v7}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    goto :goto_81

    .line 806
    :catchall_7f
    move-exception v7

    goto :goto_91

    :cond_81
    :goto_81
    monitor-exit v9
    :try_end_82
    .catchall {:try_start_7b .. :try_end_82} :catchall_7f

    .line 807
    .end local v4    # "isa":Ljava/net/InetSocketAddress;
    .end local v5    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    .end local v8    # "blocking":Z
    :try_start_82
    monitor-exit v3
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_27

    .line 808
    :try_start_83
    monitor-exit v2
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_88

    .line 809
    :try_start_84
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_86

    .line 810
    return-object p0

    .line 809
    :catchall_86
    move-exception v2

    goto :goto_9d

    .line 808
    :catchall_88
    move-exception v3

    goto :goto_9b

    .line 802
    .restart local v4    # "isa":Ljava/net/InetSocketAddress;
    .restart local v5    # "sm":Ljava/lang/SecurityManager;
    .restart local v6    # "n":I
    .restart local v8    # "blocking":Z
    :goto_8a
    if-eqz v8, :cond_8f

    .line 803
    :try_start_8c
    invoke-virtual {p0, v7}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    .line 805
    :cond_8f
    nop

    .end local v0    # "localPort":I
    .end local v4    # "isa":Ljava/net/InetSocketAddress;
    .end local v5    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    .end local v8    # "blocking":Z
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    throw v10

    .line 806
    .restart local v0    # "localPort":I
    .restart local v4    # "isa":Ljava/net/InetSocketAddress;
    .restart local v5    # "sm":Ljava/lang/SecurityManager;
    .restart local v6    # "n":I
    .restart local v8    # "blocking":Z
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_91
    monitor-exit v9
    :try_end_92
    .catchall {:try_start_8c .. :try_end_92} :catchall_7f

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_92
    throw v7

    .line 776
    .end local v8    # "blocking":Z
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :cond_93
    new-instance v7, Ljava/lang/Error;

    invoke-direct {v7}, Ljava/lang/Error;-><init>()V

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    throw v7

    .line 807
    .end local v4    # "isa":Ljava/net/InetSocketAddress;
    .end local v5    # "sm":Ljava/lang/SecurityManager;
    .end local v6    # "n":I
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_99
    monitor-exit v3
    :try_end_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_27

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_9a
    throw v4

    .line 808
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_9b
    monitor-exit v2
    :try_end_9c
    .catchall {:try_start_9a .. :try_end_9c} :catchall_88

    .end local v0    # "localPort":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "sa":Ljava/net/SocketAddress;
    :try_start_9c
    throw v3

    .line 809
    .restart local v0    # "localPort":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "sa":Ljava/net/SocketAddress;
    :goto_9d
    monitor-exit v1
    :try_end_9e
    .catchall {:try_start_9c .. :try_end_9e} :catchall_86

    throw v2
.end method

.method public whitelist test-api disconnect()Ljava/nio/channels/DatagramChannel;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 814
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 815
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_50

    .line 816
    :try_start_6
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_52

    .line 817
    :try_start_9
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-nez v3, :cond_16

    :cond_15
    goto :goto_54

    .line 819
    :cond_16
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    .line 820
    .local v3, "isa":Ljava/net/InetSocketAddress;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v4

    .line 821
    .local v4, "sm":Ljava/lang/SecurityManager;
    if-eqz v4, :cond_30

    .line 822
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    .line 823
    invoke-virtual {v3}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v6

    .line 822
    invoke-virtual {v4, v5, v6}, Ljava/lang/SecurityManager;->checkConnect(Ljava/lang/String;I)V

    goto :goto_30

    .line 831
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    :catchall_2e
    move-exception v3

    goto :goto_58

    .line 824
    .restart local v3    # "isa":Ljava/net/InetSocketAddress;
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    :cond_30
    :goto_30
    iget-object v5, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v6, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    const/4 v7, 0x0

    if-ne v5, v6, :cond_39

    const/4 v5, 0x1

    goto :goto_3a

    :cond_39
    move v5, v7

    .line 825
    .local v5, "isIPv6":Z
    :goto_3a
    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v6, v5}, Lsun/nio/ch/DatagramChannelImpl;->disconnect0(Ljava/io/FileDescriptor;Z)V

    .line 826
    const/4 v6, 0x0

    iput-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    .line 827
    iput v7, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 830
    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v6}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v6

    iput-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    .line 831
    .end local v3    # "isa":Ljava/net/InetSocketAddress;
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    .end local v5    # "isIPv6":Z
    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_9 .. :try_end_4d} :catchall_2e

    .line 832
    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_52

    .line 833
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_50

    .line 834
    return-object p0

    .line 833
    :catchall_50
    move-exception v1

    goto :goto_5c

    .line 832
    :catchall_52
    move-exception v2

    goto :goto_5a

    .line 818
    :goto_54
    :try_start_54
    monitor-exit v2
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_2e

    :try_start_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_52

    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_50

    return-object p0

    .line 831
    :goto_58
    :try_start_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_2e

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :try_start_59
    throw v3

    .line 832
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_59 .. :try_end_5b} :catchall_52

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :try_start_5b
    throw v2

    .line 833
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :goto_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5b .. :try_end_5d} :catchall_50

    throw v1
.end method

.method blacklist drop(Lsun/nio/ch/MembershipKeyImpl;)V
    .registers 8
    .param p1, "key"    # Lsun/nio/ch/MembershipKeyImpl;

    .line 954
    nop

    .line 956
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 957
    :try_start_4
    invoke-virtual {p1}, Lsun/nio/ch/MembershipKeyImpl;->isValid()Z

    move-result v1

    if-nez v1, :cond_e

    .line 958
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    return-void

    .line 977
    :catchall_c
    move-exception v1

    goto :goto_4f

    .line 961
    :cond_e
    :try_start_e
    instance-of v1, p1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    if-eqz v1, :cond_29

    .line 962
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    .line 964
    .local v1, "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->groupAddress()[B

    move-result-object v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->index()I

    move-result v4

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->source()[B

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->drop6(Ljava/io/FileDescriptor;[BI[B)V

    .line 965
    .end local v1    # "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    goto :goto_3d

    .line 970
    :catch_27
    move-exception v1

    goto :goto_48

    .line 966
    :cond_29
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type4;

    .line 967
    .local v1, "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->groupAddress()I

    move-result v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->interfaceAddress()I

    move-result v4

    .line 968
    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->source()I

    move-result v5

    .line 967
    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->drop4(Ljava/io/FileDescriptor;III)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_3d} :catch_27
    .catchall {:try_start_e .. :try_end_3d} :catchall_c

    .line 973
    .end local v1    # "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    :goto_3d
    nop

    .line 975
    :try_start_3e
    invoke-virtual {p1}, Lsun/nio/ch/MembershipKeyImpl;->invalidate()V

    .line 976
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    invoke-virtual {v1, p1}, Lsun/nio/ch/MembershipRegistry;->remove(Lsun/nio/ch/MembershipKeyImpl;)V

    .line 977
    monitor-exit v0

    .line 978
    return-void

    .line 970
    :goto_48
    nop

    .line 972
    .local v1, "ioe":Ljava/io/IOException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    throw v2

    .line 977
    .end local v1    # "ioe":Ljava/io/IOException;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_3e .. :try_end_50} :catchall_c

    throw v1
.end method

.method blacklist ensureOpenAndUnconnected()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 750
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 751
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 753
    iget v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    if-nez v1, :cond_11

    .line 755
    monitor-exit v0

    .line 756
    return-void

    .line 755
    :catchall_f
    move-exception v1

    goto :goto_1f

    .line 754
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Connect already invoked"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    throw v1

    .line 752
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :cond_19
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    throw v1

    .line 755
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_f

    throw v1
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1094
    :try_start_0
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    if-eqz v0, :cond_c

    .line 1095
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    goto :goto_c

    .line 1101
    :catchall_a
    move-exception v0

    goto :goto_18

    .line 1098
    :cond_c
    :goto_c
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_13

    .line 1099
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_a

    .line 1101
    :cond_13
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1102
    nop

    .line 1104
    return-void

    .line 1101
    :goto_18
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1102
    throw v0
.end method

.method public blacklist getFD()Ljava/io/FileDescriptor;
    .registers 2

    .line 1186
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    return-object v0
.end method

.method public blacklist getFDVal()I
    .registers 2

    .line 1190
    iget v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fdVal:I

    return v0
.end method

.method public whitelist test-api getLocalAddress()Ljava/net/SocketAddress;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 194
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 197
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    invoke-static {v1}, Lsun/nio/ch/Net;->getRevealedLocalAddress(Ljava/net/InetSocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 198
    :catchall_11
    move-exception v1

    goto :goto_19

    .line 195
    :cond_13
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    throw v1

    .line 198
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_11

    throw v1
.end method

.method public whitelist test-api getOption(Ljava/net/SocketOption;)Ljava/lang/Object;
    .registers 8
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

    .line 280
    .local p1, "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    if-eqz p1, :cond_a6

    .line 282
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->supportedOptions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 285
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 286
    :try_start_f
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 288
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_TOS:Ljava/net/SocketOption;

    if-eq p1, v1, :cond_1e

    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_TTL:Ljava/net/SocketOption;

    if-eq p1, v1, :cond_1e

    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_LOOP:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_1f

    :cond_1e
    goto :goto_7e

    .line 295
    :cond_1f
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_IF:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_64

    .line 296
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v2, Ljava/net/StandardProtocolFamily;->INET:Ljava/net/StandardProtocolFamily;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_4a

    .line 297
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v1}, Lsun/nio/ch/Net;->getInterface4(Ljava/io/FileDescriptor;)I

    move-result v1

    .line 298
    .local v1, "address":I
    if-nez v1, :cond_36

    .line 299
    monitor-exit v0

    return-object v3

    .line 326
    .end local v1    # "address":I
    :catchall_34
    move-exception v1

    goto :goto_88

    .line 301
    .restart local v1    # "address":I
    :cond_36
    invoke-static {v1}, Lsun/nio/ch/Net;->inet4FromInt(I)Ljava/net/InetAddress;

    move-result-object v2

    .line 302
    .local v2, "ia":Ljava/net/InetAddress;
    invoke-static {v2}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v3

    .line 303
    .local v3, "ni":Ljava/net/NetworkInterface;
    if-eqz v3, :cond_42

    .line 305
    monitor-exit v0

    return-object v3

    .line 304
    :cond_42
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Unable to map address to interface"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    throw v4

    .line 307
    .end local v1    # "address":I
    .end local v2    # "ia":Ljava/net/InetAddress;
    .end local v3    # "ni":Ljava/net/NetworkInterface;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    :cond_4a
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v1}, Lsun/nio/ch/Net;->getInterface6(Ljava/io/FileDescriptor;)I

    move-result v1

    .line 308
    .local v1, "index":I
    if-nez v1, :cond_54

    .line 309
    monitor-exit v0

    return-object v3

    .line 311
    :cond_54
    invoke-static {v1}, Ljava/net/NetworkInterface;->getByIndex(I)Ljava/net/NetworkInterface;

    move-result-object v2

    .line 312
    .local v2, "ni":Ljava/net/NetworkInterface;
    if-eqz v2, :cond_5c

    .line 314
    monitor-exit v0

    return-object v2

    .line 313
    :cond_5c
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Unable to map index to interface"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    throw v3

    .line 318
    .end local v1    # "index":I
    .end local v2    # "ni":Ljava/net/NetworkInterface;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    :cond_64
    sget-object v1, Ljava/net/StandardSocketOptions;->SO_REUSEADDR:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_74

    iget-boolean v1, p0, Lsun/nio/ch/DatagramChannelImpl;->reuseAddressEmulated:Z

    if-eqz v1, :cond_74

    .line 321
    iget-boolean v1, p0, Lsun/nio/ch/DatagramChannelImpl;->isReuseAddress:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 325
    :cond_74
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v2, Lsun/nio/ch/Net;->UNSPEC:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1}, Lsun/nio/ch/Net;->getSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;)Ljava/lang/Object;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 292
    :goto_7e
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1}, Lsun/nio/ch/Net;->getSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;)Ljava/lang/Object;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 326
    :goto_88
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_f .. :try_end_89} :catchall_34

    throw v1

    .line 283
    :cond_8a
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

    .line 281
    :cond_a6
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

    .line 203
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_3
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 206
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 207
    :catchall_d
    move-exception v1

    goto :goto_15

    .line 205
    :cond_f
    new-instance v1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    throw v1

    .line 207
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method protected whitelist test-api implCloseSelectableChannel()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1050
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1052
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v1}, Ldalvik/system/CloseGuard;->close()V

    .line 1053
    iget v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_17

    .line 1054
    sget-object v1, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, v2}, Lsun/nio/ch/NativeDispatcher;->preClose(Ljava/io/FileDescriptor;)V

    goto :goto_17

    .line 1068
    :catchall_15
    move-exception v1

    goto :goto_44

    .line 1055
    :cond_17
    :goto_17
    invoke-static {}, Lsun/net/ResourceManager;->afterUdpClose()V

    .line 1058
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    if-eqz v1, :cond_23

    .line 1059
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->registry:Lsun/nio/ch/MembershipRegistry;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipRegistry;->invalidateAll()V

    .line 1062
    :cond_23
    iget-wide v1, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    move-wide v3, v1

    .local v3, "th":J
    const-wide/16 v5, 0x0

    cmp-long v1, v1, v5

    if-eqz v1, :cond_2f

    .line 1063
    invoke-static {v3, v4}, Lsun/nio/ch/NativeThread;->signal(J)V

    .line 1064
    :cond_2f
    iget-wide v1, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    move-wide v3, v1

    cmp-long v1, v1, v5

    if-eqz v1, :cond_39

    .line 1065
    invoke-static {v3, v4}, Lsun/nio/ch/NativeThread;->signal(J)V

    .line 1066
    :cond_39
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isRegistered()Z

    move-result v1

    if-nez v1, :cond_42

    .line 1067
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->kill()V

    .line 1068
    .end local v3    # "th":J
    :cond_42
    monitor-exit v0

    .line 1069
    return-void

    .line 1068
    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_15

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

    .line 690
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0, p1}, Lsun/nio/ch/IOUtil;->configureBlocking(Ljava/io/FileDescriptor;Z)V

    .line 691
    return-void
.end method

.method public whitelist test-api isConnected()Z
    .registers 4

    .line 744
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 745
    :try_start_3
    iget v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_9

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    monitor-exit v0

    return v2

    .line 746
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public whitelist test-api join(Ljava/net/InetAddress;Ljava/net/NetworkInterface;)Ljava/nio/channels/MembershipKey;
    .registers 4
    .param p1, "group"    # Ljava/net/InetAddress;
    .param p2, "interf"    # Ljava/net/NetworkInterface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 938
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lsun/nio/ch/DatagramChannelImpl;->innerJoin(Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;)Ljava/nio/channels/MembershipKey;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api join(Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;)Ljava/nio/channels/MembershipKey;
    .registers 6
    .param p1, "group"    # Ljava/net/InetAddress;
    .param p2, "interf"    # Ljava/net/NetworkInterface;
    .param p3, "source"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 947
    if-eqz p3, :cond_7

    .line 949
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/DatagramChannelImpl;->innerJoin(Ljava/net/InetAddress;Ljava/net/NetworkInterface;Ljava/net/InetAddress;)Ljava/nio/channels/MembershipKey;

    move-result-object v0

    return-object v0

    .line 948
    :cond_7
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "source address is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist kill()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1072
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1073
    :try_start_3
    iget v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    .line 1074
    monitor-exit v0

    return-void

    .line 1082
    :catchall_a
    move-exception v1

    goto :goto_21

    .line 1075
    :cond_c
    iget v1, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_15

    .line 1076
    iput v2, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 1077
    monitor-exit v0

    return-void

    .line 1079
    :cond_15
    nop

    .line 1080
    sget-object v1, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1, v3}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 1081
    iput v2, p0, Lsun/nio/ch/DatagramChannelImpl;->state:I

    .line 1082
    monitor-exit v0

    .line 1083
    return-void

    .line 1082
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_a

    throw v1
.end method

.method public blacklist localAddress()Ljava/net/SocketAddress;
    .registers 3

    .line 694
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 695
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 696
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method blacklist poll(IJ)I
    .registers 13
    .param p1, "events"    # I
    .param p2, "timeout"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1150
    nop

    .line 1152
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1153
    const/4 v1, 0x0

    .line 1155
    .local v1, "n":I
    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :try_start_9
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 1156
    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_3e

    .line 1157
    :try_start_f
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7

    if-nez v7, :cond_25

    .line 1158
    monitor-exit v6
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_23

    .line 1163
    :try_start_16
    iput-wide v3, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 1164
    if-lez v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move v2, v5

    :goto_1c
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_21

    .line 1158
    return v5

    .line 1167
    .end local v1    # "n":I
    :catchall_21
    move-exception v1

    goto :goto_4d

    .line 1160
    .restart local v1    # "n":I
    :catchall_23
    move-exception v7

    goto :goto_40

    .line 1159
    :cond_25
    :try_start_25
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v7

    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 1160
    monitor-exit v6
    :try_end_2c
    .catchall {:try_start_25 .. :try_end_2c} :catchall_23

    .line 1161
    :try_start_2c
    iget-object v6, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v6, p1, p2, p3}, Lsun/nio/ch/Net;->poll(Ljava/io/FileDescriptor;IJ)I

    move-result v6
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_3e

    .line 1163
    .end local v1    # "n":I
    .local v6, "n":I
    :try_start_32
    iput-wide v3, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 1164
    if-lez v6, :cond_37

    goto :goto_38

    :cond_37
    move v2, v5

    :goto_38
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1165
    nop

    .line 1166
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_21

    return v6

    .line 1163
    .end local v6    # "n":I
    .restart local v1    # "n":I
    :catchall_3e
    move-exception v6

    goto :goto_42

    .line 1160
    :goto_40
    :try_start_40
    monitor-exit v6
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_23

    .end local v1    # "n":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "events":I
    .end local p2    # "timeout":J
    :try_start_41
    throw v7
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_3e

    .line 1163
    .restart local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "events":I
    .restart local p2    # "timeout":J
    :goto_42
    :try_start_42
    iput-wide v3, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 1164
    if-lez v1, :cond_47

    goto :goto_48

    :cond_47
    move v2, v5

    :goto_48
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1165
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "events":I
    .end local p2    # "timeout":J
    throw v6

    .line 1167
    .end local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "events":I
    .restart local p2    # "timeout":J
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_42 .. :try_end_4e} :catchall_21

    throw v1
.end method

.method public whitelist test-api read(Ljava/nio/ByteBuffer;)I
    .registers 13
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 578
    if-eqz p1, :cond_79

    .line 580
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 581
    :try_start_5
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_2f

    .line 582
    :try_start_8
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 583
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 585
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_6d

    .line 586
    const/4 v1, 0x0

    .line 588
    .local v1, "n":I
    const/4 v2, 0x1

    const/4 v3, -0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :try_start_18
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 589
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_4c

    if-nez v7, :cond_31

    .line 590
    nop

    .line 597
    :try_start_22
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 598
    if-gtz v1, :cond_28

    if-ne v1, v3, :cond_29

    :cond_28
    goto :goto_2a

    :cond_29
    move v2, v6

    :goto_2a
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 599
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_22 .. :try_end_2e} :catchall_2f

    .line 590
    return v6

    .line 601
    .end local v1    # "n":I
    :catchall_2f
    move-exception v1

    goto :goto_77

    .line 591
    .restart local v1    # "n":I
    :cond_31
    :try_start_31
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v7

    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 593
    :cond_37
    iget-object v7, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v8, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    const-wide/16 v9, -0x1

    invoke-static {v7, p1, v9, v10, v8}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v7

    move v1, v7

    .line 594
    const/4 v7, -0x3

    if-ne v1, v7, :cond_4b

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7

    if-nez v7, :cond_37

    :cond_4b
    goto :goto_4e

    .line 597
    :catchall_4c
    move-exception v7

    goto :goto_5f

    .line 595
    :goto_4e
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v7
    :try_end_52
    .catchall {:try_start_31 .. :try_end_52} :catchall_4c

    .line 597
    :try_start_52
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 598
    if-gtz v1, :cond_58

    if-ne v1, v3, :cond_59

    :cond_58
    goto :goto_5a

    :cond_59
    move v2, v6

    :goto_5a
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 599
    monitor-exit v0

    .line 595
    return v7

    .line 597
    :goto_5f
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 598
    if-gtz v1, :cond_65

    if-ne v1, v3, :cond_66

    :cond_65
    goto :goto_67

    :cond_66
    move v2, v6

    :goto_67
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 599
    nop

    .line 600
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v7
    :try_end_6d
    .catchall {:try_start_52 .. :try_end_6d} :catchall_2f

    .line 585
    .end local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_6d
    move-exception v2

    goto :goto_75

    .line 584
    :cond_6f
    :try_start_6f
    new-instance v2, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v2}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v2

    .line 585
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_6f .. :try_end_76} :catchall_6d

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_76
    throw v2

    .line 601
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_76 .. :try_end_78} :catchall_2f

    throw v1

    .line 579
    :cond_79
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api read([Ljava/nio/ByteBuffer;II)J
    .registers 15
    .param p1, "dsts"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 607
    if-ltz p2, :cond_8e

    if-ltz p3, :cond_8e

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_8e

    .line 609
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 610
    :try_start_b
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_3b

    .line 611
    :try_start_e
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 612
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 614
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_82

    .line 615
    const-wide/16 v1, 0x0

    .line 617
    .local v1, "n":J
    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, -0x2

    const-wide/16 v7, 0x0

    :try_start_20
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 618
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_59

    if-nez v9, :cond_3d

    .line 619
    nop

    .line 626
    :try_start_2a
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 627
    cmp-long v9, v1, v7

    if-gtz v9, :cond_34

    cmp-long v5, v1, v5

    if-nez v5, :cond_35

    :cond_34
    goto :goto_36

    :cond_35
    move v3, v4

    :goto_36
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 628
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_3b

    .line 619
    return-wide v7

    .line 630
    .end local v1    # "n":J
    :catchall_3b
    move-exception v1

    goto :goto_8c

    .line 620
    .restart local v1    # "n":J
    :cond_3d
    :try_start_3d
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v9

    iput-wide v9, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 622
    :cond_43
    iget-object v9, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v10, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    invoke-static {v9, p1, p2, p3, v10}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v9

    move-wide v1, v9

    .line 623
    const-wide/16 v9, -0x3

    cmp-long v9, v1, v9

    if-nez v9, :cond_58

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-nez v9, :cond_43

    :cond_58
    goto :goto_5b

    .line 626
    :catchall_59
    move-exception v9

    goto :goto_70

    .line 624
    :goto_5b
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v9
    :try_end_5f
    .catchall {:try_start_3d .. :try_end_5f} :catchall_59

    .line 626
    :try_start_5f
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 627
    cmp-long v7, v1, v7

    if-gtz v7, :cond_69

    cmp-long v5, v1, v5

    if-nez v5, :cond_6a

    :cond_69
    goto :goto_6b

    :cond_6a
    move v3, v4

    :goto_6b
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 628
    monitor-exit v0

    .line 624
    return-wide v9

    .line 626
    :goto_70
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 627
    cmp-long v7, v1, v7

    if-gtz v7, :cond_7a

    cmp-long v5, v1, v5

    if-nez v5, :cond_7b

    :cond_7a
    goto :goto_7c

    :cond_7b
    move v3, v4

    :goto_7c
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 628
    nop

    .line 629
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v9
    :try_end_82
    .catchall {:try_start_5f .. :try_end_82} :catchall_3b

    .line 614
    .end local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_82
    move-exception v2

    goto :goto_8a

    .line 613
    :cond_84
    :try_start_84
    new-instance v2, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v2}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v2

    .line 614
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_82

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_8b
    throw v2

    .line 630
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_8c
    monitor-exit v0
    :try_end_8d
    .catchall {:try_start_8b .. :try_end_8d} :catchall_3b

    throw v1

    .line 608
    :cond_8e
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public whitelist test-api receive(Ljava/nio/ByteBuffer;)Ljava/net/SocketAddress;
    .registers 16
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    invoke-virtual {p1}, Ljava/nio/Buffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_f1

    .line 364
    nop

    .line 366
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->readLock:Ljava/lang/Object;

    monitor-enter v0

    .line 367
    :try_start_a
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 370
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->localAddress()Ljava/net/SocketAddress;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_19

    .line 372
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_16

    return-object v2

    .line 419
    :catchall_16
    move-exception v1

    goto/16 :goto_ef

    .line 373
    :cond_19
    const/4 v1, 0x0

    .line 374
    .local v1, "n":I
    const/4 v3, 0x0

    .line 376
    .local v3, "bb":Ljava/nio/ByteBuffer;
    const/4 v4, 0x1

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, -0x2

    :try_start_20
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 377
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_69

    if-nez v9, :cond_3c

    .line 378
    nop

    .line 413
    if-eqz v3, :cond_2f

    .line 414
    :try_start_2c
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 415
    :cond_2f
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 416
    if-gtz v1, :cond_35

    if-ne v1, v8, :cond_36

    :cond_35
    goto :goto_37

    :cond_36
    move v4, v5

    :goto_37
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 417
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_2c .. :try_end_3b} :catchall_16

    .line 378
    return-object v2

    .line 379
    :cond_3c
    :try_start_3c
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v9

    .line 380
    .local v9, "security":Ljava/lang/SecurityManager;
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v10

    iput-wide v10, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 381
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v10

    const/4 v11, -0x3

    if-nez v10, :cond_4f

    if-nez v9, :cond_50

    :cond_4f
    goto :goto_a4

    .line 388
    :cond_50
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v10

    invoke-static {v10}, Lsun/nio/ch/Util;->getTemporaryDirectBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    move-object v3, v10

    .line 391
    :cond_59
    :goto_59
    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v10, v3}, Lsun/nio/ch/DatagramChannelImpl;->receive(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    move-result v10

    move v1, v10

    .line 392
    if-ne v1, v11, :cond_68

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v10
    :try_end_66
    .catchall {:try_start_3c .. :try_end_66} :catchall_69

    if-nez v10, :cond_59

    :cond_68
    goto :goto_6c

    .line 413
    .end local v9    # "security":Ljava/lang/SecurityManager;
    :catchall_69
    move-exception v2

    goto/16 :goto_dc

    .line 393
    .restart local v9    # "security":Ljava/lang/SecurityManager;
    :goto_6c
    if-ne v1, v8, :cond_81

    .line 394
    nop

    .line 413
    if-eqz v3, :cond_74

    .line 414
    :try_start_71
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 415
    :cond_74
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 416
    if-gtz v1, :cond_7a

    if-ne v1, v8, :cond_7b

    :cond_7a
    goto :goto_7c

    :cond_7b
    move v4, v5

    :goto_7c
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 417
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_71 .. :try_end_80} :catchall_16

    .line 394
    return-object v2

    .line 395
    :cond_81
    :try_start_81
    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->sender:Ljava/net/SocketAddress;

    check-cast v10, Ljava/net/InetSocketAddress;
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_69

    .line 397
    .local v10, "isa":Ljava/net/InetSocketAddress;
    nop

    .line 398
    :try_start_86
    invoke-virtual {v10}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v12

    invoke-virtual {v12}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v12

    .line 399
    invoke-virtual {v10}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v13

    .line 397
    invoke-virtual {v9, v12, v13}, Ljava/lang/SecurityManager;->checkAccept(Ljava/lang/String;I)V
    :try_end_95
    .catch Ljava/lang/SecurityException; {:try_start_86 .. :try_end_95} :catch_9d
    .catchall {:try_start_86 .. :try_end_95} :catchall_69

    .line 405
    nop

    .line 406
    :try_start_96
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 407
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 408
    goto :goto_c8

    .line 400
    :catch_9d
    move-exception v12

    nop

    .line 402
    .local v12, "se":Ljava/lang/SecurityException;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 403
    const/4 v1, 0x0

    .line 404
    goto :goto_59

    .line 383
    .end local v10    # "isa":Ljava/net/InetSocketAddress;
    .end local v12    # "se":Ljava/lang/SecurityException;
    :cond_a4
    :goto_a4
    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v10, p1}, Lsun/nio/ch/DatagramChannelImpl;->receive(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    move-result v10

    move v1, v10

    .line 384
    if-ne v1, v11, :cond_b3

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v10
    :try_end_b1
    .catchall {:try_start_96 .. :try_end_b1} :catchall_69

    if-nez v10, :cond_a4

    .line 385
    :cond_b3
    if-ne v1, v8, :cond_c8

    .line 386
    nop

    .line 413
    if-eqz v3, :cond_bb

    .line 414
    :try_start_b8
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 415
    :cond_bb
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 416
    if-gtz v1, :cond_c1

    if-ne v1, v8, :cond_c2

    :cond_c1
    goto :goto_c3

    :cond_c2
    move v4, v5

    :goto_c3
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 417
    monitor-exit v0
    :try_end_c7
    .catchall {:try_start_b8 .. :try_end_c7} :catchall_16

    .line 386
    return-object v2

    .line 411
    :cond_c8
    :goto_c8
    :try_start_c8
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->sender:Ljava/net/SocketAddress;
    :try_end_ca
    .catchall {:try_start_c8 .. :try_end_ca} :catchall_69

    .line 413
    if-eqz v3, :cond_cf

    .line 414
    :try_start_cc
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 415
    :cond_cf
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 416
    if-gtz v1, :cond_d5

    if-ne v1, v8, :cond_d6

    :cond_d5
    goto :goto_d7

    :cond_d6
    move v4, v5

    :goto_d7
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 417
    monitor-exit v0

    .line 411
    return-object v2

    .line 413
    .end local v9    # "security":Ljava/lang/SecurityManager;
    :goto_dc
    if-eqz v3, :cond_e1

    .line 414
    invoke-static {v3}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 415
    :cond_e1
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->readerThread:J

    .line 416
    if-gtz v1, :cond_e7

    if-ne v1, v8, :cond_e8

    :cond_e7
    goto :goto_e9

    :cond_e8
    move v4, v5

    :goto_e9
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 417
    nop

    .line 418
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "dst":Ljava/nio/ByteBuffer;
    throw v2

    .line 419
    .end local v1    # "n":I
    .end local v3    # "bb":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "dst":Ljava/nio/ByteBuffer;
    :goto_ef
    monitor-exit v0
    :try_end_f0
    .catchall {:try_start_cc .. :try_end_f0} :catchall_16

    throw v1

    .line 363
    :cond_f1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Read-only buffer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist remoteAddress()Ljava/net/SocketAddress;
    .registers 3

    .line 700
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 701
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    monitor-exit v0

    return-object v1

    .line 702
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public whitelist test-api send(Ljava/nio/ByteBuffer;Ljava/net/SocketAddress;)I
    .registers 14
    .param p1, "src"    # Ljava/nio/ByteBuffer;
    .param p2, "target"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 465
    if-eqz p1, :cond_e0

    .line 468
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 469
    :try_start_5
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 470
    invoke-static {p2}, Lsun/nio/ch/Net;->checkAddress(Ljava/net/SocketAddress;)Ljava/net/InetSocketAddress;

    move-result-object v1

    .line 471
    .local v1, "isa":Ljava/net/InetSocketAddress;
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 472
    .local v2, "ia":Ljava/net/InetAddress;
    if-eqz v2, :cond_d6

    .line 474
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_5a

    .line 475
    :try_start_15
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v4

    if-nez v4, :cond_bd

    .line 476
    if-eqz p2, :cond_b7

    .line 478
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v4

    .line 479
    .local v4, "sm":Ljava/lang/SecurityManager;
    if-eqz v4, :cond_3b

    .line 480
    invoke-virtual {v2}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v5

    if-eqz v5, :cond_30

    .line 481
    invoke-virtual {v4, v2}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    goto :goto_3b

    .line 494
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    :catchall_2d
    move-exception v4

    goto/16 :goto_d4

    .line 483
    .restart local v4    # "sm":Ljava/lang/SecurityManager;
    :cond_30
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    .line 484
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v6

    .line 483
    invoke-virtual {v4, v5, v6}, Ljava/lang/SecurityManager;->checkConnect(Ljava/lang/String;I)V

    .line 487
    .end local v4    # "sm":Ljava/lang/SecurityManager;
    :cond_3b
    :goto_3b
    nop

    .line 494
    monitor-exit v3
    :try_end_3d
    .catchall {:try_start_15 .. :try_end_3d} :catchall_2d

    .line 496
    const/4 v3, 0x0

    .line 498
    .local v3, "n":I
    const/4 v4, 0x1

    const/4 v5, -0x2

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    :try_start_43
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 499
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9
    :try_end_4a
    .catchall {:try_start_43 .. :try_end_4a} :catchall_7b

    if-nez v9, :cond_5d

    .line 500
    nop

    .line 516
    :try_start_4d
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 517
    if-gtz v3, :cond_53

    if-ne v3, v5, :cond_54

    :cond_53
    goto :goto_55

    :cond_54
    move v4, v8

    :goto_55
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 518
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_4d .. :try_end_59} :catchall_5a

    .line 500
    return v8

    .line 520
    .end local v1    # "isa":Ljava/net/InetSocketAddress;
    .end local v2    # "ia":Ljava/net/InetAddress;
    .end local v3    # "n":I
    :catchall_5a
    move-exception v1

    goto/16 :goto_de

    .line 501
    .restart local v1    # "isa":Ljava/net/InetSocketAddress;
    .restart local v2    # "ia":Ljava/net/InetAddress;
    .restart local v3    # "n":I
    :cond_5d
    :try_start_5d
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v9

    iput-wide v9, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 503
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v9

    invoke-interface {v9}, Ldalvik/system/BlockGuard$Policy;->onNetwork()V

    .line 506
    :cond_6a
    iget-object v9, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v9, p1, v1}, Lsun/nio/ch/DatagramChannelImpl;->send(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;Ljava/net/InetSocketAddress;)I

    move-result v9

    move v3, v9

    .line 507
    const/4 v9, -0x3

    if-ne v3, v9, :cond_7a

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-nez v9, :cond_6a

    :cond_7a
    goto :goto_7d

    .line 516
    :catchall_7b
    move-exception v9

    goto :goto_a9

    .line 509
    :goto_7d
    iget-object v9, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v9
    :try_end_80
    .catchall {:try_start_5d .. :try_end_80} :catchall_7b

    .line 510
    :try_start_80
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v10

    if-eqz v10, :cond_95

    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-nez v10, :cond_95

    .line 511
    iget-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v10}, Lsun/nio/ch/Net;->localAddress(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v10

    iput-object v10, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    goto :goto_95

    .line 513
    :catchall_93
    move-exception v10

    goto :goto_a7

    :cond_95
    :goto_95
    monitor-exit v9
    :try_end_96
    .catchall {:try_start_80 .. :try_end_96} :catchall_93

    .line 514
    :try_start_96
    invoke-static {v3}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v9
    :try_end_9a
    .catchall {:try_start_96 .. :try_end_9a} :catchall_7b

    .line 516
    :try_start_9a
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 517
    if-gtz v3, :cond_a0

    if-ne v3, v5, :cond_a1

    :cond_a0
    goto :goto_a2

    :cond_a1
    move v4, v8

    :goto_a2
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 518
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_9a .. :try_end_a6} :catchall_5a

    .line 514
    return v9

    .line 513
    :goto_a7
    :try_start_a7
    monitor-exit v9
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_93

    .end local v1    # "isa":Ljava/net/InetSocketAddress;
    .end local v2    # "ia":Ljava/net/InetAddress;
    .end local v3    # "n":I
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    :try_start_a8
    throw v10
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_7b

    .line 516
    .restart local v1    # "isa":Ljava/net/InetSocketAddress;
    .restart local v2    # "ia":Ljava/net/InetAddress;
    .restart local v3    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :goto_a9
    :try_start_a9
    iput-wide v6, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 517
    if-gtz v3, :cond_af

    if-ne v3, v5, :cond_b0

    :cond_af
    goto :goto_b1

    :cond_b0
    move v4, v8

    :goto_b1
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 518
    nop

    .line 519
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    throw v9
    :try_end_b7
    .catchall {:try_start_a9 .. :try_end_b7} :catchall_5a

    .line 477
    .end local v3    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :cond_b7
    :try_start_b7
    new-instance v4, Ljava/lang/NullPointerException;

    invoke-direct {v4}, Ljava/lang/NullPointerException;-><init>()V

    .end local v1    # "isa":Ljava/net/InetSocketAddress;
    .end local v2    # "ia":Ljava/net/InetAddress;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    throw v4

    .line 488
    .restart local v1    # "isa":Ljava/net/InetSocketAddress;
    .restart local v2    # "ia":Ljava/net/InetAddress;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :cond_bd
    iget-object v4, p0, Lsun/nio/ch/DatagramChannelImpl;->remoteAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cc

    .line 492
    invoke-virtual {p0, p1}, Lsun/nio/ch/DatagramChannelImpl;->write(Ljava/nio/ByteBuffer;)I

    move-result v4

    monitor-exit v3
    :try_end_ca
    .catchall {:try_start_b7 .. :try_end_ca} :catchall_2d

    :try_start_ca
    monitor-exit v0
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_5a

    return v4

    .line 489
    :cond_cc
    :try_start_cc
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Connected address not equal to target address"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "isa":Ljava/net/InetSocketAddress;
    .end local v2    # "ia":Ljava/net/InetAddress;
    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    throw v4

    .line 494
    .restart local v1    # "isa":Ljava/net/InetSocketAddress;
    .restart local v2    # "ia":Ljava/net/InetAddress;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :goto_d4
    monitor-exit v3
    :try_end_d5
    .catchall {:try_start_cc .. :try_end_d5} :catchall_2d

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    :try_start_d5
    throw v4

    .line 473
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :cond_d6
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Target address not resolved"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    .end local p2    # "target":Ljava/net/SocketAddress;
    throw v3

    .line 520
    .end local v1    # "isa":Ljava/net/InetSocketAddress;
    .end local v2    # "ia":Ljava/net/InetAddress;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    .restart local p2    # "target":Ljava/net/SocketAddress;
    :goto_de
    monitor-exit v0
    :try_end_df
    .catchall {:try_start_d5 .. :try_end_df} :catchall_5a

    throw v1

    .line 466
    :cond_e0
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api setOption(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/nio/channels/DatagramChannel;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/SocketOption<",
            "TT;>;TT;)",
            "Ljava/nio/channels/DatagramChannel;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    .local p1, "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .local p2, "value":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_c1

    .line 216
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->supportedOptions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 219
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_f
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 222
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_TOS:Ljava/net/SocketOption;

    if-eq p1, v1, :cond_1e

    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_TTL:Ljava/net/SocketOption;

    if-eq p1, v1, :cond_1e

    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_LOOP:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_20

    :cond_1e
    goto/16 :goto_9a

    .line 231
    :cond_20
    sget-object v1, Ljava/net/StandardSocketOptions;->IP_MULTICAST_IF:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_77

    .line 232
    if-eqz p2, :cond_6f

    .line 234
    move-object v1, p2

    check-cast v1, Ljava/net/NetworkInterface;

    .line 235
    .local v1, "interf":Ljava/net/NetworkInterface;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    sget-object v3, Ljava/net/StandardProtocolFamily;->INET6:Ljava/net/StandardProtocolFamily;

    if-ne v2, v3, :cond_56

    .line 236
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getIndex()I

    move-result v2

    .line 237
    .local v2, "index":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_4e

    .line 239
    iget-object v3, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v3, v2}, Lsun/nio/ch/Net;->setInterface6(Ljava/io/FileDescriptor;I)V

    .line 246
    invoke-static {v1}, Lsun/nio/ch/Net;->anyInet4Address(Ljava/net/NetworkInterface;)Ljava/net/Inet4Address;

    move-result-object v3

    .line 247
    .local v3, "target":Ljava/net/Inet4Address;
    if-eqz v3, :cond_4d

    .line 248
    invoke-static {v3}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v4

    .line 249
    .local v4, "targetAddress":I
    iget-object v5, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v5, v4}, Lsun/nio/ch/Net;->setInterface4(Ljava/io/FileDescriptor;I)V

    goto :goto_4d

    .line 272
    .end local v1    # "interf":Ljava/net/NetworkInterface;
    .end local v2    # "index":I
    .end local v3    # "target":Ljava/net/Inet4Address;
    .end local v4    # "targetAddress":I
    :catchall_4b
    move-exception v1

    goto :goto_a3

    .line 252
    .restart local v1    # "interf":Ljava/net/NetworkInterface;
    :cond_4d
    :goto_4d
    goto :goto_65

    .line 238
    .restart local v2    # "index":I
    :cond_4e
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Network interface cannot be identified"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .end local p2    # "value":Ljava/lang/Object;, "TT;"
    throw v3

    .line 254
    .end local v2    # "index":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .restart local p2    # "value":Ljava/lang/Object;, "TT;"
    :cond_56
    invoke-static {v1}, Lsun/nio/ch/Net;->anyInet4Address(Ljava/net/NetworkInterface;)Ljava/net/Inet4Address;

    move-result-object v2

    .line 255
    .local v2, "target":Ljava/net/Inet4Address;
    if-eqz v2, :cond_67

    .line 257
    invoke-static {v2}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v3

    .line 258
    .local v3, "targetAddress":I
    iget-object v4, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v4, v3}, Lsun/nio/ch/Net;->setInterface4(Ljava/io/FileDescriptor;I)V

    .line 260
    .end local v2    # "target":Ljava/net/Inet4Address;
    .end local v3    # "targetAddress":I
    :goto_65
    monitor-exit v0

    return-object p0

    .line 256
    .restart local v2    # "target":Ljava/net/Inet4Address;
    :cond_67
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Network interface not configured for IPv4"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .end local p2    # "value":Ljava/lang/Object;, "TT;"
    throw v3

    .line 233
    .end local v1    # "interf":Ljava/net/NetworkInterface;
    .end local v2    # "target":Ljava/net/Inet4Address;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .restart local p2    # "value":Ljava/lang/Object;, "TT;"
    :cond_6f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Cannot set IP_MULTICAST_IF to \'null\'"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .end local p2    # "value":Ljava/lang/Object;, "TT;"
    throw v1

    .line 262
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "name":Ljava/net/SocketOption;, "Ljava/net/SocketOption<TT;>;"
    .restart local p2    # "value":Ljava/lang/Object;, "TT;"
    :cond_77
    sget-object v1, Ljava/net/StandardSocketOptions;->SO_REUSEADDR:Ljava/net/SocketOption;

    if-ne p1, v1, :cond_91

    .line 263
    invoke-static {}, Lsun/nio/ch/Net;->useExclusiveBind()Z

    move-result v1

    if-eqz v1, :cond_91

    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->localAddress:Ljava/net/InetSocketAddress;

    if-eqz v1, :cond_91

    .line 265
    const/4 v1, 0x1

    iput-boolean v1, p0, Lsun/nio/ch/DatagramChannelImpl;->reuseAddressEmulated:Z

    .line 266
    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lsun/nio/ch/DatagramChannelImpl;->isReuseAddress:Z

    .line 270
    :cond_91
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v2, Lsun/nio/ch/Net;->UNSPEC:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1, p2}, Lsun/nio/ch/Net;->setSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;Ljava/lang/Object;)V

    .line 271
    monitor-exit v0

    return-object p0

    .line 227
    :goto_9a
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->family:Ljava/net/ProtocolFamily;

    invoke-static {v1, v2, p1, p2}, Lsun/nio/ch/Net;->setSocketOption(Ljava/io/FileDescriptor;Ljava/net/ProtocolFamily;Ljava/net/SocketOption;Ljava/lang/Object;)V

    .line 228
    monitor-exit v0

    return-object p0

    .line 272
    :goto_a3
    monitor-exit v0
    :try_end_a4
    .catchall {:try_start_f .. :try_end_a4} :catchall_4b

    throw v1

    .line 217
    :cond_a5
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

    .line 215
    :cond_c1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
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

    .line 47
    invoke-virtual {p0, p1, p2}, Lsun/nio/ch/DatagramChannelImpl;->setOption(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/nio/channels/DatagramChannel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api socket()Ljava/net/DatagramSocket;
    .registers 3

    .line 184
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 185
    :try_start_3
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->socket:Ljava/net/DatagramSocket;

    if-nez v1, :cond_10

    .line 186
    invoke-static {p0}, Lsun/nio/ch/DatagramSocketAdaptor;->create(Lsun/nio/ch/DatagramChannelImpl;)Ljava/net/DatagramSocket;

    move-result-object v1

    iput-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->socket:Ljava/net/DatagramSocket;

    goto :goto_10

    .line 188
    :catchall_e
    move-exception v1

    goto :goto_14

    .line 187
    :cond_10
    :goto_10
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->socket:Ljava/net/DatagramSocket;

    monitor-exit v0

    return-object v1

    .line 188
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

    .line 351
    sget-object v0, Lsun/nio/ch/DatagramChannelImpl$DefaultOptionsHolder;->defaultOptions:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist translateAndSetInterestOps(ILsun/nio/ch/SelectionKeyImpl;)V
    .registers 5
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1174
    const/4 v0, 0x0

    .line 1176
    .local v0, "newOps":I
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_8

    .line 1177
    sget-short v1, Lsun/nio/ch/Net;->POLLIN:S

    or-int/2addr v0, v1

    .line 1178
    :cond_8
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_f

    .line 1179
    sget-short v1, Lsun/nio/ch/Net;->POLLOUT:S

    or-int/2addr v0, v1

    .line 1180
    :cond_f
    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_16

    .line 1181
    sget-short v1, Lsun/nio/ch/Net;->POLLIN:S

    or-int/2addr v0, v1

    .line 1182
    :cond_16
    iget-object v1, p2, Lsun/nio/ch/SelectionKeyImpl;->selector:Lsun/nio/ch/SelectorImpl;

    invoke-virtual {v1, p2, v0}, Lsun/nio/ch/SelectorImpl;->putEventOps(Lsun/nio/ch/SelectionKeyImpl;I)V

    .line 1183
    return-void
.end method

.method public blacklist translateAndSetReadyOps(ILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 4
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1145
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lsun/nio/ch/DatagramChannelImpl;->translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z

    move-result v0

    return v0
.end method

.method public blacklist translateAndUpdateReadyOps(ILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 4
    .param p1, "ops"    # I
    .param p2, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1141
    invoke-virtual {p2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lsun/nio/ch/DatagramChannelImpl;->translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z

    move-result v0

    return v0
.end method

.method public blacklist translateReadyOps(IILsun/nio/ch/SelectionKeyImpl;)Z
    .registers 10
    .param p1, "ops"    # I
    .param p2, "initialOps"    # I
    .param p3, "sk"    # Lsun/nio/ch/SelectionKeyImpl;

    .line 1111
    invoke-virtual {p3}, Lsun/nio/ch/SelectionKeyImpl;->nioInterestOps()I

    move-result v0

    .line 1112
    .local v0, "intOps":I
    invoke-virtual {p3}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps()I

    move-result v1

    .line 1113
    .local v1, "oldOps":I
    move v2, p2

    .line 1115
    .local v2, "newOps":I
    sget-short v3, Lsun/nio/ch/Net;->POLLNVAL:S

    and-int/2addr v3, p1

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    .line 1119
    return v4

    .line 1122
    :cond_10
    sget-short v3, Lsun/nio/ch/Net;->POLLERR:S

    sget-short v5, Lsun/nio/ch/Net;->POLLHUP:S

    or-int/2addr v3, v5

    and-int/2addr v3, p1

    const/4 v5, 0x1

    if-eqz v3, :cond_23

    .line 1123
    move v2, v0

    .line 1124
    invoke-virtual {p3, v2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps(I)V

    .line 1125
    not-int v3, v1

    and-int/2addr v3, v2

    if-eqz v3, :cond_22

    move v4, v5

    :cond_22
    return v4

    .line 1128
    :cond_23
    sget-short v3, Lsun/nio/ch/Net;->POLLIN:S

    and-int/2addr v3, p1

    if-eqz v3, :cond_2e

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_2e

    .line 1130
    or-int/lit8 v2, v2, 0x1

    .line 1132
    :cond_2e
    sget-short v3, Lsun/nio/ch/Net;->POLLOUT:S

    and-int/2addr v3, p1

    if-eqz v3, :cond_39

    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_39

    .line 1134
    or-int/lit8 v2, v2, 0x4

    .line 1136
    :cond_39
    invoke-virtual {p3, v2}, Lsun/nio/ch/SelectionKeyImpl;->nioReadyOps(I)V

    .line 1137
    not-int v3, v1

    and-int/2addr v3, v2

    if-eqz v3, :cond_41

    move v4, v5

    :cond_41
    return v4
.end method

.method blacklist unblock(Lsun/nio/ch/MembershipKeyImpl;Ljava/net/InetAddress;)V
    .registers 9
    .param p1, "key"    # Lsun/nio/ch/MembershipKeyImpl;
    .param p2, "source"    # Ljava/net/InetAddress;

    .line 1023
    nop

    .line 1024
    nop

    .line 1026
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1027
    :try_start_5
    invoke-virtual {p1}, Lsun/nio/ch/MembershipKeyImpl;->isValid()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_24

    if-eqz v1, :cond_46

    .line 1031
    :try_start_b
    instance-of v1, p1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    if-eqz v1, :cond_28

    .line 1032
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type6;

    .line 1034
    .local v1, "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->groupAddress()[B

    move-result-object v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type6;->index()I

    move-result v4

    .line 1035
    invoke-static {p2}, Lsun/nio/ch/Net;->inet6AsByteArray(Ljava/net/InetAddress;)[B

    move-result-object v5

    .line 1034
    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->unblock6(Ljava/io/FileDescriptor;[BI[B)V

    .line 1036
    .end local v1    # "key6":Lsun/nio/ch/MembershipKeyImpl$Type6;
    goto :goto_3c

    .line 1046
    :catchall_24
    move-exception v1

    goto :goto_4e

    .line 1042
    :catch_26
    move-exception v1

    goto :goto_3f

    .line 1037
    :cond_28
    move-object v1, p1

    check-cast v1, Lsun/nio/ch/MembershipKeyImpl$Type4;

    .line 1039
    .local v1, "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    iget-object v2, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->groupAddress()I

    move-result v3

    invoke-virtual {v1}, Lsun/nio/ch/MembershipKeyImpl$Type4;->interfaceAddress()I

    move-result v4

    .line 1040
    invoke-static {p2}, Lsun/nio/ch/Net;->inet4AsInt(Ljava/net/InetAddress;)I

    move-result v5

    .line 1039
    invoke-static {v2, v3, v4, v5}, Lsun/nio/ch/Net;->unblock4(Ljava/io/FileDescriptor;III)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_3c} :catch_26
    .catchall {:try_start_b .. :try_end_3c} :catchall_24

    .line 1045
    .end local v1    # "key4":Lsun/nio/ch/MembershipKeyImpl$Type4;
    :goto_3c
    nop

    .line 1046
    :try_start_3d
    monitor-exit v0

    .line 1047
    return-void

    .line 1042
    :goto_3f
    nop

    .line 1044
    .local v1, "ioe":Ljava/io/IOException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v2

    .line 1028
    .end local v1    # "ioe":Ljava/io/IOException;
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :cond_46
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "key is no longer valid"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .end local p2    # "source":Ljava/net/InetAddress;
    throw v1

    .line 1046
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "key":Lsun/nio/ch/MembershipKeyImpl;
    .restart local p2    # "source":Ljava/net/InetAddress;
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3d .. :try_end_4f} :catchall_24

    throw v1
.end method

.method public whitelist test-api write(Ljava/nio/ByteBuffer;)I
    .registers 13
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 634
    if-eqz p1, :cond_79

    .line 636
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 637
    :try_start_5
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_2f

    .line 638
    :try_start_8
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 639
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 641
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_6d

    .line 642
    const/4 v1, 0x0

    .line 644
    .local v1, "n":I
    const/4 v2, 0x1

    const/4 v3, -0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :try_start_18
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 645
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_4c

    if-nez v7, :cond_31

    .line 646
    nop

    .line 653
    :try_start_22
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 654
    if-gtz v1, :cond_28

    if-ne v1, v3, :cond_29

    :cond_28
    goto :goto_2a

    :cond_29
    move v2, v6

    :goto_2a
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 655
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_22 .. :try_end_2e} :catchall_2f

    .line 646
    return v6

    .line 657
    .end local v1    # "n":I
    :catchall_2f
    move-exception v1

    goto :goto_77

    .line 647
    .restart local v1    # "n":I
    :cond_31
    :try_start_31
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v7

    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 649
    :cond_37
    iget-object v7, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v8, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    const-wide/16 v9, -0x1

    invoke-static {v7, p1, v9, v10, v8}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v7

    move v1, v7

    .line 650
    const/4 v7, -0x3

    if-ne v1, v7, :cond_4b

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v7

    if-nez v7, :cond_37

    :cond_4b
    goto :goto_4e

    .line 653
    :catchall_4c
    move-exception v7

    goto :goto_5f

    .line 651
    :goto_4e
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v7
    :try_end_52
    .catchall {:try_start_31 .. :try_end_52} :catchall_4c

    .line 653
    :try_start_52
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 654
    if-gtz v1, :cond_58

    if-ne v1, v3, :cond_59

    :cond_58
    goto :goto_5a

    :cond_59
    move v2, v6

    :goto_5a
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 655
    monitor-exit v0

    .line 651
    return v7

    .line 653
    :goto_5f
    iput-wide v4, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 654
    if-gtz v1, :cond_65

    if-ne v1, v3, :cond_66

    :cond_65
    goto :goto_67

    :cond_66
    move v2, v6

    :goto_67
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 655
    nop

    .line 656
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v7
    :try_end_6d
    .catchall {:try_start_52 .. :try_end_6d} :catchall_2f

    .line 641
    .end local v1    # "n":I
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :catchall_6d
    move-exception v2

    goto :goto_75

    .line 640
    :cond_6f
    :try_start_6f
    new-instance v2, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v2}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    throw v2

    .line 641
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_6f .. :try_end_76} :catchall_6d

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "buf":Ljava/nio/ByteBuffer;
    :try_start_76
    throw v2

    .line 657
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "buf":Ljava/nio/ByteBuffer;
    :goto_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_76 .. :try_end_78} :catchall_2f

    throw v1

    .line 635
    :cond_79
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api write([Ljava/nio/ByteBuffer;II)J
    .registers 15
    .param p1, "srcs"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 663
    if-ltz p2, :cond_8e

    if-ltz p3, :cond_8e

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_8e

    .line 665
    iget-object v0, p0, Lsun/nio/ch/DatagramChannelImpl;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 666
    :try_start_b
    iget-object v1, p0, Lsun/nio/ch/DatagramChannelImpl;->stateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_3b

    .line 667
    :try_start_e
    invoke-direct {p0}, Lsun/nio/ch/DatagramChannelImpl;->ensureOpen()V

    .line 668
    invoke-virtual {p0}, Lsun/nio/ch/DatagramChannelImpl;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 670
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_82

    .line 671
    const-wide/16 v1, 0x0

    .line 673
    .local v1, "n":J
    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, -0x2

    const-wide/16 v7, 0x0

    :try_start_20
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 674
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_59

    if-nez v9, :cond_3d

    .line 675
    nop

    .line 682
    :try_start_2a
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 683
    cmp-long v9, v1, v7

    if-gtz v9, :cond_34

    cmp-long v5, v1, v5

    if-nez v5, :cond_35

    :cond_34
    goto :goto_36

    :cond_35
    move v3, v4

    :goto_36
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 684
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_3b

    .line 675
    return-wide v7

    .line 686
    .end local v1    # "n":J
    :catchall_3b
    move-exception v1

    goto :goto_8c

    .line 676
    .restart local v1    # "n":J
    :cond_3d
    :try_start_3d
    invoke-static {}, Lsun/nio/ch/NativeThread;->current()J

    move-result-wide v9

    iput-wide v9, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 678
    :cond_43
    iget-object v9, p0, Lsun/nio/ch/DatagramChannelImpl;->fd:Ljava/io/FileDescriptor;

    sget-object v10, Lsun/nio/ch/DatagramChannelImpl;->nd:Lsun/nio/ch/NativeDispatcher;

    invoke-static {v9, p1, p2, p3, v10}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v9

    move-wide v1, v9

    .line 679
    const-wide/16 v9, -0x3

    cmp-long v9, v1, v9

    if-nez v9, :cond_58

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-nez v9, :cond_43

    :cond_58
    goto :goto_5b

    .line 682
    :catchall_59
    move-exception v9

    goto :goto_70

    .line 680
    :goto_5b
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v9
    :try_end_5f
    .catchall {:try_start_3d .. :try_end_5f} :catchall_59

    .line 682
    :try_start_5f
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 683
    cmp-long v7, v1, v7

    if-gtz v7, :cond_69

    cmp-long v5, v1, v5

    if-nez v5, :cond_6a

    :cond_69
    goto :goto_6b

    :cond_6a
    move v3, v4

    :goto_6b
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 684
    monitor-exit v0

    .line 680
    return-wide v9

    .line 682
    :goto_70
    iput-wide v7, p0, Lsun/nio/ch/DatagramChannelImpl;->writerThread:J

    .line 683
    cmp-long v7, v1, v7

    if-gtz v7, :cond_7a

    cmp-long v5, v1, v5

    if-nez v5, :cond_7b

    :cond_7a
    goto :goto_7c

    :cond_7b
    move v3, v4

    :goto_7c
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 684
    nop

    .line 685
    nop

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v9
    :try_end_82
    .catchall {:try_start_5f .. :try_end_82} :catchall_3b

    .line 670
    .end local v1    # "n":J
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :catchall_82
    move-exception v2

    goto :goto_8a

    .line 669
    :cond_84
    :try_start_84
    new-instance v2, Ljava/nio/channels/NotYetConnectedException;

    invoke-direct {v2}, Ljava/nio/channels/NotYetConnectedException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v2

    .line 670
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_82

    .end local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    :try_start_8b
    throw v2

    .line 686
    .restart local p0    # "this":Lsun/nio/ch/DatagramChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_8c
    monitor-exit v0
    :try_end_8d
    .catchall {:try_start_8b .. :try_end_8d} :catchall_3b

    throw v1

    .line 664
    :cond_8e
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method
