.class public Lcom/android/server/nearby/presence/DataElementHeader;
.super Ljava/lang/Object;
.source "DataElementHeader.java"


# instance fields
.field private final mDataLength:I

.field private final mDataType:I

.field private final mVersion:I


# direct methods
.method constructor <init>(III)V
    .registers 8

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_9

    move v2, v1

    goto :goto_a

    :cond_9
    move v2, v0

    .line 71
    :goto_a
    const-string v3, "DataElementHeader is only supported in V1."

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p3, :cond_13

    move v2, v1

    goto :goto_14

    :cond_13
    move v2, v0

    .line 73
    :goto_14
    const-string v3, "Length should not be negative."

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/16 v2, 0x80

    if-ge p3, v2, :cond_1e

    move v0, v1

    .line 74
    :cond_1e
    const-string v1, "Data element should be equal or shorter than 128."

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 77
    iput p1, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mVersion:I

    .line 78
    iput p2, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataType:I

    .line 79
    iput p3, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataLength:I

    return-void
.end method

.method static convertLengthMultipleBytes(I)B
    .registers 4

    const/16 v0, 0x80

    const/4 v1, 0x1

    if-ge p0, v0, :cond_7

    move v0, v1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 207
    :goto_8
    const-string v2, "Data element should be equal or shorter than 128."

    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 209
    invoke-static {v1}, Lcom/android/server/nearby/presence/DataElementHeader;->convertTag(Z)B

    move-result v0

    and-int/lit8 p0, p0, 0x7f

    or-int/2addr p0, v0

    int-to-byte p0, p0

    return p0
.end method

.method static convertLengthSingleByte(I)I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p0, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    .line 167
    :goto_7
    const-string v3, "Length should not be negative."

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/16 v2, 0x8

    if-ge p0, v2, :cond_11

    move v0, v1

    .line 168
    :cond_11
    const-string v1, "In single Data Element header, length should be shorter than 8."

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    shl-int/lit8 p0, p0, 0x4

    and-int/lit8 p0, p0, 0x70

    return p0
.end method

.method static convertTag(Z)B
    .registers 1

    .line 0
    if-eqz p0, :cond_5

    const/16 p0, 0x80

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    int-to-byte p0, p0

    return p0
.end method

.method static convertTypeMultipleBytes(I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 217
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-lez p0, :cond_14

    and-int/lit8 v1, p0, 0x7f

    int-to-byte v1, v1

    shr-int/lit8 p0, p0, 0x7

    .line 221
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 224
    :cond_14
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 225
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_1c
    const/4 v2, 0x1

    add-int/lit8 v3, p0, -0x1

    if-ge v1, v3, :cond_3b

    .line 228
    invoke-static {v2}, Lcom/android/server/nearby/presence/DataElementHeader;->convertTag(Z)B

    move-result v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Byte;

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    or-int/2addr v2, v3

    int-to-byte v2, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_3b
    return-object v0
.end method

.method static convertTypeSingleByte(I)I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p0, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    .line 178
    :goto_7
    const-string v3, "Type should not be negative."

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/16 v2, 0x10

    if-ge p0, v2, :cond_11

    move v0, v1

    .line 179
    :cond_11
    const-string v1, "In single Data Element header, type should be smaller than 16."

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method static createMultipleBytesHeader(II)[B
    .registers 5

    .line 151
    invoke-static {p0}, Lcom/android/server/nearby/presence/DataElementHeader;->convertTypeMultipleBytes(I)Ljava/util/List;

    move-result-object p0

    .line 152
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 154
    invoke-static {p1}, Lcom/android/server/nearby/presence/DataElementHeader;->convertLengthMultipleBytes(I)B

    move-result p1

    aput-byte p1, v0, v2

    .line 156
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    add-int/lit8 v2, v1, 0x1

    int-to-byte p1, p1

    .line 157
    aput-byte p1, v0, v1

    move v1, v2

    goto :goto_17

    :cond_2e
    return-object v0
.end method

.method static createSingleByteHeader(II)B
    .registers 3

    const/4 v0, 0x0

    .line 143
    invoke-static {v0}, Lcom/android/server/nearby/presence/DataElementHeader;->convertTag(Z)B

    move-result v0

    .line 144
    invoke-static {p1}, Lcom/android/server/nearby/presence/DataElementHeader;->convertLengthSingleByte(I)I

    move-result p1

    or-int/2addr p1, v0

    .line 145
    invoke-static {p0}, Lcom/android/server/nearby/presence/DataElementHeader;->convertTypeSingleByte(I)I

    move-result p0

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method public static fromBytes(I[B)Lcom/android/server/nearby/presence/DataElementHeader;
    .registers 6

    .line 114
    const-string v0, "Data parsed in for DataElement should not be null."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 116
    array-length v0, p1

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 120
    :cond_a
    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_30

    .line 121
    aget-byte p0, p1, v2

    invoke-static {p0}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result p0

    if-nez p0, :cond_29

    .line 124
    new-instance p0, Lcom/android/server/nearby/presence/DataElementHeader;

    aget-byte v0, p1, v2

    .line 125
    invoke-static {v0}, Lcom/android/server/nearby/presence/DataElementHeader;->getTypeSingleByte(B)I

    move-result v0

    aget-byte p1, p1, v2

    invoke-static {p1}, Lcom/android/server/nearby/presence/DataElementHeader;->getLengthSingleByte(B)I

    move-result p1

    invoke-direct {p0, v1, v0, p1}, Lcom/android/server/nearby/presence/DataElementHeader;-><init>(III)V

    return-object p0

    .line 122
    :cond_29
    const-string p0, "The header is not complete."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 131
    :cond_30
    aget-byte v0, p1, v2

    invoke-static {v0}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result v0

    if-eqz v0, :cond_57

    array-length v0, p1

    sub-int/2addr v0, v1

    aget-byte v0, p1, v0

    invoke-static {v0}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result v0

    if-nez v0, :cond_57

    .line 135
    new-instance v0, Lcom/android/server/nearby/presence/DataElementHeader;

    array-length v3, p1

    .line 136
    invoke-static {p1, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/nearby/presence/DataElementHeader;->getTypeMultipleBytes([B)I

    move-result v1

    aget-byte p1, p1, v2

    .line 137
    invoke-static {p1}, Lcom/android/server/nearby/presence/DataElementHeader;->getHeaderValue(B)I

    move-result p1

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/nearby/presence/DataElementHeader;-><init>(III)V

    return-object v0

    .line 132
    :cond_57
    const-string p0, "The header format is wrong."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static getHeaderValue(B)I
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0x7f

    return p0
.end method

.method static getLengthSingleByte(B)I
    .registers 3

    .line 189
    invoke-static {p0}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Cannot apply this method for the extending header."

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    and-int/lit8 p0, p0, 0x70

    shr-int/lit8 p0, p0, 0x4

    return p0
.end method

.method static getTypeMultipleBytes([B)I
    .registers 5

    .line 240
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_11

    shl-int/lit8 v2, v2, 0x7

    .line 242
    aget-byte v3, p0, v1

    invoke-static {v3}, Lcom/android/server/nearby/presence/DataElementHeader;->getHeaderValue(B)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    return v2
.end method

.method static getTypeSingleByte(B)I
    .registers 3

    .line 198
    invoke-static {p0}, Lcom/android/server/nearby/presence/DataElementHeader;->isExtending(B)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Cannot apply this method for the extending header."

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method static isExtending(B)Z
    .registers 1

    .line 0
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getDataLength()I
    .registers 1

    .line 94
    iget p0, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataLength:I

    return p0
.end method

.method public getDataType()I
    .registers 1

    .line 87
    iget p0, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataType:I

    return p0
.end method

.method public toBytes()[B
    .registers 6

    .line 99
    iget v0, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mVersion:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    const-string v3, "DataElementHeader is only supported in V1."

    invoke-static {v0, v3}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 102
    iget v0, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataType:I

    const/16 v3, 0x10

    if-ge v0, v3, :cond_23

    iget v3, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataLength:I

    const/16 v4, 0x8

    if-ge v3, v4, :cond_23

    .line 104
    invoke-static {v0, v3}, Lcom/android/server/nearby/presence/DataElementHeader;->createSingleByteHeader(II)B

    move-result p0

    new-array v0, v2, [B

    aput-byte p0, v0, v1

    return-object v0

    .line 107
    :cond_23
    iget p0, p0, Lcom/android/server/nearby/presence/DataElementHeader;->mDataLength:I

    invoke-static {v0, p0}, Lcom/android/server/nearby/presence/DataElementHeader;->createMultipleBytesHeader(II)[B

    move-result-object p0

    return-object p0
.end method
