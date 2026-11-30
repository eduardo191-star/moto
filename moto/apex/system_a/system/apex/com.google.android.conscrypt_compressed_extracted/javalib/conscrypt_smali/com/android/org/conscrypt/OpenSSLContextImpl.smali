.class public abstract Lcom/android/org/conscrypt/OpenSSLContextImpl;
.super Ljavax/net/ssl/SSLContextSpi;
.source "OpenSSLContextImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv13;,
        Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv1;,
        Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv11;,
        Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv12;
    }
.end annotation


# static fields
.field private static blacklist defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;


# instance fields
.field private final blacklist clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

.field private final blacklist protocols:[Ljava/lang/String;

.field private final blacklist serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

.field blacklist sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;


# direct methods
.method private constructor greylist <init>()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    sget-object v0, Lcom/android/org/conscrypt/NativeCrypto;->TLSV13_PROTOCOLS:[Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/org/conscrypt/OpenSSLContextImpl;-><init>([Ljava/lang/String;Z)V

    .line 77
    return-void
.end method

.method constructor blacklist <init>([Ljava/lang/String;)V
    .registers 3
    .param p1, "protocols"    # [Ljava/lang/String;

    .line 67
    invoke-direct {p0}, Ljavax/net/ssl/SSLContextSpi;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->protocols:[Ljava/lang/String;

    .line 69
    new-instance v0, Lcom/android/org/conscrypt/ClientSessionContext;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ClientSessionContext;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    .line 70
    new-instance v0, Lcom/android/org/conscrypt/ServerSessionContext;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ServerSessionContext;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    .line 71
    return-void
.end method

.method constructor blacklist <init>([Ljava/lang/String;Z)V
    .registers 12
    .param p1, "protocols"    # [Ljava/lang/String;
    .param p2, "unused"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Ljavax/net/ssl/SSLContextSpi;-><init>()V

    .line 89
    const-class v1, Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    monitor-enter v1

    .line 90
    const/4 v0, 0x0

    :try_start_7
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->protocols:[Ljava/lang/String;

    .line 93
    sget-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_53

    if-nez v0, :cond_24

    .line 94
    :try_start_d
    new-instance v0, Lcom/android/org/conscrypt/ClientSessionContext;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ClientSessionContext;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    .line 95
    new-instance v0, Lcom/android/org/conscrypt/ServerSessionContext;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ServerSessionContext;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    .line 96
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    sput-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;
    :try_end_20
    .catchall {:try_start_d .. :try_end_20} :catchall_21

    goto :goto_38

    .line 108
    :catchall_21
    move-exception v0

    move-object v8, p1

    goto :goto_55

    .line 98
    :cond_24
    :try_start_24
    sget-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    .line 100
    invoke-virtual {v0}, Lcom/android/org/conscrypt/DefaultSSLContextImpl;->engineGetClientSessionContext()Ljavax/net/ssl/SSLSessionContext;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/ClientSessionContext;

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    .line 101
    sget-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    .line 103
    invoke-virtual {v0}, Lcom/android/org/conscrypt/DefaultSSLContextImpl;->engineGetServerSessionContext()Ljavax/net/ssl/SSLSessionContext;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/ServerSessionContext;

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    .line 105
    :goto_38
    new-instance v2, Lcom/android/org/conscrypt/SSLParametersImpl;

    sget-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/DefaultSSLContextImpl;->getKeyManagers()[Ljavax/net/ssl/KeyManager;

    move-result-object v3

    sget-object v0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->defaultSslContextImpl:Lcom/android/org/conscrypt/DefaultSSLContextImpl;

    .line 106
    invoke-virtual {v0}, Lcom/android/org/conscrypt/DefaultSSLContextImpl;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v4

    iget-object v6, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    iget-object v7, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;
    :try_end_4a
    .catchall {:try_start_24 .. :try_end_4a} :catchall_53

    const/4 v5, 0x0

    move-object v8, p1

    .end local p1    # "protocols":[Ljava/lang/String;
    .local v8, "protocols":[Ljava/lang/String;
    :try_start_4c
    invoke-direct/range {v2 .. v8}, Lcom/android/org/conscrypt/SSLParametersImpl;-><init>([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;[Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 108
    monitor-exit v1

    .line 109
    return-void

    .line 108
    .end local v8    # "protocols":[Ljava/lang/String;
    .restart local p1    # "protocols":[Ljava/lang/String;
    :catchall_53
    move-exception v0

    move-object v8, p1

    .end local p1    # "protocols":[Ljava/lang/String;
    .restart local v8    # "protocols":[Ljava/lang/String;
    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_4c .. :try_end_56} :catchall_57

    throw v0

    :catchall_57
    move-exception v0

    goto :goto_55
.end method

.method public static greylist getPreferred()Lcom/android/org/conscrypt/OpenSSLContextImpl;
    .registers 1

    .line 64
    new-instance v0, Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv13;

    invoke-direct {v0}, Lcom/android/org/conscrypt/OpenSSLContextImpl$TLSv13;-><init>()V

    return-object v0
.end method


# virtual methods
.method public whitelist test-api engineCreateSSLEngine()Ljavax/net/ssl/SSLEngine;
    .registers 3

    .line 156
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    if-eqz v0, :cond_1a

    .line 159
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/SSLParametersImpl;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 160
    .local v0, "p":Lcom/android/org/conscrypt/SSLParametersImpl;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/org/conscrypt/SSLParametersImpl;->setUseClientMode(Z)V

    .line 161
    new-instance v1, Lcom/android/org/conscrypt/ConscryptEngine;

    invoke-direct {v1, v0}, Lcom/android/org/conscrypt/ConscryptEngine;-><init>(Lcom/android/org/conscrypt/SSLParametersImpl;)V

    invoke-static {v1}, Lcom/android/org/conscrypt/Platform;->wrapEngine(Lcom/android/org/conscrypt/ConscryptEngine;)Ljavax/net/ssl/SSLEngine;

    move-result-object v1

    return-object v1

    .line 157
    .end local v0    # "p":Lcom/android/org/conscrypt/SSLParametersImpl;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SSLContext is not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api engineCreateSSLEngine(Ljava/lang/String;I)Ljavax/net/ssl/SSLEngine;
    .registers 5
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I

    .line 146
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    if-eqz v0, :cond_1a

    .line 149
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/SSLParametersImpl;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 150
    .local v0, "p":Lcom/android/org/conscrypt/SSLParametersImpl;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/org/conscrypt/SSLParametersImpl;->setUseClientMode(Z)V

    .line 151
    new-instance v1, Lcom/android/org/conscrypt/ConscryptEngine;

    invoke-direct {v1, p1, p2, v0}, Lcom/android/org/conscrypt/ConscryptEngine;-><init>(Ljava/lang/String;ILcom/android/org/conscrypt/SSLParametersImpl;)V

    invoke-static {v1}, Lcom/android/org/conscrypt/Platform;->wrapEngine(Lcom/android/org/conscrypt/ConscryptEngine;)Ljavax/net/ssl/SSLEngine;

    move-result-object v1

    return-object v1

    .line 147
    .end local v0    # "p":Lcom/android/org/conscrypt/SSLParametersImpl;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SSLContext is not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api engineGetClientSessionContext()Ljavax/net/ssl/SSLSessionContext;
    .registers 2

    .line 171
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    return-object v0
.end method

.method public whitelist test-api engineGetServerSessionContext()Ljavax/net/ssl/SSLSessionContext;
    .registers 2

    .line 166
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    return-object v0
.end method

.method public whitelist test-api engineGetServerSocketFactory()Ljavax/net/ssl/SSLServerSocketFactory;
    .registers 3

    .line 138
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    if-eqz v0, :cond_c

    .line 141
    new-instance v0, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;-><init>(Lcom/android/org/conscrypt/SSLParametersImpl;)V

    return-object v0

    .line 139
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SSLContext is not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api engineGetSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    if-eqz v0, :cond_10

    .line 133
    new-instance v0, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;-><init>(Lcom/android/org/conscrypt/SSLParametersImpl;)V

    invoke-static {v0}, Lcom/android/org/conscrypt/Platform;->wrapSocketFactoryIfNeeded(Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;)Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    return-object v0

    .line 131
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SSLContext is not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api engineInit([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    .registers 11
    .param p1, "kms"    # [Ljavax/net/ssl/KeyManager;
    .param p2, "tms"    # [Ljavax/net/ssl/TrustManager;
    .param p3, "sr"    # Ljava/security/SecureRandom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 124
    new-instance v0, Lcom/android/org/conscrypt/SSLParametersImpl;

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    iget-object v5, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    iget-object v6, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->protocols:[Ljava/lang/String;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "kms":[Ljavax/net/ssl/KeyManager;
    .end local p2    # "tms":[Ljavax/net/ssl/TrustManager;
    .end local p3    # "sr":Ljava/security/SecureRandom;
    .local v1, "kms":[Ljavax/net/ssl/KeyManager;
    .local v2, "tms":[Ljavax/net/ssl/TrustManager;
    .local v3, "sr":Ljava/security/SecureRandom;
    invoke-direct/range {v0 .. v6}, Lcom/android/org/conscrypt/SSLParametersImpl;-><init>([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLContextImpl;->sslParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 126
    return-void
.end method
