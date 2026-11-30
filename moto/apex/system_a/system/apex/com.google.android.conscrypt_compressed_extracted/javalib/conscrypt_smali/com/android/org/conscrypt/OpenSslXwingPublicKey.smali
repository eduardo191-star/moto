.class public Lcom/android/org/conscrypt/OpenSslXwingPublicKey;
.super Ljava/lang/Object;
.source "OpenSslXwingPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field static final blacklist PUBLIC_KEY_SIZE_BYTES:I = 0x4c0

.field private static final whitelist serialVersionUID:J = 0x1L


# instance fields
.field private final blacklist raw:[B


# direct methods
.method public constructor blacklist <init>(Ljava/security/spec/EncodedKeySpec;)V
    .registers 5
    .param p1, "keySpec"    # Ljava/security/spec/EncodedKeySpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 38
    .local v0, "encoded":[B
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "raw"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 39
    array-length v1, v0

    const/16 v2, 0x4c0

    if-ne v1, v2, :cond_1b

    .line 42
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    .line 46
    return-void

    .line 40
    :cond_1b
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Invalid key size"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 44
    :cond_23
    new-instance v1, Ljava/security/spec/InvalidKeySpecException;

    const-string v2, "Encoding must be in raw format"

    invoke-direct {v1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor blacklist <init>([B)V
    .registers 4
    .param p1, "raw"    # [B

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    array-length v0, p1

    const/16 v1, 0x4c0

    if-ne v0, v1, :cond_11

    .line 52
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    .line 53
    return-void

    .line 50
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 4
    .param p1, "in"    # Ljava/io/ObjectInputStream;

    .line 102
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "serialization not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private whitelist writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 4
    .param p1, "out"    # Ljava/io/ObjectOutputStream;

    .line 106
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "serialization not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 79
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_1a

    .line 83
    if-ne p0, p1, :cond_8

    .line 84
    const/4 v0, 0x1

    return v0

    .line 86
    :cond_8
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;

    if-nez v0, :cond_e

    .line 87
    const/4 v0, 0x0

    return v0

    .line 89
    :cond_e
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;

    .line 90
    .local v0, "that":Lcom/android/org/conscrypt/OpenSslXwingPublicKey;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    iget-object v2, v0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1

    .line 80
    .end local v0    # "that":Lcom/android/org/conscrypt/OpenSslXwingPublicKey;
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getAlgorithm()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, "XWING"

    return-object v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getEncoded() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getFormat()Ljava/lang/String;
    .registers 3

    .line 62
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "getFormat() not yet supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getRaw()[B
    .registers 3

    .line 71
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_d

    .line 74
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 72
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 95
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_b

    .line 98
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->raw:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0

    .line 96
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
