.class public Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;
.super Ljava/lang/Object;
.source "PasspointObjectFactory.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSSLContext(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;
    .registers 2

    .line 174
    :try_start_0
    invoke-static {p1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p0
    :try_end_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 176
    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSystemInfo(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/hotspot2/SystemInfo;
    .registers 3

    .line 206
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/SystemInfo;->getInstance(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/hotspot2/SystemInfo;

    move-result-object p0

    return-object p0
.end method

.method public getTrustManagerFactory(Ljava/security/KeyStore;)Ljavax/net/ssl/TrustManagerFactory;
    .registers 2

    .line 190
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object p0

    .line 191
    invoke-virtual {p0, p1}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V
    :try_end_b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_b} :catch_c
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public makeANQPRequestManager(Lcom/android/server/wifi/hotspot2/PasspointEventHandler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)Lcom/android/server/wifi/hotspot2/ANQPRequestManager;
    .registers 5

    .line 120
    new-instance p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;-><init>(Lcom/android/server/wifi/hotspot2/PasspointEventHandler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V

    return-object p0
.end method

.method public makeAnqpCache(Lcom/android/server/wifi/Clock;)Lcom/android/server/wifi/hotspot2/AnqpCache;
    .registers 2

    .line 108
    new-instance p0, Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/AnqpCache;-><init>(Lcom/android/server/wifi/Clock;)V

    return-object p0
.end method

.method public makeOsuNetworkConnection(Landroid/content/Context;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;
    .registers 2

    .line 143
    new-instance p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public makeOsuServerConnection()Lcom/android/server/wifi/hotspot2/OsuServerConnection;
    .registers 2

    .line 152
    new-instance p0, Lcom/android/server/wifi/hotspot2/OsuServerConnection;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/OsuServerConnection;-><init>(Landroid/os/Looper;)V

    return-object p0
.end method

.method public makePasspointConfigSharedStoreData(Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;)Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;
    .registers 2

    .line 98
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;-><init>(Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;)V

    return-object p0
.end method

.method public makePasspointConfigUserStoreData(Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;Lcom/android/server/wifi/Clock;)Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;
    .registers 5

    .line 87
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;-><init>(Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;Lcom/android/server/wifi/Clock;)V

    return-object p0
.end method

.method public makePasspointEventHandler(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;)Lcom/android/server/wifi/hotspot2/PasspointEventHandler;
    .registers 3

    .line 51
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;-><init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;)V

    return-object p0
.end method

.method public makePasspointProvider(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLcom/android/server/wifi/Clock;I)Lcom/android/server/wifi/hotspot2/PasspointProvider;
    .registers 11

    .line 71
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hotspot2/PasspointProvider;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLcom/android/server/wifi/Clock;I)V

    return-object p0
.end method

.method public makePasspointProvisioner(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner;
    .registers 11

    .line 133
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    move-object v3, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMetrics;)V

    return-object v0
.end method

.method public makeWfaKeyStore()Lcom/android/server/wifi/hotspot2/WfaKeyStore;
    .registers 1

    .line 162
    new-instance p0, Lcom/android/server/wifi/hotspot2/WfaKeyStore;

    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/WfaKeyStore;-><init>()V

    return-object p0
.end method
