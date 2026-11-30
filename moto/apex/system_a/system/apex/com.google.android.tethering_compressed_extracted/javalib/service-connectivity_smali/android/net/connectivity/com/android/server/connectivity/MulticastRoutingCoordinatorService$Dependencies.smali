.class public Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;
.super Ljava/lang/Object;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field private final mClock:Ljava/time/Clock;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 766
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 767
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-static {v0}, Ljava/time/Clock;->system(Ljava/time/ZoneId;)Ljava/time/Clock;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->mClock:Ljava/time/Clock;

    return-void
.end method


# virtual methods
.method public createMulticastRoutingSocket()Ljava/io/FileDescriptor;
    .registers 6

    const/16 p0, 0x20

    .line 779
    new-array p0, p0, [B

    const/4 v0, 0x0

    .line 781
    :try_start_5
    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    sget v2, Landroid/system/OsConstants;->SOCK_RAW:I

    sget v3, Landroid/system/OsConstants;->SOCK_CLOEXEC:I

    or-int/2addr v2, v3

    sget v3, Landroid/system/OsConstants;->SOCK_NONBLOCK:I

    or-int/2addr v2, v3

    sget v3, Landroid/system/OsConstants;->IPPROTO_ICMPV6:I

    invoke-static {v1, v2, v3}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v0

    .line 782
    sget v1, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v2, 0xc8

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v4}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 783
    invoke-static {v0, v3, v4, p0}, Landroid/net/NetworkUtils;->setsockoptBytes(Ljava/io/FileDescriptor;II[B)V
    :try_end_20
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_20} :catch_36

    .line 791
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "socket created for multicast routing: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_36
    move-exception p0

    .line 785
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to create multicast socket: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_51

    .line 787
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/SocketUtils;->closeSocketQuietly(Ljava/io/FileDescriptor;)V

    .line 789
    :cond_51
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Multicast routing is not supported "

    invoke-direct {v0, v1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public createMulticastSocket()Ljava/net/MulticastSocket;
    .registers 4

    .line 797
    :try_start_0
    new-instance p0, Ljava/net/MulticastSocket;

    invoke-direct {p0}, Ljava/net/MulticastSocket;-><init>()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-object p0

    :catch_6
    move-exception p0

    .line 799
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to create multicast socket "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getClock()Ljava/time/Clock;
    .registers 1

    .line 844
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$Dependencies;->mClock:Ljava/time/Clock;

    return-object p0
.end method

.method public getInterfaceIndex(Ljava/lang/String;)I
    .registers 2

    .line 832
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getNetworkInterface(I)Ljava/net/NetworkInterface;
    .registers 2

    .line 837
    :try_start_0
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByIndex(I)Ljava/net/NetworkInterface;

    move-result-object p0
    :try_end_4
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public setsockoptMrt6AddMfc(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;)V
    .registers 4

    .line 817
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object p0

    .line 818
    sget p2, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v0, 0xcc

    invoke-static {p1, p2, v0, p0}, Landroid/net/NetworkUtils;->setsockoptBytes(Ljava/io/FileDescriptor;II[B)V

    return-void
.end method

.method public setsockoptMrt6AddMif(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;)V
    .registers 4

    .line 806
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object p0

    .line 807
    sget p2, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v0, 0xca

    invoke-static {p1, p2, v0, p0}, Landroid/net/NetworkUtils;->setsockoptBytes(Ljava/io/FileDescriptor;II[B)V

    return-void
.end method

.method public setsockoptMrt6DelMfc(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/net/module/util/structs/StructMf6cctl;)V
    .registers 4

    .line 823
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object p0

    .line 824
    sget p2, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v0, 0xcd

    invoke-static {p1, p2, v0, p0}, Landroid/net/NetworkUtils;->setsockoptBytes(Ljava/io/FileDescriptor;II[B)V

    return-void
.end method

.method public setsockoptMrt6DelMif(Ljava/io/FileDescriptor;I)V
    .registers 4

    .line 812
    sget p0, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v0, 0xcb

    invoke-static {p1, p0, v0, p2}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    return-void
.end method
