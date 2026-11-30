.class final Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;
.super Lcom/android/server/nearby/com/google/common/hash/HashCode;
.source "HashCode.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/com/google/common/hash/HashCode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BytesHashCode"
.end annotation


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final bytes:[B


# direct methods
.method constructor <init>([B)V
    .registers 2

    .line 254
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/hash/HashCode;-><init>()V

    .line 255
    invoke-static {p1}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    return-void
.end method


# virtual methods
.method public asBytes()[B
    .registers 1

    .line 265
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public asInt()I
    .registers 6

    .line 270
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    array-length v1, v0

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_a

    move v1, v4

    goto :goto_b

    :cond_a
    move v1, v3

    :goto_b
    const-string v2, "HashCode#asInt() requires >= 4 bytes (it only has %s bytes)."

    array-length v0, v0

    invoke-static {v1, v2, v0}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkState(ZLjava/lang/String;I)V

    .line 274
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    aget-byte v0, p0, v3

    and-int/lit16 v0, v0, 0xff

    aget-byte v1, p0, v4

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public bits()I
    .registers 1

    .line 260
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x8

    return p0
.end method

.method equalsSameBits(Lcom/android/server/nearby/com/google/common/hash/HashCode;)Z
    .registers 8

    .line 312
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    array-length v0, v0

    invoke-virtual {p1}, Lcom/android/server/nearby/com/google/common/hash/HashCode;->getBytesInternal()[B

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    return v2

    :cond_c
    const/4 v0, 0x1

    move v3, v0

    move v1, v2

    .line 317
    :goto_f
    iget-object v4, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    array-length v5, v4

    if-ge v1, v5, :cond_25

    .line 318
    aget-byte v4, v4, v1

    invoke-virtual {p1}, Lcom/android/server/nearby/com/google/common/hash/HashCode;->getBytesInternal()[B

    move-result-object v5

    aget-byte v5, v5, v1

    if-ne v4, v5, :cond_20

    move v4, v0

    goto :goto_21

    :cond_20
    move v4, v2

    :goto_21
    and-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_25
    return v3
.end method

.method getBytesInternal()[B
    .registers 1

    .line 305
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/HashCode$BytesHashCode;->bytes:[B

    return-object p0
.end method
