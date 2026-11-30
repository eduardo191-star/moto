.class Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback$Stub;
.source "SupplicantStaNetworkCallbackAidlImpl.java"


# instance fields
.field private final mFrameworkNetworkId:I

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

.field private final mSsid:Ljava/lang/String;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 7

    .line 57
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback$Stub;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    .line 59
    iput p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    .line 60
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    .line 61
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 62
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    .line 63
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-void
.end method

.method private byteArrayToString([B)Ljava/lang/String;
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return-object p0

    .line 130
    :cond_4
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    .line 132
    :try_start_a
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_a .. :try_end_16} :catch_16

    :catch_16
    return-object p0
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 227
    const-string p0, "b6b6f91847316363ec67aa204f584aa141692277"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public onNetworkEapIdentityRequest()V
    .registers 5

    .line 94
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 95
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v2, "onNetworkEapIdentityRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkIdentityRequestEvent(Ljava/lang/String;ILjava/lang/String;)V

    .line 98
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;)V
    .registers 9

    .line 68
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 69
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v2, "onNetworkEapSimGsmAuthRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 70
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;->rands:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/GsmRand;

    array-length v1, p1

    new-array v1, v1, [Ljava/lang/String;

    .line 72
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v3, v2, :cond_26

    aget-object v5, p1, v3

    add-int/lit8 v6, v4, 0x1

    .line 73
    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/GsmRand;->data:[B

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_12

    :catchall_24
    move-exception p0

    goto :goto_33

    .line 75
    :cond_26
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {p1, v2, v3, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkGsmAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 77
    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_24

    throw p0
.end method

.method public onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;)V
    .registers 6

    .line 82
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v2, "onNetworkEapSimUmtsAuthRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 84
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;->rand:[B

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 85
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;->autn:[B

    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    .line 86
    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 87
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkUmtsAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 89
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p0
.end method

.method public onPermanentIdReqDenied()V
    .registers 4

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v1, "onPermanentIdReqDenied"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastPermanentIdReqDenied(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public onServerCertificateAvailable(I[B[B[B)V
    .registers 17

    move-object/from16 v3, p4

    .line 145
    const-string v5, "onServerCertificateAvailable: invalid depth "

    const-string v6, "onServerCertificateAvailable: depth="

    const-string v7, "onServerCertificateAvailable: Failed to get instance for CertificateFactory: "

    const-string v8, "onServerCertificateAvailable: Failed to decode the data: "

    const-string v9, "onServerCertificateAvailable:  depth="

    iget-object v10, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v10

    if-ltz p1, :cond_111

    const/16 v11, 0x64

    if-le p1, v11, :cond_17

    goto/16 :goto_111

    :cond_17
    if-nez p2, :cond_25

    .line 152
    :try_start_19
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v1, "onServerCertificateAvailable: subject is null."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 153
    monitor-exit v10

    return-void

    :catchall_22
    move-exception v0

    goto/16 :goto_124

    :cond_25
    if-nez p3, :cond_30

    .line 156
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v1, "onServerCertificateAvailable: cert hash is null."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 157
    monitor-exit v10
    :try_end_2f
    .catchall {:try_start_19 .. :try_end_2f} :catchall_22

    return-void

    .line 164
    :cond_30
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    if-nez v3, :cond_3b

    .line 160
    :try_start_34
    const-string v0, "onServerCertificateAvailable: cert is null."

    invoke-virtual {v5, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 161
    monitor-exit v10

    return-void

    .line 164
    :cond_3b
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " subjectBytes size="

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v9, p2

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " certHashBytes size="

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v9, p3

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " certBytes size="

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v9, v3

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 170
    array-length v5, p3

    if-nez v5, :cond_6a

    monitor-exit v10

    return-void

    .line 171
    :cond_6a
    array-length v5, v3

    if-nez v5, :cond_6f

    monitor-exit v10

    return-void

    .line 173
    :cond_6f
    invoke-direct {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->byteArrayToString([B)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_7e

    .line 175
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v1, "onServerCertificateAvailable: cannot convert subject bytes to string."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 177
    monitor-exit v10

    return-void

    .line 179
    :cond_7e
    invoke-direct {p0, p3}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->byteArrayToString([B)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_8d

    .line 181
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v1, "onServerCertificateAvailable: cannot convert cert hash bytes to string."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 183
    monitor-exit v10
    :try_end_8c
    .catchall {:try_start_34 .. :try_end_8c} :catchall_22

    return-void

    :cond_8d
    const/4 v9, 0x0

    .line 187
    :try_start_8e
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 188
    new-instance v11, Ljava/io/ByteArrayInputStream;

    invoke-direct {v11, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 189
    invoke-virtual {v0, v11}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;
    :try_end_9f
    .catch Ljava/security/cert/CertificateException; {:try_start_8e .. :try_end_9f} :catch_a3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8e .. :try_end_9f} :catch_a1
    .catchall {:try_start_8e .. :try_end_9f} :catchall_22

    move-object v9, v0

    goto :goto_c8

    :catch_a1
    move-exception v0

    goto :goto_a5

    :catch_a3
    move-exception v0

    goto :goto_b7

    .line 197
    :goto_a5
    :try_start_a5
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    goto :goto_c8

    .line 192
    :goto_b7
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V
    :try_end_c8
    .catchall {:try_start_a5 .. :try_end_c8} :catchall_22

    .line 206
    :goto_c8
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    if-nez v9, :cond_d3

    .line 201
    :try_start_cc
    const-string v1, "onServerCertificateAvailable: Failed to read certificate."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 203
    monitor-exit v10

    goto :goto_110

    .line 206
    :cond_d3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " subject="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " certHash="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " cert="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    move-object v6, v3

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mSsid:Ljava/lang/String;

    move v1, v5

    new-instance v5, Lcom/android/server/wifi/CertificateEventInfo;

    invoke-direct {v5, v9, v2}, Lcom/android/server/wifi/CertificateEventInfo;-><init>(Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    move v4, p1

    move v2, v1

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->broadcastCertificationEvent(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/wifi/CertificateEventInfo;)V

    .line 214
    monitor-exit v10

    :goto_110
    return-void

    .line 148
    :cond_111
    :goto_111
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    .line 149
    monitor-exit v10

    return-void

    .line 214
    :goto_124
    monitor-exit v10
    :try_end_125
    .catchall {:try_start_cc .. :try_end_125} :catchall_22

    throw v0
.end method

.method public onTransitionDisable(I)V
    .registers 5

    .line 103
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mNetworkHal:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    const-string v2, "onTransitionDisable"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->logCallback(Ljava/lang/String;)V

    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_17

    or-int/lit8 v1, v1, 0x2

    :cond_17
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_1d

    or-int/lit8 v1, v1, 0x4

    :cond_1d
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_23

    or-int/lit8 v1, v1, 0x8

    :cond_23
    if-nez v1, :cond_29

    .line 119
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    goto :goto_34

    .line 122
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;->mFrameworkNetworkId:I

    invoke-virtual {p1, v2, p0, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastTransitionDisableEvent(Ljava/lang/String;II)V

    .line 124
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_27

    throw p0
.end method
