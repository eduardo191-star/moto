.class public Lcom/android/server/wifi/WifiKeyStore;
.super Ljava/lang/Object;
.source "WifiKeyStore.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mKeyStore:Ljava/security/KeyStore;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/security/KeyStore;Lcom/android/server/wifi/FrameworkFacade;)V
    .registers 5

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    .line 63
    iput-object p2, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    if-nez p2, :cond_11

    .line 65
    const-string p2, "WifiKeyStore"

    const-string v0, "Unable to retrieve keystore, all key operations will fail"

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :cond_11
    iput-object p1, p0, Lcom/android/server/wifi/WifiKeyStore;->mContext:Landroid/content/Context;

    .line 68
    iput-object p3, p0, Lcom/android/server/wifi/WifiKeyStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-void
.end method

.method private getSuiteBCipherFromCert(Ljava/security/cert/X509Certificate;)I
    .registers 7

    .line 411
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSigAlgOID()Ljava/lang/String;

    move-result-object v0

    .line 412
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiKeyStore"

    if-eqz v1, :cond_2f

    .line 413
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 414
    invoke-interface {v1}, Ljava/security/Principal;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 415
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Checking cert "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/security/Principal;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    :cond_2f
    const-string v1, "1.2.840.113549.1.1.12"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_63

    .line 430
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    instance-of v1, v1, Ljava/security/interfaces/RSAPublicKey;

    if-eqz v1, :cond_9c

    .line 431
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    check-cast p1, Ljava/security/interfaces/RSAPublicKey;

    .line 432
    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v1

    if-eqz v1, :cond_9c

    .line 433
    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->bitLength()I

    move-result v3

    const/16 p1, 0xc00

    if-lt v3, p1, :cond_9c

    .line 435
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_61

    .line 436
    const-string p0, "Found Suite-B RSA certificate"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_61
    const/4 p0, 0x1

    return p0

    .line 442
    :cond_63
    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 444
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    instance-of v1, v1, Ljava/security/interfaces/ECPublicKey;

    if-eqz v1, :cond_9c

    .line 445
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    check-cast p1, Ljava/security/interfaces/ECPublicKey;

    .line 446
    invoke-interface {p1}, Ljava/security/interfaces/ECPublicKey;->getParams()Ljava/security/spec/ECParameterSpec;

    move-result-object p1

    if-eqz p1, :cond_9c

    .line 447
    invoke-virtual {p1}, Ljava/security/spec/ECParameterSpec;->getOrder()Ljava/math/BigInteger;

    move-result-object v1

    if-eqz v1, :cond_9c

    .line 448
    invoke-virtual {p1}, Ljava/security/spec/ECParameterSpec;->getOrder()Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->bitLength()I

    move-result p1

    const/16 v1, 0x180

    if-lt p1, v1, :cond_9b

    .line 450
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_9a

    .line 451
    const-string p0, "Found Suite-B ECDSA certificate"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9a
    return v3

    :cond_9b
    move v3, p1

    .line 458
    :cond_9c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid certificate type for Suite-B: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " or insufficient bit length: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method private installKeys(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12

    .line 105
    iget-object v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateChain()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 107
    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1b

    .line 108
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientPrivateKey()Ljava/security/PrivateKey;

    move-result-object v1

    invoke-virtual {p0, p4, v1, v0}, Lcom/android/server/wifi/WifiKeyStore;->putUserPrivKeyAndCertsInKeyStore(Ljava/lang/String;Ljava/security/Key;[Ljava/security/cert/Certificate;)Z

    move-result v0

    if-nez v0, :cond_1b

    return v2

    .line 113
    :cond_1b
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 114
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    if-eqz p1, :cond_3f

    .line 120
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3f

    .line 121
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledCaCert()Z

    move-result v3

    if-eqz v3, :cond_3f

    if-eqz v0, :cond_3f

    .line 123
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 122
    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_3f
    if-eqz v0, :cond_86

    .line 127
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v4, v2

    .line 128
    :goto_47
    array-length v5, v0

    if-ge v4, v5, :cond_87

    .line 129
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 131
    invoke-interface {v1, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 132
    aget-object v6, v0, v4

    invoke-virtual {p0, v5, v6}, Lcom/android/server/wifi/WifiKeyStore;->putCaCertInKeyStore(Ljava/lang/String;Ljava/security/cert/Certificate;)Z

    move-result v6

    if-nez v6, :cond_80

    .line 134
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    .line 135
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    move p2, v2

    :goto_71
    if-ge p2, p1, :cond_7f

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 p2, p2, 0x1

    check-cast p3, Ljava/lang/String;

    .line 136
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    goto :goto_71

    :cond_7f
    return v2

    .line 140
    :cond_80
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_47

    :cond_86
    const/4 v3, 0x0

    .line 144
    :cond_87
    invoke-static {p4, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_98

    if-eqz p1, :cond_98

    .line 145
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledDeviceKeyAndCert()Z

    move-result p1

    if-eqz p1, :cond_98

    .line 147
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    .line 151
    :cond_98
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_ac

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 152
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    goto :goto_9c

    .line 155
    :cond_ac
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificate()Ljava/security/cert/X509Certificate;

    move-result-object p0

    if-eqz p0, :cond_b8

    .line 156
    invoke-virtual {p2, p4}, Landroid/net/wifi/WifiEnterpriseConfig;->setClientCertificateAlias(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->resetClientKeyEntry()V

    :cond_b8
    if-eqz v0, :cond_cc

    .line 162
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v3, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 161
    invoke-virtual {p2, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaCertificateAliases([Ljava/lang/String;)V

    .line 163
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->resetCaCertificate()V

    :cond_cc
    const/4 p0, 0x1

    return p0
.end method

.method private static needsKeyStore(Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 2

    .line 80
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    if-nez v0, :cond_1b

    .line 81
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAlias()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    .line 82
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method enableVerboseLogging(Z)V
    .registers 2

    .line 75
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public putCaCertInKeyStore(Ljava/lang/String;Ljava/security/cert/Certificate;)Z
    .registers 3

    .line 177
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V
    :try_end_5
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p0, 0x1

    return p0

    :catch_7
    move-exception p0

    .line 180
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to put CA certificate in keystore: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/security/KeyStoreException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiKeyStore"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public putUserPrivKeyAndCertsInKeyStore(Ljava/lang/String;Ljava/security/Key;[Ljava/security/cert/Certificate;)Z
    .registers 5

    .line 195
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Ljava/security/KeyStore;->setKeyEntry(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V
    :try_end_6
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_6} :catch_8

    const/4 p0, 0x1

    return p0

    :catch_8
    move-exception p0

    .line 198
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to put private key or certificate in keystore: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/security/KeyStoreException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiKeyStore"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public removeEntryFromKeyStore(Ljava/lang/String;)Z
    .registers 3

    .line 210
    iget-object v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-virtual {p0, p1}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/security/KeyStoreException; {:try_start_5 .. :try_end_a} :catch_c

    const/4 p0, 0x1

    return p0

    :catch_c
    const/4 p0, 0x0

    return p0
.end method

.method public removeKeys(Landroid/net/wifi/WifiEnterpriseConfig;Z)V
    .registers 8

    .line 226
    iget-object v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    const-string v0, "WifiKeyStore"

    if-nez p2, :cond_f

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledDeviceKeyAndCert()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 229
    :cond_f
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v1

    .line 231
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_25

    .line 232
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_22

    .line 233
    const-string v2, "removing client private key, user cert and CA cert)"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_22
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    :cond_25
    if-nez p2, :cond_2d

    .line 242
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAppInstalledCaCert()Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 243
    :cond_2d
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5e

    .line 244
    array-length p2, p1

    if-nez p2, :cond_37

    goto :goto_5e

    .line 248
    :cond_37
    array-length p2, p1

    const/4 v1, 0x0

    :goto_39
    if-ge v1, p2, :cond_5e

    aget-object v2, p1, v1

    .line 249
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 250
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiKeyStore;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_58

    .line 251
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "removing CA cert: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    :cond_58
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiKeyStore;->removeEntryFromKeyStore(Ljava/lang/String;)Z

    :cond_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_5e
    :goto_5e
    return-void
.end method

.method public updateNetworkKeys(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 14

    .line 268
    iget-object v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 275
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration;->getKeyIdForCredentials(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p2, :cond_1f

    .line 279
    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {v3}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 281
    invoke-virtual {p2, p2}, Landroid/net/wifi/WifiConfiguration;->getKeyIdForCredentials(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p2

    goto :goto_21

    :cond_1f
    move-object p2, v2

    move-object v3, p2

    .line 285
    :goto_21
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    const-string v5, "WifiKeyStore"

    const/4 v6, 0x0

    if-eqz v4, :cond_4a

    .line 288
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientKeyPairAliasInternal()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4b

    .line 290
    iget-object v7, p0, Lcom/android/server/wifi/WifiKeyStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v8, p0, Lcom/android/server/wifi/WifiKeyStore;->mContext:Landroid/content/Context;

    iget v9, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 291
    invoke-static {v9}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v9

    .line 290
    invoke-virtual {v7, v8, v9, v4}, Lcom/android/server/wifi/FrameworkFacade;->getWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_46

    .line 294
    const-string p0, "Unable to get key grant"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 297
    :cond_46
    invoke-virtual {v0, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setClientCertificateAlias(Ljava/lang/String;)V

    goto :goto_4b

    :cond_4a
    move-object v4, v2

    .line 301
    :cond_4b
    :goto_4b
    invoke-static {v0}, Lcom/android/server/wifi/WifiKeyStore;->needsKeyStore(Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_53

    return v8

    .line 306
    :cond_53
    :try_start_53
    invoke-direct {p0, v3, v0, p2, v1}, Lcom/android/server/wifi/WifiKeyStore;->installKeys(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_73

    .line 307
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": failed to install keys"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catch Ljava/lang/IllegalStateException; {:try_start_53 .. :try_end_6f} :catch_70

    return v6

    :catch_70
    move-exception p0

    goto/16 :goto_141

    :cond_73
    const/4 p2, 0x5

    .line 317
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p2

    if-eqz p2, :cond_140

    .line 319
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object p2

    .line 323
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_d0

    if-eqz p2, :cond_ca

    .line 324
    array-length v0, p2

    if-nez v0, :cond_8f

    goto :goto_ca

    .line 330
    :cond_8f
    array-length v0, p2

    move v7, v1

    move v3, v6

    :goto_92
    move v9, v7

    if-ge v3, v0, :cond_c8

    aget-object v7, p2, v3

    .line 333
    :try_start_97
    iget-object v10, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    invoke-virtual {v10, v7}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v7
    :try_end_9d
    .catch Ljava/security/KeyStoreException; {:try_start_97 .. :try_end_9d} :catch_9e

    goto :goto_a5

    :catch_9e
    move-exception v7

    .line 335
    const-string v10, "Failed to get Suite-B certificate"

    invoke-static {v5, v10, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v7, v2

    :goto_a5
    if-eqz v7, :cond_c2

    .line 337
    instance-of v10, v7, Ljava/security/cert/X509Certificate;

    if-nez v10, :cond_ac

    goto :goto_c2

    .line 343
    :cond_ac
    check-cast v7, Ljava/security/cert/X509Certificate;

    invoke-direct {p0, v7}, Lcom/android/server/wifi/WifiKeyStore;->getSuiteBCipherFromCert(Ljava/security/cert/X509Certificate;)I

    move-result v7

    if-gez v7, :cond_b5

    return v6

    :cond_b5
    if-eq v9, v1, :cond_bf

    if-eq v9, v7, :cond_bf

    .line 349
    const-string p0, "Incompatible CA certificates"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_bf
    add-int/lit8 v3, v3, 0x1

    goto :goto_92

    .line 338
    :cond_c2
    :goto_c2
    const-string p0, "Failed reading CA certificate for Suite-B"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_c8
    move v1, v7

    goto :goto_d0

    .line 325
    :cond_ca
    :goto_ca
    const-string p0, "No CA aliases in profile"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_d0
    :goto_d0
    if-eqz v4, :cond_fa

    .line 360
    :try_start_d2
    iget-object p2, p0, Lcom/android/server/wifi/WifiKeyStore;->mContext:Landroid/content/Context;

    invoke-static {p2, v4}, Landroid/security/KeyChain;->getCertificateChain(Landroid/content/Context;Ljava/lang/String;)[Ljava/security/cert/X509Certificate;

    move-result-object p2

    if-nez p2, :cond_f1

    .line 362
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "certificate chain is null for the requested keychain alias: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :catch_ef
    move-exception p2

    goto :goto_f4

    .line 366
    :cond_f1
    aget-object v2, p2, v6
    :try_end_f3
    .catch Landroid/security/KeyChainException; {:try_start_d2 .. :try_end_f3} :catch_ef
    .catch Ljava/lang/InterruptedException; {:try_start_d2 .. :try_end_f3} :catch_ef

    goto :goto_10d

    .line 368
    :goto_f4
    const-string v0, "Failed to get Suite-B client certificate from keychain"

    invoke-static {v5, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_10d

    .line 372
    :cond_fa
    :try_start_fa
    iget-object p2, p0, Lcom/android/server/wifi/WifiKeyStore;->mKeyStore:Ljava/security/KeyStore;

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 373
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v0

    .line 372
    invoke-virtual {p2, v0}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v2
    :try_end_106
    .catch Ljava/security/KeyStoreException; {:try_start_fa .. :try_end_106} :catch_107

    goto :goto_10d

    :catch_107
    move-exception p2

    .line 375
    const-string v0, "Failed to get Suite-B client certificate"

    invoke-static {v5, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_10d
    if-eqz v2, :cond_13a

    .line 378
    instance-of p2, v2, Ljava/security/cert/X509Certificate;

    if-nez p2, :cond_114

    goto :goto_13a

    .line 383
    :cond_114
    check-cast v2, Ljava/security/cert/X509Certificate;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiKeyStore;->getSuiteBCipherFromCert(Ljava/security/cert/X509Certificate;)I

    move-result p0

    if-gez p0, :cond_11d

    return v6

    :cond_11d
    if-eq p0, v1, :cond_12e

    .line 388
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 389
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p2

    if-eqz p2, :cond_128

    goto :goto_12e

    .line 394
    :cond_128
    const-string p0, "Client certificate for Suite-B is incompatible with the CA certificate"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_12e
    :goto_12e
    if-nez p0, :cond_132

    move p2, v8

    goto :goto_133

    :cond_132
    move p2, v6

    :goto_133
    if-ne p0, v8, :cond_136

    move v6, v8

    .line 390
    :cond_136
    invoke-virtual {p1, p2, v6}, Landroid/net/wifi/WifiConfiguration;->enableSuiteBCiphers(ZZ)V

    goto :goto_140

    .line 379
    :cond_13a
    :goto_13a
    const-string p0, "Failed reading client certificate for Suite-B"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_140
    :goto_140
    return v8

    .line 311
    :goto_141
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " invalid config for key installation: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6
.end method

.method public validateKeyChainAlias(Ljava/lang/String;I)Z
    .registers 6

    .line 469
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WifiKeyStore"

    if-eqz v0, :cond_f

    .line 470
    const-string p0, "Alias cannot be empty"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 474
    :cond_f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 475
    const-string p0, "Attempt to use a KeyChain key on pre-S device"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 479
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/WifiKeyStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiKeyStore;->mContext:Landroid/content/Context;

    .line 480
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 479
    invoke-virtual {v0, p0, p2, p1}, Lcom/android/server/wifi/FrameworkFacade;->hasWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
