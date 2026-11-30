.class public abstract Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;
.super Ljava/lang/Object;
.source "ExtendedAdvertisementUtils.java"


# direct methods
.method public static constructHeader(I)B
    .registers 1

    .line 0
    shl-int/lit8 p0, p0, 0x5

    and-int/lit16 p0, p0, 0xe0

    int-to-byte p0, p0

    return p0
.end method

.method public static convertDataElementToBytes(Landroid/nearby/DataElement;)[B
    .registers 5

    .line 87
    invoke-virtual {p0}, Landroid/nearby/DataElement;->getKey()I

    move-result v0

    .line 88
    invoke-virtual {p0}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object p0

    .line 89
    new-instance v1, Lcom/android/server/nearby/presence/DataElementHeader;

    const/4 v2, 0x1

    array-length v3, p0

    invoke-direct {v1, v2, v0, v3}, Lcom/android/server/nearby/presence/DataElementHeader;-><init>(III)V

    .line 91
    invoke-virtual {v1}, Lcom/android/server/nearby/presence/DataElementHeader;->toBytes()[B

    move-result-object v0

    .line 93
    array-length v1, v0

    array-length v2, p0

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 94
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 95
    array-length v0, v0

    array-length v2, p0

    invoke-static {p0, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public static getDataElementHeader([BI)[B
    .registers 6

    .line 61
    array-length v0, p0

    const/4 v1, 0x0

    if-ge p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    move v0, v1

    :goto_7
    const-string v2, "Advertisement has no longer data left."

    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    :goto_11
    array-length v2, p0

    if-ge p1, v2, :cond_3e

    .line 65
    aget-byte v2, p0, p1

    .line 66
    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    invoke-static {v2}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result v2

    if-nez v2, :cond_3b

    .line 68
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    .line 69
    new-array p1, p0, [B

    :goto_29
    if-ge v1, p0, :cond_3a

    .line 71
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_3a
    return-object p1

    :cond_3b
    add-int/lit8 p1, p1, 0x1

    goto :goto_11

    .line 77
    :cond_3e
    const-string p0, "There is no end of the DataElement header."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getVersion([B)I
    .registers 3

    .line 52
    array-length v0, p0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_e

    const/4 v0, 0x0

    .line 55
    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xe0

    shr-int/lit8 p0, p0, 0x5

    and-int/lit8 p0, p0, 0x7

    return p0

    .line 53
    :cond_e
    const-string p0, "Advertisement must contain header"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
