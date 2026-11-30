.class public abstract Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;
.super Ljava/security/KeyFactorySpi;
.source "OpenSslMlDsaKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory$MlDsa87;,
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory$MlDsa65;,
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory$MlDsa;
    }
.end annotation


# instance fields
.field private final blacklist algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;


# direct methods
.method private constructor blacklist <init>(Lcom/android/org/conscrypt/MlDsaAlgorithm;)V
    .registers 2
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 39
    invoke-direct {p0}, Ljava/security/KeyFactorySpi;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 41
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/org/conscrypt/MlDsaAlgorithm;Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;-><init>(Lcom/android/org/conscrypt/MlDsaAlgorithm;)V

    return-void
.end method

.method private blacklist makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;
    .registers 8
    .param p1, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/security/spec/KeySpec;",
            ">([B",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 148
    .local p2, "keySpecClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x1

    :try_start_1
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, [B

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 149
    .local v0, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<TT;>;"
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/spec/KeySpec;

    .line 150
    .local v1, "instance":Ljava/security/spec/KeySpec;, "TT;"
    move-object v2, v1

    check-cast v2, Ljava/security/spec/EncodedKeySpec;

    .line 151
    .local v2, "spec":Ljava/security/spec/EncodedKeySpec;
    invoke-virtual {v2}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v3

    const-string v4, "raw"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 154
    return-object v1

    .line 152
    :cond_26
    new-instance v3, Ljava/security/spec/InvalidKeySpecException;

    const-string v4, "EncodedKeySpec class must be raw format"

    invoke-direct {v3, v4}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;
    .end local p1    # "bytes":[B
    .end local p2    # "keySpecClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    throw v3
    :try_end_2e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_2e} :catch_2e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_2e} :catch_2e
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_2e} :catch_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_2e} :catch_2e

    .line 155
    .end local v0    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<TT;>;"
    .end local v1    # "instance":Ljava/security/spec/KeySpec;, "TT;"
    .end local v2    # "spec":Ljava/security/spec/EncodedKeySpec;
    .restart local p0    # "this":Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;
    .restart local p1    # "bytes":[B
    .restart local p2    # "keySpecClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :catch_2e
    move-exception v0

    .line 157
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t process KeySpec class "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 158
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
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

    .line 96
    if-eqz p1, :cond_32

    .line 99
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_11

    .line 100
    new-instance v0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    move-object v1, p1

    check-cast v1, Ljava/security/spec/EncodedKeySpec;

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;-><init>(Ljava/security/spec/EncodedKeySpec;Lcom/android/org/conscrypt/MlDsaAlgorithm;)V

    return-object v0

    .line 102
    :cond_11
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently only EncodedKeySpec is supported; was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 103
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

    .line 97
    :cond_32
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

    .line 84
    if-eqz p1, :cond_32

    .line 87
    instance-of v0, p1, Ljava/security/spec/EncodedKeySpec;

    if-eqz v0, :cond_11

    .line 88
    new-instance v0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    move-object v1, p1

    check-cast v1, Ljava/security/spec/EncodedKeySpec;

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;-><init>(Ljava/security/spec/EncodedKeySpec;Lcom/android/org/conscrypt/MlDsaAlgorithm;)V

    return-object v0

    .line 90
    :cond_11
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently only EncodedKeySpec is supported; was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 91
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

    .line 85
    :cond_32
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

    .line 109
    .local p2, "keySpec":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    if-eqz p1, :cond_c3

    .line 112
    if-eqz p2, :cond_bb

    .line 115
    invoke-interface {p1}, Ljava/security/Key;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ML-DSA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 118
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    const-string v1, "Key algorithm mismatch"

    if-eqz v0, :cond_4b

    .line 119
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    .line 120
    .local v0, "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 123
    const-class v1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_3d

    .line 126
    const-class v1, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 127
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getRaw()[B

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object v1

    return-object v1

    .line 126
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    :cond_3c
    goto :goto_83

    .line 124
    .restart local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    :cond_3d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "X509EncodedKeySpec is currently not supported"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 121
    :cond_45
    new-instance v2, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {v2, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 129
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    :cond_4b
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    if-eqz v0, :cond_83

    .line 130
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    .line 131
    .local v0, "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 134
    const-class v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_75

    .line 137
    const-class v1, Ljava/security/spec/EncodedKeySpec;

    invoke-virtual {v1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_84

    .line 138
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getSeed()[B

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;->makeRawKeySpec([BLjava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object v1

    return-object v1

    .line 135
    :cond_75
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "PKCS8EncodedKeySpec is currently not supported"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 132
    :cond_7d
    new-instance v2, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {v2, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 129
    .end local v0    # "conscryptKey":Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
    :cond_83
    :goto_83
    nop

    .line 141
    :cond_84
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported key type and key spec combination; key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 142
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

    .line 116
    :cond_b3
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "Key must be an ML-DSA key"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 113
    :cond_bb
    new-instance v0, Ljava/security/spec/InvalidKeySpecException;

    const-string v1, "keySpec == null"

    invoke-direct {v0, v1}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_c3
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

    .line 164
    if-eqz p1, :cond_14

    .line 167
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    if-nez v0, :cond_13

    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    if-eqz v0, :cond_b

    goto :goto_13

    .line 170
    :cond_b
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "Key must be OpenSslMlDsaPublicKey or OpenSslMlDsaPrivateKey"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :cond_13
    :goto_13
    return-object p1

    .line 165
    :cond_14
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "key == null"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method abstract blacklist supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z
.end method
