.class public Lcom/android/server/thread/TunInterfaceController;
.super Ljava/lang/Object;
.source "TunInterfaceController.java"


# static fields
.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mIfName:Ljava/lang/String;

.field private final mLinkProperties:Landroid/net/LinkProperties;

.field private final mMulticastAddresses:Ljava/util/List;

.field private final mMulticastSocket:Ljava/net/MulticastSocket;

.field private final mNetDataPrefixes:Ljava/util/List;

.field private mNetworkInterface:Ljava/net/NetworkInterface;

.field private mParcelTunFd:Landroid/os/ParcelFileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 69
    const-string v0, "TunIfController"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 74
    const-string v0, "service-thread-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0}, Landroid/net/LinkProperties;-><init>()V

    iput-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastAddresses:Ljava/util/List;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mNetDataPrefixes:Ljava/util/List;

    .line 88
    iput-object p1, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    .line 89
    invoke-virtual {v0, p1}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    const/16 p1, 0x500

    .line 90
    invoke-virtual {v0, p1}, Landroid/net/LinkProperties;->setMtu(I)V

    .line 91
    invoke-direct {p0}, Lcom/android/server/thread/TunInterfaceController;->createMulticastSocket()Ljava/net/MulticastSocket;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastSocket:Ljava/net/MulticastSocket;

    return-void
.end method

.method private static addressInfoToInetAddress(Lcom/android/server/thread/openthread/Ipv6AddressInfo;)Ljava/net/InetAddress;
    .registers 1

    .line 314
    iget-object p0, p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->address:[B

    invoke-static {p0}, Lcom/android/server/thread/TunInterfaceController;->bytesToInet6Address([B)Ljava/net/Inet6Address;

    move-result-object p0

    return-object p0
.end method

.method private static bytesToInet6Address([B)Ljava/net/Inet6Address;
    .registers 1

    .line 319
    :try_start_0
    invoke-static {p0}, Ljava/net/Inet6Address;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet6Address;
    :try_end_6
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private createMulticastSocket()Ljava/net/MulticastSocket;
    .registers 2

    .line 356
    :try_start_0
    new-instance p0, Ljava/net/MulticastSocket;

    invoke-direct {p0}, Ljava/net/MulticastSocket;-><init>()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-object p0

    :catch_6
    move-exception p0

    .line 358
    const-string v0, "Failed to create multicast socket "

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private getLinkProperties()Landroid/net/LinkProperties;
    .registers 2

    .line 96
    new-instance v0, Landroid/net/LinkProperties;

    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-direct {v0, p0}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    return-object v0
.end method

.method private getRouteForAddress(Landroid/net/LinkAddress;)Landroid/net/RouteInfo;
    .registers 4

    .line 289
    new-instance v0, Landroid/net/IpPrefix;

    .line 290
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 289
    invoke-direct {p0, v0}, Lcom/android/server/thread/TunInterfaceController;->getRouteForIpPrefix(Landroid/net/IpPrefix;)Landroid/net/RouteInfo;

    move-result-object p0

    return-object p0
.end method

.method private getRouteForIpPrefix(Landroid/net/IpPrefix;)Landroid/net/RouteInfo;
    .registers 8

    .line 301
    new-instance v0, Landroid/net/RouteInfo;

    iget-object v3, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    const/4 v4, 0x1

    const/16 v5, 0x500

    const/4 v2, 0x0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;II)V

    return-object v0
.end method

.method private getRouteForOnMeshPrefix(Lcom/android/server/thread/openthread/OnMeshPrefixConfig;)Landroid/net/RouteInfo;
    .registers 4

    .line 294
    new-instance v0, Landroid/net/IpPrefix;

    iget-object v1, p1, Lcom/android/server/thread/openthread/OnMeshPrefixConfig;->prefix:[B

    .line 296
    invoke-static {v1}, Lcom/android/server/thread/TunInterfaceController;->bytesToInet6Address([B)Ljava/net/Inet6Address;

    move-result-object v1

    iget p1, p1, Lcom/android/server/thread/openthread/OnMeshPrefixConfig;->prefixLength:I

    invoke-direct {v0, v1, p1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 294
    invoke-direct {p0, v0}, Lcom/android/server/thread/TunInterfaceController;->getRouteForIpPrefix(Landroid/net/IpPrefix;)Landroid/net/RouteInfo;

    move-result-object p0

    return-object p0
.end method

.method private joinGroup(Ljava/net/InetAddress;)V
    .registers 5

    .line 363
    new-instance v0, Ljava/net/InetSocketAddress;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 365
    :try_start_6
    iget-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastSocket:Ljava/net/MulticastSocket;

    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mNetworkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {v1, v0, p0}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 367
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Landroid/system/ErrnoException;

    if-eqz v0, :cond_47

    .line 368
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Landroid/system/ErrnoException;

    .line 369
    iget v0, v0, Landroid/system/ErrnoException;->errno:I

    sget v1, Landroid/system/OsConstants;->EADDRINUSE:I

    if-ne v0, v1, :cond_47

    .line 370
    sget-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Already joined group "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 370
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 378
    :cond_47
    sget-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to join group "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private leaveGroup(Ljava/net/InetAddress;)V
    .registers 5

    .line 383
    new-instance v0, Ljava/net/InetSocketAddress;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 385
    :try_start_6
    iget-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastSocket:Ljava/net/MulticastSocket;

    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mNetworkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {v1, v0, p0}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 387
    sget-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to leave group "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private native nativeCreateTunInterface(Ljava/lang/String;I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private native nativeSetInterfaceUp(Ljava/lang/String;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static newLinkAddress(Lcom/android/server/thread/openthread/Ipv6AddressInfo;Z)Landroid/net/LinkAddress;
    .registers 13

    .line 333
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->isPreferred:Z

    .line 334
    iget-boolean v1, p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->isMeshLocal:Z

    if-eqz v1, :cond_11

    if-nez p1, :cond_f

    .line 335
    iget-boolean p1, p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->isMeshLocalEid:Z

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    :goto_d
    move v0, p1

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    goto :goto_d

    :cond_11
    :goto_11
    if-eqz v0, :cond_1a

    const-wide v0, 0x7fffffffffffffffL

    :goto_18
    move-wide v7, v0

    goto :goto_1f

    .line 339
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_18

    .line 341
    :goto_1f
    invoke-static {p0}, Lcom/android/server/thread/TunInterfaceController;->addressInfoToInetAddress(Lcom/android/server/thread/openthread/Ipv6AddressInfo;)Ljava/net/InetAddress;

    move-result-object v3

    .line 345
    new-instance v2, Landroid/net/LinkAddress;

    iget v4, p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->prefixLength:I

    const/4 v6, 0x0

    const-wide v9, 0x7fffffffffffffffL

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v10}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;IIIJJ)V

    return-object v2
.end method

.method private setAddrGenModeToNone()V
    .registers 11

    .line 398
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    const/16 v1, 0x10

    .line 399
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v1, 0x0

    .line 400
    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    .line 401
    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    const/4 v1, 0x5

    .line 402
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 404
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    .line 408
    invoke-static {p0}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result v5

    sget p0, Landroid/system/OsConstants;->IFF_MULTICAST:I

    sget v1, Landroid/system/OsConstants;->IFF_NOARP:I

    or-int/2addr p0, v1

    int-to-long v6, p0

    const-wide/16 v8, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;-><init>(SIIJJ)V

    .line 416
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v1, 0x8

    const/4 v3, 0x1

    invoke-direct {p0, v1, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SB)V

    .line 418
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    sget v3, Landroid/system/OsConstants;->AF_INET6:I

    int-to-short v3, v3

    filled-new-array {p0}, [Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    invoke-direct {v1, v3, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 419
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v3, 0x1a

    filled-new-array {v1}, [Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    invoke-direct {p0, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 424
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v1

    add-int/lit8 v1, v1, 0x20

    .line 425
    new-array v3, v1, [B

    .line 426
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 427
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 429
    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 430
    invoke-virtual {v0, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 431
    invoke-virtual {v2, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 432
    invoke-virtual {p0, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 434
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    if-ne p0, v1, :cond_79

    .line 447
    :try_start_69
    sget p0, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[B)V
    :try_end_6e
    .catch Landroid/system/ErrnoException; {:try_start_69 .. :try_end_6e} :catch_6f

    return-void

    :catch_6f
    move-exception v0

    move-object p0, v0

    .line 449
    sget-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Failed to set ADDR_GEN_MODE to NONE"

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 435
    :cond_79
    new-instance p0, Ljava/lang/AssertionError;

    .line 438
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 436
    const-string v1, "Unexpected netlink message size (actual = %d, expected = %d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public addAddress(Landroid/net/LinkAddress;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 162
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet6Address;

    if-nez v2, :cond_d

    return-void

    .line 165
    :cond_d
    sget-object v2, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Adding address "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " with flags: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getFlags()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 170
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getDeprecationTime()J

    move-result-wide v3

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v3, v3, v5

    const-wide v7, 0xffffffffL

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x3e8

    const-wide/16 v13, -0x1

    if-eqz v3, :cond_5e

    .line 171
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getDeprecationTime()J

    move-result-wide v3

    cmp-long v3, v3, v13

    if-nez v3, :cond_4d

    goto :goto_5e

    .line 176
    :cond_4d
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getDeprecationTime()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    sub-long/2addr v3, v15

    div-long/2addr v3, v11

    .line 175
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    move-wide/from16 v20, v3

    goto :goto_60

    :cond_5e
    :goto_5e
    move-wide/from16 v20, v7

    .line 180
    :goto_60
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getExpirationTime()J

    move-result-wide v3

    cmp-long v3, v3, v5

    if-eqz v3, :cond_7f

    .line 181
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getExpirationTime()J

    move-result-wide v3

    cmp-long v3, v3, v13

    if-nez v3, :cond_71

    goto :goto_7f

    .line 186
    :cond_71
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getExpirationTime()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    div-long/2addr v3, v11

    .line 185
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    :cond_7f
    :goto_7f
    move-wide/from16 v22, v7

    .line 190
    iget-object v3, v0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    .line 191
    invoke-static {v3}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result v15

    .line 192
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v16

    .line 193
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v3

    int-to-short v3, v3

    .line 194
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getFlags()I

    move-result v18

    .line 195
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getScope()I

    move-result v4

    int-to-byte v4, v4

    move/from16 v17, v3

    move/from16 v19, v4

    .line 190
    invoke-static/range {v15 .. v23}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendRtmNewAddressRequest(ILjava/net/InetAddress;SIBJJ)Z

    move-result v3

    if-nez v3, :cond_bd

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to add address "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 201
    :cond_bd
    iget-object v2, v0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v2, v1}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    .line 202
    iget-object v2, v0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-direct/range {p0 .. p1}, Lcom/android/server/thread/TunInterfaceController;->getRouteForAddress(Landroid/net/LinkAddress;)Landroid/net/RouteInfo;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    return-void
.end method

.method public createTunInterface()V
    .registers 3

    .line 116
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    const/16 v1, 0x500

    invoke-direct {p0, v0, v1}, Lcom/android/server/thread/TunInterfaceController;->nativeCreateTunInterface(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mParcelTunFd:Landroid/os/ParcelFileDescriptor;

    .line 118
    :try_start_e
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mNetworkInterface:Ljava/net/NetworkInterface;
    :try_end_16
    .catch Ljava/net/SocketException; {:try_start_e .. :try_end_16} :catch_1a

    .line 123
    invoke-direct {p0}, Lcom/android/server/thread/TunInterfaceController;->setAddrGenModeToNone()V

    return-void

    :catch_1a
    move-exception p0

    .line 120
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to get NetworkInterface"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getLinkPropertiesWithNat64Cidr(Landroid/net/LinkAddress;)Landroid/net/LinkProperties;
    .registers 3

    .line 102
    invoke-direct {p0}, Lcom/android/server/thread/TunInterfaceController;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v0

    if-eqz p1, :cond_10

    .line 104
    invoke-virtual {v0, p1}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    .line 105
    invoke-direct {p0, p1}, Lcom/android/server/thread/TunInterfaceController;->getRouteForAddress(Landroid/net/LinkAddress;)Landroid/net/RouteInfo;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    :cond_10
    return-object v0
.end method

.method public getTunFd()Landroid/os/ParcelFileDescriptor;
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mParcelTunFd:Landroid/os/ParcelFileDescriptor;

    return-object p0
.end method

.method public onOtDaemonDied()V
    .registers 2

    const/4 v0, 0x0

    .line 307
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/android/server/thread/TunInterfaceController;->setInterfaceUp(Z)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_4} :catch_5

    return-void

    .line 309
    :catch_5
    sget-object p0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Failed to set Thread TUN interface down"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public removeAddress(Landroid/net/LinkAddress;)V
    .registers 5

    .line 207
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-nez v0, :cond_9

    goto :goto_5a

    .line 210
    :cond_9
    sget-object v0, Lcom/android/server/thread/TunInterfaceController;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removing address "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 215
    iget-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v1, p1}, Landroid/net/LinkProperties;->removeLinkAddress(Landroid/net/LinkAddress;)Z

    .line 216
    iget-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-direct {p0, p1}, Lcom/android/server/thread/TunInterfaceController;->getRouteForAddress(Landroid/net/LinkAddress;)Landroid/net/RouteInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/LinkProperties;->removeRoute(Landroid/net/RouteInfo;)Z

    .line 218
    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    .line 219
    invoke-static {p0}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    .line 220
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    check-cast v1, Ljava/net/Inet6Address;

    .line 221
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v2

    int-to-short v2, v2

    .line 218
    invoke-static {p0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendRtmDelAddressRequest(ILjava/net/Inet6Address;S)Z

    move-result p0

    if-nez p0, :cond_5a

    .line 222
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to remove address "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    :cond_5a
    :goto_5a
    return-void
.end method

.method public setInterfaceUp(Z)V
    .registers 5

    if-nez p1, :cond_3d

    .line 147
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    .line 148
    invoke-virtual {p0, v1}, Lcom/android/server/thread/TunInterfaceController;->removeAddress(Landroid/net/LinkAddress;)V

    goto :goto_c

    .line 150
    :cond_1c
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getAllRoutes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/RouteInfo;

    .line 151
    iget-object v2, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v2, v1}, Landroid/net/LinkProperties;->removeRoute(Landroid/net/RouteInfo;)Z

    goto :goto_26

    .line 153
    :cond_38
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mNetDataPrefixes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 155
    :cond_3d
    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mIfName:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/android/server/thread/TunInterfaceController;->nativeSetInterfaceUp(Ljava/lang/String;Z)V

    return-void
.end method

.method public updateAddresses(Ljava/util/List;)V
    .registers 8

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 231
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    .line 232
    iget-boolean v3, v3, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->isActiveOmr:Z

    if-eqz v3, :cond_e

    const/4 v2, 0x1

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    .line 238
    :goto_21
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    .line 239
    invoke-static {v3}, Lcom/android/server/thread/TunInterfaceController;->addressInfoToInetAddress(Lcom/android/server/thread/openthread/Ipv6AddressInfo;)Ljava/net/InetAddress;

    move-result-object v4

    .line 240
    invoke-virtual {v4}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v5

    if-eqz v5, :cond_3f

    .line 241
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 243
    :cond_3f
    invoke-static {v3, v2}, Lcom/android/server/thread/TunInterfaceController;->newLinkAddress(Lcom/android/server/thread/openthread/Ipv6AddressInfo;Z)Landroid/net/LinkAddress;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 247
    :cond_47
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    iget-object v2, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    .line 248
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v2

    invoke-direct {p1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 249
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->removed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/LinkAddress;

    .line 250
    invoke-virtual {p0, v2}, Lcom/android/server/thread/TunInterfaceController;->removeAddress(Landroid/net/LinkAddress;)V

    goto :goto_58

    .line 252
    :cond_68
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->added:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    .line 253
    invoke-virtual {p0, v0}, Lcom/android/server/thread/TunInterfaceController;->addAddress(Landroid/net/LinkAddress;)V

    goto :goto_6e

    .line 256
    :cond_7e
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    iget-object v0, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastAddresses:Ljava/util/List;

    invoke-direct {p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 258
    iget-object v0, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->removed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 259
    invoke-direct {p0, v2}, Lcom/android/server/thread/TunInterfaceController;->leaveGroup(Ljava/net/InetAddress;)V

    goto :goto_8b

    .line 261
    :cond_9b
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->added:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    .line 262
    invoke-direct {p0, v0}, Lcom/android/server/thread/TunInterfaceController;->joinGroup(Ljava/net/InetAddress;)V

    goto :goto_a1

    .line 264
    :cond_b1
    iget-object p1, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastAddresses:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 265
    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mMulticastAddresses:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public updatePrefixes(Ljava/util/List;)V
    .registers 6

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 271
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/thread/openthread/OnMeshPrefixConfig;

    .line 272
    invoke-direct {p0, v1}, Lcom/android/server/thread/TunInterfaceController;->getRouteForOnMeshPrefix(Lcom/android/server/thread/openthread/OnMeshPrefixConfig;)Landroid/net/RouteInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 275
    :cond_1d
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    iget-object v1, p0, Lcom/android/server/thread/TunInterfaceController;->mNetDataPrefixes:Ljava/util/List;

    invoke-direct {p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 277
    iget-object v1, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->removed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/RouteInfo;

    .line 278
    iget-object v3, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v3, v2}, Landroid/net/LinkProperties;->removeRoute(Landroid/net/RouteInfo;)Z

    goto :goto_2a

    .line 280
    :cond_3c
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->added:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_42
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/RouteInfo;

    .line 281
    iget-object v2, p0, Lcom/android/server/thread/TunInterfaceController;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v2, v1}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    goto :goto_42

    .line 284
    :cond_54
    iget-object p1, p0, Lcom/android/server/thread/TunInterfaceController;->mNetDataPrefixes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 285
    iget-object p0, p0, Lcom/android/server/thread/TunInterfaceController;->mNetDataPrefixes:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
