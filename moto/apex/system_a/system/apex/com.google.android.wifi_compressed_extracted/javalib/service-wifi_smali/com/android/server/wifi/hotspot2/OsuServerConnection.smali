.class public Lcom/android/server/wifi/hotspot2/OsuServerConnection;
.super Ljava/lang/Object;
.source "OsuServerConnection.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mHttpsTransport:Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;

.field private mLooper:Landroid/os/Looper;

.field private mNetwork:Landroid/net/Network;

.field private mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

.field private mOsuServerHandlerThread:Landroid/os/HandlerThread;

.field private mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

.field private mSetupComplete:Z

.field private mSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

.field private mTrustManager:Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;

.field private mUrl:Ljava/net/URL;

.field private mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$-YOuMRi4tfN3BZTwMNW1BfzmzoY(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/net/URL;Landroid/net/Network;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->lambda$connect$0(Ljava/net/URL;Landroid/net/Network;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2uz1hlesFot1P0Bco4uh7F4fdPg(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->lambda$cleanup$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$sRX3A74mzqUqQckfjs3RSL7mPoY(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/util/Map;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->lambda$retrieveTrustRootCerts$2(Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zhfx_zWvhMAO-TUZv4YgP33IS7I(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->lambda$exchangeSoapMessage$1(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmOsuServerCallbacks(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUrl(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Ljava/net/URL;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrl:Ljava/net/URL;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method constructor <init>(Landroid/os/Looper;)V
    .registers 3

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 81
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSetupComplete:Z

    .line 86
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    .line 95
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mLooper:Landroid/os/Looper;

    return-void
.end method

.method private cleanupConnection()V
    .registers 3

    .line 586
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 587
    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 588
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    .line 590
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    if-eqz v0, :cond_13

    .line 591
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 592
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    :cond_13
    return-void
.end method

.method private getCert(Ljava/lang/String;)Ljava/security/cert/X509Certificate;
    .registers 13

    .line 470
    const-string v0, "The response code of the HTTPS GET to "

    const-string v1, "PasspointOsuServerConnection"

    const/4 v2, 0x0

    if-eqz p1, :cond_1e0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    goto/16 :goto_1e0

    .line 476
    :cond_17
    :try_start_17
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 477
    const-string v4, "X.509"

    invoke-static {v4}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v4

    .line 478
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    if-eqz v5, :cond_36

    .line 479
    invoke-virtual {v5}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    goto :goto_36

    :catchall_2a
    move-exception p1

    goto/16 :goto_1d8

    :catch_2d
    move-exception p1

    goto/16 :goto_189

    :catch_30
    move-exception p1

    goto/16 :goto_1a5

    :catch_33
    move-exception v0

    goto/16 :goto_1ba

    .line 481
    :cond_36
    :goto_36
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mNetwork:Landroid/net/Network;

    invoke-direct {p0, v3, v5}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->getServiceConnection(Ljava/net/URL;Landroid/net/Network;)Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_3e} :catch_33
    .catch Ljava/security/cert/CertificateException; {:try_start_17 .. :try_end_3e} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_3e} :catch_2d
    .catchall {:try_start_17 .. :try_end_3e} :catchall_2a

    if-nez v3, :cond_46

    .line 557
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-object v2

    .line 485
    :cond_46
    :try_start_46
    const-string v5, "GET"

    invoke-virtual {v3, v5}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 486
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    const-string v5, "Accept-Encoding"

    const-string v6, "gzip"

    invoke-virtual {v3, v5, v6}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->getResponseCode()I

    move-result v3

    const/16 v5, 0xc8

    if-eq v3, v5, :cond_83

    .line 489
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not OK, but "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 490
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->getResponseCode()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 489
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_7b} :catch_33
    .catch Ljava/security/cert/CertificateException; {:try_start_46 .. :try_end_7b} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_46 .. :try_end_7b} :catch_2d
    .catchall {:try_start_46 .. :try_end_7b} :catchall_2a

    .line 557
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-object v2

    .line 495
    :cond_83
    :try_start_83
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->getResponseProperties()Ljava/util/List;

    move-result-object v0

    .line 496
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    move v5, v3

    move v6, v5

    :cond_90
    :goto_90
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;

    if-eqz v7, :cond_90

    .line 497
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_90

    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_ab

    goto :goto_90

    .line 500
    :cond_ab
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Content-Type"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_e9

    .line 501
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v8

    const-string v10, "application/pkcs7-mime"

    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d0

    .line 502
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v8

    const-string v10, "application/x-x509-ca-cert"

    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e9

    .line 505
    :cond_d0
    iget-boolean v5, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_e8

    .line 506
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "a certificate found in a HTTPS response from "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e8
    move v5, v9

    .line 513
    :cond_e9
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getKey()Ljava/lang/String;

    move-result-object v8

    const-string v10, "Content-Transfer-Encoding"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_90

    .line 514
    invoke-virtual {v7}, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->getValue()Ljava/lang/String;

    move-result-object v7

    const-string v8, "base64"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_90

    .line 515
    iget-boolean v6, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_119

    .line 516
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "base64 encoding content in a HTTP response from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_119
    move v6, v9

    goto/16 :goto_90

    :cond_11c
    if-nez v5, :cond_12b

    .line 523
    const-string v0, "no X509Certificate found in the HTTPS response"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_123
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_123} :catch_33
    .catch Ljava/security/cert/CertificateException; {:try_start_83 .. :try_end_123} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_83 .. :try_end_123} :catch_2d
    .catchall {:try_start_83 .. :try_end_123} :catchall_2a

    .line 557
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-object v2

    .line 526
    :cond_12b
    :try_start_12b
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 527
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v7, 0x2000

    .line 528
    new-array v8, v7, [B

    .line 530
    :goto_13a
    invoke-virtual {v0, v8, v3, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_185

    .line 536
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 537
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 538
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    if-eqz v6, :cond_156

    .line 540
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v0}, Ljava/lang/String;-><init>([B)V

    .line 541
    invoke-static {v5, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 544
    :cond_156
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v4, v3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 546
    iget-boolean v3, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_17d

    .line 547
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cert : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17d
    .catch Ljava/io/IOException; {:try_start_12b .. :try_end_17d} :catch_33
    .catch Ljava/security/cert/CertificateException; {:try_start_12b .. :try_end_17d} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12b .. :try_end_17d} :catch_2d
    .catchall {:try_start_12b .. :try_end_17d} :catchall_2a

    .line 557
    :cond_17d
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-object v0

    .line 534
    :cond_185
    :try_start_185
    invoke-virtual {v5, v8, v3, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_188
    .catch Ljava/io/IOException; {:try_start_185 .. :try_end_188} :catch_33
    .catch Ljava/security/cert/CertificateException; {:try_start_185 .. :try_end_188} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_185 .. :try_end_188} :catch_2d
    .catchall {:try_start_185 .. :try_end_188} :catchall_2a

    goto :goto_13a

    .line 555
    :goto_189
    :try_start_189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to decode the data: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19d
    .catchall {:try_start_189 .. :try_end_19d} :catchall_2a

    .line 557
    :goto_19d
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    goto :goto_1d7

    .line 553
    :goto_1a5
    :try_start_1a5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to get instance for CertificateFactory "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19d

    .line 551
    :goto_1ba
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get the data from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d6
    .catchall {:try_start_1a5 .. :try_end_1d6} :catchall_2a

    goto :goto_19d

    :goto_1d7
    return-object v2

    .line 557
    :goto_1d8
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 558
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 559
    throw p1

    .line 471
    :cond_1e0
    :goto_1e0
    const-string p0, "invalid certUrl provided"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method private getServiceConnection(Ljava/net/URL;Landroid/net/Network;)Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;
    .registers 3

    .line 573
    :try_start_0
    invoke-static {p2, p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->createInstance(Landroid/net/Network;Ljava/net/URL;)Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHttpsTransport:Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;

    .line 574
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;->getServiceConnection()Lcom/android/wifi/x/org/ksoap2/transport/ServiceConnection;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    if-eqz p1, :cond_13

    .line 576
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_13} :catch_14

    :cond_13
    return-object p1

    .line 579
    :catch_14
    const-string p0, "PasspointOsuServerConnection"

    const-string p1, "Unable to establish a URL connection"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$cleanup$3()V
    .registers 1

    .line 600
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->cleanupConnection()V

    return-void
.end method

.method private synthetic lambda$connect$0(Ljava/net/URL;Landroid/net/Network;)V
    .registers 3

    .line 195
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->performTlsConnection(Ljava/net/URL;Landroid/net/Network;)V

    return-void
.end method

.method private synthetic lambda$exchangeSoapMessage$1(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V
    .registers 2

    .line 255
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->performSoapMessageExchange(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V

    return-void
.end method

.method private synthetic lambda$retrieveTrustRootCerts$2(Ljava/util/Map;)V
    .registers 2

    .line 285
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->performRetrievingTrustRootCerts(Ljava/util/Map;)V

    return-void
.end method

.method private performRetrievingTrustRootCerts(Ljava/util/Map;)V
    .registers 8

    .line 409
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 411
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 412
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 417
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 418
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_42

    .line 421
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    goto :goto_8a

    .line 424
    :cond_42
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->getCert(Ljava/lang/String;)Ljava/security/cert/X509Certificate;

    move-result-object v5

    if-nez v5, :cond_52

    .line 429
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    goto :goto_8a

    .line 436
    :cond_52
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 435
    invoke-static {v5, v4}, Lcom/android/server/wifi/hotspot2/ServiceProviderVerifier;->verifyCertFingerprint(Ljava/security/cert/X509Certificate;[B)Z

    move-result v4

    if-nez v4, :cond_86

    .line 439
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 441
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v3

    if-eqz v3, :cond_70

    .line 442
    invoke-virtual {v5}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object v3

    invoke-interface {v3}, Ljava/security/Principal;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_72

    .line 441
    :cond_70
    const-string v3, ""

    .line 444
    :goto_72
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Fingerprint does not match the certificate "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PasspointOsuServerConnection"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8a

    .line 447
    :cond_86
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 449
    :cond_8a
    :goto_8a
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d

    .line 450
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    .line 454
    :cond_9b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_a6

    .line 458
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedTrustRootCertificates(ILjava/util/Map;)V

    :cond_a6
    return-void
.end method

.method private performSoapMessageExchange(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V
    .registers 8

    .line 339
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    if-eqz v0, :cond_7

    .line 340
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 343
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrl:Ljava/net/URL;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mNetwork:Landroid/net/Network;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->getServiceConnection(Ljava/net/URL;Landroid/net/Network;)Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 344
    const-string v1, "PasspointOsuServerConnection"

    const/4 v2, 0x0

    if-nez v0, :cond_27

    .line 345
    const-string p1, "ServiceConnection for https is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_cb

    .line 347
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V

    return-void

    .line 355
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHttpsTransport:Lcom/android/server/wifi/hotspot2/soap/HttpsTransport;

    const-string v3, ""

    invoke-virtual {v0, v3, p1}, Lcom/android/wifi/x/org/ksoap2/transport/HttpTransportSE;->call(Ljava/lang/String;Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;)V

    .line 356
    iget-object p1, p1, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->bodyIn:Ljava/lang/Object;

    if-nez p1, :cond_51

    .line 358
    const-string p1, "SoapObject is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p1, :cond_49

    .line 360
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result v0

    invoke-virtual {p1, v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_42} :catch_46
    .catchall {:try_start_27 .. :try_end_42} :catchall_43

    goto :goto_49

    :catchall_43
    move-exception p1

    goto/16 :goto_10c

    :catch_46
    move-exception p1

    goto/16 :goto_cc

    .line 396
    :cond_49
    :goto_49
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 397
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-void

    .line 365
    :cond_51
    :try_start_51
    instance-of v0, p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    if-nez v0, :cond_6d

    .line 366
    const-string p1, "Not a SoapObject instance"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p1, :cond_65

    .line 368
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result v0

    invoke-virtual {p1, v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_65} :catch_46
    .catchall {:try_start_51 .. :try_end_65} :catchall_43

    .line 396
    :cond_65
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 397
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-void

    .line 373
    :cond_6d
    :try_start_6d
    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 374
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b5

    const/4 v0, 0x0

    .line 375
    :goto_74
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeCount()I

    move-result v3

    if-ge v0, v3, :cond_9d

    .line 376
    new-instance v3, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;-><init>()V

    .line 377
    invoke-virtual {p1, v0, v3}, Lcom/android/wifi/x/org/ksoap2/serialization/AttributeContainer;->getAttributeInfo(ILcom/android/wifi/x/org/ksoap2/serialization/AttributeInfo;)V

    .line 378
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Attribute : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    .line 380
    :cond_9d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "response : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    :cond_b5
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/soap/SoapParser;->getResponse(Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;)Lcom/android/server/wifi/hotspot2/soap/SppResponseMessage;

    move-result-object p1
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_b9} :catch_46
    .catchall {:try_start_6d .. :try_end_b9} :catchall_43

    .line 396
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 397
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 399
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_cb

    .line 400
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V

    :cond_cb
    return-void

    .line 386
    :goto_cc
    :try_start_cc
    instance-of v0, p1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_e5

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to make TLS connection: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f9

    .line 389
    :cond_e5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to exchange the SOAP message: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :goto_f9
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p1, :cond_104

    .line 392
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result v0

    invoke-virtual {p1, v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    :try_end_104
    .catchall {:try_start_cc .. :try_end_104} :catchall_43

    .line 396
    :cond_104
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 397
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    return-void

    .line 396
    :goto_10c
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;->disconnect()V

    .line 397
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mServiceConnection:Lcom/android/server/wifi/hotspot2/soap/HttpsServiceConnection;

    .line 398
    throw p1
.end method

.method private performTlsConnection(Ljava/net/URL;Landroid/net/Network;)V
    .registers 6

    .line 290
    const-string v0, "Unable to establish a URL connection: "

    const-string v1, "PasspointOsuServerConnection"

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mNetwork:Landroid/net/Network;

    .line 291
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrl:Ljava/net/URL;

    const/4 v2, 0x0

    .line 297
    :try_start_9
    invoke-virtual {p2, p1}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object p1
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_d} :catch_5f

    .line 308
    instance-of p2, p1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p2, :cond_4e

    .line 309
    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    .line 320
    :try_start_13
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    const/16 p2, 0x1388

    .line 321
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 322
    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 323
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->connect()V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_23} :catch_32

    .line 332
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    .line 333
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_7a

    .line 334
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onServerConnectionStatus(IZ)V

    return-void

    :catch_32
    move-exception p1

    .line 325
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_7a

    .line 327
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onServerConnectionStatus(IZ)V

    goto :goto_7a

    .line 311
    :cond_4e
    const-string p1, "Invalid URL connection"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_7a

    .line 313
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onServerConnectionStatus(IZ)V

    return-void

    :catch_5f
    move-exception p1

    .line 299
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    if-eqz p0, :cond_7a

    .line 302
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->getSessionId()I

    move-result p1

    .line 301
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->onServerConnectionStatus(IZ)V

    :cond_7a
    :goto_7a
    return-void
.end method


# virtual methods
.method public canValidateServer()Z
    .registers 1

    .line 155
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSetupComplete:Z

    return p0
.end method

.method public cleanup()V
    .registers 3

    .line 600
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public connect(Ljava/net/URL;Landroid/net/Network;)Z
    .registers 7

    const/4 v0, 0x0

    .line 178
    const-string v1, "PasspointOsuServerConnection"

    if-nez p1, :cond_b

    .line 179
    const-string p0, "URL is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_b
    if-nez p2, :cond_13

    .line 183
    const-string p0, "network is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 187
    :cond_13
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    .line 190
    const-string v3, "https"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_25

    .line 191
    const-string p0, "OSU server URL must be HTTPS"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 195
    :cond_25
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/net/URL;Landroid/net/Network;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 164
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public exchangeSoapMessage(Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)Z
    .registers 5

    .line 240
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mNetwork:Landroid/net/Network;

    const/4 v1, 0x0

    const-string v2, "PasspointOsuServerConnection"

    if-nez v0, :cond_d

    .line 241
    const-string p0, "Network is not established"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 245
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    if-nez v0, :cond_17

    .line 246
    const-string p0, "Server certificate is not validated"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_17
    if-nez p1, :cond_1f

    .line 251
    const-string p0, "soapEnvelope is null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 255
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Lcom/android/wifi/x/org/ksoap2/serialization/SoapSerializationEnvelope;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public init(Ljavax/net/ssl/SSLContext;Ljavax/net/ssl/TrustManagerFactory;)V
    .registers 10

    .line 114
    const-string v0, "PasspointOsuServerConnection"

    if-eqz p1, :cond_6a

    if-nez p2, :cond_7

    goto :goto_6a

    .line 120
    :cond_7
    :try_start_7
    invoke-virtual {p2}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object p2

    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    const/4 v4, 0x0

    if-ge v3, v1, :cond_1f

    aget-object v5, p2, v3

    .line 121
    instance-of v6, v5, Ljavax/net/ssl/X509TrustManager;

    if-eqz v6, :cond_1c

    .line 122
    check-cast v5, Ljavax/net/ssl/X509TrustManager;

    goto :goto_20

    :catch_1a
    move-exception p0

    goto :goto_61

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_1f
    move-object v5, v4

    :goto_20
    if-nez v5, :cond_28

    .line 127
    const-string p0, "Unable to initialize trust manager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 130
    :cond_28
    new-instance p2, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;

    invoke-direct {p2, p0, v5}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;-><init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljavax/net/ssl/X509TrustManager;)V

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mTrustManager:Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;

    const/4 v1, 0x1

    .line 131
    new-array v3, v1, [Ljavax/net/ssl/TrustManager;

    aput-object p2, v3, v2

    invoke-virtual {p1, v4, v3, v4}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 132
    invoke-virtual {p1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSocketFactory:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_3d
    .catch Ljava/security/KeyManagementException; {:try_start_7 .. :try_end_3d} :catch_1a

    .line 138
    iput-boolean v1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mSetupComplete:Z

    .line 141
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mLooper:Landroid/os/Looper;

    if-nez p1, :cond_57

    .line 142
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "OsuServerHandler"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerHandlerThread:Landroid/os/HandlerThread;

    .line 143
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 144
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mLooper:Landroid/os/Looper;

    .line 146
    :cond_57
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mLooper:Landroid/os/Looper;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHandler:Landroid/os/Handler;

    return-void

    .line 134
    :goto_61
    const-string p1, "Initialization failed"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-virtual {p0}, Ljava/security/KeyManagementException;->printStackTrace()V

    return-void

    .line 115
    :cond_6a
    :goto_6a
    const-string p0, "Invalid arguments passed to init"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public retrieveTrustRootCerts(Ljava/util/Map;)Z
    .registers 5

    .line 271
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mNetwork:Landroid/net/Network;

    const/4 v1, 0x0

    const-string v2, "PasspointOsuServerConnection"

    if-nez v0, :cond_d

    .line 272
    const-string p0, "Network is not established"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 276
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mUrlConnection:Ljavax/net/ssl/HttpsURLConnection;

    if-nez v0, :cond_17

    .line 277
    const-string p0, "Server certificate is not validated"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_17
    if-eqz p1, :cond_2c

    .line 281
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_2c

    .line 285
    :cond_20
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hotspot2/OsuServerConnection;Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0

    .line 282
    :cond_2c
    :goto_2c
    const-string p0, "TrustCertsInfo is not valid"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public setEventCallback(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mOsuServerCallbacks:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;

    return-void
.end method

.method public validateProvider(Ljava/util/Map;)Z
    .registers 7

    .line 211
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 215
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mTrustManager:Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;

    .line 216
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection$WFATrustManager;->getProviderCert()Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 215
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/ServiceProviderVerifier;->getProviderNames(Ljava/security/cert/X509Certificate;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_76

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 217
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v3, :cond_16

    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_16

    .line 220
    :cond_31
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/CharSequence;

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/util/Locale;

    .line 221
    invoke-virtual {v4}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 220
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 222
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_74

    .line 223
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "OSU certificate is valid for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/util/Locale;

    .line 224
    invoke-virtual {p1}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 223
    const-string p1, "PasspointOsuServerConnection"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_74
    const/4 p0, 0x1

    return p0

    :cond_76
    return v1
.end method
