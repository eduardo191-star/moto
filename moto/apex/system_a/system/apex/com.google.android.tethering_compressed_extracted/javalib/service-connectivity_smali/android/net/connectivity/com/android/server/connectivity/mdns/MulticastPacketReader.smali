.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;
.super Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;
.source "MulticastPacketReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;
    }
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mLogTag:Ljava/lang/String;

.field private final mPacketHandlers:Ljava/util/Set;

.field private final mSocket:Landroid/os/ParcelFileDescriptor;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/os/Handler;[B)V
    .registers 8

    .line 75
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;

    new-instance v1, Ljava/net/InetSocketAddress;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    const/4 v2, 0x0

    invoke-direct {v0, p4, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;-><init>([BLjava/net/InetSocketAddress;Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader-IA;)V

    invoke-direct {p0, p3, v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;-><init>(Landroid/os/Handler;Ljava/lang/Object;)V

    .line 42
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object p4

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mPacketHandlers:Ljava/util/Set;

    .line 76
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mLogTag:Ljava/lang/String;

    .line 77
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mSocket:Landroid/os/ParcelFileDescriptor;

    .line 78
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public addPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V
    .registers 3

    .line 116
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 117
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mPacketHandlers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected createFd()Ljava/io/FileDescriptor;
    .registers 1

    .line 89
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mSocket:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method protected handlePacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;I)V
    .registers 6

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mPacketHandlers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;

    .line 107
    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->data:[B

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->src:Ljava/net/InetSocketAddress;

    invoke-interface {v0, v1, p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;->handlePacket([BILjava/net/InetSocketAddress;)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method protected bridge synthetic handlePacket(Ljava/lang/Object;I)V
    .registers 3

    .line 34
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->handlePacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;I)V

    return-void
.end method

.method protected onStop()V
    .registers 1

    .line 0
    return-void
.end method

.method protected readPacket(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;)I
    .registers 9

    .line 100
    iget-object v1, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->data:[B

    array-length v3, v1

    const/4 v4, 0x0

    iget-object v5, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->src:Ljava/net/InetSocketAddress;

    const/4 v2, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Landroid/system/Os;->recvfrom(Ljava/io/FileDescriptor;[BIIILjava/net/InetSocketAddress;)I

    move-result p0

    return p0
.end method

.method protected bridge synthetic readPacket(Ljava/io/FileDescriptor;Ljava/lang/Object;)I
    .registers 3

    .line 34
    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->readPacket(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;)I

    move-result p0

    return p0
.end method

.method public removePacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V
    .registers 3

    .line 125
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 126
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;->mPacketHandlers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
