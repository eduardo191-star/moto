.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1BitString.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

.field private static final table:[C


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 16
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    const/16 v0, 0x10

    .line 64
    new-array v0, v0, [C

    fill-array-data v0, :array_14

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->table:[C

    return-void

    :array_14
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

.method constructor <init>([BI)V
    .registers 4

    .line 165
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_26

    .line 170
    array-length v0, p1

    if-nez v0, :cond_12

    if-nez p2, :cond_b

    goto :goto_12

    .line 172
    :cond_b
    const-string p0, "zero length data with non-zero pad bits"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_12
    :goto_12
    const/4 v0, 0x7

    if-gt p2, v0, :cond_1f

    if-ltz p2, :cond_1f

    int-to-byte p2, p2

    .line 179
    invoke-static {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->prepend([BB)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    return-void

    .line 176
    :cond_1f
    const-string p0, "pad bits cannot be greater than 7 or less than 0"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 168
    :cond_26
    const-string p0, "\'data\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method constructor <init>([BZ)V
    .registers 5

    .line 183
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p2, :cond_36

    if-eqz p1, :cond_2f

    .line 190
    array-length p2, p1

    const/4 v0, 0x1

    if-lt p2, v0, :cond_28

    const/4 p2, 0x0

    .line 195
    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    if-lez p2, :cond_36

    .line 198
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_21

    const/4 v0, 0x7

    if-gt p2, v0, :cond_1a

    goto :goto_36

    .line 204
    :cond_1a
    const-string p0, "pad bits cannot be greater than 7 or less than 0"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 200
    :cond_21
    const-string p0, "zero length data with non-zero pad bits"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 192
    :cond_28
    const-string p0, "\'contents\' cannot be empty"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 188
    :cond_2f
    const-string p0, "\'contents\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 209
    :cond_36
    :goto_36
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 7

    .line 395
    array-length v0, p0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_2e

    const/4 v2, 0x0

    .line 401
    aget-byte v3, p0, v2

    const/16 v4, 0xff

    and-int/2addr v3, v4

    if-lez v3, :cond_28

    const/4 v5, 0x7

    if-gt v3, v5, :cond_21

    const/4 v5, 0x2

    if-lt v0, v5, :cond_21

    sub-int/2addr v0, v1

    .line 409
    aget-byte v0, p0, v0

    shl-int v1, v4, v3

    and-int/2addr v1, v0

    int-to-byte v1, v1

    if-eq v0, v1, :cond_28

    .line 412
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;

    invoke-direct {v0, p0, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;-><init>([BZ)V

    return-object v0

    .line 406
    :cond_21
    const-string p0, "invalid pad bits detected"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_26
    const/4 p0, 0x0

    return-object p0

    .line 416
    :cond_28
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;

    invoke-direct {v0, p0, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;-><init>([BZ)V

    return-object v0

    .line 398
    :cond_2e
    const-string p0, "truncated BIT STRING detected"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_26
.end method

.method public static getInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 3

    .line 61
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    invoke-virtual {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->getContextInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    return-object p0
.end method

.method public static getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 3

    if-eqz p0, :cond_46

    .line 31
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    if-eqz v0, :cond_7

    goto :goto_46

    .line 36
    :cond_7
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-eqz v0, :cond_19

    .line 38
    move-object v0, p0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 39
    instance-of v1, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    if-eqz v1, :cond_34

    .line 41
    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    return-object v0

    .line 44
    :cond_19
    instance-of v0, p0, [B

    if-eqz v0, :cond_34

    .line 48
    :try_start_1d
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    check-cast p0, [B

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    move-exception p0

    .line 52
    const-string v0, "failed to construct BIT STRING from byte[]: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_32
    const/4 p0, 0x0

    return-object p0

    .line 56
    :cond_34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "illegal object in getInstance: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_32

    .line 33
    :cond_46
    :goto_46
    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 8

    .line 344
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 349
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    .line 350
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    .line 352
    array-length v0, p0

    .line 353
    array-length v2, p1

    if-eq v2, v0, :cond_11

    return v1

    :cond_11
    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    return v2

    :cond_15
    sub-int/2addr v0, v2

    move v3, v1

    :goto_17
    if-ge v3, v0, :cond_23

    .line 365
    aget-byte v4, p0, v3

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_20

    return v1

    :cond_20
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 371
    :cond_23
    aget-byte v3, p0, v1

    const/16 v4, 0xff

    and-int/2addr v3, v4

    .line 372
    aget-byte p0, p0, v0

    shl-int v3, v4, v3

    and-int/2addr p0, v3

    int-to-byte p0, p0

    .line 373
    aget-byte p1, p1, v0

    and-int/2addr p1, v3

    int-to-byte p1, p1

    if-ne p0, p1, :cond_35

    return v2

    :cond_35
    return v1
.end method

.method public getBitStream()Ljava/io/InputStream;
    .registers 4

    .line 214
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-direct {v0, p0, v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    return-object v0
.end method

.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 380
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0
.end method

.method public getPadBits()I
    .registers 2

    .line 316
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    const/4 v0, 0x0

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public getString()Ljava/lang/String;
    .registers 6

    .line 243
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;->getEncoded()[B

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_33

    .line 250
    new-instance v0, Ljava/lang/StringBuffer;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    const/16 v1, 0x23

    .line 251
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    .line 253
    :goto_14
    array-length v2, p0

    if-eq v1, v2, :cond_2e

    .line 255
    aget-byte v2, p0, v1

    .line 256
    sget-object v3, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->table:[C

    ushr-int/lit8 v4, v2, 0x4

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    and-int/lit8 v2, v2, 0xf

    .line 257
    aget-char v2, v3, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 260
    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_33
    move-exception p0

    .line 247
    const-string v0, "Internal error encoding BitString: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .registers 6

    .line 326
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ge v0, v1, :cond_8

    return v2

    :cond_8
    const/4 v0, 0x0

    .line 331
    aget-byte v1, p0, v0

    const/16 v3, 0xff

    and-int/2addr v1, v3

    .line 332
    array-length v4, p0

    sub-int/2addr v4, v2

    .line 334
    aget-byte v2, p0, v4

    shl-int v1, v3, v1

    and-int/2addr v1, v2

    int-to-byte v1, v1

    .line 336
    invoke-static {p0, v0, v4}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([BII)I

    move-result p0

    mul-int/lit16 p0, p0, 0x101

    xor-int/2addr p0, v1

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 385
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;-><init>([BZ)V

    return-object v0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 390
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;-><init>([BZ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 321
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
