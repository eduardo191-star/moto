.class public abstract Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;
.super Ljava/lang/Object;
.source "NetlinkUtils.java"


# static fields
.field private static final CLOCK_TICKS_PER_SECOND:J


# direct methods
.method public static synthetic $r8$lambda$bbM4E6UybchXpX1XO8o9o2qziIo(Ljava/util/List;Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;)V
    .registers 4

    .line 491
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->getRtmFamily()S

    move-result v0

    const/16 v1, 0x81

    if-ne v0, v1, :cond_b

    .line 495
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 362
    sget v0, Landroid/system/OsConstants;->_SC_CLK_TCK:I

    invoke-static {v0}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v0

    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->CLOCK_TICKS_PER_SECOND:J

    return-void
.end method

.method private static checkTimeout(J)V
    .registers 4

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_7

    return-void

    .line 307
    :cond_7
    const-string p0, "Negative timeouts not permitted"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private static closeSocketQuietly(Ljava/io/FileDescriptor;)V
    .registers 1

    .line 512
    :try_start_0
    invoke-static {p0}, Landroid/net/util/SocketUtils;->closeSocket(Ljava/io/FileDescriptor;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method public static connectToKernel(Ljava/io/FileDescriptor;)V
    .registers 2

    const/4 v0, 0x0

    .line 302
    invoke-static {v0, v0}, Landroid/net/util/SocketUtils;->makeNetlinkSocketAddress(II)Ljava/net/SocketAddress;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/system/Os;->connect(Ljava/io/FileDescriptor;Ljava/net/SocketAddress;)V

    return-void
.end method

.method public static createNetLinkInetDiagSocket()Ljava/io/FileDescriptor;
    .registers 1

    .line 289
    sget v0, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(I)Ljava/io/FileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public static enoughBytesRemainForValidNlMsg(Ljava/nio/ByteBuffer;)Z
    .registers 2

    .line 97
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/16 v0, 0x10

    if-lt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static getAndProcessNetlinkDumpMessages([BILjava/lang/Class;Ljava/util/function/Consumer;)V
    .registers 5

    const/high16 v0, 0x100000

    .line 442
    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object v0

    .line 444
    :try_start_6
    invoke-static {v0, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getAndProcessNetlinkDumpMessagesWithFd(Ljava/io/FileDescriptor;[BILjava/lang/Class;Ljava/util/function/Consumer;)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_d

    .line 447
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return-void

    :catchall_d
    move-exception p0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 448
    throw p0
.end method

.method private static getAndProcessNetlinkDumpMessagesWithFd(Ljava/io/FileDescriptor;[BILjava/lang/Class;Ljava/util/function/Consumer;)V
    .registers 11

    .line 384
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 388
    array-length v3, p1

    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v4

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    const/16 p0, 0x2000

    .line 390
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 393
    :cond_14
    :goto_14
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 394
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 398
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v1

    invoke-static {v0, p0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)Ljava/nio/ByteBuffer;

    .line 400
    :goto_23
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    if-lez p1, :cond_14

    .line 401
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 402
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v1

    .line 403
    const-string v2, "NetlinkUtils"

    if-nez v1, :cond_4e

    .line 405
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 406
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to parse netlink message: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->hexify(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14

    .line 410
    :cond_4e
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p1

    iget-short p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v3, 0x3

    if-ne p1, v3, :cond_58

    return-void

    .line 414
    :cond_58
    invoke-virtual {p3, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_70

    .line 415
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "Received unexpected netlink message: "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 420
    :cond_70
    invoke-interface {p4, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_23
.end method

.method public static getIoTimeoutMs()J
    .registers 2

    .line 0
    const-wide/16 v0, 0x12c

    return-wide v0
.end method

.method public static getIpv6MulticastRoutes()Ljava/util/List;
    .registers 5

    .line 488
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->newIpv6MulticastRouteDumpRequest()[B

    move-result-object v0

    .line 489
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 490
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    .line 499
    :try_start_e
    sget v3, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const-class v4, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;

    invoke-static {v0, v3, v4, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getAndProcessNetlinkDumpMessages([BILjava/lang/Class;Ljava/util/function/Consumer;)V
    :try_end_15
    .catch Ljava/net/SocketException; {:try_start_e .. :try_end_15} :catch_16
    .catch Ljava/io/InterruptedIOException; {:try_start_e .. :try_end_15} :catch_16
    .catch Landroid/system/ErrnoException; {:try_start_e .. :try_end_15} :catch_16

    return-object v1

    .line 503
    :catch_16
    const-string v0, "NetlinkUtils"

    const-string v2, "Failed to dump multicast routes"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static netlinkSocketForProto(I)Ljava/io/FileDescriptor;
    .registers 2

    const/4 v0, 0x0

    .line 282
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public static netlinkSocketForProto(II)Ljava/io/FileDescriptor;
    .registers 5

    .line 265
    sget v0, Landroid/system/OsConstants;->AF_NETLINK:I

    sget v1, Landroid/system/OsConstants;->SOCK_DGRAM:I

    sget v2, Landroid/system/OsConstants;->SOCK_CLOEXEC:I

    or-int/2addr v1, v2

    invoke-static {v0, v1, p0}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object p0

    if-lez p1, :cond_14

    .line 267
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_RCVBUF:I

    invoke-static {p0, v0, v1, p1}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    :cond_14
    return-object p0
.end method

.method private static newIpv6MulticastRouteDumpRequest()[B
    .registers 13

    .line 455
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    const/16 v1, 0x1a

    .line 456
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x301

    .line 457
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 467
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/16 v3, 0x81

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v12}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;-><init>(SSSSSSSSJ)V

    .line 472
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;

    invoke-direct {v1, v0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;)V

    const/16 v2, 0x1c

    .line 476
    iput v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 477
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v0

    new-array v0, v0, [B

    .line 478
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 479
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 480
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->pack(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method private static parseNetlinkErrorMessage(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;
    .registers 5

    .line 118
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    .line 119
    iget-short v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v3, 0x2

    if-eq v2, v3, :cond_d

    goto :goto_2a

    .line 123
    :cond_d
    iget v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x10

    if-ltz v2, :cond_23

    .line 125
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-le v2, v3, :cond_1e

    goto :goto_23

    .line 131
    :cond_1e
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    move-result-object p0

    return-object p0

    .line 127
    :cond_23
    :goto_23
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_2a
    :goto_2a
    return-object v1
.end method

.method public static receiveNetlinkAck(Ljava/io/FileDescriptor;)V
    .registers 5

    const/16 v0, 0x2000

    .line 141
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v1

    invoke-static {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 143
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->parseNetlinkErrorMessage(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    move-result-object v0

    .line 144
    const-string v1, "receiveNetlinkAck, errmsg="

    const-string v2, "NetlinkUtils"

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->getNlMsgError()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object v3

    if-eqz v3, :cond_44

    .line 145
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->getNlMsgError()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object p0

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    if-nez p0, :cond_23

    return-void

    .line 150
    :cond_23
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    new-instance v1, Landroid/system/ErrnoException;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-direct {v1, v0, p0}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v1

    :cond_44
    if-nez v0, :cond_5d

    const/4 v0, 0x0

    .line 157
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "raw bytes: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->hexify(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_61

    .line 160
    :cond_5d
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

    move-result-object p0

    .line 162
    :goto_61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v0, Landroid/system/ErrnoException;

    sget v1, Landroid/system/OsConstants;->EPROTO:I

    invoke-direct {v0, p0, v1}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public static recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;
    .registers 4

    .line 322
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 323
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static recvMessage(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)Ljava/nio/ByteBuffer;
    .registers 6

    .line 337
    invoke-static {p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->checkTimeout(J)V

    .line 338
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_RCVTIMEO:I

    invoke-static {p2, p3}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object p2

    invoke-static {p0, v0, v1, p2}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 339
    invoke-static {p0, p1}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    .line 340
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p0

    if-nez p0, :cond_1e

    .line 341
    const-string p0, "NetlinkUtils"

    const-string p2, "maximum read"

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    :cond_1e
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 344
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method public static sendMessage(Ljava/io/FileDescriptor;[BIIJ)I
    .registers 8

    .line 357
    invoke-static {p4, p5}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->checkTimeout(J)V

    .line 358
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_SNDTIMEO:I

    invoke-static {p4, p5}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object p4

    invoke-static {p0, v0, v1, p4}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 359
    invoke-static {p0, p1, p2, p3}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I

    move-result p0

    return p0
.end method

.method public static sendOneShotKernelMessage(I[B)V
    .registers 4

    .line 174
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[BJ)V

    return-void
.end method

.method public static sendOneShotKernelMessage(I[BJ)V
    .registers 13

    .line 190
    const-string v1, "NetlinkUtils"

    const-string v2, "Error in NetlinkSocket.sendOneShotKernelMessage"

    const/high16 v0, 0x10000

    .line 191
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object v3

    .line 194
    :try_start_a
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 195
    array-length v6, p1

    const/4 v5, 0x0

    move-object v4, p1

    move-wide v7, p2

    invoke-static/range {v3 .. v8}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    .line 196
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->receiveNetlinkAck(Ljava/io/FileDescriptor;)V
    :try_end_17
    .catch Ljava/io/InterruptedIOException; {:try_start_a .. :try_end_17} :catch_21
    .catch Ljava/net/SocketException; {:try_start_a .. :try_end_17} :catch_1e
    .catchall {:try_start_a .. :try_end_17} :catchall_1b

    .line 204
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return-void

    :catchall_1b
    move-exception v0

    move-object p0, v0

    goto :goto_3a

    :catch_1e
    move-exception v0

    move-object p0, v0

    goto :goto_24

    :catch_21
    move-exception v0

    move-object p0, v0

    goto :goto_2f

    .line 201
    :goto_24
    :try_start_24
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    new-instance p1, Landroid/system/ErrnoException;

    sget p2, Landroid/system/OsConstants;->EIO:I

    invoke-direct {p1, v2, p2, p0}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V

    throw p1

    .line 198
    :goto_2f
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    new-instance p1, Landroid/system/ErrnoException;

    sget p2, Landroid/system/OsConstants;->ETIMEDOUT:I

    invoke-direct {p1, v2, p2, p0}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V

    throw p1
    :try_end_3a
    .catchall {:try_start_24 .. :try_end_3a} :catchall_1b

    .line 204
    :goto_3a
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 205
    throw p0
.end method

.method public static sendRtmDelAddressRequest(ILjava/net/Inet6Address;S)Z
    .registers 4

    .line 242
    const-string v0, "IPv6 address to be deleted should not be null."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x1

    .line 243
    invoke-static {v0, p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->newRtmDelAddressMessage(ILjava/net/InetAddress;SI)[B

    move-result-object p0

    .line 246
    :try_start_a
    sget p2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_f
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_f} :catch_10

    return v0

    :catch_10
    move-exception p0

    .line 249
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Fail to send RTM_DELADDR to delete "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/Inet6Address;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NetlinkUtils"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static sendRtmDelQdiscRequest(ILjava/lang/String;)Z
    .registers 5

    .line 601
    const-string v0, "Qdisc to be deleted should not be null."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 602
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;->newRtmDelQdiscMessage(ILjava/lang/String;)[B

    move-result-object v0

    .line 604
    :try_start_9
    sget v1, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_e
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_e} :catch_10

    const/4 p0, 0x1

    return p0

    :catch_10
    move-exception v0

    .line 607
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->ENOENT:I

    if-eq v1, v2, :cond_2a

    .line 610
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 608
    const-string p1, "Fail to send RTM_DELQDISC to delete %s for interface with index: %d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetlinkUtils"

    invoke-static {p1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method public static sendRtmNewAddressRequest(ILjava/net/InetAddress;SIBJJ)Z
    .registers 20

    .line 221
    const-string v0, "IP address to be added should not be null."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v1, 0x1

    move v6, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    .line 222
    invoke-static/range {v1 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->newRtmNewAddressMessage(ILjava/net/InetAddress;SIBIJJ)[B

    move-result-object p0

    .line 225
    :try_start_13
    sget p2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_18
    .catch Landroid/system/ErrnoException; {:try_start_13 .. :try_end_18} :catch_1a

    const/4 p0, 0x1

    return p0

    :catch_1a
    move-exception v0

    move-object p0, v0

    .line 228
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Fail to send RTM_NEWADDR to add "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NetlinkUtils"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static sendRtmNewQdiscRequest(ILjava/lang/String;)Z
    .registers 4

    .line 581
    const-string v0, "Qdisc to be added should not be null."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 582
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;->newRtmNewQdiscMessage(ILjava/lang/String;)[B

    move-result-object v0

    .line 584
    :try_start_9
    sget v1, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_e
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_e} :catch_10

    const/4 p0, 0x1

    return p0

    :catch_10
    move-exception v0

    .line 589
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 587
    const-string p1, "Fail to send RTM_NEWQDISC to add %s for interface with index: %d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetlinkUtils"

    invoke-static {p1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static varargs setInterfaceFlags(I[I)Z
    .registers 6

    const/4 v0, 0x0

    .line 529
    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->createSetFlagsMessage(II[I)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    move-result-object v1

    .line 530
    const-string v2, "NetlinkUtils"

    if-nez v1, :cond_27

    .line 531
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to create message to set interface flags for interface with index: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", input flags are: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 532
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 531
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 535
    :cond_27
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->pack(Ljava/nio/ByteOrder;)[B

    move-result-object p1

    .line 537
    :try_start_2f
    sget v1, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_34
    .catch Landroid/system/ErrnoException; {:try_start_2f .. :try_end_34} :catch_36

    const/4 p0, 0x1

    return p0

    :catch_36
    move-exception p1

    .line 540
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to set flags for interface with index: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static ticksToMilliSeconds(I)J
    .registers 5

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 374
    sget-wide v2, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->CLOCK_TICKS_PER_SECOND:J

    div-long/2addr v0, v2

    return-wide v0
.end method
