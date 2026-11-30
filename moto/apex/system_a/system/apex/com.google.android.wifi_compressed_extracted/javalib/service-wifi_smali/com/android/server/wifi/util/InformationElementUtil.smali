.class public abstract Lcom/android/server/wifi/util/InformationElementUtil;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# direct methods
.method static bridge synthetic -$$Nest$smparseMaxNumberSpatialStreamsFromMcsMap(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/util/InformationElementUtil;->parseMaxNumberSpatialStreamsFromMcsMap(I)I

    move-result p0

    return p0
.end method

.method public static getHS2VendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$Vsa;
    .registers 7

    .line 249
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    invoke-direct {v0}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;-><init>()V

    if-eqz p0, :cond_35

    .line 251
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_35

    aget-object v3, p0, v2

    if-nez v3, :cond_10

    goto :goto_32

    .line 255
    :cond_10
    iget v4, v3, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v5, 0xdd

    if-ne v4, v5, :cond_32

    .line 257
    :try_start_16
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_19} :catch_1a

    goto :goto_32

    :catch_1a
    move-exception v3

    .line 259
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to parse Vendor Specific IE: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "InformationElementUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    :goto_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_35
    return-object v0
.end method

.method public static getRoamingConsortiumIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;
    .registers 7

    .line 227
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;

    invoke-direct {v0}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;-><init>()V

    if-eqz p0, :cond_32

    .line 229
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_32

    aget-object v3, p0, v2

    .line 230
    iget v4, v3, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v5, 0x6f

    if-ne v4, v5, :cond_2f

    .line 232
    :try_start_13
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->from(Landroid/net/wifi/ScanResult$InformationElement;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_16} :catch_17

    goto :goto_2f

    :catch_17
    move-exception v3

    .line 234
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to parse Roaming Consortium IE: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "InformationElementUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_32
    return-object v0
.end method

.method public static getVendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Ljava/util/List;
    .registers 7

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_3a

    .line 276
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_3a

    aget-object v3, p0, v2

    .line 277
    iget v4, v3, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v5, 0xdd

    if-ne v4, v5, :cond_37

    .line 279
    :try_start_13
    new-instance v4, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    invoke-direct {v4}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;-><init>()V

    .line 280
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->from(Landroid/net/wifi/ScanResult$InformationElement;)V

    .line 281
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_1e} :catch_1f

    goto :goto_37

    :catch_1f
    move-exception v3

    .line 283
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to parse Vendor Specific IE: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "InformationElementUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    :goto_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_3a
    return-object v0
.end method

.method private static isFragmentable(II)Z
    .registers 3

    .line 0
    const/16 v0, 0xff

    if-ne p0, v0, :cond_a

    const/16 p0, 0x6b

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static mcsMapToStreamMap(II)I
    .registers 2

    .line 0
    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0x2

    shr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public static parseInformationElements(Ljava/lang/String;)[Landroid/net/wifi/ScanResult$InformationElement;
    .registers 1

    if-nez p0, :cond_6

    const/4 p0, 0x0

    .line 143
    new-array p0, p0, [Landroid/net/wifi/ScanResult$InformationElement;

    return-object p0

    .line 145
    :cond_6
    invoke-static {p0}, Landroid/net/wifi/util/HexEncoding;->decode(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/InformationElementUtil;->parseInformationElements([B)[Landroid/net/wifi/ScanResult$InformationElement;

    move-result-object p0

    return-object p0
.end method

.method public static parseInformationElements([B)[Landroid/net/wifi/ScanResult$InformationElement;
    .registers 11

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 156
    new-array p0, v0, [Landroid/net/wifi/ScanResult$InformationElement;

    return-object p0

    .line 158
    :cond_6
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 160
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v3, v0

    .line 162
    :goto_16
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_91

    .line 164
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 165
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    const/16 v6, 0xff

    and-int/2addr v4, v6

    .line 167
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    and-int/2addr v7, v6

    .line 170
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    if-gt v7, v8, :cond_91

    if-nez v4, :cond_37

    if-eqz v3, :cond_37

    goto :goto_91

    :cond_37
    const/4 v8, 0x0

    if-nez v4, :cond_3d

    move v3, v5

    :cond_3b
    move v5, v0

    goto :goto_5f

    :cond_3d
    if-ne v4, v6, :cond_3b

    if-nez v7, :cond_42

    goto :goto_91

    .line 184
    :cond_42
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/2addr v5, v6

    .line 185
    invoke-static {v4, v5}, Lcom/android/server/wifi/util/InformationElementUtil;->isFragmentable(II)Z

    move-result v9

    if-eqz v9, :cond_5d

    if-ne v7, v6, :cond_5d

    .line 188
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 189
    new-instance v8, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;

    .line 192
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    const/16 v9, 0xf2

    invoke-direct {v8, p0, v6, v4, v9}, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;-><init>([BIII)V

    :cond_5d
    add-int/lit8 v7, v7, -0x1

    .line 199
    :goto_5f
    new-instance v6, Landroid/net/wifi/ScanResult$InformationElement;

    invoke-direct {v6}, Landroid/net/wifi/ScanResult$InformationElement;-><init>()V

    .line 200
    iput v4, v6, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    .line 201
    iput v5, v6, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    if-eqz v8, :cond_84

    .line 203
    iget v4, v8, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytesRead:I

    if-nez v4, :cond_6f

    goto :goto_91

    .line 208
    :cond_6f
    iget-object v4, v8, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytes:[B

    const/4 v5, 0x3

    array-length v7, v4

    invoke-static {v4, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    iput-object v4, v6, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 209
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    iget v5, v8, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytesRead:I

    add-int/2addr v4, v5

    .line 210
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_8d

    .line 212
    :cond_84
    new-array v4, v7, [B

    iput-object v4, v6, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 213
    iget-object v4, v6, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 215
    :goto_8d
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 217
    :cond_91
    :goto_91
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Landroid/net/wifi/ScanResult$InformationElement;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/wifi/ScanResult$InformationElement;

    return-object p0
.end method

.method private static parseMaxNumberSpatialStreamsFromMcsMap(I)I
    .registers 4

    const/16 v0, 0x8

    :goto_2
    const/4 v1, 0x1

    if-lt v0, v1, :cond_10

    .line 1550
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/InformationElementUtil;->mcsMapToStreamMap(II)I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_d

    return v0

    :cond_d
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_10
    return v1
.end method

.method public static toHexString(Landroid/net/wifi/ScanResult$InformationElement;)Ljava/lang/String;
    .registers 6

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 131
    iget v1, p0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    int-to-byte v1, v1

    const/4 v2, 0x1

    new-array v3, v2, [B

    const/4 v4, 0x0

    aput-byte v1, v3, v4

    invoke-static {v3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 132
    iget v1, p0, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v3, 0xff

    if-ne v1, v3, :cond_29

    .line 133
    iget v1, p0, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    int-to-byte v1, v1

    new-array v3, v2, [B

    aput-byte v1, v3, v4

    invoke-static {v3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 135
    :cond_29
    iget-object v1, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    int-to-byte v1, v1

    new-array v2, v2, [B

    aput-byte v1, v2, v4

    invoke-static {v2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 136
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p0}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
