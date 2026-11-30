.class public Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;
.super Ljava/lang/Object;
.source "TcpKeepaliveController.java"


# static fields
.field private static final SIOCINQ:I

.field private static final SIOCOUTQ:I


# instance fields
.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mFdHandlerQueue:Landroid/os/MessageQueue;

.field private final mListeners:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$_9dbZMgz8MHO9a34CGtlZhQc980(Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/io/FileDescriptor;I)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->lambda$startSocketMonitor$0(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 109
    sget v0, Landroid/system/OsConstants;->FIONREAD:I

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->SIOCINQ:I

    .line 112
    sget v0, Landroid/system/OsConstants;->TIOCOUTQ:I

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->SIOCOUTQ:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    .line 123
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mFdHandlerQueue:Landroid/os/MessageQueue;

    .line 124
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mConnectivityServiceHandler:Landroid/os/Handler;

    return-void
.end method

.method private static buildV4Packet(Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;)[B
    .registers 5

    const/16 v0, 0x28

    .line 182
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 183
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/16 v2, 0x45

    .line 184
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 185
    iget v2, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->tos:I

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 186
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v0, 0x4000

    .line 187
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 188
    iget v0, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ttl:I

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 189
    sget v0, Landroid/system/OsConstants;->IPPROTO_TCP:I

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 190
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v2, 0x0

    .line 191
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 192
    iget-object v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcAddress:[B

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 193
    iget-object v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstAddress:[B

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 194
    iget v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcPort:I

    int-to-short v3, v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 195
    iget v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstPort:I

    int-to-short v3, v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 196
    iget v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->seq:I

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 197
    iget v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ack:I

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v3, 0x5010

    .line 198
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 199
    iget v3, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWnd:I

    iget p0, p0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWndScale:I

    shr-int p0, v3, p0

    int-to-short p0, p0

    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 200
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    .line 201
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 203
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 205
    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IpUtils;->ipChecksum(Ljava/nio/ByteBuffer;I)S

    move-result v3

    invoke-virtual {v1, v0, v3}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    const/16 v0, 0x14

    .line 206
    invoke-static {v1, v2, v0, v0}, Landroid/net/connectivity/com/android/net/module/util/IpUtils;->tcpChecksum(Ljava/nio/ByteBuffer;III)S

    move-result v0

    invoke-virtual {v1, p0, v0}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 209
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private static dropAllIncomingPackets(Ljava/io/FileDescriptor;Z)V
    .registers 3

    if-eqz p1, :cond_6

    .line 423
    :try_start_2
    invoke-static {p0}, Landroid/net/NetworkUtils;->attachDropAllBPFFilter(Ljava/io/FileDescriptor;)V

    return-void

    .line 425
    :cond_6
    invoke-static {p0}, Landroid/net/NetworkUtils;->detachBPFFilter(Ljava/io/FileDescriptor;)V
    :try_end_9
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 428
    const-string p1, "TcpKeepaliveController"

    const-string v0, "Socket Exception: "

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 429
    new-instance p1, Landroid/net/SocketKeepalive$InvalidSocketException;

    const/16 v0, -0x19

    invoke-direct {p1, v0, p0}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method public static fromStableParcelable(Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;)Landroid/net/TcpKeepalivePacketData;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/InvalidPacketException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, -0x15

    .line 153
    :try_start_4
    iget-object v2, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcAddress:[B

    if-eqz v2, :cond_3b

    iget-object v3, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstAddress:[B

    if-eqz v3, :cond_3b

    array-length v2, v2

    const/4 v4, 0x4

    if-ne v2, v4, :cond_3b

    array-length v2, v3

    if-ne v2, v4, :cond_3b

    .line 156
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->buildV4Packet(Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;)[B

    move-result-object v10

    .line 161
    new-instance v5, Landroid/net/TcpKeepalivePacketData;

    iget-object v2, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcAddress:[B

    .line 162
    invoke-static {v2}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v6

    iget v7, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcPort:I

    iget-object v2, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstAddress:[B

    .line 164
    invoke-static {v2}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v8

    iget v9, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstPort:I

    iget v11, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->seq:I

    iget v12, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ack:I

    iget v13, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWnd:I

    iget v14, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWndScale:I

    iget v15, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->tos:I

    iget v0, v0, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ttl:I

    move/from16 v16, v0

    invoke-direct/range {v5 .. v16}, Landroid/net/TcpKeepalivePacketData;-><init>(Ljava/net/InetAddress;ILjava/net/InetAddress;I[BIIIIII)V

    return-object v5

    .line 159
    :cond_3b
    new-instance v0, Landroid/net/InvalidPacketException;

    invoke-direct {v0, v1}, Landroid/net/InvalidPacketException;-><init>(I)V

    throw v0
    :try_end_41
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_41} :catch_41

    .line 170
    :catch_41
    new-instance v0, Landroid/net/InvalidPacketException;

    invoke-direct {v0, v1}, Landroid/net/InvalidPacketException;-><init>(I)V

    throw v0
.end method

.method private static getAddress(Ljava/net/InetSocketAddress;)[B
    .registers 1

    .line 388
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    return-object p0
.end method

.method private static getPort(Ljava/net/InetSocketAddress;)I
    .registers 1

    .line 392
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p0

    return p0
.end method

.method public static getTcpKeepalivePacket(Ljava/io/FileDescriptor;)Landroid/net/TcpKeepalivePacketData;
    .registers 2

    .line 131
    :try_start_0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->switchToRepairMode(Ljava/io/FileDescriptor;)Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;

    move-result-object v0

    .line 133
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->fromStableParcelable(Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;)Landroid/net/TcpKeepalivePacketData;

    move-result-object p0
    :try_end_8
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_0 .. :try_end_8} :catch_b
    .catch Landroid/net/InvalidPacketException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception v0

    goto :goto_d

    :catch_b
    move-exception v0

    goto :goto_11

    .line 140
    :goto_d
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->switchOutOfRepairMode(Ljava/io/FileDescriptor;)V

    .line 141
    throw v0

    .line 137
    :goto_11
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->switchOutOfRepairMode(Ljava/io/FileDescriptor;)V

    .line 138
    throw v0
.end method

.method private static isReceiveQueueEmpty(Ljava/io/FileDescriptor;)Z
    .registers 2

    .line 401
    sget v0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->SIOCINQ:I

    invoke-static {p0, v0}, Landroid/system/Os;->ioctlInt(Ljava/io/FileDescriptor;I)I

    move-result p0

    if-eqz p0, :cond_11

    .line 403
    const-string p0, "TcpKeepaliveController"

    const-string v0, "Read queue has data"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private static isSendQueueEmpty(Ljava/io/FileDescriptor;)Z
    .registers 2

    .line 411
    sget v0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->SIOCOUTQ:I

    invoke-static {p0, v0}, Landroid/system/Os;->ioctlInt(Ljava/io/FileDescriptor;I)I

    move-result p0

    if-eqz p0, :cond_11

    .line 413
    const-string p0, "TcpKeepaliveController"

    const-string v0, "Write queue has data"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private static isSocketIdle(Ljava/io/FileDescriptor;)Z
    .registers 2

    .line 396
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->isReceiveQueueEmpty(Ljava/io/FileDescriptor;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->isSendQueueEmpty(Ljava/io/FileDescriptor;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$startSocketMonitor$0(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/io/FileDescriptor;I)I
    .registers 5

    and-int/lit8 p2, p3, 0x4

    if-eqz p2, :cond_7

    const/16 p2, -0x19

    goto :goto_8

    :cond_7
    const/4 p2, -0x2

    .line 361
    :goto_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mConnectivityServiceHandler:Landroid/os/Handler;

    const/16 p3, 0xd4

    .line 362
    invoke-interface {p1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    .line 361
    invoke-virtual {p0, p3, v0, p2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 362
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return v0
.end method

.method private static switchOutOfRepairMode(Ljava/io/FileDescriptor;)V
    .registers 4

    .line 323
    :try_start_0
    sget v0, Landroid/system/OsConstants;->IPPROTO_TCP:I

    const/16 v1, 0x13

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 325
    const-string v0, "TcpKeepaliveController"

    const-string v1, "Cannot switch socket out of repair mode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static switchToRepairMode(Ljava/io/FileDescriptor;)Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;
    .registers 12

    .line 222
    const-string v0, "TcpKeepaliveController"

    new-instance v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;

    invoke-direct {v1}, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;-><init>()V

    const/16 v2, -0x19

    .line 229
    :try_start_9
    invoke-static {p0}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v3
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_d} :catch_ff

    .line 234
    instance-of v4, v3, Ljava/net/InetSocketAddress;

    if-eqz v4, :cond_f4

    .line 235
    check-cast v3, Ljava/net/InetSocketAddress;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->getAddress(Ljava/net/InetSocketAddress;)[B

    move-result-object v4

    iput-object v4, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcAddress:[B

    .line 236
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->getPort(Ljava/net/InetSocketAddress;)I

    move-result v3

    iput v3, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcPort:I

    .line 243
    :try_start_1f
    invoke-static {p0}, Landroid/system/Os;->getpeername(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v3
    :try_end_23
    .catch Landroid/system/ErrnoException; {:try_start_1f .. :try_end_23} :catch_e8

    .line 248
    instance-of v4, v3, Ljava/net/InetSocketAddress;

    if-eqz v4, :cond_dd

    .line 249
    check-cast v3, Ljava/net/InetSocketAddress;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->getAddress(Ljava/net/InetSocketAddress;)[B

    move-result-object v4

    iput-object v4, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstAddress:[B

    .line 250
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->getPort(Ljava/net/InetSocketAddress;)I

    move-result v3

    iput v3, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->dstPort:I

    const/4 v3, 0x1

    .line 257
    invoke-static {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->dropAllIncomingPackets(Ljava/io/FileDescriptor;Z)V

    const/4 v4, 0x0

    .line 260
    :try_start_3a
    sget v5, Landroid/system/OsConstants;->IPPROTO_TCP:I

    const/16 v6, 0x13

    invoke-static {p0, v5, v6, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 263
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->isSocketIdle(Ljava/io/FileDescriptor;)Z

    move-result v6
    :try_end_45
    .catch Landroid/system/ErrnoException; {:try_start_3a .. :try_end_45} :catch_98
    .catchall {:try_start_3a .. :try_end_45} :catchall_96

    const/16 v7, -0x1a

    const-string v8, "Socket is not idle"

    if-eqz v6, :cond_b7

    const/4 v6, 0x2

    const/16 v9, 0x14

    .line 268
    :try_start_4e
    invoke-static {p0, v5, v9, v6}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    const/16 v6, 0x15

    .line 269
    invoke-static {p0, v5, v6}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result v10

    iput v10, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->seq:I

    .line 271
    invoke-static {p0, v5, v9, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 272
    invoke-static {p0, v5, v6}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result v6

    iput v6, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ack:I

    .line 274
    invoke-static {p0, v5, v9, v4}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 277
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->isReceiveQueueEmpty(Ljava/io/FileDescriptor;)Z

    move-result v5

    if-eqz v5, :cond_ac

    .line 281
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->isSendQueueEmpty(Ljava/io/FileDescriptor;)Z

    move-result v5

    if-eqz v5, :cond_a3

    .line 287
    invoke-static {p0}, Landroid/net/NetworkUtils;->getTcpRepairWindow(Ljava/io/FileDescriptor;)Landroid/net/connectivity/android/net/TcpRepairWindow;

    move-result-object v5

    .line 288
    iget v6, v5, Landroid/net/connectivity/android/net/TcpRepairWindow;->rcvWnd:I

    iput v6, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWnd:I

    .line 289
    iget v5, v5, Landroid/net/connectivity/android/net/TcpRepairWindow;->rcvWndScale:I

    iput v5, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->rcvWndScale:I

    .line 290
    iget-object v5, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->srcAddress:[B

    array-length v5, v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_9a

    .line 292
    sget v5, Landroid/system/OsConstants;->IPPROTO_IP:I

    sget v6, Landroid/system/OsConstants;->IP_TOS:I

    invoke-static {p0, v5, v6}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result v6

    iput v6, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->tos:I

    .line 294
    sget v6, Landroid/system/OsConstants;->IP_TTL:I

    invoke-static {p0, v5, v6}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result v5

    iput v5, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->ttl:I
    :try_end_95
    .catch Landroid/system/ErrnoException; {:try_start_4e .. :try_end_95} :catch_98
    .catchall {:try_start_4e .. :try_end_95} :catchall_96

    goto :goto_9a

    :catchall_96
    move-exception v0

    goto :goto_d9

    :catch_98
    move-exception v1

    goto :goto_c0

    .line 306
    :cond_9a
    :goto_9a
    invoke-static {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->dropAllIncomingPackets(Ljava/io/FileDescriptor;Z)V

    .line 311
    iget p0, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->seq:I

    sub-int/2addr p0, v3

    iput p0, v1, Landroid/net/connectivity/android/net/TcpKeepalivePacketDataParcelable;->seq:I

    return-object v1

    .line 282
    :cond_a3
    :try_start_a3
    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    new-instance v1, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v1, v7}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw v1

    .line 278
    :cond_ac
    const-string v1, "Fatal: receive queue of this socket is not empty"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    new-instance v1, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v1, v2}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw v1

    .line 264
    :cond_b7
    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    new-instance v1, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v1, v7}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw v1
    :try_end_c0
    .catch Landroid/system/ErrnoException; {:try_start_a3 .. :try_end_c0} :catch_98
    .catchall {:try_start_a3 .. :try_end_c0} :catchall_96

    .line 297
    :goto_c0
    :try_start_c0
    const-string v3, "Exception reading TCP state from socket"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 298
    iget v0, v1, Landroid/system/ErrnoException;->errno:I

    sget v3, Landroid/system/OsConstants;->ENOPROTOOPT:I

    if-ne v0, v3, :cond_d3

    .line 301
    new-instance v0, Landroid/net/SocketKeepalive$InvalidSocketException;

    const/16 v2, -0x1e

    invoke-direct {v0, v2, v1}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw v0

    .line 303
    :cond_d3
    new-instance v0, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v0, v2, v1}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw v0
    :try_end_d9
    .catchall {:try_start_c0 .. :try_end_d9} :catchall_96

    .line 306
    :goto_d9
    invoke-static {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->dropAllIncomingPackets(Ljava/io/FileDescriptor;Z)V

    .line 307
    throw v0

    .line 252
    :cond_dd
    const-string p0, "Invalid or mismatched peer SocketAddress"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    new-instance p0, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {p0, v2}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw p0

    :catch_e8
    move-exception p0

    .line 245
    const-string v1, "Get peername fail: "

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 246
    new-instance v0, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v0, v2, p0}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw v0

    .line 238
    :cond_f4
    const-string p0, "Invalid or mismatched SocketAddress"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    new-instance p0, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {p0, v2}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw p0

    :catch_ff
    move-exception p0

    .line 231
    const-string v1, "Get sockname fail: "

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    new-instance v0, Landroid/net/SocketKeepalive$InvalidSocketException;

    invoke-direct {v0, v2, p0}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public startSocketMonitor(Ljava/io/FileDescriptor;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V
    .registers 7

    .line 341
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 342
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_46

    const/4 v1, 0x0

    .line 345
    :goto_c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 346
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_23

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 347
    :cond_23
    const-string p0, "TcpKeepaliveController"

    const-string p1, "This fd is already registered."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    new-instance p0, Landroid/net/SocketKeepalive$InvalidSocketException;

    const/16 p1, -0x19

    invoke-direct {p0, p1}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(I)V

    throw p0

    :catchall_32
    move-exception p0

    goto :goto_4e

    .line 351
    :cond_34
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mFdHandlerQueue:Landroid/os/MessageQueue;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;)V

    const/4 p2, 0x5

    invoke-virtual {v1, p1, p2, v2}, Landroid/os/MessageQueue;->addOnFileDescriptorEventListener(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    .line 367
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 368
    monitor-exit v0

    return-void

    .line 343
    :cond_46
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "This slot is already taken"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 368
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_32

    throw p0
.end method

.method public stopSocketMonitor(I)V
    .registers 5

    .line 377
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 378
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/FileDescriptor;

    if-nez v1, :cond_11

    .line 379
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_20

    .line 380
    :cond_11
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 381
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    .line 382
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->mFdHandlerQueue:Landroid/os/MessageQueue;

    invoke-virtual {p0, v1}, Landroid/os/MessageQueue;->removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V

    .line 384
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->switchOutOfRepairMode(Ljava/io/FileDescriptor;)V

    return-void

    .line 381
    :goto_20
    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_f

    throw p0
.end method
