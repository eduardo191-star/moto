.class public Lcom/android/server/wifi/util/KeystoreWrapper;
.super Ljava/lang/Object;
.source "KeystoreWrapper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private generateAndPersistNewMacRandomizationSecret(ILjava/lang/String;)Ljavax/crypto/SecretKey;
    .registers 5

    .line 87
    :try_start_0
    const-string p0, "HmacSHA256"

    const-string v0, "AndroidKeyStore"

    invoke-static {p0, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object p0

    .line 89
    new-instance v0, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v1, 0x4

    invoke-direct {v0, p2, v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 92
    invoke-virtual {v0, p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUid(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object p1

    .line 89
    invoke-virtual {p0, p1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 94
    invoke-virtual {p0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0
    :try_end_1d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_1d} :catch_1e
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_1d} :catch_1e
    .catch Ljava/security/NoSuchProviderException; {:try_start_0 .. :try_end_1d} :catch_1e
    .catch Ljava/security/ProviderException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 97
    const-string p1, "KeystoreWrapper"

    const-string p2, "Failure in generateMacRandomizationSecret"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getHmacSHA256ForUid(ILjava/lang/String;)Ljavax/crypto/Mac;
    .registers 8

    .line 53
    const-string v0, "Failure in getHmacSHA256ForUid"

    const-string v1, "KeystoreWrapper"

    const-string v2, "Failed to generate secret for "

    const/4 v3, 0x0

    :try_start_7
    invoke-static {p1}, Landroid/security/keystore/AndroidKeyStoreProvider;->getKeyStoreForUid(I)Ljava/security/KeyStore;

    move-result-object v4

    .line 55
    invoke-virtual {v4, p2, v3}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v4

    if-nez v4, :cond_2b

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/util/KeystoreWrapper;->generateAndPersistNewMacRandomizationSecret(ILjava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object v4

    if-nez v4, :cond_2b

    .line 59
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :catch_27
    move-exception p0

    goto :goto_35

    :catch_29
    move-exception p0

    goto :goto_49

    .line 63
    :cond_2b
    const-string p0, "HmacSHA256"

    invoke-static {p0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object p0

    .line 64
    invoke-virtual {p0, v4}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V
    :try_end_34
    .catch Ljava/security/KeyStoreException; {:try_start_7 .. :try_end_34} :catch_29
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_34} :catch_29
    .catch Ljava/security/InvalidKeyException; {:try_start_7 .. :try_end_34} :catch_29
    .catch Ljava/security/UnrecoverableKeyException; {:try_start_7 .. :try_end_34} :catch_29
    .catch Ljava/security/NoSuchProviderException; {:try_start_7 .. :try_end_34} :catch_29
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_34} :catch_27

    return-object p0

    .line 71
    :goto_35
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_43

    instance-of p1, p0, Landroid/security/keystore/BackendBusyException;

    if-eqz p1, :cond_43

    .line 72
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3

    .line 75
    :cond_43
    const-string p1, "Unexpected exception caught in getHmacSHA256ForUid"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3

    .line 68
    :goto_49
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3
.end method
