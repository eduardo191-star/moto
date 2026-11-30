.class final Lcom/android/org/conscrypt/SSLParametersImpl;
.super Ljava/lang/Object;
.source "SSLParametersImpl.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/SSLParametersImpl$PSKCallbacks;,
        Lcom/android/org/conscrypt/SSLParametersImpl$AliasChooser;
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field private static volatile blacklist defaultParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

.field private static volatile blacklist defaultX509KeyManager:Ljavax/net/ssl/X509KeyManager;

.field private static volatile blacklist defaultX509TrustManager:Ljavax/net/ssl/X509TrustManager;


# instance fields
.field private blacklist algorithmConstraints:Ljava/security/AlgorithmConstraints;

.field blacklist applicationProtocolSelector:Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

.field blacklist applicationProtocols:[B

.field blacklist channelIdEnabled:Z

.field private final blacklist clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

.field private blacklist client_mode:Z

.field private blacklist ctVerificationEnabled:Z

.field blacklist echConfigList:[B

.field private blacklist enable_session_creation:Z

.field blacklist enabledCipherSuites:[Ljava/lang/String;

.field blacklist enabledProtocols:[Ljava/lang/String;

.field private blacklist endpointIdentificationAlgorithm:Ljava/lang/String;

.field private final blacklist getNetworkSecurityPolicy:Ljava/lang/reflect/Method;

.field blacklist isEnabledProtocolsFiltered:Z

.field private blacklist need_client_auth:Z

.field blacklist ocspResponse:[B

.field private final blacklist pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

.field blacklist sctExtension:[B

.field private final blacklist serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

.field private blacklist sniMatchers:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljavax/net/ssl/SNIMatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

.field private final blacklist spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

.field private blacklist useCipherSuitesOrder:Z

.field blacklist useSessionTickets:Z

.field private blacklist useSni:Ljava/lang/Boolean;

.field private blacklist want_client_auth:Z

.field private final blacklist x509KeyManager:Ljavax/net/ssl/X509KeyManager;

.field private final greylist x509TrustManager:Ljavax/net/ssl/X509TrustManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 563
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/org/conscrypt/SSLParametersImpl;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>(Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;Ljavax/net/ssl/X509KeyManager;Lcom/android/org/conscrypt/PSKKeyManager;Ljavax/net/ssl/X509TrustManager;Lcom/android/org/conscrypt/Spake2PlusTrustManager;Lcom/android/org/conscrypt/Spake2PlusKeyManager;Lcom/android/org/conscrypt/SSLParametersImpl;)V
    .registers 11
    .param p1, "clientSessionContext"    # Lcom/android/org/conscrypt/ClientSessionContext;
    .param p2, "serverSessionContext"    # Lcom/android/org/conscrypt/ServerSessionContext;
    .param p3, "x509KeyManager"    # Ljavax/net/ssl/X509KeyManager;
    .param p4, "pskKeyManager"    # Lcom/android/org/conscrypt/PSKKeyManager;
    .param p5, "x509TrustManager"    # Ljavax/net/ssl/X509TrustManager;
    .param p6, "spake2PlusTrustManager"    # Lcom/android/org/conscrypt/Spake2PlusTrustManager;
    .param p7, "spake2PlusKeyManager"    # Lcom/android/org/conscrypt/Spake2PlusKeyManager;
    .param p8, "sslParams"    # Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    .line 94
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    .line 96
    iput-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    .line 98
    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    .line 113
    sget-object v0, Lcom/android/org/conscrypt/EmptyArray;->BYTE:[B

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    .line 214
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    .line 215
    iput-object p2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    .line 216
    iput-object p3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    .line 217
    iput-object p4, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    .line 218
    iput-object p5, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 219
    invoke-direct {p0, p5}, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicyMethod(Ljavax/net/ssl/X509TrustManager;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicy:Ljava/lang/reflect/Method;

    .line 220
    iput-object p7, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    .line 221
    iput-object p6, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    .line 223
    nop

    .line 224
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_2d

    move-object v0, v1

    goto :goto_35

    :cond_2d
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    :goto_35
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    .line 225
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->isEnabledProtocolsFiltered:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->isEnabledProtocolsFiltered:Z

    .line 226
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    if-nez v0, :cond_41

    .line 227
    move-object v0, v1

    goto :goto_49

    .line 228
    :cond_41
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    :goto_49
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    .line 229
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    .line 230
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    .line 231
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    .line 232
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    .line 233
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->endpointIdentificationAlgorithm:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->endpointIdentificationAlgorithm:Ljava/lang/String;

    .line 234
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->useCipherSuitesOrder:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useCipherSuitesOrder:Z

    .line 235
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->ctVerificationEnabled:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ctVerificationEnabled:Z

    .line 236
    nop

    .line 237
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->sctExtension:[B

    if-nez v0, :cond_6e

    move-object v0, v1

    goto :goto_76

    :cond_6e
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->sctExtension:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_76
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->sctExtension:[B

    .line 238
    nop

    .line 239
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->ocspResponse:[B

    if-nez v0, :cond_7f

    move-object v0, v1

    goto :goto_87

    :cond_7f
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->ocspResponse:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_87
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ocspResponse:[B

    .line 240
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    if-nez v0, :cond_8f

    .line 241
    move-object v0, v1

    goto :goto_97

    .line 242
    :cond_8f
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_97
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    .line 243
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocolSelector:Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocolSelector:Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

    .line 244
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->useSessionTickets:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSessionTickets:Z

    .line 245
    nop

    .line 246
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->echConfigList:[B

    if-nez v0, :cond_a7

    goto :goto_b0

    :cond_a7
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->echConfigList:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [B

    :goto_b0
    iput-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->echConfigList:[B

    .line 247
    iget-object v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->useSni:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSni:Ljava/lang/Boolean;

    .line 248
    iget-boolean v0, p8, Lcom/android/org/conscrypt/SSLParametersImpl;->channelIdEnabled:Z

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->channelIdEnabled:Z

    .line 249
    return-void
.end method

.method constructor blacklist <init>([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;[Ljava/lang/String;)V
    .registers 12
    .param p1, "kms"    # [Ljavax/net/ssl/KeyManager;
    .param p2, "tms"    # [Ljavax/net/ssl/TrustManager;
    .param p3, "sr"    # Ljava/security/SecureRandom;
    .param p4, "clientSessionContext"    # Lcom/android/org/conscrypt/ClientSessionContext;
    .param p5, "serverSessionContext"    # Lcom/android/org/conscrypt/ServerSessionContext;
    .param p6, "protocols"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    .line 94
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    .line 96
    iput-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    .line 98
    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    .line 113
    sget-object v2, Lcom/android/org/conscrypt/EmptyArray;->BYTE:[B

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    .line 137
    iput-object p5, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    .line 138
    iput-object p4, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    .line 140
    const/4 v2, 0x0

    if-nez p1, :cond_23

    .line 141
    invoke-static {}, Lcom/android/org/conscrypt/SSLParametersImpl;->getDefaultX509KeyManager()Ljavax/net/ssl/X509KeyManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    .line 143
    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    .line 144
    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    goto :goto_53

    .line 146
    :cond_23
    invoke-static {p1}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstX509KeyManager([Ljavax/net/ssl/KeyManager;)Ljavax/net/ssl/X509KeyManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    .line 147
    invoke-static {p1}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstPSKKeyManager([Ljavax/net/ssl/KeyManager;)Lcom/android/org/conscrypt/PSKKeyManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    .line 148
    invoke-static {p1}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstSpake2PlusKeyManager([Ljavax/net/ssl/KeyManager;)Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    .line 149
    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    if-eqz v3, :cond_53

    .line 150
    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    if-nez v3, :cond_4b

    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    if-nez v3, :cond_4b

    .line 155
    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/Spake2PlusKeyManager;->isClient()Z

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/org/conscrypt/SSLParametersImpl;->setUseClientMode(Z)V

    goto :goto_53

    .line 151
    :cond_4b
    new-instance v0, Ljava/security/KeyManagementException;

    const-string v1, "Spake2PlusManagers should not be set with X509KeyManager, x509TrustManager or PSKKeyManager"

    invoke-direct {v0, v1}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 160
    :cond_53
    :goto_53
    if-nez p2, :cond_5e

    .line 161
    invoke-static {}, Lcom/android/org/conscrypt/SSLParametersImpl;->getDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 162
    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    goto :goto_7b

    .line 164
    :cond_5e
    invoke-static {p2}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstX509TrustManager([Ljavax/net/ssl/TrustManager;)Ljavax/net/ssl/X509TrustManager;

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 165
    invoke-static {p2}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstSpake2PlusTrustManager([Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    .line 166
    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    if-eqz v2, :cond_7b

    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    if-nez v2, :cond_73

    goto :goto_7b

    .line 167
    :cond_73
    new-instance v0, Ljava/security/KeyManagementException;

    const-string v1, "Spake2PlusTrustManager should not be set with X509TrustManager"

    invoke-direct {v0, v1}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_7b
    :goto_7b
    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    if-eqz v2, :cond_81

    move v2, v0

    goto :goto_82

    :cond_81
    move v2, v1

    :goto_82
    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    if-eqz v3, :cond_88

    move v3, v0

    goto :goto_89

    :cond_88
    move v3, v1

    :goto_89
    if-ne v2, v3, :cond_10f

    .line 176
    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    invoke-direct {p0, v2}, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicyMethod(Ljavax/net/ssl/X509TrustManager;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicy:Ljava/lang/reflect/Method;

    .line 179
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->isSpake()Z

    move-result v2

    if-eqz v2, :cond_a2

    .line 180
    const-string v2, "TLSv1.3"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    goto :goto_e8

    .line 181
    :cond_a2
    if-nez p6, :cond_b1

    .line 182
    invoke-static {}, Lcom/android/org/conscrypt/NativeCrypto;->getDefaultProtocols()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    goto :goto_e8

    .line 184
    :cond_b1
    nop

    .line 185
    invoke-static {}, Lcom/android/org/conscrypt/Platform;->isTlsV1Filtered()Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 186
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "SSLv3"

    aput-object v3, v2, v1

    const-string v3, "TLSv1"

    aput-object v3, v2, v0

    const/4 v3, 0x2

    const-string v4, "TLSv1.1"

    aput-object v4, v2, v3

    goto :goto_cb

    .line 190
    :cond_c9
    new-array v2, v1, [Ljava/lang/String;

    .line 185
    :goto_cb
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {p6, v2}, Lcom/android/org/conscrypt/SSLParametersImpl;->filterFromProtocols([Ljava/lang/String;Ljava/util/List;)[Ljava/lang/String;

    move-result-object v2

    .line 191
    .local v2, "filteredProtocols":[Ljava/lang/String;
    array-length v3, p6

    array-length v4, v2

    if-eq v3, v4, :cond_d9

    move v3, v0

    goto :goto_da

    :cond_d9
    move v3, v1

    :goto_da
    iput-boolean v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->isEnabledProtocolsFiltered:Z

    .line 192
    invoke-static {v2}, Lcom/android/org/conscrypt/NativeCrypto;->checkEnabledProtocols([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    iput-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    .line 194
    .end local v2    # "filteredProtocols":[Ljava/lang/String;
    :goto_e8
    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    if-nez v2, :cond_f3

    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    if-eqz v2, :cond_f1

    goto :goto_f3

    :cond_f1
    move v2, v1

    goto :goto_f4

    :cond_f3
    :goto_f3
    move v2, v0

    .line 195
    .local v2, "x509CipherSuitesNeeded":Z
    :goto_f4
    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    if-eqz v3, :cond_f9

    goto :goto_fa

    :cond_f9
    move v0, v1

    .line 196
    .local v0, "pskCipherSuitesNeeded":Z
    :goto_fa
    nop

    .line 197
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->isSpake()Z

    move-result v1

    invoke-static {v2, v0, v1}, Lcom/android/org/conscrypt/SSLParametersImpl;->getDefaultCipherSuites(ZZZ)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    .line 202
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->isSpake()Z

    move-result v1

    if-eqz v1, :cond_10e

    .line 203
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->initSpake()V

    .line 205
    :cond_10e
    return-void

    .line 172
    .end local v0    # "pskCipherSuitesNeeded":Z
    .end local v2    # "x509CipherSuitesNeeded":Z
    :cond_10f
    new-instance v0, Ljava/security/KeyManagementException;

    const-string v1, "Spake2PlusTrustManager and Spake2PlusKeyManager should be set together"

    invoke-direct {v0, v1}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist createDefaultX509KeyManager()Ljavax/net/ssl/X509KeyManager;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 643
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/KeyManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 644
    .local v0, "algorithm":Ljava/lang/String;
    invoke-static {v0}, Ljavax/net/ssl/KeyManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/KeyManagerFactory;

    move-result-object v1

    .line 645
    .local v1, "kmf":Ljavax/net/ssl/KeyManagerFactory;
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Ljavax/net/ssl/KeyManagerFactory;->init(Ljava/security/KeyStore;[C)V

    .line 646
    invoke-virtual {v1}, Ljavax/net/ssl/KeyManagerFactory;->getKeyManagers()[Ljavax/net/ssl/KeyManager;

    move-result-object v2

    .line 647
    .local v2, "kms":[Ljavax/net/ssl/KeyManager;
    invoke-static {v2}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstX509KeyManager([Ljavax/net/ssl/KeyManager;)Ljavax/net/ssl/X509KeyManager;

    move-result-object v3

    .line 648
    .local v3, "result":Ljavax/net/ssl/X509KeyManager;
    if-eqz v3, :cond_17

    .line 652
    return-object v3

    .line 649
    :cond_17
    new-instance v4, Ljava/security/KeyManagementException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No X509KeyManager among default KeyManagers: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 650
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_34
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_34} :catch_42
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_34} :catch_3b
    .catch Ljava/security/UnrecoverableKeyException; {:try_start_0 .. :try_end_34} :catch_34

    .line 657
    .end local v0    # "algorithm":Ljava/lang/String;
    .end local v1    # "kmf":Ljavax/net/ssl/KeyManagerFactory;
    .end local v2    # "kms":[Ljavax/net/ssl/KeyManager;
    .end local v3    # "result":Ljavax/net/ssl/X509KeyManager;
    :catch_34
    move-exception v0

    .line 658
    .local v0, "e":Ljava/security/UnrecoverableKeyException;
    new-instance v1, Ljava/security/KeyManagementException;

    invoke-direct {v1, v0}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 655
    .end local v0    # "e":Ljava/security/UnrecoverableKeyException;
    :catch_3b
    move-exception v0

    .line 656
    .local v0, "e":Ljava/security/KeyStoreException;
    new-instance v1, Ljava/security/KeyManagementException;

    invoke-direct {v1, v0}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 653
    .end local v0    # "e":Ljava/security/KeyStoreException;
    :catch_42
    move-exception v0

    .line 654
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/security/KeyManagementException;

    invoke-direct {v1, v0}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist createDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 721
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 722
    .local v0, "algorithm":Ljava/lang/String;
    invoke-static {v0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v1

    .line 723
    .local v1, "tmf":Ljavax/net/ssl/TrustManagerFactory;
    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Ljava/security/KeyStore;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 724
    invoke-virtual {v1}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v2

    .line 725
    .local v2, "tms":[Ljavax/net/ssl/TrustManager;
    invoke-static {v2}, Lcom/android/org/conscrypt/SSLParametersImpl;->findFirstX509TrustManager([Ljavax/net/ssl/TrustManager;)Ljavax/net/ssl/X509TrustManager;

    move-result-object v3

    .line 726
    .local v3, "trustManager":Ljavax/net/ssl/X509TrustManager;
    if-eqz v3, :cond_1a

    .line 731
    return-object v3

    .line 727
    :cond_1a
    new-instance v4, Ljava/security/KeyManagementException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No X509TrustManager in among default TrustManagers: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 729
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_37
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_37} :catch_3e
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_37} :catch_37

    .line 734
    .end local v0    # "algorithm":Ljava/lang/String;
    .end local v1    # "tmf":Ljavax/net/ssl/TrustManagerFactory;
    .end local v2    # "tms":[Ljavax/net/ssl/TrustManager;
    .end local v3    # "trustManager":Ljavax/net/ssl/X509TrustManager;
    :catch_37
    move-exception v0

    .line 735
    .local v0, "e":Ljava/security/KeyStoreException;
    new-instance v1, Ljava/security/KeyManagementException;

    invoke-direct {v1, v0}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 732
    .end local v0    # "e":Ljava/security/KeyStoreException;
    :catch_3e
    move-exception v0

    .line 733
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/security/KeyManagementException;

    invoke-direct {v1, v0}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist filterFromCipherSuites([Ljava/lang/String;Ljava/util/Set;)[Ljava/lang/String;
    .registers 7
    .param p0, "cipherSuites"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 551
    .local p1, "toRemove":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz p0, :cond_27

    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_27

    .line 554
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 555
    .local v0, "newCipherSuites":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    array-length v1, p0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1e

    aget-object v3, p0, v2

    .line 556
    .local v3, "cipherSuite":Ljava/lang/String;
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1b

    .line 557
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 555
    .end local v3    # "cipherSuite":Ljava/lang/String;
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 560
    :cond_1e
    sget-object v1, Lcom/android/org/conscrypt/SSLParametersImpl;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1

    .line 552
    .end local v0    # "newCipherSuites":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_27
    :goto_27
    return-object p0
.end method

.method private static blacklist filterFromProtocols([Ljava/lang/String;Ljava/util/List;)[Ljava/lang/String;
    .registers 7
    .param p0, "protocols"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 537
    .local p1, "obsoleteProtocols":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_10

    aget-object v0, p0, v2

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 538
    sget-object v0, Lcom/android/org/conscrypt/SSLParametersImpl;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-object v0

    .line 541
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 542
    .local v0, "newProtocols":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    array-length v1, p0

    :goto_16
    if-ge v2, v1, :cond_26

    aget-object v3, p0, v2

    .line 543
    .local v3, "protocol":Ljava/lang/String;
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_23

    .line 544
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 542
    .end local v3    # "protocol":Ljava/lang/String;
    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 547
    :cond_26
    sget-object v1, Lcom/android/org/conscrypt/SSLParametersImpl;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method

.method private static blacklist findFirstPSKKeyManager([Ljavax/net/ssl/KeyManager;)Lcom/android/org/conscrypt/PSKKeyManager;
    .registers 5
    .param p0, "kms"    # [Ljavax/net/ssl/KeyManager;

    .line 679
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_19

    aget-object v2, p0, v1

    .line 680
    .local v2, "km":Ljavax/net/ssl/KeyManager;
    instance-of v3, v2, Lcom/android/org/conscrypt/PSKKeyManager;

    if-eqz v3, :cond_e

    .line 681
    move-object v0, v2

    check-cast v0, Lcom/android/org/conscrypt/PSKKeyManager;

    return-object v0

    .line 682
    :cond_e
    if-eqz v2, :cond_16

    .line 684
    :try_start_10
    invoke-static {v2}, Lcom/android/org/conscrypt/DuckTypedPSKKeyManager;->getInstance(Ljava/lang/Object;)Lcom/android/org/conscrypt/DuckTypedPSKKeyManager;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/NoSuchMethodException; {:try_start_10 .. :try_end_14} :catch_15

    return-object v0

    .line 685
    :catch_15
    move-exception v3

    .line 679
    .end local v2    # "km":Ljavax/net/ssl/KeyManager;
    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 690
    :cond_19
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist findFirstSpake2PlusKeyManager([Ljavax/net/ssl/KeyManager;)Lcom/android/org/conscrypt/Spake2PlusKeyManager;
    .registers 5
    .param p0, "kms"    # [Ljavax/net/ssl/KeyManager;

    .line 697
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    aget-object v2, p0, v1

    .line 698
    .local v2, "km":Ljavax/net/ssl/KeyManager;
    instance-of v3, v2, Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    if-eqz v3, :cond_e

    .line 699
    move-object v0, v2

    check-cast v0, Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    return-object v0

    .line 697
    .end local v2    # "km":Ljavax/net/ssl/KeyManager;
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 702
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist findFirstSpake2PlusTrustManager([Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/Spake2PlusTrustManager;
    .registers 5
    .param p0, "tms"    # [Ljavax/net/ssl/TrustManager;

    .line 755
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    aget-object v2, p0, v1

    .line 756
    .local v2, "tm":Ljavax/net/ssl/TrustManager;
    instance-of v3, v2, Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    if-eqz v3, :cond_e

    .line 757
    move-object v0, v2

    check-cast v0, Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    return-object v0

    .line 755
    .end local v2    # "tm":Ljavax/net/ssl/TrustManager;
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 760
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist findFirstX509KeyManager([Ljavax/net/ssl/KeyManager;)Ljavax/net/ssl/X509KeyManager;
    .registers 5
    .param p0, "kms"    # [Ljavax/net/ssl/KeyManager;

    .line 666
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    aget-object v2, p0, v1

    .line 667
    .local v2, "km":Ljavax/net/ssl/KeyManager;
    instance-of v3, v2, Ljavax/net/ssl/X509KeyManager;

    if-eqz v3, :cond_e

    .line 668
    move-object v0, v2

    check-cast v0, Ljavax/net/ssl/X509KeyManager;

    return-object v0

    .line 666
    .end local v2    # "km":Ljavax/net/ssl/KeyManager;
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 671
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist findFirstX509TrustManager([Ljavax/net/ssl/TrustManager;)Ljavax/net/ssl/X509TrustManager;
    .registers 5
    .param p0, "tms"    # [Ljavax/net/ssl/TrustManager;

    .line 743
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    aget-object v2, p0, v1

    .line 744
    .local v2, "tm":Ljavax/net/ssl/TrustManager;
    instance-of v3, v2, Ljavax/net/ssl/X509TrustManager;

    if-eqz v3, :cond_e

    .line 745
    move-object v0, v2

    check-cast v0, Ljavax/net/ssl/X509TrustManager;

    return-object v0

    .line 743
    .end local v2    # "tm":Ljavax/net/ssl/TrustManager;
    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 748
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method static greylist getDefault()Lcom/android/org/conscrypt/SSLParametersImpl;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 275
    sget-object v0, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 276
    .local v0, "result":Lcom/android/org/conscrypt/SSLParametersImpl;
    if-nez v0, :cond_1a

    .line 278
    new-instance v1, Lcom/android/org/conscrypt/SSLParametersImpl;

    new-instance v5, Lcom/android/org/conscrypt/ClientSessionContext;

    invoke-direct {v5}, Lcom/android/org/conscrypt/ClientSessionContext;-><init>()V

    new-instance v6, Lcom/android/org/conscrypt/ServerSessionContext;

    invoke-direct {v6}, Lcom/android/org/conscrypt/ServerSessionContext;-><init>()V

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/android/org/conscrypt/SSLParametersImpl;-><init>([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;[Ljava/lang/String;)V

    move-object v0, v1

    sput-object v1, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultParameters:Lcom/android/org/conscrypt/SSLParametersImpl;

    .line 285
    :cond_1a
    invoke-virtual {v0}, Lcom/android/org/conscrypt/SSLParametersImpl;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/org/conscrypt/SSLParametersImpl;

    return-object v1
.end method

.method private static blacklist getDefaultCipherSuites(ZZZ)[Ljava/lang/String;
    .registers 6
    .param p0, "x509CipherSuitesNeeded"    # Z
    .param p1, "pskCipherSuitesNeeded"    # Z
    .param p2, "spake2PlusCipherSuitesNeeded"    # Z

    .line 800
    const-string v0, "TLS_EMPTY_RENEGOTIATION_INFO_SCSV"

    if-eqz p0, :cond_26

    .line 802
    if-eqz p1, :cond_17

    .line 809
    sget-object v1, Lcom/android/org/conscrypt/NativeCrypto;->DEFAULT_PSK_CIPHER_SUITES:[Ljava/lang/String;

    sget-object v2, Lcom/android/org/conscrypt/NativeCrypto;->DEFAULT_X509_CIPHER_SUITES:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/SSLUtils;->concat([[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 815
    :cond_17
    sget-object v1, Lcom/android/org/conscrypt/NativeCrypto;->DEFAULT_X509_CIPHER_SUITES:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/SSLUtils;->concat([[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 819
    :cond_26
    if-eqz p1, :cond_37

    .line 821
    sget-object v1, Lcom/android/org/conscrypt/NativeCrypto;->DEFAULT_PSK_CIPHER_SUITES:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/SSLUtils;->concat([[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 826
    :cond_37
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getDefaultX509KeyManager()Ljavax/net/ssl/X509KeyManager;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 634
    sget-object v0, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultX509KeyManager:Ljavax/net/ssl/X509KeyManager;

    .line 635
    .local v0, "result":Ljavax/net/ssl/X509KeyManager;
    if-nez v0, :cond_b

    .line 637
    invoke-static {}, Lcom/android/org/conscrypt/SSLParametersImpl;->createDefaultX509KeyManager()Ljavax/net/ssl/X509KeyManager;

    move-result-object v1

    move-object v0, v1

    sput-object v1, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultX509KeyManager:Ljavax/net/ssl/X509KeyManager;

    .line 639
    :cond_b
    return-object v0
.end method

.method static greylist getDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 710
    sget-object v0, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 711
    .local v0, "result":Ljavax/net/ssl/X509TrustManager;
    if-nez v0, :cond_b

    .line 713
    invoke-static {}, Lcom/android/org/conscrypt/SSLParametersImpl;->createDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;

    move-result-object v1

    move-object v0, v1

    sput-object v1, Lcom/android/org/conscrypt/SSLParametersImpl;->defaultX509TrustManager:Ljavax/net/ssl/X509TrustManager;

    .line 715
    :cond_b
    return-object v0
.end method

.method private blacklist getNetworkSecurityPolicyMethod(Ljavax/net/ssl/X509TrustManager;)Ljava/lang/reflect/Method;
    .registers 6
    .param p1, "tm"    # Ljavax/net/ssl/X509TrustManager;

    .line 263
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 264
    return-object v0

    .line 267
    :cond_4
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getNetworkSecurityPolicy"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_11} :catch_12

    return-object v0

    .line 268
    :catch_12
    move-exception v1

    .line 269
    .local v1, "ignored":Ljava/lang/NoSuchMethodException;
    return-object v0
.end method

.method private blacklist isSniEnabledByDefault()Z
    .registers 5

    .line 571
    const-string v0, "true"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "jsse.enableSNIExtension"

    invoke-static {v2, v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 572
    .local v2, "enableSNI":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 573
    return v1

    .line 574
    :cond_10
    const-string v0, "false"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 575
    const/4 v0, 0x0

    return v0

    .line 577
    :cond_1a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "Can only set \"jsse.enableSNIExtension\" to \"true\" or \"false\""

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/org/conscrypt/SSLParametersImpl;
    throw v0
    :try_end_22
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_22} :catch_22

    .line 580
    .end local v2    # "enableSNI":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/org/conscrypt/SSLParametersImpl;
    :catch_22
    move-exception v0

    .line 581
    .local v0, "e":Ljava/lang/SecurityException;
    return v1
.end method


# virtual methods
.method protected whitelist test-api clone()Ljava/lang/Object;
    .registers 3

    .line 617
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 618
    :catch_5
    move-exception v0

    .line 619
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method blacklist cloneWithSpake()Lcom/android/org/conscrypt/SSLParametersImpl;
    .registers 10

    .line 629
    new-instance v0, Lcom/android/org/conscrypt/SSLParametersImpl;

    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    iget-object v6, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusTrustManager:Lcom/android/org/conscrypt/Spake2PlusTrustManager;

    iget-object v7, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v8, p0

    invoke-direct/range {v0 .. v8}, Lcom/android/org/conscrypt/SSLParametersImpl;-><init>(Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;Ljavax/net/ssl/X509KeyManager;Lcom/android/org/conscrypt/PSKKeyManager;Ljavax/net/ssl/X509TrustManager;Lcom/android/org/conscrypt/Spake2PlusTrustManager;Lcom/android/org/conscrypt/Spake2PlusKeyManager;Lcom/android/org/conscrypt/SSLParametersImpl;)V

    return-object v0
.end method

.method blacklist cloneWithTrustManager(Ljavax/net/ssl/X509TrustManager;)Lcom/android/org/conscrypt/SSLParametersImpl;
    .registers 11
    .param p1, "newTrustManager"    # Ljavax/net/ssl/X509TrustManager;

    .line 624
    new-instance v0, Lcom/android/org/conscrypt/SSLParametersImpl;

    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    iget-object v3, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    iget-object v4, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v8, p0

    move-object v5, p1

    .end local p1    # "newTrustManager":Ljavax/net/ssl/X509TrustManager;
    .local v5, "newTrustManager":Ljavax/net/ssl/X509TrustManager;
    invoke-direct/range {v0 .. v8}, Lcom/android/org/conscrypt/SSLParametersImpl;-><init>(Lcom/android/org/conscrypt/ClientSessionContext;Lcom/android/org/conscrypt/ServerSessionContext;Ljavax/net/ssl/X509KeyManager;Lcom/android/org/conscrypt/PSKKeyManager;Ljavax/net/ssl/X509TrustManager;Lcom/android/org/conscrypt/Spake2PlusTrustManager;Lcom/android/org/conscrypt/Spake2PlusKeyManager;Lcom/android/org/conscrypt/SSLParametersImpl;)V

    return-object v0
.end method

.method blacklist getAlgorithmConstraints()Ljava/security/AlgorithmConstraints;
    .registers 2

    .line 787
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->algorithmConstraints:Ljava/security/AlgorithmConstraints;

    return-object v0
.end method

.method blacklist getApplicationProtocolSelector()Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;
    .registers 2

    .line 414
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocolSelector:Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

    return-object v0
.end method

.method blacklist getApplicationProtocols()[Ljava/lang/String;
    .registers 2

    .line 399
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    invoke-static {v0}, Lcom/android/org/conscrypt/SSLUtils;->decodeProtocols([B)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method blacklist getClientSessionContext()Lcom/android/org/conscrypt/ClientSessionContext;
    .registers 2

    .line 299
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    return-object v0
.end method

.method blacklist getEnableSessionCreation()Z
    .registers 2

    .line 479
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    return v0
.end method

.method blacklist getEnabledCipherSuites()[Ljava/lang/String;
    .registers 3

    .line 343
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "TLSv1.3"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 344
    sget-object v0, Lcom/android/org/conscrypt/NativeCrypto;->SUPPORTED_TLS_1_3_CIPHER_SUITES:[Ljava/lang/String;

    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    filled-new-array {v0, v1}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/SSLUtils;->concat([[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 347
    :cond_1b
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method blacklist getEnabledProtocols()[Ljava/lang/String;
    .registers 2

    .line 366
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method blacklist getEndpointIdentificationAlgorithm()Ljava/lang/String;
    .registers 2

    .line 764
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->endpointIdentificationAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method blacklist getNeedClientAuth()Z
    .registers 2

    .line 446
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    return v0
.end method

.method blacklist getOCSPResponse()[B
    .registers 2

    .line 528
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ocspResponse:[B

    return-object v0
.end method

.method blacklist getPSKKeyManager()Lcom/android/org/conscrypt/PSKKeyManager;
    .registers 2

    .line 321
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->pskKeyManager:Lcom/android/org/conscrypt/PSKKeyManager;

    return-object v0
.end method

.method blacklist getSNIMatchers()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljavax/net/ssl/SNIMatcher;",
            ">;"
        }
    .end annotation

    .line 776
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->sniMatchers:Ljava/util/Collection;

    if-nez v0, :cond_6

    .line 777
    const/4 v0, 0x0

    return-object v0

    .line 779
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->sniMatchers:Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method blacklist getServerSessionContext()Lcom/android/org/conscrypt/ServerSessionContext;
    .registers 2

    .line 306
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    return-object v0
.end method

.method blacklist getSessionContext()Lcom/android/org/conscrypt/AbstractSessionContext;
    .registers 2

    .line 292
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->clientSessionContext:Lcom/android/org/conscrypt/ClientSessionContext;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->serverSessionContext:Lcom/android/org/conscrypt/ServerSessionContext;

    :goto_9
    return-object v0
.end method

.method blacklist getSpake2PlusKeyManager()Lcom/android/org/conscrypt/Spake2PlusKeyManager;
    .registers 2

    .line 328
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    return-object v0
.end method

.method blacklist getUseCipherSuitesOrder()Z
    .registers 2

    .line 772
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useCipherSuitesOrder:Z

    return v0
.end method

.method blacklist getUseClientMode()Z
    .registers 2

    .line 429
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    return v0
.end method

.method blacklist getUseSni()Z
    .registers 2

    .line 503
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSni:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSni:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_f

    :cond_b
    invoke-direct {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->isSniEnabledByDefault()Z

    move-result v0

    :goto_f
    return v0
.end method

.method blacklist getWantClientAuth()Z
    .registers 2

    .line 463
    iget-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    return v0
.end method

.method blacklist getX509KeyManager()Ljavax/net/ssl/X509KeyManager;
    .registers 2

    .line 313
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509KeyManager:Ljavax/net/ssl/X509KeyManager;

    return-object v0
.end method

.method greylist-max-r getX509TrustManager()Ljavax/net/ssl/X509TrustManager;
    .registers 2

    .line 336
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    return-object v0
.end method

.method blacklist initSpake()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 256
    :try_start_0
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->getSessionContext()Lcom/android/org/conscrypt/AbstractSessionContext;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/org/conscrypt/AbstractSessionContext;->initSpake(Lcom/android/org/conscrypt/SSLParametersImpl;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_9

    .line 259
    nop

    .line 260
    return-void

    .line 257
    :catch_9
    move-exception v0

    .line 258
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/security/KeyManagementException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Spake initialization failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/security/KeyManagementException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method blacklist isCTVerificationEnabled(Ljava/lang/String;)Z
    .registers 5
    .param p1, "hostname"    # Ljava/lang/String;

    .line 835
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 836
    return v0

    .line 840
    :cond_4
    iget-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ctVerificationEnabled:Z

    if-eqz v1, :cond_a

    .line 841
    const/4 v0, 0x1

    return v0

    .line 847
    :cond_a
    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicy:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_26

    .line 849
    :try_start_e
    iget-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->getNetworkSecurityPolicy:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->x509TrustManager:Ljavax/net/ssl/X509TrustManager;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 850
    .local v0, "objPolicy":Ljava/lang/Object;
    instance-of v1, v0, Lcom/android/org/conscrypt/NetworkSecurityPolicy;

    if-eqz v1, :cond_24

    .line 851
    move-object v1, v0

    check-cast v1, Lcom/android/org/conscrypt/NetworkSecurityPolicy;

    .line 852
    .local v1, "policy":Lcom/android/org/conscrypt/NetworkSecurityPolicy;
    invoke-interface {v1, p1}, Lcom/android/org/conscrypt/NetworkSecurityPolicy;->isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z

    move-result v2
    :try_end_23
    .catch Ljava/lang/IllegalAccessException; {:try_start_e .. :try_end_23} :catch_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_23} :catch_25
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_e .. :try_end_23} :catch_25

    return v2

    .line 856
    .end local v0    # "objPolicy":Ljava/lang/Object;
    .end local v1    # "policy":Lcom/android/org/conscrypt/NetworkSecurityPolicy;
    :cond_24
    goto :goto_26

    .line 854
    :catch_25
    move-exception v0

    .line 860
    :cond_26
    :goto_26
    invoke-static {}, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->getDefault()Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;

    move-result-object v0

    .line 861
    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z

    move-result v0

    .line 860
    return v0
.end method

.method blacklist isSpake()Z
    .registers 2

    .line 865
    iget-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->spake2PlusKeyManager:Lcom/android/org/conscrypt/Spake2PlusKeyManager;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method blacklist setAlgorithmConstraints(Ljava/security/AlgorithmConstraints;)V
    .registers 2
    .param p1, "algorithmConstraints"    # Ljava/security/AlgorithmConstraints;

    .line 791
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->algorithmConstraints:Ljava/security/AlgorithmConstraints;

    .line 792
    return-void
.end method

.method blacklist setApplicationProtocolSelector(Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;)V
    .registers 2
    .param p1, "applicationProtocolSelector"    # Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

    .line 407
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocolSelector:Lcom/android/org/conscrypt/ApplicationProtocolSelectorAdapter;

    .line 408
    return-void
.end method

.method blacklist setApplicationProtocols([Ljava/lang/String;)V
    .registers 3
    .param p1, "protocols"    # [Ljava/lang/String;

    .line 395
    invoke-static {p1}, Lcom/android/org/conscrypt/SSLUtils;->encodeProtocols([Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->applicationProtocols:[B

    .line 396
    return-void
.end method

.method blacklist setCTVerificationEnabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 510
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ctVerificationEnabled:Z

    .line 511
    return-void
.end method

.method blacklist setEchConfigList([B)V
    .registers 2
    .param p1, "echConfigList"    # [B

    .line 487
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->echConfigList:[B

    .line 488
    return-void
.end method

.method blacklist setEnableSessionCreation(Z)V
    .registers 2
    .param p1, "flag"    # Z

    .line 471
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enable_session_creation:Z

    .line 472
    return-void
.end method

.method blacklist setEnabledCipherSuites([Ljava/lang/String;)V
    .registers 3
    .param p1, "cipherSuites"    # [Ljava/lang/String;

    .line 357
    sget-object v0, Lcom/android/org/conscrypt/NativeCrypto;->SUPPORTED_TLS_1_3_CIPHER_SUITES_SET:Ljava/util/Set;

    .line 358
    invoke-static {p1, v0}, Lcom/android/org/conscrypt/SSLParametersImpl;->filterFromCipherSuites([Ljava/lang/String;Ljava/util/Set;)[Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->checkEnabledCipherSuites([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledCipherSuites:[Ljava/lang/String;

    .line 360
    return-void
.end method

.method greylist-max-r setEnabledProtocols([Ljava/lang/String;)V
    .registers 7
    .param p1, "protocols"    # [Ljava/lang/String;

    .line 374
    if-eqz p1, :cond_42

    .line 376
    invoke-virtual {p0}, Lcom/android/org/conscrypt/SSLParametersImpl;->isSpake()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 377
    return-void

    .line 379
    :cond_9
    nop

    .line 380
    invoke-static {}, Lcom/android/org/conscrypt/Platform;->isTlsV1Filtered()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_15

    .line 381
    new-array v0, v2, [Ljava/lang/String;

    goto :goto_25

    .line 382
    :cond_15
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "SSLv3"

    aput-object v3, v0, v2

    const-string v3, "TLSv1"

    aput-object v3, v0, v1

    const/4 v3, 0x2

    const-string v4, "TLSv1.1"

    aput-object v4, v0, v3

    .line 380
    :goto_25
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/org/conscrypt/SSLParametersImpl;->filterFromProtocols([Ljava/lang/String;Ljava/util/List;)[Ljava/lang/String;

    move-result-object v0

    .line 387
    .local v0, "filteredProtocols":[Ljava/lang/String;
    array-length v3, p1

    array-length v4, v0

    if-eq v3, v4, :cond_32

    goto :goto_33

    :cond_32
    move v1, v2

    :goto_33
    iput-boolean v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->isEnabledProtocolsFiltered:Z

    .line 388
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->checkEnabledProtocols([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    .line 389
    return-void

    .line 375
    .end local v0    # "filteredProtocols":[Ljava/lang/String;
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "protocols == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist setEndpointIdentificationAlgorithm(Ljava/lang/String;)V
    .registers 2
    .param p1, "endpointIdentificationAlgorithm"    # Ljava/lang/String;

    .line 768
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->endpointIdentificationAlgorithm:Ljava/lang/String;

    .line 769
    return-void
.end method

.method blacklist setNeedClientAuth(Z)V
    .registers 3
    .param p1, "need"    # Z

    .line 436
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    .line 438
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    .line 439
    return-void
.end method

.method blacklist setOCSPResponse([B)V
    .registers 2
    .param p1, "response"    # [B

    .line 524
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->ocspResponse:[B

    .line 525
    return-void
.end method

.method blacklist setSCTExtension([B)V
    .registers 2
    .param p1, "extension"    # [B

    .line 517
    iput-object p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->sctExtension:[B

    .line 518
    return-void
.end method

.method blacklist setSNIMatchers(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljavax/net/ssl/SNIMatcher;",
            ">;)V"
        }
    .end annotation

    .line 783
    .local p1, "sniMatchers":Ljava/util/Collection;, "Ljava/util/Collection<Ljavax/net/ssl/SNIMatcher;>;"
    if-eqz p1, :cond_8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->sniMatchers:Ljava/util/Collection;

    .line 784
    return-void
.end method

.method blacklist setUseCipherSuitesOrder(Z)V
    .registers 2
    .param p1, "useCipherSuitesOrder"    # Z

    .line 795
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useCipherSuitesOrder:Z

    .line 796
    return-void
.end method

.method blacklist setUseClientMode(Z)V
    .registers 2
    .param p1, "mode"    # Z

    .line 421
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->client_mode:Z

    .line 422
    return-void
.end method

.method blacklist setUseSessionTickets(Z)V
    .registers 2
    .param p1, "useSessionTickets"    # Z

    .line 483
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSessionTickets:Z

    .line 484
    return-void
.end method

.method blacklist setUseSni(Z)V
    .registers 3
    .param p1, "flag"    # Z

    .line 495
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->useSni:Ljava/lang/Boolean;

    .line 496
    return-void
.end method

.method blacklist setWantClientAuth(Z)V
    .registers 3
    .param p1, "want"    # Z

    .line 453
    iput-boolean p1, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->want_client_auth:Z

    .line 455
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/org/conscrypt/SSLParametersImpl;->need_client_auth:Z

    .line 456
    return-void
.end method
