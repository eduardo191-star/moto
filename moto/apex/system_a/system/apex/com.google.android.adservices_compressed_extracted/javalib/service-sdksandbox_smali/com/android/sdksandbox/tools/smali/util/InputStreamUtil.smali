.class public abstract Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;
.super Ljava/lang/Object;
.source "InputStreamUtil.java"


# direct methods
.method private static combineBuffers(Ljava/util/Queue;I)[B
    .registers 8

    .line 120
    invoke-interface {p0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 121
    new-array p0, v1, [B

    return-object p0

    .line 123
    :cond_a
    invoke-interface {p0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 124
    array-length v2, v0

    if-ne v2, p1, :cond_14

    return-object v0

    .line 127
    :cond_14
    array-length v2, v0

    sub-int v2, p1, v2

    .line 128
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    :goto_1b
    if-lez v2, :cond_2f

    .line 130
    invoke-interface {p0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 131
    array-length v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int v5, p1, v2

    .line 133
    invoke-static {v3, v1, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v2, v4

    goto :goto_1b

    :cond_2f
    return-object v0
.end method

.method public static read(Ljava/io/InputStream;[BII)I
    .registers 7

    if-ltz p2, :cond_1b

    if-ltz p3, :cond_1b

    add-int v0, p2, p3

    .line 249
    array-length v1, p1

    if-gt v0, v1, :cond_1b

    const/4 v0, 0x0

    :goto_a
    if-ge v0, p3, :cond_1a

    add-int v1, p2, v0

    sub-int v2, p3, v0

    .line 255
    invoke-virtual {p0, p1, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_18

    goto :goto_1a

    :cond_18
    add-int/2addr v0, v1

    goto :goto_a

    :cond_1a
    :goto_1a
    return v0

    .line 250
    :cond_1b
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "trying to read invalid offset/length range"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readFully(Ljava/io/InputStream;[B)V
    .registers 5

    const/4 v0, 0x0

    .line 215
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->read(Ljava/io/InputStream;[BII)I

    move-result p0

    .line 216
    array-length v0, p1

    if-ne p0, v0, :cond_a

    return-void

    .line 217
    :cond_a
    new-instance v0, Ljava/io/EOFException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reached end of stream after reading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " bytes; "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " bytes expected"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static saturatedMultiply(II)I
    .registers 4

    .line 0
    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    const-wide/32 p0, 0x7fffffff

    cmp-long p0, v0, p0

    if-lez p0, :cond_e

    const p0, 0x7fffffff

    return p0

    :cond_e
    const-wide/32 p0, -0x80000000

    cmp-long p0, v0, p0

    if-gez p0, :cond_18

    const/high16 p0, -0x80000000

    return p0

    :cond_18
    long-to-int p0, v0

    return p0
.end method

.method public static toByteArray(Ljava/io/InputStream;)[B
    .registers 11

    .line 70
    new-instance v0, Ljava/util/ArrayDeque;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    const/4 v1, 0x0

    .line 75
    invoke-static {v1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v2

    const/4 v3, 0x2

    mul-int/2addr v2, v3

    const/16 v4, 0x80

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v4, 0x2000

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v4, v1

    :goto_1b
    const/4 v5, -0x1

    const v6, 0x7ffffff7

    if-ge v4, v6, :cond_4a

    sub-int/2addr v6, v4

    .line 84
    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    new-array v7, v6, [B

    .line 85
    invoke-virtual {v0, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    move v8, v1

    :goto_2c
    if-ge v8, v6, :cond_3e

    sub-int v9, v6, v8

    .line 90
    invoke-virtual {p0, v7, v8, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    if-ne v9, v5, :cond_3b

    .line 92
    invoke-static {v0, v4}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->combineBuffers(Ljava/util/Queue;I)[B

    move-result-object p0

    return-object p0

    :cond_3b
    add-int/2addr v8, v9

    add-int/2addr v4, v9

    goto :goto_2c

    :cond_3e
    const/16 v5, 0x1000

    if-ge v2, v5, :cond_44

    const/4 v5, 0x4

    goto :goto_45

    :cond_44
    move v5, v3

    .line 83
    :goto_45
    invoke-static {v2, v5}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->saturatedMultiply(II)I

    move-result v2

    goto :goto_1b

    .line 100
    :cond_4a
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ne p0, v5, :cond_55

    .line 102
    invoke-static {v0, v6}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->combineBuffers(Ljava/util/Queue;I)[B

    move-result-object p0

    return-object p0

    .line 104
    :cond_55
    new-instance p0, Ljava/lang/OutOfMemoryError;

    const-string v0, "input is too large to fit in a byte array"

    invoke-direct {p0, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw p0
.end method
