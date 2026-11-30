.class public Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;
.super Ljava/lang/Object;
.source "OpenSslXwingPrivateKey.java"

# interfaces
.implements Ljava/security/PrivateKey;


# static fields
.field static final blacklist PRIVATE_KEY_SIZE_BYTES:I = 0x20

.field private static final whitelist serialVersionUID:J = 0x1L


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

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 39
    .local v0, "encoded":[B
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "raw"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 40
    array-length v1, v0

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1b

    .line 43
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    .line 47
    return-void

    .line 41
    :cond_1b
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Invalid key size"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 45
    :cond_23
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([B)V
    .registers 4
    .param p1, "raw"    # [B

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_11

    .line 53
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    .line 54
    return-void

    .line 51
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 4
    .param p1, "in"    # Ljava/io/ObjectInputStream;

    .line 109
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "serialization not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private whitelist writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 4
    .param p1, "out"    # Ljava/io/ObjectOutputStream;

    .line 113
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "serialization not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api destroy()V
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    if-eqz v0, :cond_d

    .line 81
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 82
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    .line 84
    :cond_d
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 93
    if-ne p0, p1, :cond_4

    .line 94
    const/4 v0, 0x1

    return v0

    .line 96
    :cond_4
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;

    if-nez v0, :cond_a

    .line 97
    const/4 v0, 0x0

    return v0

    .line 99
    :cond_a
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;

    .line 100
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    invoke-static {v1, v2}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v1

    return v1
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 58
    const-string v0, "XWING"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getEncoded() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getFormat() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    if-eqz v0, :cond_d

    .line 75
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 73
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public whitelist test-api isDestroyed()Z
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->raw:[B

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
