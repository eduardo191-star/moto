.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;
.super Ljava/lang/Object;
.source "MdnsInterfaceSocket.java"


# instance fields
.field private final mFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private mJoinedIpv4:Z

.field private mJoinedIpv6:Z

.field private final mMulticastSocket:Ljava/net/MulticastSocket;

.field private final mNetworkInterface:Ljava/net/NetworkInterface;

.field private final mPacketReader:Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/net/NetworkInterface;ILandroid/os/Looper;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;)V
    .registers 10

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv4:Z

    .line 63
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv6:Z

    .line 68
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mNetworkInterface:Ljava/net/NetworkInterface;

    .line 69
    new-instance v1, Ljava/net/MulticastSocket;

    invoke-direct {v1, p2}, Ljava/net/MulticastSocket;-><init>(I)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mMulticastSocket:Ljava/net/MulticastSocket;

    const/16 p2, 0xff

    .line 71
    invoke-virtual {v1, p2}, Ljava/net/MulticastSocket;->setTimeToLive(I)V

    .line 72
    invoke-virtual {v1, p1}, Ljava/net/MulticastSocket;->setNetworkInterface(Ljava/net/NetworkInterface;)V

    .line 75
    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->fromDatagramSocket(Ljava/net/DatagramSocket;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 77
    :try_start_1f
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    .line 78
    sget v2, Landroid/system/OsConstants;->F_GETFL:I

    invoke-static {v1, v2, v0}, Landroid/system/Os;->fcntlInt(Ljava/io/FileDescriptor;II)I

    move-result v0

    .line 79
    sget v2, Landroid/system/OsConstants;->F_SETFL:I

    sget v3, Landroid/system/OsConstants;->SOCK_NONBLOCK:I

    or-int/2addr v0, v3

    invoke-static {v1, v2, v0}, Landroid/system/Os;->fcntlInt(Ljava/io/FileDescriptor;II)I

    .line 80
    invoke-virtual {p1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/net/util/SocketUtils;->bindSocketToInterface(Ljava/io/FileDescriptor;Ljava/lang/String;)V
    :try_end_38
    .catch Landroid/system/ErrnoException; {:try_start_1f .. :try_end_38} :catch_4e

    .line 85
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    invoke-virtual {p1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p1, p2, v1, p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;-><init>(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/os/Handler;[B)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mPacketReader:Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    .line 87
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    .line 89
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void

    :catch_4e
    move-exception p0

    .line 82
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Error setting socket options"

    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static hasIpv4Address(Ljava/util/List;)Z
    .registers 2

    .line 102
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    .line 103
    invoke-virtual {v0}, Landroid/net/LinkAddress;->isIpv4()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private static hasIpv6Address(Ljava/util/List;)Z
    .registers 2

    .line 109
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    .line 110
    invoke-virtual {v0}, Landroid/net/LinkAddress;->isIpv6()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private joinGroup(Ljava/net/InetSocketAddress;)Z
    .registers 5

    .line 123
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mMulticastSocket:Ljava/net/MulticastSocket;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mNetworkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {v0, p1, v1}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_9

    const/4 p0, 0x1

    return p0

    :catch_9
    move-exception p1

    .line 127
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error joining multicast group for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mNetworkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private maybeJoinIpv4(Ljava/util/List;)V
    .registers 3

    .line 133
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasIpv4Address(Ljava/util/List;)Z

    move-result p1

    .line 134
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv4:Z

    if-nez v0, :cond_13

    if-eqz p1, :cond_13

    .line 135
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->joinGroup(Ljava/net/InetSocketAddress;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv4:Z

    return-void

    :cond_13
    if-nez p1, :cond_18

    const/4 p1, 0x0

    .line 138
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv4:Z

    :cond_18
    return-void
.end method

.method private maybeJoinIpv6(Ljava/util/List;)V
    .registers 3

    .line 143
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->hasIpv6Address(Ljava/util/List;)Z

    move-result p1

    .line 144
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv6:Z

    if-nez v0, :cond_13

    if-eqz p1, :cond_13

    .line 145
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->joinGroup(Ljava/net/InetSocketAddress;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv6:Z

    return-void

    :cond_13
    if-nez p1, :cond_18

    const/4 p1, 0x0

    .line 148
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv6:Z

    :cond_18
    return-void
.end method


# virtual methods
.method public addPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V
    .registers 2

    .line 168
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mPacketReader:Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->addPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    return-void
.end method

.method public destroy()V
    .registers 3

    .line 154
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mPacketReader:Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->stop()V

    .line 156
    :try_start_5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_12

    .line 158
    :catch_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Close file descriptor failed."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 160
    :goto_12
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mMulticastSocket:Ljava/net/MulticastSocket;

    invoke-virtual {p0}, Ljava/net/MulticastSocket;->close()V

    return-void
.end method

.method public getInterface()Ljava/net/NetworkInterface;
    .registers 1

    .line 185
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mNetworkInterface:Ljava/net/NetworkInterface;

    return-object p0
.end method

.method public hasJoinedIpv4()Z
    .registers 1

    .line 190
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv4:Z

    return p0
.end method

.method public hasJoinedIpv6()Z
    .registers 1

    .line 195
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mJoinedIpv6:Z

    return p0
.end method

.method public joinGroup(Ljava/util/List;)V
    .registers 2

    .line 117
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->maybeJoinIpv4(Ljava/util/List;)V

    .line 118
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->maybeJoinIpv6(Ljava/util/List;)V

    return-void
.end method

.method public removePacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V
    .registers 2

    .line 176
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mPacketReader:Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->removePacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    return-void
.end method

.method public send(Ljava/net/DatagramPacket;)V
    .registers 2

    .line 98
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->mMulticastSocket:Ljava/net/MulticastSocket;

    invoke-virtual {p0, p1}, Ljava/net/MulticastSocket;->send(Ljava/net/DatagramPacket;)V

    return-void
.end method
