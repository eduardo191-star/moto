.class public abstract Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.super Landroid/net/connectivity/com/android/net/module/util/PacketReader;
.source "NetlinkMonitor.java"


# instance fields
.field private final mBindGroups:I

.field private final mFamily:I

.field protected final mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSockRcvbufSize:I

.field protected final mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;II)V
    .registers 13

    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 96
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;III)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;III)V
    .registers 8

    const/16 v0, 0x2000

    .line 86
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/PacketReader;-><init>(Landroid/os/Handler;I)V

    .line 87
    invoke-virtual {p2, p3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 88
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mTag:Ljava/lang/String;

    .line 89
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mFamily:I

    .line 90
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mBindGroups:I

    .line 91
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mSockRcvbufSize:I

    return-void
.end method


# virtual methods
.method protected createFd()Ljava/io/FileDescriptor;
    .registers 7

    .line 124
    const-string v0, "Failed to set SO_RCVBUF to "

    const/4 v1, 0x0

    .line 127
    :try_start_3
    sget v2, Landroid/system/OsConstants;->AF_NETLINK:I

    sget v3, Landroid/system/OsConstants;->SOCK_DGRAM:I

    sget v4, Landroid/system/OsConstants;->SOCK_NONBLOCK:I

    or-int/2addr v3, v4

    iget v4, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mFamily:I

    invoke-static {v2, v3, v4}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v2
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_3 .. :try_end_10} :catch_41
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_10} :catch_41

    .line 128
    :try_start_10
    iget v3, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mSockRcvbufSize:I
    :try_end_12
    .catch Landroid/system/ErrnoException; {:try_start_10 .. :try_end_12} :catch_1d
    .catch Ljava/net/SocketException; {:try_start_10 .. :try_end_12} :catch_1d

    const/4 v4, -0x1

    if-eq v3, v4, :cond_33

    .line 130
    :try_start_15
    sget v4, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v5, Landroid/system/OsConstants;->SO_RCVBUF:I

    invoke-static {v2, v4, v5, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V
    :try_end_1c
    .catch Landroid/system/ErrnoException; {:try_start_15 .. :try_end_1c} :catch_1f
    .catch Ljava/net/SocketException; {:try_start_15 .. :try_end_1c} :catch_1d

    goto :goto_33

    :catch_1d
    move-exception v0

    goto :goto_43

    :catch_1f
    move-exception v3

    .line 132
    :try_start_20
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mTag:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mSockRcvbufSize:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    :cond_33
    :goto_33
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mBindGroups:I

    const/4 v3, 0x0

    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->makeNetlinkSocketAddress(II)Ljava/net/SocketAddress;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/SocketAddress;)V

    .line 136
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V
    :try_end_40
    .catch Landroid/system/ErrnoException; {:try_start_20 .. :try_end_40} :catch_1d
    .catch Ljava/net/SocketException; {:try_start_20 .. :try_end_40} :catch_1d

    return-object v2

    :catch_41
    move-exception v0

    move-object v2, v1

    .line 143
    :goto_43
    const-string v3, "Failed to create rtnetlink socket"

    invoke-virtual {p0, v3, v0}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 144
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return-object v1
.end method

.method protected bridge synthetic handlePacket(Ljava/lang/Object;I)V
    .registers 3

    .line 59
    check-cast p1, [B

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->handlePacket([BI)V

    return-void
.end method

.method protected handlePacket([BI)V
    .registers 8

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 154
    invoke-static {p1, v2, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 155
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 157
    :goto_10
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    if-lez p2, :cond_70

    .line 159
    :try_start_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    .line 160
    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mFamily:I

    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v2

    if-eqz v2, :cond_4a

    .line 161
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v3

    if-nez v3, :cond_29

    goto :goto_4a

    .line 167
    :cond_29
    instance-of p2, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    if-eqz p2, :cond_46

    .line 168
    iget-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "netlink error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    goto :goto_10

    :catch_44
    move-exception p2

    goto :goto_68

    .line 172
    :cond_46
    invoke-virtual {p0, v2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V

    goto :goto_10

    .line 162
    :cond_4a
    :goto_4a
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 163
    iget-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unparsable netlink msg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->hexify(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_67} :catch_44

    goto :goto_70

    .line 174
    :goto_68
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v3, "Error handling netlink message"

    invoke-virtual {v2, v3, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10

    :cond_70
    :goto_70
    return-void
.end method

.method protected handleReadError(Landroid/system/ErrnoException;)Z
    .registers 3

    .line 197
    const-string v0, "readPacket error: "

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->logError(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 198
    iget p1, p1, Landroid/system/ErrnoException;->errno:I

    sget v0, Landroid/system/OsConstants;->ENOBUFS:I

    if-ne p1, v0, :cond_14

    .line 199
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mTag:Ljava/lang/String;

    const-string p1, "Errno: ENOBUFS"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_14
    const/4 p0, 0x1

    return p0
.end method

.method protected logError(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 3

    .line 181
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected abstract processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
.end method

.method public sendNetlinkMessage(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 112
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 114
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->getFd()Ljava/io/FileDescriptor;

    move-result-object v0

    .line 116
    :try_start_a
    invoke-static {v0, p1}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_d} :catch_e
    .catch Ljava/io/InterruptedIOException; {:try_start_a .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p1

    .line 118
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->mTag:Ljava/lang/String;

    const-string v0, "Failed to send netlink message"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 112
    :cond_17
    const-string p0, "NetlinkMonitor must be running"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
