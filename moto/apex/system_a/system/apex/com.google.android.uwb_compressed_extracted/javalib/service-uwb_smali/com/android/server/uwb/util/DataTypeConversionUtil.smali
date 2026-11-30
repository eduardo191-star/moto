.class public abstract Lcom/android/server/uwb/util/DataTypeConversionUtil;
.super Ljava/lang/Object;
.source "DataTypeConversionUtil.java"


# static fields
.field private static final HEX_ARRAY:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 30
    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/uwb/util/DataTypeConversionUtil;->HEX_ARRAY:[C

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

.method public static arbitraryByteArrayToI32([B)I
    .registers 4

    .line 120
    array-length v0, p0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_1d

    array-length v0, p0

    const/4 v2, 0x1

    if-lt v0, v2, :cond_1d

    .line 123
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 124
    array-length v2, p0

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 125
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 126
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    return p0

    .line 121
    :cond_1d
    new-instance v0, Ljava/lang/NumberFormatException;

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected length less than 5 but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static byteArrayToHexString([B)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 62
    const-string p0, ""

    return-object p0

    :cond_5
    const/4 v0, 0x0

    .line 64
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static byteArrayToHexString([BII)Ljava/lang/String;
    .registers 9

    sub-int/2addr p2, p1

    mul-int/lit8 v0, p2, 0x2

    .line 72
    new-array v0, v0, [C

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p2, :cond_25

    add-int v2, p1, v1

    .line 75
    aget-byte v2, p0, v2

    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->unsignedByteToInt(B)I

    move-result v2

    mul-int/lit8 v3, v1, 0x2

    .line 76
    sget-object v4, Lcom/android/server/uwb/util/DataTypeConversionUtil;->HEX_ARRAY:[C

    shr-int/lit8 v5, v2, 0x4

    aget-char v5, v4, v5

    aput-char v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    and-int/lit8 v2, v2, 0xf

    .line 77
    aget-char v2, v4, v2

    aput-char v2, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 79
    :cond_25
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static convertShortMacAddressBytesToExtended([B)[B
    .registers 4

    .line 170
    array-length v0, p0

    const/4 v1, 0x2

    const/16 v2, 0x8

    if-ne v0, v1, :cond_13

    .line 171
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    .line 172
    :cond_13
    array-length v0, p0

    if-ne v0, v2, :cond_17

    return-object p0

    .line 175
    :cond_17
    new-instance v0, Ljava/lang/NumberFormatException;

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected length one of (2, 8) but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static i32ToByteArray(I)[B
    .registers 3

    const/4 v0, 0x4

    .line 133
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private static isExtendedMSBZeroedOut([B)Z
    .registers 3

    const/4 v0, 0x2

    :goto_1
    const/16 v1, 0x8

    if-ge v0, v1, :cond_e

    .line 183
    aget-byte v1, p0, v0

    if-eqz v1, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method public static macAddressByteArrayToLong([B)J
    .registers 4

    .line 149
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_14

    .line 150
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    int-to-long v0, p0

    return-wide v0

    .line 151
    :cond_14
    array-length v0, p0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_28

    .line 152
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    int-to-long v0, p0

    return-wide v0

    .line 153
    :cond_28
    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_52

    .line 154
    invoke-static {p0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->isExtendedMSBZeroedOut([B)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 155
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    int-to-long v0, p0

    return-wide v0

    .line 157
    :cond_43
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0

    .line 160
    :cond_52
    new-instance v0, Ljava/lang/NumberFormatException;

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected length one of (2, 4, 8) but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static unsignedByteToInt(B)I
    .registers 1

    .line 0
    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static unsignedIntToByte(I)B
    .registers 1

    .line 0
    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    return p0
.end method
