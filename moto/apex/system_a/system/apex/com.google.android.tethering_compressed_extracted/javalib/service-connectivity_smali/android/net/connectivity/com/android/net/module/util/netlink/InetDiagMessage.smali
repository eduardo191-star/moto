.class public Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "InetDiagMessage.java"


# static fields
.field private static final FAMILY:[I


# instance fields
.field public inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

.field public nlAttrs:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$DTR_N0ZPqmYNij4lNhgqLXez0do(Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 3

    .line 603
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->matchesLocalAddressWithInterfaceId(Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QFAuLntTbySAuxsuxIV3O69fb9U(Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 4

    .line 511
    iget-object v0, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_16

    .line 512
    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->containsUid(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$QbSyyPYexCRMOJ-b9nNCJ5bFzpY(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 4

    .line 573
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->matchesLocalAddressWithNetworkAndUser(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$VeBrO4mS7AgeQFaqYlEvF7VX8eg(Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 2

    .line 528
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$WMpD1PDvSEiQp-a8HShKF0_dgjg(IILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 3

    .line 686
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->isLackingPermission(IILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$gzn4pxyeSpo9PS60SIi3Isqel6Q(Ljava/util/function/Predicate;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 2

    .line 464
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->isLoopback(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    if-nez p0, :cond_14

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->isAdbSocket(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$lD1dxxkbl-eWpPWeQ7UZiXSaHC8(Ljava/util/function/Predicate;Ljava/io/FileDescriptor;ILjava/util/concurrent/atomic/AtomicInteger;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 8

    .line 359
    invoke-interface {p0, p4}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    .line 361
    :try_start_6
    iget-object p0, p4, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-short v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_family:S

    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_state:S

    const/4 v2, 0x1

    shl-int p0, v2, p0

    invoke-static {p1, p2, v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->sendNetlinkDestroyRequest(Ljava/io/FileDescriptor;ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;SI)V

    .line 367
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I
    :try_end_17
    .catch Ljava/io/InterruptedIOException; {:try_start_6 .. :try_end_17} :catch_18
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 369
    instance-of p1, p0, Landroid/system/ErrnoException;

    if-eqz p1, :cond_26

    move-object p1, p0

    check-cast p1, Landroid/system/ErrnoException;

    iget p1, p1, Landroid/system/ErrnoException;->errno:I

    sget p2, Landroid/system/OsConstants;->ENOENT:I

    if-eq p1, p2, :cond_41

    .line 371
    :cond_26
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to destroy socket: diagMsg="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InetDiagMessage"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_41
    return-void
.end method

.method public static synthetic $r8$lambda$usXvecBWJSJWs0pmCUthrF3_K2M(Ljava/lang/Integer;Landroid/util/Range;)Z
    .registers 3

    .line 418
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 236
    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    sget v1, Landroid/system/OsConstants;->AF_INET:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->FAMILY:[I

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 176
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 173
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->nlAttrs:Ljava/util/List;

    .line 177
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    return-void
.end method

.method public static buildInetDiagReqForAliveTcpSockets(I)[B
    .registers 9

    .line 313
    sget v0, Landroid/system/OsConstants;->IPPROTO_TCP:I

    const/4 v6, 0x2

    const/16 v7, 0xe

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v4, 0x301

    const/4 v5, 0x0

    move v3, p0

    invoke-static/range {v0 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISIII)[B

    move-result-object p0

    return-object p0
.end method

.method private static closeSocketQuietly(Ljava/io/FileDescriptor;)V
    .registers 1

    .line 209
    :try_start_0
    invoke-static {p0}, Landroid/net/util/SocketUtils;->closeSocket(Ljava/io/FileDescriptor;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method private static containsMarkMatchedToNetId(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;Ljava/util/Set;)Z
    .registers 3

    .line 412
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->findInetDiagMarkAttr(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 415
    :cond_8
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_f

    return v0

    .line 417
    :cond_f
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Integer;)V

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/Collection;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static containsUid(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;Ljava/util/Set;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;",
            "Ljava/util/Set<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;)Z"
        }
    .end annotation

    .line 402
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 403
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget v1, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private static convertToNetdPermission(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    const/4 p0, 0x3

    return p0

    :cond_a
    return v0
.end method

.method private static destroyLiveTcpSockets(Ljava/util/function/Predicate;)J
    .registers 5

    .line 460
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 461
    sget v2, Landroid/system/OsConstants;->IPPROTO_TCP:I

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Predicate;)V

    const/16 p0, 0xe

    invoke-static {v2, p0, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroySockets(IILjava/util/function/Predicate;)V

    .line 465
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    return-wide v2
.end method

.method public static destroyLiveTcpSockets(Ljava/util/Set;Ljava/util/Set;)V
    .registers 6

    .line 508
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;Ljava/util/Set;)V

    .line 509
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/function/Predicate;)J

    move-result-wide v0

    .line 513
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Destroyed live tcp sockets for uids="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " exemptUids="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InetDiagMessage"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;I)V
    .registers 6

    .line 600
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;-><init>(Ljava/net/InetAddress;I)V

    .line 601
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/function/Predicate;)J

    move-result-wide v0

    .line 604
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Destroyed live tcp sockets for local address "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", interfaceId:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InetDiagMessage"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;)V
    .registers 7

    .line 571
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;-><init>(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;)V

    .line 572
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/function/Predicate;)J

    move-result-wide v0

    .line 575
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Destroyed live tcp sockets for local address "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", netIdRanges"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", uidRanges:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InetDiagMessage"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static destroyLiveTcpSocketsByOwnerUids(Ljava/util/Set;)V
    .registers 5

    .line 526
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    .line 528
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/function/Predicate;)J

    move-result-wide v0

    .line 529
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Destroyed live tcp sockets for uids="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "InetDiagMessage"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static destroyLiveTcpSocketsLackingPermission(II)V
    .registers 6

    const/4 v0, 0x1

    if-eq p1, v0, :cond_d

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_d

    .line 683
    :cond_7
    const-string p0, "Invalid permission"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 685
    :cond_d
    :goto_d
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda5;-><init>(II)V

    .line 686
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/function/Predicate;)J

    move-result-wide v0

    .line 687
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Destroyed live tcp sockets for lacking permission for netId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " and permission:"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "InetDiagMessage"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static destroySockets(IILjava/util/function/Predicate;)V
    .registers 10

    .line 470
    const-string v0, "InetDiagMessage"

    .line 473
    :try_start_2
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->createNetLinkInetDiagSocket()Ljava/io/FileDescriptor;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_86

    .line 474
    :try_start_6
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 476
    sget v2, Landroid/system/OsConstants;->AF_INET:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget v3, Landroid/system/OsConstants;->AF_INET6:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 477
    invoke-static {p0, p1, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->makeNetlinkDumpRequest(III)[B

    move-result-object v4
    :try_end_31
    .catchall {:try_start_6 .. :try_end_31} :catchall_6a

    .line 479
    :try_start_31
    invoke-static {v4, v1, p0, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->processNetlinkDumpAndDestroySockets([BLjava/io/FileDescriptor;ILjava/util/function/Predicate;)I

    move-result v4

    .line 481
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Destroyed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sockets, proto="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForProtocol(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", family="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForAddressFamily(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", states="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 481
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_69
    .catch Ljava/net/SocketException; {:try_start_31 .. :try_end_69} :catch_6c
    .catch Ljava/io/InterruptedIOException; {:try_start_31 .. :try_end_69} :catch_6c
    .catch Landroid/system/ErrnoException; {:try_start_31 .. :try_end_69} :catch_6c
    .catchall {:try_start_31 .. :try_end_69} :catchall_6a

    goto :goto_1d

    :catchall_6a
    move-exception p0

    goto :goto_88

    :catch_6c
    move-exception v3

    .line 486
    :try_start_6d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to send netlink dump request or receive messages: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_81
    .catchall {:try_start_6d .. :try_end_81} :catchall_6a

    goto :goto_1d

    .line 491
    :cond_82
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return-void

    :catchall_86
    move-exception p0

    const/4 v1, 0x0

    :goto_88
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 492
    throw p0
.end method

.method public static destroyUdpSocket(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;J)V
    .registers 12

    .line 541
    :try_start_0
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->createNetLinkInetDiagSocket()Ljava/io/FileDescriptor;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_2b

    .line 542
    :try_start_4
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 543
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_15

    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_17

    :catchall_12
    move-exception v0

    move-object p0, v0

    goto :goto_2e

    :cond_15
    sget v0, Landroid/system/OsConstants;->AF_INET:I

    .line 544
    :goto_17
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IJ)V

    .line 550
    sget p0, Landroid/system/OsConstants;->IPPROTO_UDP:I

    int-to-short p1, v0

    const/4 p2, 0x0

    invoke-static {v1, p0, v2, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->sendNetlinkDestroyRequest(Ljava/io/FileDescriptor;ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;SI)V
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_12

    .line 552
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return-void

    :catchall_2b
    move-exception v0

    move-object p0, v0

    const/4 v1, 0x0

    :goto_2e
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 553
    throw p0
.end method

.method private static findInetDiagMarkAttr(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;
    .registers 4

    .line 422
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->nlAttrs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    .line 423
    iget-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    const/16 v2, 0xf

    if-ne v1, v2, :cond_6

    return-object v0

    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getConnectionOwnerUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I
    .registers 6

    const/4 v0, 0x0

    .line 297
    :try_start_1
    sget v1, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object v0

    .line 298
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    .line 299
    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->lookupUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;Ljava/io/FileDescriptor;)I

    move-result p0
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/io/InterruptedIOException; {:try_start_1 .. :try_end_10} :catch_16
    .catchall {:try_start_1 .. :try_end_10} :catchall_14

    .line 304
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    return p0

    :catchall_14
    move-exception p0

    goto :goto_25

    :catch_16
    move-exception p0

    .line 302
    :try_start_17
    const-string p1, "InetDiagMessage"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_14

    .line 304
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    const/4 p0, -0x1

    return p0

    :goto_25
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 305
    throw p0
.end method

.method public static inetDiagReqV2(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;ISSIII)[B
    .registers 12

    const/16 v0, 0x48

    .line 155
    new-array v1, v0, [B

    .line 156
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 157
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 159
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    .line 160
    iput v0, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 161
    iput-short p3, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    .line 162
    iput-short p4, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 163
    invoke-virtual {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    move p3, p2

    move-object p2, p1

    move p1, p0

    .line 164
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;

    move p4, p5

    move p5, p6

    move p6, p7

    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;-><init>(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;IIII)V

    .line 167
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->pack(Ljava/nio/ByteBuffer;)V

    return-object v1
.end method

.method public static inetDiagReqV2(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IS)[B
    .registers 13

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v5, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 98
    invoke-static/range {v0 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static inetDiagReqV2(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISIII)[B
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    :goto_7
    if-nez p2, :cond_a

    move v0, v1

    :cond_a
    if-ne v2, v0, :cond_21

    if-eqz p1, :cond_18

    if-eqz p2, :cond_18

    .line 133
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)V

    :goto_15
    move p2, p3

    move-object p1, v0

    goto :goto_1a

    :cond_18
    const/4 v0, 0x0

    goto :goto_15

    :goto_1a
    const/16 p3, 0x14

    .line 134
    invoke-static/range {p0 .. p7}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;ISSIII)[B

    move-result-object p0

    return-object p0

    .line 129
    :cond_21
    const-string p0, "Local and remote must be both null or both non-null"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isAdbSocket(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 2

    .line 394
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    const/16 v0, 0x7d0

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static isLackingPermission(IILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 6

    .line 710
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->convertToNetdPermission(I)I

    move-result p1

    .line 711
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->findInetDiagMarkAttr(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_c

    return v0

    .line 713
    :cond_c
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p2

    if-nez p2, :cond_13

    return v0

    .line 715
    :cond_13
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    if-eq v1, p0, :cond_1e

    return v0

    :cond_1e
    shl-int/lit8 p0, p1, 0x12

    const/high16 p1, 0x10000

    or-int/2addr p0, p1

    .line 721
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/2addr p1, p0

    if-eq p1, p0, :cond_2c

    const/4 p0, 0x1

    return p0

    :cond_2c
    return v0
.end method

.method public static isLoopback(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 3

    .line 450
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-object v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    .line 451
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    .line 452
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->isLoopbackAddress(Ljava/net/InetAddress;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 453
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->isLoopbackAddress(Ljava/net/InetAddress;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 454
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_29

    :cond_27
    const/4 p0, 0x0

    return p0

    :cond_29
    :goto_29
    const/4 p0, 0x1

    return p0
.end method

.method private static isLoopbackAddress(Ljava/net/InetAddress;)Z
    .registers 5

    .line 431
    invoke-virtual {p0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 432
    :cond_8
    instance-of v0, p0, Ljava/net/Inet6Address;

    const/4 v2, 0x0

    if-nez v0, :cond_e

    return v2

    .line 436
    :cond_e
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    move v0, v2

    :goto_13
    const/16 v3, 0xa

    if-ge v0, v3, :cond_1f

    .line 438
    aget-byte v3, p0, v0

    if-eqz v3, :cond_1c

    return v2

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 440
    :cond_1f
    aget-byte v0, p0, v3

    const/4 v3, -0x1

    if-ne v0, v3, :cond_33

    const/16 v0, 0xb

    aget-byte v0, p0, v0

    if-ne v0, v3, :cond_33

    const/16 v0, 0xc

    aget-byte p0, p0, v0

    const/16 v0, 0x7f

    if-ne p0, v0, :cond_33

    return v1

    :cond_33
    return v2
.end method

.method private static lookupUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;Ljava/io/FileDescriptor;)I
    .registers 16

    .line 243
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->FAMILY:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/4 v4, -0x1

    if-ge v3, v1, :cond_2e

    aget v8, v0, v3

    .line 249
    sget v5, Landroid/system/OsConstants;->IPPROTO_UDP:I

    if-ne p0, v5, :cond_1b

    const/4 v9, 0x1

    move v5, p0

    move-object v7, p1

    move-object v6, p2

    move-object v10, p3

    .line 250
    invoke-static/range {v5 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->lookupUidByFamily(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISLjava/io/FileDescriptor;)I

    move-result p0

    move-object v11, v7

    move-object v7, v6

    move-object v6, v11

    goto :goto_24

    :cond_1b
    move v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v10, p3

    const/4 v9, 0x1

    .line 252
    invoke-static/range {v5 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->lookupUidByFamily(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISLjava/io/FileDescriptor;)I

    move-result p0

    :goto_24
    if-eq p0, v4, :cond_27

    return p0

    :cond_27
    add-int/lit8 v3, v3, 0x1

    move p0, v5

    move-object p1, v6

    move-object p2, v7

    move-object p3, v10

    goto :goto_5

    :cond_2e
    move v5, p0

    move-object v6, p1

    move-object v10, p3

    .line 266
    sget p0, Landroid/system/OsConstants;->IPPROTO_UDP:I

    if-ne v5, p0, :cond_6c

    .line 268
    :try_start_35
    new-instance v7, Ljava/net/InetSocketAddress;

    const-string p0, "::"

    .line 269
    invoke-static {p0}, Ljava/net/Inet6Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    invoke-direct {v7, p0, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 270
    sget v8, Landroid/system/OsConstants;->AF_INET6:I

    const/16 v9, 0x301

    invoke-static/range {v5 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->lookupUidByFamily(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISLjava/io/FileDescriptor;)I

    move-result p0

    if-eq p0, v4, :cond_4b

    return p0

    .line 275
    :cond_4b
    new-instance v7, Ljava/net/InetSocketAddress;

    const-string p0, "0.0.0.0"

    invoke-static {p0}, Ljava/net/Inet4Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    invoke-direct {v7, p0, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 276
    sget v8, Landroid/system/OsConstants;->AF_INET:I

    const/16 v9, 0x301

    invoke-static/range {v5 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->lookupUidByFamily(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISLjava/io/FileDescriptor;)I

    move-result p0
    :try_end_5e
    .catch Ljava/net/UnknownHostException; {:try_start_35 .. :try_end_5e} :catch_61

    if-eq p0, v4, :cond_6c

    return p0

    :catch_61
    move-exception v0

    move-object p0, v0

    .line 282
    const-string p1, "InetDiagMessage"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6c
    return v4
.end method

.method private static lookupUidByFamily(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;ISLjava/io/FileDescriptor;)I
    .registers 6

    .line 218
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IS)[B

    move-result-object p1

    .line 219
    array-length p3, p1

    move-object p0, p5

    const-wide/16 p4, 0x1f4

    const/4 p2, 0x0

    invoke-static/range {p0 .. p5}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    const/16 p1, 0x2000

    const-wide/16 p2, 0x1f4

    .line 220
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 222
    sget p1, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object p0

    const/4 p1, -0x1

    if-nez p0, :cond_1e

    return p1

    .line 226
    :cond_1e
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p2

    .line 227
    iget-short p2, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 p3, 0x3

    if-ne p2, p3, :cond_28

    return p1

    .line 230
    :cond_28
    instance-of p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    if-eqz p2, :cond_33

    .line 231
    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->idiag_uid:I

    return p0

    :cond_33
    return p1
.end method

.method private static makeNetlinkDumpRequest(III)[B
    .registers 11

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/16 v3, 0x14

    const/16 v4, 0x301

    move v0, p0

    move v7, p1

    move v2, p2

    .line 342
    invoke-static/range {v0 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;ISSIII)[B

    move-result-object p0

    return-object p0
.end method

.method private static matchesLocalAddress(Ljava/net/InetAddress;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 3

    .line 660
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    .line 661
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    instance-of v0, p0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_25

    instance-of v0, p1, Ljava/net/Inet6Address;

    if-eqz v0, :cond_25

    check-cast p0, Ljava/net/Inet4Address;

    .line 666
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/InetAddressUtils;->v4MappedV6Address(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;

    move-result-object p0

    .line 664
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    const/4 p0, 0x0

    return p0

    :cond_27
    :goto_27
    const/4 p0, 0x1

    return p0
.end method

.method public static matchesLocalAddressWithInterfaceId(Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 4

    if-eqz p1, :cond_a

    .line 654
    iget-object v0, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->ifIndex:I

    if-ne p1, v0, :cond_12

    .line 655
    :cond_a
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->matchesLocalAddress(Ljava/net/InetAddress;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static matchesLocalAddressWithNetworkAndUser(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/InetAddress;",
            "Ljava/util/Set<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/util/Set<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;",
            ")Z"
        }
    .end annotation

    .line 633
    invoke-static {p0, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->matchesLocalAddress(Ljava/net/InetAddress;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    if-eqz p1, :cond_11

    .line 637
    invoke-static {p3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->containsMarkMatchedToNetId(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;Ljava/util/Set;)Z

    move-result p0

    if-nez p0, :cond_11

    return v0

    :cond_11
    if-eqz p2, :cond_1b

    .line 640
    invoke-static {p3, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->containsUid(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;Ljava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_1a

    goto :goto_1b

    :cond_1a
    return v0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;
    .registers 6

    .line 186
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 187
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    return-object v2

    .line 191
    :cond_f
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    add-int/lit8 p0, p0, -0x58

    .line 192
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 193
    :goto_17
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    if-ge v1, p0, :cond_31

    .line 194
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    if-nez v1, :cond_2b

    .line 197
    const-string p0, "InetDiagMessage"

    const-string p1, "Got truncated or malformed attribute"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 201
    :cond_2b
    iget-object v3, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->nlAttrs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_31
    return-object v0
.end method

.method private static processNetlinkDumpAndDestroySockets([BLjava/io/FileDescriptor;ILjava/util/function/Predicate;)I
    .registers 6

    .line 356
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 357
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;

    invoke-direct {v1, p3, p1, p2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;-><init>(Ljava/util/function/Predicate;Ljava/io/FileDescriptor;ILjava/util/concurrent/atomic/AtomicInteger;)V

    .line 379
    sget p1, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    const-class p2, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getAndProcessNetlinkDumpMessages([BILjava/lang/Class;Ljava/util/function/Consumer;)V

    .line 381
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    return p0
.end method

.method private static sendNetlinkDestroyRequest(Ljava/io/FileDescriptor;ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;SI)V
    .registers 18

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v3, 0x15

    const/4 v4, 0x5

    move v0, p1

    move-object v1, p2

    move/from16 v2, p3

    move/from16 v7, p4

    .line 327
    invoke-static/range {v0 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagReqV2(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;ISSIII)[B

    move-result-object v8

    .line 337
    array-length v10, v8

    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->getIoTimeoutMs()J

    move-result-wide v11

    const/4 v9, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    .line 338
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->receiveNetlinkAck(Ljava/io/FileDescriptor;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 737
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InetDiagMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 739
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    const-string v2, ""

    if-nez v1, :cond_f

    move-object v1, v2

    goto :goto_19

    :cond_f
    sget v3, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    :goto_19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, inet_diag_msg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 741
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    if-nez p0, :cond_26

    goto :goto_2a

    :cond_26
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
