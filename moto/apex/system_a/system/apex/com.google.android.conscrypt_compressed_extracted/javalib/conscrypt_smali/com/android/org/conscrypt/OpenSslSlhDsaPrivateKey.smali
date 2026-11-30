.class public Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslSlhDsaPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field static final blacklist PRIVATE_KEY_SIZE_BYTES:I = 0x40


# instance fields
.field private blacklist raw:[B


# direct methods
.method public constructor blacklist <init>(Ljava/security/spec/EncodedKeySpec;)V
    .registers 5
    .param p1, "keySpec"    # Ljava/security/spec/EncodedKeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 34
    .local v0, "encoded":[B
    const-string v1, "raw"

    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 35
    array-length v1, v0

    const/16 v2, 0x40

    if-ne v1, v2, :cond_1b

    .line 38
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    .line 42
    return-void

    .line 36
    :cond_1b
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Invalid key size"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 40
    :cond_23
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([B)V
    .registers 4
    .param p1, "raw"    # [B

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    array-length v0, p1

    const/16 v1, 0x40

    if-ne v0, v1, :cond_11

    .line 48
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    .line 49
    return-void

    .line 46
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api destroy()V
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-eqz v0, :cond_d

    .line 76
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 77
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    .line 79
    :cond_d
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 88
    if-ne p0, p1, :cond_4

    .line 89
    const/4 v0, 0x1

    return v0

    .line 91
    :cond_4
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    if-nez v0, :cond_a

    .line 92
    const/4 v0, 0x0

    return v0

    .line 94
    :cond_a
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 95
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 53
    const-string v0, "SLH-DSA-SHA2-128S"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getEncoded() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 3

    .line 58
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getFormat() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 67
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-eqz v0, :cond_d

    .line 70
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 68
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 100
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public whitelist test-api isDestroyed()Z
    .registers 2

    .line 83
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->raw:[B

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
