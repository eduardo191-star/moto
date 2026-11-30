.class public abstract Lcom/android/wifi/x/org/bouncycastle/util/Arrays;
.super Ljava/lang/Object;
.source "Arrays.java"


# direct methods
.method public static areEqual([B[B)Z
    .registers 2

    .line 33
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method public static areEqual([C[C)Z
    .registers 2

    .line 59
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([C[C)Z

    move-result p0

    return p0
.end method

.method public static clone([B)[B
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 593
    :cond_4
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public static hashCode([B)I
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 380
    :cond_4
    array-length v0, p0

    add-int/lit8 v1, v0, 0x1

    :goto_7
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_11

    mul-int/lit16 v1, v1, 0x101

    .line 386
    aget-byte v2, p0, v0

    xor-int/2addr v1, v2

    goto :goto_7

    :cond_11
    return v1
.end method

.method public static hashCode([BII)I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    add-int/lit8 v0, p2, 0x1

    :goto_6
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_12

    mul-int/lit16 v0, v0, 0x101

    add-int v1, p1, p2

    .line 405
    aget-byte v1, p0, v1

    xor-int/2addr v0, v1

    goto :goto_6

    :cond_12
    return v0
.end method

.method public static hashCode([C)I
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 418
    :cond_4
    array-length v0, p0

    add-int/lit8 v1, v0, 0x1

    :goto_7
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_11

    mul-int/lit16 v1, v1, 0x101

    .line 424
    aget-char v2, p0, v0

    xor-int/2addr v1, v2

    goto :goto_7

    :cond_11
    return v1
.end method

.method public static prepend([BB)[B
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_9

    .line 999
    new-array p0, v1, [B

    aput-byte p1, p0, v0

    return-object p0

    .line 1002
    :cond_9
    array-length v2, p0

    add-int/lit8 v3, v2, 0x1

    .line 1003
    new-array v3, v3, [B

    .line 1004
    invoke-static {p0, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1005
    aput-byte p1, v3, v0

    return-object v3
.end method
