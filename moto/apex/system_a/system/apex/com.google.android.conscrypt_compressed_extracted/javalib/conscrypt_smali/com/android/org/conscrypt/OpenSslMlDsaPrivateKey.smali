.class public Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslMlDsaPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field private static final whitelist serialVersionUID:J = 0x3bacc385e8e106a3L


# instance fields
.field private transient blacklist algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

.field private blacklist seed:[B


# direct methods
.method public constructor blacklist <init>(Ljava/security/spec/EncodedKeySpec;Lcom/android/org/conscrypt/MlDsaAlgorithm;)V
    .registers 7
    .param p1, "keySpec"    # Ljava/security/spec/EncodedKeySpec;
    .param p2, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 79
    .local v0, "rawKey":[B
    const-string v1, "raw"

    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 82
    array-length v1, v0

    const/16 v2, 0x20

    const-string v3, "Invalid key"

    if-ne v1, v2, :cond_2f

    .line 85
    invoke-static {v0, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->encodeSeed([BLcom/android/org/conscrypt/MlDsaAlgorithm;)[B

    move-result-object v1

    .line 86
    .local v1, "encodedSeed":[B
    invoke-static {v1, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 89
    iput-object p2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 90
    iput-object v1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    .line 91
    return-void

    .line 87
    :cond_29
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 83
    .end local v1    # "encodedSeed":[B
    :cond_2f
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {v1, v3}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 80
    :cond_35
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([BLcom/android/org/conscrypt/MlDsaAlgorithm;)V
    .registers 6
    .param p1, "seed"    # [B
    .param p2, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    invoke-static {p1, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->encodeSeed([BLcom/android/org/conscrypt/MlDsaAlgorithm;)[B

    move-result-object v0

    .line 95
    .local v0, "encodedSeed":[B
    invoke-static {v0, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 98
    iput-object p2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 99
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    .line 100
    return-void

    .line 96
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid key"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist encodeSeed([BLcom/android/org/conscrypt/MlDsaAlgorithm;)[B
    .registers 5
    .param p0, "unencodedSeed"    # [B
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 63
    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1b

    .line 66
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    if-ne p1, v0, :cond_10

    .line 67
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 70
    :cond_10
    const/16 v0, 0x21

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 71
    .local v0, "encodedSeed":[B
    const/16 v2, 0x57

    aput-byte v2, v0, v1

    .line 72
    return-object v0

    .line 64
    .end local v0    # "encodedSeed":[B
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid seed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getAlgorithmFromEncodedSeed([B)Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 4
    .param p0, "encodedSeed"    # [B

    .line 53
    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_8

    .line 54
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    .line 56
    :cond_8
    array-length v0, p0

    const/16 v2, 0x21

    if-ne v0, v2, :cond_16

    aget-byte v0, p0, v1

    const/16 v1, 0x57

    if-ne v0, v1, :cond_16

    .line 57
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    .line 59
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid encoded seed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z
    .registers 7
    .param p0, "encodedSeed"    # [B
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 43
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    const/4 v1, 0x1

    const/16 v2, 0x20

    const/4 v3, 0x0

    if-ne p1, v0, :cond_e

    .line 44
    array-length v0, p0

    if-ne v0, v2, :cond_c

    goto :goto_d

    :cond_c
    move v1, v3

    :goto_d
    return v1

    .line 46
    :cond_e
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    if-ne p1, v0, :cond_20

    .line 47
    array-length v0, p0

    const/16 v4, 0x21

    if-ne v0, v4, :cond_1e

    aget-byte v0, p0, v2

    const/16 v2, 0x57

    if-ne v0, v2, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v3

    :goto_1f
    return v1

    .line 49
    :cond_20
    return v3
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 4
    .param p1, "stream"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 161
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 162
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getAlgorithmFromEncodedSeed([B)Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 163
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 166
    return-void

    .line 164
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid key"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api destroy()V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    if-eqz v0, :cond_d

    .line 132
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 133
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    .line 135
    :cond_d
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 144
    if-ne p0, p1, :cond_4

    .line 145
    const/4 v0, 0x1

    return v0

    .line 147
    :cond_4
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    if-nez v0, :cond_a

    .line 148
    const/4 v0, 0x0

    return v0

    .line 150
    :cond_a
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    .line 152
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 104
    const-string v0, "ML-DSA"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 118
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getEncoded() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 3

    .line 113
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getFormat() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0
.end method

.method blacklist getSeed()[B
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    if-eqz v0, :cond_d

    .line 126
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    return-object v0

    .line 123
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 157
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public whitelist test-api isDestroyed()Z
    .registers 2

    .line 139
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->seed:[B

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
