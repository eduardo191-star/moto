.class public abstract Lcom/android/x/uwb/com/google/common/primitives/Bytes;
.super Ljava/lang/Object;
.source "Bytes.java"


# direct methods
.method private static checkNoOverflow(J)I
    .registers 5

    long-to-int v0, p0

    int-to-long v1, v0

    cmp-long v1, p0, v1

    if-nez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    .line 177
    :goto_9
    const-string v2, "the total number of elements (%s) in the arrays must fit in an int"

    invoke-static {v1, v2, p0, p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;J)V

    return v0
.end method

.method public static varargs concat([[B)[B
    .registers 8

    .line 164
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_5
    if-ge v4, v0, :cond_f

    aget-object v5, p0, v4

    .line 165
    array-length v5, v5

    int-to-long v5, v5

    add-long/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 167
    :cond_f
    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/common/primitives/Bytes;->checkNoOverflow(J)I

    move-result v0

    new-array v0, v0, [B

    .line 169
    array-length v1, p0

    move v2, v3

    move v4, v2

    :goto_18
    if-ge v2, v1, :cond_25

    aget-object v5, p0, v2

    .line 170
    array-length v6, v5

    invoke-static {v5, v3, v0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 171
    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_25
    return-object v0
.end method
