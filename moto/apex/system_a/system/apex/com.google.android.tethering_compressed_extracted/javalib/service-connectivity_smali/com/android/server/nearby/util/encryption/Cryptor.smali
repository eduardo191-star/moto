.class public abstract Lcom/android/server/nearby/util/encryption/Cryptor;
.super Ljava/lang/Object;
.source "Cryptor.java"


# static fields
.field public static final NP_HKDF_SALT:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    const-string v0, "Google Nearby"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/util/encryption/Cryptor;->NP_HKDF_SALT:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeHkdf(Ljava/lang/String;[B[B[BI)[B
    .registers 9

    .line 180
    invoke-static {p0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Ljavax/crypto/Mac;->getMacLength()I

    move-result v1

    mul-int/lit16 v1, v1, 0xff

    if-gt p4, v1, :cond_5c

    if-eqz p2, :cond_1b

    .line 184
    array-length v1, p2

    if-nez v1, :cond_12

    goto :goto_1b

    .line 190
    :cond_12
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v1, p2, p0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    goto :goto_29

    .line 188
    :cond_1b
    :goto_1b
    new-instance p2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v0}, Ljavax/crypto/Mac;->getMacLength()I

    move-result v1

    new-array v1, v1, [B

    invoke-direct {p2, v1, p0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, p2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 192
    :goto_29
    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    .line 193
    new-array p2, p4, [B

    .line 196
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v1, p1, p0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    const/4 p0, 0x0

    .line 197
    new-array p1, p0, [B

    const/4 v1, 0x1

    move v2, p0

    .line 199
    :goto_3c
    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->update([B)V

    .line 200
    invoke-virtual {v0, p3}, Ljavax/crypto/Mac;->update([B)V

    int-to-byte p1, v1

    .line 201
    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->update(B)V

    .line 202
    invoke-virtual {v0}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object p1

    .line 203
    array-length v3, p1

    add-int/2addr v3, v2

    if-ge v3, p4, :cond_57

    .line 204
    array-length v3, p1

    invoke-static {p1, p0, p2, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 205
    array-length v3, p1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    :cond_57
    sub-int/2addr p4, v2

    .line 208
    invoke-static {p1, p0, p2, v2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2

    .line 182
    :cond_5c
    new-instance p0, Ljava/security/GeneralSecurityException;

    const-string p1, "size too large"

    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static generateHmac(Ljava/lang/String;[B[B)[B
    .registers 4

    .line 217
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v0, p2, p0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/nearby/com/google/common/hash/Hashing;->hmacSha256(Ljava/security/Key;)Lcom/android/server/nearby/com/google/common/hash/HashFunction;

    move-result-object p0

    .line 218
    invoke-interface {p0, p1}, Lcom/android/server/nearby/com/google/common/hash/HashFunction;->hashBytes([B)Lcom/android/server/nearby/com/google/common/hash/HashCode;

    move-result-object p0

    .line 219
    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/hash/HashCode;->asBytes()[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract decrypt([B[B[B)[B
.end method

.method public abstract encrypt([B[B[B)[B
.end method

.method public abstract getSignatureLength()I
.end method

.method public abstract verify([B[B[B)Z
.end method
