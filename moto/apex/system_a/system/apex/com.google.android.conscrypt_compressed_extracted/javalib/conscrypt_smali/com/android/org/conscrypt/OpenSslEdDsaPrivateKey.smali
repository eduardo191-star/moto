.class public Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslEdDsaPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field static final blacklist ED25519_PRIVATE_KEY_SIZE_BYTES:I = 0x20

.field private static final blacklist pkcs8Preamble:[B

.field private static final whitelist serialVersionUID:J = -0x2b8606a5ecc54524L


# instance fields
.field private blacklist privateKeyBytes:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->pkcs8Preamble:[B

    return-void

    :array_a
    .array-data 1
        0x30t
        0x2et
        0x2t
        0x1t
        0x0t
        0x30t
        0x5t
        0x6t
        0x3t
        0x2bt
        0x65t
        0x70t
        0x4t
        0x22t
        0x4t
        0x20t
    .end array-data
.end method

.method public constructor blacklist <init>(Ljava/security/spec/EncodedKeySpec;)V
    .registers 6
    .param p1, "keySpec"    # Ljava/security/spec/EncodedKeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 48
    .local v0, "encoded":[B
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PKCS#8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 49
    sget-object v1, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->pkcs8Preamble:[B

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    .line 50
    .local v1, "preamble":[B
    sget-object v2, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->pkcs8Preamble:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 53
    sget-object v2, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->pkcs8Preamble:[B

    array-length v2, v2

    array-length v3, v0

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    .line 54
    .end local v1    # "preamble":[B
    goto :goto_43

    .line 51
    .restart local v1    # "preamble":[B
    :cond_2d
    new-instance v2, Ljava/security/spec/InvalidKeySpecException;

    const-string v3, "Invalid EdDSA PKCS8 key preamble"

    invoke-direct {v2, v3}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 54
    .end local v1    # "preamble":[B
    :cond_35
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "raw"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    .line 55
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    .line 59
    :goto_43
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    array-length v1, v1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_4b

    .line 62
    return-void

    .line 60
    :cond_4b
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Invalid key size"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    :cond_53
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in PKCS#8 or raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([B)V
    .registers 4
    .param p1, "privateKeyBytes"    # [B

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_11

    .line 68
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    .line 69
    return-void

    .line 66
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 132
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 133
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    array-length v0, v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_b

    .line 136
    return-void

    .line 134
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api destroy()V
    .registers 3

    .line 104
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    if-eqz v0, :cond_d

    .line 105
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 106
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    .line 108
    :cond_d
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 117
    if-ne p0, p1, :cond_4

    .line 118
    const/4 v0, 0x1

    return v0

    .line 119
    :cond_4
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;

    if-nez v0, :cond_a

    .line 120
    const/4 v0, 0x0

    return v0

    .line 122
    :cond_a
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;

    .line 123
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 79
    const-string v0, "1.3.101.112"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    if-eqz v0, :cond_d

    .line 92
    sget-object v0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->pkcs8Preamble:[B

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0

    .line 90
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 2

    .line 84
    const-string v0, "PKCS#8"

    return-object v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    if-eqz v0, :cond_d

    .line 99
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 97
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public whitelist test-api isDestroyed()Z
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;->privateKeyBytes:[B

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
