.class public abstract Lcom/android/server/uwb/util/ArrayUtils;
.super Ljava/lang/Object;
.source "ArrayUtils.java"


# direct methods
.method public static indexOf([Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    .line 36
    :goto_5
    array-length v2, p0

    if-ge v1, v2, :cond_14

    .line 37
    aget-object v2, p0, v1

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    return v1

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_14
    return v0
.end method

.method public static isEmpty([B)Z
    .registers 1

    if-eqz p0, :cond_8

    .line 53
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

.method public static isEmpty([I)Z
    .registers 1

    if-eqz p0, :cond_8

    .line 46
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

.method public static toPrimitive(Ljava/util/List;)[B
    .registers 8

    .line 62
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 63
    new-array p0, v1, [B

    return-object p0

    .line 65
    :cond_a
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length v0, v0

    .line 66
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    mul-int/2addr v2, v0

    new-array v2, v2, [B

    move v3, v1

    .line 67
    :goto_19
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3c

    move v4, v1

    .line 68
    :goto_20
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    array-length v5, v5

    if-ge v4, v5, :cond_39

    mul-int v5, v3, v0

    add-int/2addr v5, v4

    .line 69
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    aget-byte v6, v6, v4

    aput-byte v6, v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_3c
    return-object v2
.end method
