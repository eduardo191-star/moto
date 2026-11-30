.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1ObjectIdentifier.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

.field private static final pool:Ljava/util/concurrent/ConcurrentMap;


# instance fields
.field private contents:[B

.field private final identifier:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 17
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    .line 97
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->pool:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 104
    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 105
    array-length v2, v1

    if-eqz v2, :cond_a1

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    .line 115
    :goto_14
    array-length v11, v1

    if-eq v7, v11, :cond_8e

    .line 117
    aget-byte v11, v1, v7

    const-wide v12, 0xffffffffffff80L

    cmp-long v12, v8, v12

    const/4 v13, 0x7

    const/16 v14, 0x2e

    const/16 v4, 0x32

    const-wide/16 v15, 0x50

    if-gtz v12, :cond_5a

    and-int/lit8 v12, v11, 0x7f

    int-to-long v5, v12

    add-long/2addr v8, v5

    and-int/lit16 v5, v11, 0x80

    if-nez v5, :cond_58

    if-eqz v3, :cond_4f

    const-wide/16 v5, 0x28

    cmp-long v3, v8, v5

    if-gez v3, :cond_3f

    const/16 v3, 0x30

    .line 128
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4e

    :cond_3f
    cmp-long v3, v8, v15

    if-gez v3, :cond_4a

    const/16 v3, 0x31

    .line 132
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-long/2addr v8, v5

    goto :goto_4e

    .line 137
    :cond_4a
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-long/2addr v8, v15

    :goto_4e
    const/4 v3, 0x0

    .line 143
    :cond_4f
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 144
    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    goto :goto_8b

    :cond_58
    shl-long/2addr v8, v13

    goto :goto_8b

    :cond_5a
    if-nez v10, :cond_60

    .line 156
    invoke-static {v8, v9}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v10

    :cond_60
    and-int/lit8 v5, v11, 0x7f

    int-to-long v5, v5

    .line 158
    invoke-static {v5, v6}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/math/BigInteger;->or(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    and-int/lit16 v6, v11, 0x80

    if-nez v6, :cond_87

    if-eqz v3, :cond_7d

    .line 163
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    invoke-static/range {v15 .. v16}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v5

    const/4 v3, 0x0

    .line 168
    :cond_7d
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    goto :goto_8b

    .line 175
    :cond_87
    invoke-virtual {v5, v13}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v10

    :goto_8b
    add-int/lit8 v7, v7, 0x1

    goto :goto_14

    .line 181
    :cond_8e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    if-eqz p2, :cond_9e

    .line 182
    invoke-static {v1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object v1

    :cond_9e
    iput-object v1, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->contents:[B

    return-void

    .line 107
    :cond_a1
    const-string v0, "empty OBJECT IDENTIFIER with no sub-identifiers"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method static createPrimitive([BZ)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;
    .registers 4

    .line 417
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier$OidHandle;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier$OidHandle;-><init>([B)V

    .line 418
    sget-object v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->pool:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    if-nez v0, :cond_14

    .line 421
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-direct {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>([BZ)V

    :cond_14
    return-object v0
.end method

.method private doOutput(Ljava/io/ByteArrayOutputStream;)V
    .registers 8

    .line 257
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;-><init>(Ljava/lang/String;)V

    .line 258
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    mul-int/lit8 p0, p0, 0x28

    .line 260
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x12

    if-gt v2, v3, :cond_27

    int-to-long v4, p0

    .line 263
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    add-long/2addr v4, v1

    invoke-static {p1, v4, v5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1RelativeOID;->writeField(Ljava/io/ByteArrayOutputStream;J)V

    goto :goto_38

    .line 267
    :cond_27
    new-instance v2, Ljava/math/BigInteger;

    invoke-direct {v2, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    int-to-long v4, p0

    invoke-static {v4, v5}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1RelativeOID;->writeField(Ljava/io/ByteArrayOutputStream;Ljava/math/BigInteger;)V

    .line 270
    :goto_38
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_59

    .line 272
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/OIDTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    .line 273
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v1, v3, :cond_50

    .line 275
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1RelativeOID;->writeField(Ljava/io/ByteArrayOutputStream;J)V

    goto :goto_38

    .line 279
    :cond_50
    new-instance v1, Ljava/math/BigInteger;

    invoke-direct {v1, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1RelativeOID;->writeField(Ljava/io/ByteArrayOutputStream;Ljava/math/BigInteger;)V

    goto :goto_38

    :cond_59
    return-void
.end method

.method private declared-synchronized getContents()[B
    .registers 2

    monitor-enter p0

    .line 286
    :try_start_1
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->contents:[B

    if-nez v0, :cond_16

    .line 288
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 290
    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->doOutput(Ljava/io/ByteArrayOutputStream;)V

    .line 292
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->contents:[B

    goto :goto_16

    :catchall_14
    move-exception v0

    goto :goto_1a

    .line 295
    :cond_16
    :goto_16
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->contents:[B
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_14

    monitor-exit p0

    return-object v0

    :goto_1a
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_14

    throw v0
.end method

.method public static getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;
    .registers 3

    if-eqz p0, :cond_46

    .line 39
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    if-eqz v0, :cond_7

    goto :goto_46

    .line 43
    :cond_7
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-eqz v0, :cond_19

    .line 45
    move-object v0, p0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 46
    instance-of v1, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    if-eqz v1, :cond_34

    .line 48
    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    return-object v0

    .line 51
    :cond_19
    instance-of v0, p0, [B

    if-eqz v0, :cond_34

    .line 55
    :try_start_1d
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    check-cast p0, [B

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    move-exception p0

    .line 59
    const-string v0, "failed to construct object identifier from byte[]: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_32
    const/4 p0, 0x0

    return-object p0

    .line 63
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

    .line 41
    :cond_46
    :goto_46
    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    if-ne p1, p0, :cond_4

    const/4 p0, 0x1

    return p0

    .line 326
    :cond_4
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 331
    :cond_a
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 v0, 0x6

    .line 310
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->getContents()[B

    move-result-object p0

    invoke-virtual {p1, p2, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[B)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method encodedLength(Z)I
    .registers 2

    .line 305
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->getContents()[B

    move-result-object p0

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public getId()Ljava/lang/String;
    .registers 1

    .line 229
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 315
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->identifier:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 336
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;->getId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
