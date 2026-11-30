.class public Lcom/android/server/nearby/presence/EncryptionInfo;
.super Ljava/lang/Object;
.source "EncryptionInfo.java"


# instance fields
.field private final mEncodingScheme:I

.field private final mSalt:[B


# direct methods
.method public constructor <init>([B)V
    .registers 6

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x11

    if-ne v0, v3, :cond_c

    move v0, v2

    goto :goto_d

    :cond_c
    move v0, v1

    :goto_d
    invoke-static {v0}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 57
    aget-byte v0, p1, v1

    and-int/lit8 v0, v0, 0x78

    shr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/android/server/nearby/presence/EncryptionInfo;->mEncodingScheme:I

    .line 58
    invoke-direct {p0, v0}, Lcom/android/server/nearby/presence/EncryptionInfo;->isValidEncodingScheme(I)Z

    move-result v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 59
    invoke-static {p1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/nearby/presence/EncryptionInfo;->mSalt:[B

    return-void
.end method

.method private isValidEncodingScheme(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_7

    if-ne p1, p0, :cond_6

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :cond_7
    :goto_7
    return p0
.end method

.method public static toByte(I[B)[B
    .registers 5

    .line 80
    invoke-static {p1}, Lcom/android/server/nearby/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 83
    :cond_8
    array-length v0, p1

    const/16 v2, 0x10

    if-eq v0, v2, :cond_e

    return-object v1

    :cond_e
    shl-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, 0x78

    int-to-byte p0, p0

    .line 88
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/ArrayUtils;->append(B[B)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getEncodingScheme()I
    .registers 1

    .line 68
    iget p0, p0, Lcom/android/server/nearby/presence/EncryptionInfo;->mEncodingScheme:I

    return p0
.end method

.method public getSalt()[B
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/android/server/nearby/presence/EncryptionInfo;->mSalt:[B

    return-object p0
.end method
