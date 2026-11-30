.class Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;
.super Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;
.source "NetworkDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DnsTlsCheck"
.end annotation


# instance fields
.field private final mHostname:Ljava/lang/String;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/lang/String;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V
    .registers 5

    .line 783
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    .line 784
    invoke-direct {p0, p1, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    .line 786
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->mHostname:Ljava/lang/String;

    .line 787
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "DNS TLS dst{"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} hostname{"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_22

    .line 788
    const-string p2, ""

    :cond_22
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->description:Ljava/lang/String;

    return-void
.end method

.method private sendDoTProbe(Ljavax/net/ssl/SSLSocket;)V
    .registers 7

    .line 812
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->mRandom:Ljava/util/Random;

    const v1, 0xdbba0

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    const v1, 0x186a0

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 813
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->getDnsQueryPacket(Ljava/lang/String;)[B

    move-result-object v1

    .line 815
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$smnow()J

    move-result-wide v3

    iput-wide v3, v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->startTime:J

    .line 816
    new-instance v2, Ljava/net/InetSocketAddress;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mTarget:Ljava/net/InetAddress;

    const/16 v4, 0x355

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v3, 0x9c4

    invoke-virtual {p1, v2, v3}, Ljavax/net/ssl/SSLSocket;->connect(Ljava/net/SocketAddress;I)V

    .line 820
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 821
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getLocalSocketAddress()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->appendDnsToMeasurementDescription(Ljava/lang/String;Ljava/net/SocketAddress;)V

    .line 823
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 824
    array-length v2, v1

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 825
    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/DataOutputStream;->write([BII)V

    .line 827
    new-instance v0, Ljava/io/DataInputStream;

    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 828
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p1

    .line 829
    new-array v1, p1, [B

    :goto_5a
    if-ge v3, p1, :cond_64

    sub-int v2, p1, v3

    .line 832
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/DataInputStream;->read([BII)I

    move-result v2

    add-int/2addr v3, v2

    goto :goto_5a

    :cond_64
    const/16 v0, 0xc

    if-le v3, v0, :cond_87

    if-ne v3, p1, :cond_87

    .line 836
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "1/1 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0xf

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;->responseCodeStr(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordSuccess(Ljava/lang/String;)V

    return-void

    .line 838
    :cond_87
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "1/1 Read "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bytes while expected to be "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    return-void
.end method

.method private setupSSLSocket()Ljavax/net/ssl/SSLSocket;
    .registers 4

    .line 795
    invoke-static {}, Ljavax/net/ssl/SSLSocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    const/16 v1, 0x7d0

    .line 796
    invoke-virtual {v0, v1}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 798
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->mHostname:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 800
    new-instance v1, Ljavax/net/ssl/SNIHostName;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->mHostname:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljavax/net/ssl/SNIHostName;-><init>(Ljava/lang/String;)V

    .line 801
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 802
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSSLParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object v2

    .line 803
    invoke-virtual {v2, v1}, Ljavax/net/ssl/SSLParameters;->setServerNames(Ljava/util/List;)V

    .line 804
    invoke-virtual {v0, v2}, Ljavax/net/ssl/SSLSocket;->setSSLParameters(Ljavax/net/ssl/SSLParameters;)V

    .line 807
    :cond_2c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->-$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Landroid/net/Network;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/net/Network;->bindSocket(Ljava/net/Socket;)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 845
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->ensureMeasurementNecessary()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1b

    :cond_7
    const/16 v0, -0x7f

    .line 848
    invoke-static {v0}, Landroid/net/TrafficStats;->getAndSetThreadStatsTag(I)I

    .line 850
    :try_start_c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->setupSSLSocket()Ljavax/net/ssl/SSLSocket;

    move-result-object v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_10} :catch_19

    .line 851
    :try_start_10
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;->sendDoTProbe(Ljavax/net/ssl/SSLSocket;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_1c

    if-eqz v0, :cond_1b

    .line 852
    :try_start_15
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v0

    goto :goto_28

    :cond_1b
    :goto_1b
    return-void

    :catchall_1c
    move-exception v1

    if-eqz v0, :cond_27

    .line 850
    :try_start_1f
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v0

    :try_start_24
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    :goto_27
    throw v1
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_28} :catch_19

    .line 853
    :goto_28
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;->mMeasurement:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->recordFailure(Ljava/lang/String;)V

    return-void
.end method
