.class public Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;
.super Ljava/lang/Object;
.source "QuicConnectionCloser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QuicConnectionCloser"


# instance fields
.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private mLastMetricsReportTimeMs:J

.field private mLostAccessCloseCount:I

.field private final mNetworkForNetId:Landroid/util/SparseArray;

.field private final mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

.field private mSocketDestroyCloseCount:I


# direct methods
.method public static synthetic $r8$lambda$2d5c3L9m-A9VODcSVf5iUzPd-5k(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->lambda$new$0(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CbplxEV0151tbAtibCGbhupPK3M(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->lambda$new$1(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$g79EY-gggDmrKjDYI4TGRIlE7g8(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->lambda$unregisterQuicConnectionClosePayload$3(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$vpEyqNU7CGTl3-YKRPavKNh8jgY(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->lambda$registerQuicConnectionClosePayload$2(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/util/SparseArray;Landroid/os/Handler;)V
    .registers 4

    .line 227
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;-><init>(Landroid/util/SparseArray;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/util/SparseArray;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;",
            ">;",
            "Landroid/os/Handler;",
            "Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;",
            ")V"
        }
    .end annotation

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    .line 233
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mNetworkForNetId:Landroid/util/SparseArray;

    .line 234
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mHandler:Landroid/os/Handler;

    .line 235
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    const/4 p1, 0x0

    .line 237
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    .line 238
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    const-wide/16 v0, -0x1

    .line 239
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLastMetricsReportTimeMs:J

    .line 259
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/os/Handler;)V

    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    move-result-object p0

    .line 262
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;)V

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private closeQuicConnection(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;Z)Z
    .registers 10

    .line 324
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->ensureRunningOnHandlerThread()V

    .line 326
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Close QUIC socket for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", destroySocket="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->netId:I

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->getNetworkAgentInfoForNetId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_28

    return v1

    .line 330
    :cond_28
    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->dst:Ljava/net/InetSocketAddress;

    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    .line 331
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    .line 332
    invoke-virtual {v3}, Landroid/net/LinkProperties;->getAddresses()Ljava/util/List;

    move-result-object v3

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->src:Ljava/net/InetSocketAddress;

    invoke-virtual {v4}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v2, :cond_47

    if-nez v3, :cond_47

    return v1

    .line 339
    :cond_47
    const-string v2, ": "

    if-eqz p2, :cond_80

    .line 341
    :try_start_4b
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->src:Ljava/net/InetSocketAddress;

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->dst:Ljava/net/InetSocketAddress;

    iget-wide v5, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->cookie:J

    invoke-virtual {p2, v3, v4, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->destroyUdpSocket(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;J)V
    :try_end_56
    .catch Landroid/system/ErrnoException; {:try_start_4b .. :try_end_56} :catch_57
    .catch Ljava/net/SocketException; {:try_start_4b .. :try_end_56} :catch_57
    .catch Ljava/io/InterruptedIOException; {:try_start_4b .. :try_end_56} :catch_57

    goto :goto_80

    :catch_57
    move-exception p0

    .line 343
    instance-of p2, p0, Landroid/system/ErrnoException;

    if-eqz p2, :cond_66

    move-object p2, p0

    check-cast p2, Landroid/system/ErrnoException;

    iget p2, p2, Landroid/system/ErrnoException;->errno:I

    sget v0, Landroid/system/OsConstants;->ENOENT:I

    if-ne p2, v0, :cond_66

    return v1

    .line 348
    :cond_66
    sget-object p2, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to destroy QUIC socket for "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 354
    :cond_80
    :goto_80
    :try_start_80
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object p2

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->src:Ljava/net/InetSocketAddress;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->dst:Ljava/net/InetSocketAddress;

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->payload:[B

    invoke-virtual {p0, p2, v0, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->sendQuicConnectionClosePayload(Landroid/net/Network;Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;[B)V
    :try_end_8f
    .catch Landroid/system/ErrnoException; {:try_start_80 .. :try_end_8f} :catch_91
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_8f} :catch_91

    const/4 p0, 0x1

    return p0

    :catch_91
    move-exception p0

    .line 356
    sget-object p2, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to send registered QUIC connection close payload for "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private ensureRunningOnHandlerThread()V
    .registers 1

    .line 266
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mHandler:Landroid/os/Handler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    return-void
.end method

.method private getNetworkAgentInfoForNetId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 3

    .line 314
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mNetworkForNetId:Landroid/util/SparseArray;

    monitor-enter v0

    .line 315
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mNetworkForNetId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 316
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private handleRegisterQuicConnectionCloseInfo(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V
    .registers 4

    .line 393
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->ensureRunningOnHandlerThread()V

    .line 395
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_15

    .line 397
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    const-string p1, "Failed to register QUIC connection close information. number of registered information exceeded 1000"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 402
    :cond_15
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    iget-wide v0, p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->cookie:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private handleUdpSocketDestroy(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 4

    .line 369
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->ensureRunningOnHandlerThread()V

    .line 371
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    iget-wide v0, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    .line 372
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    if-nez p1, :cond_18

    return-void

    :cond_18
    const/4 v0, 0x0

    .line 381
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->closeQuicConnection(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;Z)Z

    move-result p1

    if-eqz p1, :cond_25

    .line 382
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    .line 384
    :cond_25
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->maybeReportMetricsAndReset()V

    return-void
.end method

.method private handleUnregisterQuicConnectionCloseInfo(J)V
    .registers 3

    .line 455
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->ensureRunningOnHandlerThread()V

    .line 457
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 2

    .line 260
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->handleUdpSocketDestroy(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method

.method private synthetic lambda$new$1(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 4

    .line 260
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$registerQuicConnectionClosePayload$2(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V
    .registers 2

    .line 431
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->handleRegisterQuicConnectionCloseInfo(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V

    return-void
.end method

.method private synthetic lambda$unregisterQuicConnectionClosePayload$3(J)V
    .registers 3

    .line 468
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->handleUnregisterQuicConnectionCloseInfo(J)V

    return-void
.end method

.method private maybeReportMetricsAndReset()V
    .registers 7

    .line 270
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    if-nez v0, :cond_9

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    if-nez v0, :cond_9

    goto :goto_21

    .line 273
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    .line 275
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLastMetricsReportTimeMs:J

    const-wide/16 v4, -0x1

    cmp-long v4, v2, v4

    if-eqz v4, :cond_22

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-ltz v2, :cond_21

    goto :goto_22

    :cond_21
    :goto_21
    return-void

    .line 277
    :cond_22
    :goto_22
    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    const/4 v3, 0x0

    if-eqz v2, :cond_2f

    .line 278
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->writeStats(II)V

    .line 281
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    .line 283
    :cond_2f
    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    if-eqz v2, :cond_3b

    .line 284
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    const/4 v5, 0x3

    invoke-virtual {v4, v5, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->writeStats(II)V

    .line 286
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mSocketDestroyCloseCount:I

    .line 288
    :cond_3b
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLastMetricsReportTimeMs:J

    return-void
.end method


# virtual methods
.method public closeQuicConnectionByUids(Ljava/util/Set;)V
    .registers 5

    .line 298
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->ensureRunningOnHandlerThread()V

    .line 300
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    .line 301
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 302
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    .line 303
    iget v2, v1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;->uid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    .line 304
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->closeQuicConnection(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;Z)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 305
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    add-int/2addr v1, v2

    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mLostAccessCloseCount:I

    .line 307
    :cond_37
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    .line 310
    :cond_3b
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->maybeReportMetricsAndReset()V

    return-void
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Registered QUIC connection close information: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    .line 484
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 483
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 485
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 486
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mRegisteredQuicConnectionCloseInfos:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    .line 487
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_24

    .line 489
    :cond_34
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public registerQuicConnectionClosePayload(ILandroid/os/ParcelFileDescriptor;[B)V
    .registers 15

    .line 418
    :try_start_0
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    .line 420
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    sget v2, Landroid/system/OsConstants;->SOL_SOCKET:I

    const/16 v3, 0x24

    invoke-virtual {v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result v1

    const v2, 0xffff

    and-int v5, v1, v2

    .line 424
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    .line 427
    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide v6

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    .line 428
    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v8

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    .line 429
    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getpeername(Ljava/io/FileDescriptor;)Ljava/net/InetSocketAddress;

    move-result-object v9

    move v4, p1

    move-object v10, p3

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;-><init>(IIJLjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;[B)V

    .line 431
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mHandler:Landroid/os/Handler;

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_36
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_36} :catch_3d
    .catchall {:try_start_0 .. :try_end_36} :catchall_3a

    .line 445
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :catchall_3a
    move-exception v0

    move-object p0, v0

    goto :goto_4a

    :catch_3d
    move-exception v0

    move-object p0, v0

    .line 433
    :try_start_3f
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    const-string p3, "Failed to register QUIC connection close information"

    invoke-static {p1, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_3a

    .line 445
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :goto_4a
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 446
    throw p0
.end method

.method public unregisterQuicConnectionClosePayload(Landroid/os/ParcelFileDescriptor;)V
    .registers 7

    .line 467
    const-string v0, "Failed to unregister QUIC connection close information: "

    :try_start_2
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$Dependencies;->getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide v1

    .line 468
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->mHandler:Landroid/os/Handler;

    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;J)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_16
    .catch Landroid/system/ErrnoException; {:try_start_2 .. :try_end_16} :catch_1c
    .catchall {:try_start_2 .. :try_end_16} :catchall_1a

    .line 475
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :catchall_1a
    move-exception p0

    goto :goto_32

    :catch_1c
    move-exception p0

    .line 470
    :try_start_1d
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_1d .. :try_end_2e} :catchall_1a

    .line 475
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    return-void

    :goto_32
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 476
    throw p0
.end method
