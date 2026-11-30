.class public final Lcom/android/org/conscrypt/OpenSslSlhDsaKeyFactory;
.super Ljava/security/KeyFactorySpi;
.source "OpenSslSlhDsaKeyFactory.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/security/KeyFactorySpi;-><init>()V

    return-void
.end method


# virtual methods
.method protected whitelist test-api engineGeneratePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;
    .registers 5
    .param p1, "keySpec"    # Ljava/security/spec/KeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 51
    if-eqz p1, :cond_30

    .line 54
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_f

    .line 55
    new-instance v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    move-object v1, p1

    check-cast v1, Ljava/security/spec/EncodedKeySpec;

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;-><init>(Ljava/security/spec/EncodedKeySpec;)V

    return-object v0

    .line 57
    :cond_f
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently only EncodedKeySpec is supported; was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_30
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "keySpec == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineGeneratePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;
    .registers 5
    .param p1, "keySpec"    # Ljava/security/spec/KeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 39
    if-eqz p1, :cond_30

    .line 42
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_f

    .line 43
    new-instance v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    move-object v1, p1

    check-cast v1, Ljava/security/spec/EncodedKeySpec;

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;-><init>(Ljava/security/spec/EncodedKeySpec;)V

    return-object v0

    .line 45
    :cond_f
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently only EncodedKeySpec is supported; was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 40
    :cond_30
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "keySpec == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineGetKeySpec(Ljava/security/Key;Ljava/lang/Class;)Ljava/security/spec/KeySpec;
    .registers 6
    .param p1, "key"    # Ljava/security/Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/security/spec/KeySpec;",
            ">(",
            "Ljava/security/Key;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 64
    .local p2, "keySpec":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    if-eqz p1, :cond_8d

    .line 67
    if-eqz p2, :cond_85

    .line 70
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    if-eqz v0, :cond_2d

    .line 71
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    .line 72
    .local v0, "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;
    const-class v1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 75
    const-class v1, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 76
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;->getRaw()[B

    move-result-object v1

    invoke-static {v1, p2}, Lcom/android/org/conscrypt/KeySpecUtil;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object v1

    return-object v1

    .line 75
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;
    :cond_24
    goto :goto_55

    .line 73
    .restart local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;
    :cond_25
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "X509EncodedKeySpec is currently not supported"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 78
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;
    :cond_2d
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    if-eqz v0, :cond_55

    .line 79
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 80
    .local v0, "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;
    const-class v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_4d

    .line 83
    const-class v1, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 84
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->getRaw()[B

    move-result-object v1

    invoke-static {v1, p2}, Lcom/android/org/conscrypt/KeySpecUtil;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object v1

    return-object v1

    .line 81
    :cond_4d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "PKCS8EncodedKeySpec is currently not supported"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 78
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;
    :cond_55
    :goto_55
    nop

    .line 87
    :cond_56
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported key type and key spec combination; key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 88
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", keySpec="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_85
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "keySpec == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_8d
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "key == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineTranslateKey(Ljava/security/Key;)Ljava/security/Key;
    .registers 4
    .param p1, "key"    # Ljava/security/Key;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 93
    if-eqz p1, :cond_14

    .line 96
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    if-nez v0, :cond_13

    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    if-eqz v0, :cond_b

    goto :goto_13

    .line 99
    :cond_b
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "Key must be OpenSslSlhDsaPublicKey or OpenSslSlhDsaPrivateKey"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_13
    :goto_13
    return-object p1

    .line 94
    :cond_14
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "key == null"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
