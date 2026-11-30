.class public Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;
.super Ljava/lang/Object;
.source "OpenSslEdDsaPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field static final blacklist ED25519_PUBLIC_KEY_SIZE_BYTES:I = 0x20

.field private static final blacklist X509_PREAMBLE:[B

.field private static final whitelist serialVersionUID:J = 0x64c7113d078e42dL


# instance fields
.field private final blacklist publicKeyBytes:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 32
    const/16 v0, 0xc

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->X509_PREAMBLE:[B

    return-void

    :array_a
    .array-data 1
        0x30t
        0x2at
        0x30t
        0x5t
        0x6t
        0x3t
        0x2bt
        0x65t
        0x70t
        0x3t
        0x21t
        0x0t
    .end array-data
.end method

.method public constructor blacklist <init>(Ljava/security/spec/EncodedKeySpec;)V
    .registers 7
    .param p1, "keySpec"    # Ljava/security/spec/EncodedKeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 46
    .local v0, "encoded":[B
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X.509"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Invalid key size"

    const/16 v3, 0x20

    if-eqz v1, :cond_3e

    .line 47
    sget-object v1, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->X509_PREAMBLE:[B

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/ArrayUtils;->startsWith([B[B)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 50
    sget-object v1, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->X509_PREAMBLE:[B

    array-length v1, v1

    add-int/2addr v1, v3

    .line 51
    .local v1, "totalLength":I
    array-length v3, v0

    if-lt v3, v1, :cond_30

    .line 54
    sget-object v2, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->X509_PREAMBLE:[B

    array-length v2, v2

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    .line 55
    .end local v1    # "totalLength":I
    goto :goto_4f

    .line 52
    .restart local v1    # "totalLength":I
    :cond_30
    new-instance v3, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {v3, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 48
    .end local v1    # "totalLength":I
    :cond_36
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Invalid format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 55
    :cond_3e
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v4, "raw"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 56
    array-length v1, v0

    if-ne v1, v3, :cond_50

    .line 59
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    .line 63
    :goto_4f
    return-void

    .line 57
    :cond_50
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    :cond_56
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in X.509 or raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([B)V
    .registers 4
    .param p1, "coordinateBytes"    # [B

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_11

    .line 69
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    .line 70
    return-void

    .line 67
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

    .line 129
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 130
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    array-length v0, v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_b

    .line 133
    return-void

    .line 131
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 106
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    if-eqz v0, :cond_1a

    .line 110
    if-ne p0, p1, :cond_8

    .line 111
    const/4 v0, 0x1

    return v0

    .line 113
    :cond_8
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;

    if-nez v0, :cond_e

    .line 114
    const/4 v0, 0x0

    return v0

    .line 116
    :cond_e
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;

    .line 117
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1

    .line 107
    .end local v0    # "that":Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 80
    const-string v0, "1.3.101.112"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    if-eqz v0, :cond_d

    .line 94
    sget-object v0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->X509_PREAMBLE:[B

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    invoke-static {v0, v1}, Lcom/android/org/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0

    .line 91
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 2

    .line 85
    const-string v0, "X.509"

    return-object v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 98
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    if-eqz v0, :cond_d

    .line 101
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 99
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    if-eqz v0, :cond_b

    .line 125
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;->publicKeyBytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0

    .line 123
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
