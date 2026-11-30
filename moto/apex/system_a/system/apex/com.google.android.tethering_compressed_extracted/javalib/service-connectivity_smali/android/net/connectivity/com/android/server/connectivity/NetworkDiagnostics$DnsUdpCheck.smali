.class Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;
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
    name = "DnsUdpCheck"
.end annotation


# instance fields
.field protected final mQueryType:I

.field protected final mRandom:Ljava/util/Random;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 4

    .line 680
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    .line 681
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    .line 667
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mRandom:Ljava/util/Random;

    .line 684
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mAddressFamily:I

    sget p2, Landroid/system/OsConstants;->AF_INET6:I

    if-ne p1, p2, :cond_17

    const/16 p1, 0x1c

    .line 685
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mQueryType:I

    goto :goto_1a

    :cond_17
    const/4 p1, 0x1

    .line 687
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mQueryType:I

    .line 690
    :goto_1a
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "DNS UDP dst{"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected appendDnsToMeasurementDescription(Ljava/lang/String;Ljava/net/SocketAddress;)V
    .registers 6

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " src{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smsocketAddressToString(Ljava/net/SocketAddress;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "} qtype{"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mQueryType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} qname{"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-android-ds.metric.gstatic.com}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    return-void
.end method

.method protected getDnsQueryPacket(Ljava/lang/String;)[B
    .registers 16

    .line 746
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 747
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mRandom:Ljava/util/Random;

    .line 748
    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    int-to-byte v0, v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mRandom:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    int-to-byte v1, v1

    const/4 v2, 0x0

    aget-byte v3, p1, v2

    const/4 v4, 0x1

    aget-byte v5, p1, v4

    const/4 v6, 0x2

    aget-byte v7, p1, v6

    const/4 v8, 0x3

    aget-byte v9, p1, v8

    const/4 v10, 0x4

    aget-byte v11, p1, v10

    const/4 v12, 0x5

    aget-byte p1, p1, v12

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mQueryType:I

    int-to-byte p0, p0

    const/16 v13, 0x36

    new-array v13, v13, [B

    aput-byte v0, v13, v2

    aput-byte v1, v13, v4

    aput-byte v4, v13, v6

    aput-byte v2, v13, v8

    aput-byte v2, v13, v10

    aput-byte v4, v13, v12

    const/4 v0, 0x6

    aput-byte v2, v13, v0

    const/4 v1, 0x7

    aput-byte v2, v13, v1

    const/16 v6, 0x8

    aput-byte v2, v13, v6

    const/16 v6, 0x9

    aput-byte v2, v13, v6

    const/16 v6, 0xa

    aput-byte v2, v13, v6

    const/16 v6, 0xb

    aput-byte v2, v13, v6

    const/16 v6, 0xc

    const/16 v10, 0x11

    aput-byte v10, v13, v6

    const/16 v6, 0xd

    aput-byte v3, v13, v6

    const/16 v3, 0xe

    aput-byte v5, v13, v3

    const/16 v3, 0xf

    aput-byte v7, v13, v3

    const/16 v3, 0x10

    aput-byte v9, v13, v3

    aput-byte v11, v13, v10

    const/16 v3, 0x12

    aput-byte p1, v13, v3

    const/16 p1, 0x13

    const/16 v3, 0x2d

    aput-byte v3, v13, p1

    const/16 p1, 0x14

    const/16 v5, 0x61

    aput-byte v5, v13, p1

    const/16 p1, 0x6e

    const/16 v6, 0x15

    aput-byte p1, v13, v6

    const/16 p1, 0x16

    const/16 v6, 0x64

    aput-byte v6, v13, p1

    const/16 p1, 0x17

    const/16 v7, 0x72

    aput-byte v7, v13, p1

    const/16 p1, 0x18

    const/16 v9, 0x6f

    aput-byte v9, v13, p1

    const/16 p1, 0x19

    const/16 v10, 0x69

    aput-byte v10, v13, p1

    const/16 p1, 0x1a

    aput-byte v6, v13, p1

    const/16 p1, 0x1b

    aput-byte v3, v13, p1

    const/16 p1, 0x1c

    aput-byte v6, v13, p1

    const/16 p1, 0x1d

    const/16 v6, 0x73

    aput-byte v6, v13, p1

    const/16 p1, 0x1e

    aput-byte v0, v13, p1

    const/16 p1, 0x1f

    const/16 v0, 0x6d

    aput-byte v0, v13, p1

    const/16 p1, 0x65

    const/16 v11, 0x20

    aput-byte p1, v13, v11

    const/16 p1, 0x21

    const/16 v11, 0x74

    aput-byte v11, v13, p1

    const/16 p1, 0x22

    aput-byte v7, v13, p1

    const/16 p1, 0x23

    aput-byte v10, v13, p1

    const/16 p1, 0x24

    const/16 v7, 0x63

    aput-byte v7, v13, p1

    const/16 p1, 0x25

    aput-byte v1, v13, p1

    const/16 p1, 0x67

    const/16 v1, 0x26

    aput-byte p1, v13, v1

    const/16 p1, 0x27

    aput-byte v6, v13, p1

    const/16 p1, 0x28

    aput-byte v11, v13, p1

    const/16 p1, 0x29

    aput-byte v5, v13, p1

    const/16 p1, 0x2a

    aput-byte v11, v13, p1

    const/16 p1, 0x2b

    aput-byte v10, v13, p1

    const/16 p1, 0x2c

    aput-byte v7, v13, p1

    aput-byte v8, v13, v3

    const/16 p1, 0x2e

    aput-byte v7, v13, p1

    const/16 p1, 0x2f

    aput-byte v9, v13, p1

    const/16 p1, 0x30

    aput-byte v0, v13, p1

    const/16 p1, 0x31

    aput-byte v2, v13, p1

    const/16 p1, 0x32

    aput-byte v2, v13, p1

    const/16 p1, 0x33

    aput-byte p0, v13, p1

    const/16 p0, 0x34

    aput-byte v2, v13, p0

    const/16 p0, 0x35

    aput-byte v4, v13, p0

    return-object v13
.end method

.method protected responseCodeStr(I)Ljava/lang/String;
    .registers 2

    .line 672
    :try_start_0
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    .line 674
    :catch_b
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public run()V
    .registers 10

    .line 695
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->ensureMeasurementNecessary()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 698
    :cond_7
    :try_start_7
    sget v2, Landroid/system/OsConstants;->SOCK_DGRAM:I

    sget v3, Landroid/system/OsConstants;->IPPROTO_UDP:I
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_7 .. :try_end_b} :catch_c9
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_b} :catch_c9

    const-wide/16 v6, 0x1f4

    const/16 v8, 0x35

    const-wide/16 v4, 0x64

    move-object v1, p0

    :try_start_12
    invoke-virtual/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->setupSocket(IIJJI)V
    :try_end_15
    .catch Landroid/system/ErrnoException; {:try_start_12 .. :try_end_15} :catch_c6
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_15} :catch_c6

    .line 707
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mRandom:Ljava/util/Random;

    const v0, 0xdbba0

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    const v0, 0x186a0

    add-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    .line 708
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mSocketAddress:Ljava/net/SocketAddress;

    invoke-virtual {v1, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->appendDnsToMeasurementDescription(Ljava/lang/String;Ljava/net/SocketAddress;)V

    .line 711
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->getDnsQueryPacket(Ljava/lang/String;)[B

    move-result-object p0

    .line 714
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v2

    iput-wide v2, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    const/4 v0, 0x0

    move v2, v0

    .line 715
    :catch_39
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v3

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmDeadlineTime(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    sub-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_a7

    add-int/lit8 v2, v2, 0x1

    .line 718
    :try_start_4c
    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    array-length v4, p0

    invoke-static {v3, p0, v0, v4}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I
    :try_end_52
    .catch Landroid/system/ErrnoException; {:try_start_4c .. :try_end_52} :catch_9c
    .catch Ljava/io/InterruptedIOException; {:try_start_4c .. :try_end_52} :catch_9c

    const/16 v3, 0x200

    .line 725
    :try_start_54
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 726
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mFileDescriptor:Ljava/io/FileDescriptor;

    invoke-static {v4, v3}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    .line 729
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    const/4 v5, 0x3

    if-le v4, v5, :cond_80

    .line 730
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit8 v3, v3, 0xf

    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->responseCodeStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_82

    .line 731
    :cond_80
    const-string v3, ""

    .line 732
    :goto_82
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "1/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordSuccess(Ljava/lang/String;)V
    :try_end_9b
    .catch Landroid/system/ErrnoException; {:try_start_54 .. :try_end_9b} :catch_39
    .catch Ljava/io/InterruptedIOException; {:try_start_54 .. :try_end_9b} :catch_39

    goto :goto_a7

    :catch_9c
    move-exception v0

    move-object p0, v0

    .line 720
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 738
    :cond_a7
    :goto_a7
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->finishTime:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_c2

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "0/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 742
    :cond_c2
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->close()V

    return-void

    :catch_c6
    move-exception v0

    :goto_c7
    move-object p0, v0

    goto :goto_cc

    :catch_c9
    move-exception v0

    move-object v1, p0

    goto :goto_c7

    .line 701
    :goto_cc
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    .line 702
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->close()V

    return-void
.end method
