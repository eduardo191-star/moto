.class Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;
.super Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;
.source "NetworkDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IcmpCheck"
.end annotation


# instance fields
.field private final mIcmpType:I

.field private final mPayloadSize:I

.field private final mProtocol:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 11

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    .line 606
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 6

    .line 587
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    .line 589
    invoke-direct {p0, p1, p2, p3, p5}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    .line 591
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mAddressFamily:I

    sget p2, Landroid/system/OsConstants;->AF_INET6:I

    if-ne p1, p2, :cond_1a

    .line 592
    sget p1, Landroid/system/OsConstants;->IPPROTO_ICMPV6:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mProtocol:I

    const/16 p1, 0x80

    .line 593
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mIcmpType:I

    .line 594
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    const-string p2, "ICMPv6"

    iput-object p2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    goto :goto_28

    .line 596
    :cond_1a
    sget p1, Landroid/system/OsConstants;->IPPROTO_ICMP:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mProtocol:I

    const/16 p1, 0x8

    .line 597
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mIcmpType:I

    .line 598
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    const-string p2, "ICMPv4"

    iput-object p2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    .line 600
    :goto_28
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mPayloadSize:I

    .line 601
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-object p3, p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " payloadLength{"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "} dst{"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    .line 602
    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 611
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->ensureMeasurementNecessary()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 614
    :cond_7
    :try_start_7
    sget v2, Landroid/system/OsConstants;->SOCK_DGRAM:I

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mProtocol:I
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_7 .. :try_end_b} :catch_ba
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_b} :catch_ba

    const-wide/16 v6, 0x12c

    const/4 v8, 0x0

    const-wide/16 v4, 0x64

    move-object v1, p0

    :try_start_11
    invoke-virtual/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->setupSocket(IIJJI)V
    :try_end_14
    .catch Landroid/system/ErrnoException; {:try_start_11 .. :try_end_14} :catch_b7
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_14} :catch_b7

    .line 620
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " src{"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mSocketAddress:Ljava/net/SocketAddress;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smsocketAddressToString(Ljava/net/SocketAddress;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    .line 626
    iget p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mPayloadSize:I

    add-int/lit8 v0, p0, 0x8

    new-array v2, v0, [B

    .line 627
    iget v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->mIcmpType:I

    int-to-byte v3, v3

    const/4 v4, 0x0

    aput-byte v3, v2, v4

    .line 630
    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v5

    iput-wide v5, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    move v3, v4

    .line 631
    :catch_4e
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v5

    iget-object v7, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {v7}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmDeadlineTime(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)J

    move-result-wide v7

    const-wide/16 v9, 0x190

    sub-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-gez v5, :cond_98

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, p0, 0x7

    int-to-byte v6, v3

    .line 633
    aput-byte v6, v2, v5

    .line 635
    :try_start_66
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-static {v5, v2, v4, v0}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I
    :try_end_6b
    .catch Landroid/system/ErrnoException; {:try_start_66 .. :try_end_6b} :catch_8d
    .catch Ljava/io/InterruptedIOException; {:try_start_66 .. :try_end_6b} :catch_8d

    const/16 v5, 0x200

    .line 642
    :try_start_6d
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 643
    iget-object v6, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-static {v6, v5}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    .line 645
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "1/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordSuccess(Ljava/lang/String;)V
    :try_end_8c
    .catch Landroid/system/ErrnoException; {:try_start_6d .. :try_end_8c} :catch_4e
    .catch Ljava/io/InterruptedIOException; {:try_start_6d .. :try_end_8c} :catch_4e

    goto :goto_98

    :catch_8d
    move-exception v0

    move-object p0, v0

    .line 637
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 651
    :cond_98
    :goto_98
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-wide v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_b3

    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "0/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 655
    :cond_b3
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->close()V

    return-void

    :catch_b7
    move-exception v0

    :goto_b8
    move-object p0, v0

    goto :goto_bd

    :catch_ba
    move-exception v0

    move-object v1, p0

    goto :goto_b8

    .line 616
    :goto_bd
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 617
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->close()V

    return-void
.end method
