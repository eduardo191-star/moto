.class abstract Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;
.super Ljava/lang/Object;
.source "NetworkDiagnostics.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleSocketCheck"
.end annotation


# instance fields
.field protected final mAddressFamily:I

.field protected mFileDescriptor:Ljava/io/FileDescriptor;

.field protected final mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

.field protected mSocketAddress:Ljava/net/SocketAddress;

.field protected final mSource:Ljava/net/InetAddress;

.field protected final mTarget:Ljava/net/InetAddress;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;


# direct methods
.method protected constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 5

    const/4 v0, 0x0

    .line 532
    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    return-void
.end method

.method protected constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 5

    .line 520
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 521
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 523
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$mgetAddressWithScopeIdIfNecessary(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    .line 524
    instance-of p1, p1, Ljava/net/Inet6Address;

    if-eqz p1, :cond_14

    sget p1, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_16

    :cond_14
    sget p1, Landroid/system/OsConstants;->AF_INET:I

    :goto_16
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mAddressFamily:I

    .line 528
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mSource:Ljava/net/InetAddress;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 571
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    if-eqz p0, :cond_7

    .line 572
    invoke-static {p0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    :cond_7
    return-void
.end method

.method protected ensureMeasurementNecessary()Z
    .registers 5

    .line 562
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-wide v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 565
    :cond_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const/4 p0, 0x1

    return p0
.end method

.method protected setupSocket(IIJJI)V
    .registers 10

    const/16 v0, -0x7f

    .line 538
    invoke-static {v0}, Landroid/net/TrafficStats;->getAndSetThreadStatsTag(I)I

    move-result v0

    .line 541
    :try_start_6
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mAddressFamily:I

    invoke-static {v1, p1, p2}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_4e

    .line 545
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 548
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    sget p2, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v0, Landroid/system/OsConstants;->SO_SNDTIMEO:I

    .line 549
    invoke-static {p3, p4}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object p3

    .line 548
    invoke-static {p1, p2, v0, p3}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 550
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    sget p3, Landroid/system/OsConstants;->SO_RCVTIMEO:I

    .line 551
    invoke-static {p5, p6}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object p4

    .line 550
    invoke-static {p1, p2, p3, p4}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 553
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Landroid/net/Network;

    move-result-object p1

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-virtual {p1, p2}, Landroid/net/Network;->bindSocket(Ljava/io/FileDescriptor;)V

    .line 554
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mSource:Ljava/net/InetAddress;

    if-eqz p1, :cond_3e

    .line 555
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 557
    :cond_3e
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    invoke-static {p1, p2, p7}, Landroid/system/Os;->connect(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 558
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-static {p1}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mSocketAddress:Ljava/net/SocketAddress;

    return-void

    :catchall_4e
    move-exception p0

    .line 545
    invoke-static {v0}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    .line 546
    throw p0
.end method
