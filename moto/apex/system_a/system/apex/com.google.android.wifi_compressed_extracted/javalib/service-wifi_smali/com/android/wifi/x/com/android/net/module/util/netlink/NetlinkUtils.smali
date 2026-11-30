.class public abstract Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;
.super Ljava/lang/Object;
.source "NetlinkUtils.java"


# static fields
.field private static final CLOCK_TICKS_PER_SECOND:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 362
    sget v0, Landroid/system/OsConstants;->_SC_CLK_TCK:I

    invoke-static {v0}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v0

    sput-wide v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->CLOCK_TICKS_PER_SECOND:J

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

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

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

.method public static getIoTimeoutMs()J
    .registers 2

    .line 0
    const-wide/16 v0, 0x12c

    return-wide v0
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

.method private static parseNetlinkErrorMessage(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;
    .registers 5

    .line 118
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    .line 119
    iget-short v2, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v3, 0x2

    if-eq v2, v3, :cond_d

    goto :goto_2a

    .line 123
    :cond_d
    iget v2, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-static {v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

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
    invoke-static {v0, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->parse(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;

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
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v1

    invoke-static {p0, v0, v1, v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 143
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->parseNetlinkErrorMessage(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;

    move-result-object v0

    .line 144
    const-string v1, "receiveNetlinkAck, errmsg="

    const-string v2, "NetlinkUtils"

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->getNlMsgError()Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object v3

    if-eqz v3, :cond_44

    .line 145
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->getNlMsgError()Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object p0

    iget p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    if-nez p0, :cond_23

    return-void

    .line 150
    :cond_23
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    new-instance v1, Landroid/system/ErrnoException;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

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

    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->hexify(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_61

    .line 160
    :cond_5d
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkErrorMessage;->toString()Ljava/lang/String;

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
    invoke-static {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static recvMessage(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)Ljava/nio/ByteBuffer;
    .registers 6

    .line 337
    invoke-static {p2, p3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->checkTimeout(J)V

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
    invoke-static {p4, p5}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->checkTimeout(J)V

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

.method public static sendOneShotKernelMessage(I[BJ)V
    .registers 13

    .line 190
    const-string v1, "NetlinkUtils"

    const-string v2, "Error in NetlinkSocket.sendOneShotKernelMessage"

    const/high16 v0, 0x10000

    .line 191
    invoke-static {p0, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object v3

    .line 194
    :try_start_a
    invoke-static {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 195
    array-length v6, p1

    const/4 v5, 0x0

    move-object v4, p1

    move-wide v7, p2

    invoke-static/range {v3 .. v8}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    .line 196
    invoke-static {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->receiveNetlinkAck(Ljava/io/FileDescriptor;)V
    :try_end_17
    .catch Ljava/io/InterruptedIOException; {:try_start_a .. :try_end_17} :catch_21
    .catch Ljava/net/SocketException; {:try_start_a .. :try_end_17} :catch_1e
    .catchall {:try_start_a .. :try_end_17} :catchall_1b

    .line 204
    invoke-static {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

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
    invoke-static {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 205
    throw p0
.end method
