.class public Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
.super Ljava/lang/Object;
.source "OpenSslMlDsaPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field private static final whitelist serialVersionUID:J = 0x64c7113d078e42dL


# instance fields
.field private transient blacklist algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

.field private blacklist raw:[B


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

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 52
    .local v0, "encoded":[B
    const-string v1, "raw"

    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 55
    invoke-static {v0, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 58
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    .line 59
    iput-object p2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 60
    return-void

    .line 56
    :cond_1e
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid key of length "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 53
    :cond_38
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([BLcom/android/org/conscrypt/MlDsaAlgorithm;)V
    .registers 6
    .param p1, "raw"    # [B
    .param p2, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1, p2}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 66
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    .line 67
    iput-object p2, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 68
    return-void

    .line 64
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid key of length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getAlgorithmFromRaw([B)Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 4
    .param p0, "raw"    # [B

    .line 40
    array-length v0, p0

    sget-object v1, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->publicKeySize()I

    move-result v1

    if-ne v0, v1, :cond_c

    .line 41
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    .line 43
    :cond_c
    array-length v0, p0

    sget-object v1, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->publicKeySize()I

    move-result v1

    if-ne v0, v1, :cond_18

    .line 44
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    .line 46
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid raw key of length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z
    .registers 4
    .param p0, "raw"    # [B
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 36
    array-length v0, p0

    invoke-virtual {p1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->publicKeySize()I

    move-result v1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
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

    .line 124
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 125
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getAlgorithmFromRaw([B)Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 126
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->isValid([BLcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 129
    return-void

    .line 127
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid key"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    if-eqz v0, :cond_1a

    .line 102
    if-ne p0, p1, :cond_8

    .line 103
    const/4 v0, 0x1

    return v0

    .line 105
    :cond_8
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    if-nez v0, :cond_e

    .line 106
    const/4 v0, 0x0

    return v0

    .line 108
    :cond_e
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    .line 112
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1

    .line 99
    .end local v0    # "that":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 72
    const-string v0, "ML-DSA"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getEncoded() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 3

    .line 81
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getFormat() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->algorithm:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    if-eqz v0, :cond_d

    .line 93
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 91
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 117
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    if-eqz v0, :cond_b

    .line 120
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->raw:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0

    .line 118
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
