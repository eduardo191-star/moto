.class public Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;
.super Ljava/lang/Object;
.source "QuicConnectionCloser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyUdpSocket(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;J)V
    .registers 5

    .line 165
    invoke-static {p1, p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyUdpSocket(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;J)V

    return-void
.end method

.method public getElapsedRealtime()J
    .registers 3

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSocketCookie(Ljava/io/FileDescriptor;)J
    .registers 2

    .line 181
    invoke-static {p1}, Landroid/net/NetworkUtils;->getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide p0

    return-wide p0
.end method

.method public getpeername(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;
    .registers 2

    .line 203
    invoke-static {p1}, Landroid/system/Os;->getpeername(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object p0

    check-cast p0, Ljava/net/InetSocketAddress;

    return-object p0
.end method

.method public getsockname(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;
    .registers 2

    .line 196
    invoke-static {p1}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object p0

    check-cast p0, Ljava/net/InetSocketAddress;

    return-object p0
.end method

.method public getsockoptInt(Ljava/io/FileDescriptor;II)I
    .registers 4

    .line 189
    invoke-static {p1, p2, p3}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result p0

    return p0
.end method

.method public makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;
    .registers 5

    .line 173
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->makeSkDestroyListener(Ljava/util/function/Consumer;ZZLandroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    move-result-object p0

    return-object p0
.end method

.method public sendQuicConnectionClosePayload(Landroid/net/Network;Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;[B)V
    .registers 7

    .line 151
    new-instance p0, Ljava/net/DatagramSocket;

    invoke-direct {p0, p2}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    .line 152
    invoke-virtual {p1, p0}, Landroid/net/Network;->bindSocket(Ljava/net/DatagramSocket;)V

    .line 153
    invoke-virtual {p0, p3}, Ljava/net/DatagramSocket;->connect(Ljava/net/SocketAddress;)V

    .line 154
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getFileDescriptor$()Ljava/io/FileDescriptor;

    move-result-object p1

    sget p2, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget p3, Landroid/system/OsConstants;->SO_SNDTIMEO:I

    const-wide/16 v0, 0x64

    .line 155
    invoke-static {v0, v1}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object v0

    .line 154
    invoke-static {p1, p2, p3, v0}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 156
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getFileDescriptor$()Ljava/io/FileDescriptor;

    move-result-object p0

    const/4 p1, 0x0

    array-length p2, p4

    invoke-static {p0, p4, p1, p2}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I

    return-void
.end method

.method public writeStats(II)V
    .registers 9

    const/4 v2, 0x0

    int-to-long v4, p2

    const/16 v0, 0x46b

    const/16 v1, 0x3e8

    move v3, p1

    .line 217
    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write_non_chained(IILjava/lang/String;IJ)V

    return-void
.end method
