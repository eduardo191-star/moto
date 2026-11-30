.class public abstract Lcom/android/server/nearby/util/ArrayUtils;
.super Ljava/lang/Object;
.source "ArrayUtils.java"


# static fields
.field private static final HEX_UPPERCASE:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 25
    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/nearby/util/ArrayUtils;->HEX_UPPERCASE:[C

    return-void

    :array_a
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public static append(B[B)[B
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_9

    .line 63
    new-array p1, v1, [B

    aput-byte p0, p1, v0

    return-object p1

    .line 66
    :cond_9
    array-length v2, p1

    add-int/lit8 v3, v2, 0x1

    .line 67
    new-array v3, v3, [B

    .line 68
    aput-byte p0, v3, v0

    .line 69
    invoke-static {p1, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method

.method public static varargs concatByteArrays([[B)[B
    .registers 7

    .line 32
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_7

    .line 33
    new-array p0, v1, [B

    return-object p0

    :cond_7
    move v0, v1

    move v2, v0

    .line 38
    :goto_9
    array-length v3, p0

    if-ge v0, v3, :cond_13

    .line 39
    aget-object v3, p0, v0

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 43
    :cond_13
    aget-object v0, p0, v1

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 44
    aget-object v2, p0, v1

    array-length v2, v2

    const/4 v3, 0x1

    .line 45
    :goto_1d
    array-length v4, p0

    if-ge v3, v4, :cond_2b

    .line 46
    aget-object v4, p0, v3

    .line 47
    array-length v5, v4

    invoke-static {v4, v1, v0, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    array-length v4, v4

    add-int/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_2b
    return-object v0
.end method

.method public static intToByteArray(I)[B
    .registers 4

    shr-int/lit8 v0, p0, 0x8

    int-to-byte v0, v0

    int-to-byte p0, p0

    const/4 v1, 0x2

    .line 77
    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v0, v1, v2

    const/4 v0, 0x1

    aput-byte p0, v1, v0

    return-object v1
.end method

.method public static isEmpty([B)Z
    .registers 1

    if-eqz p0, :cond_8

    .line 57
    array-length p0, p0

    if-nez p0, :cond_6

    goto :goto_8

    :cond_6
    const/4 p0, 0x0

    return p0

    :cond_8
    :goto_8
    const/4 p0, 0x1

    return p0
.end method
