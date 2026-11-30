.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Set.java"

# interfaces
.implements Ljava/lang/Iterable;


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field protected final elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

.field protected sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 101
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 173
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 174
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 175
    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method

.method protected constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;Z)V
    .registers 5

    .line 199
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_26

    const/4 v0, 0x2

    if-eqz p2, :cond_16

    .line 206
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->size()I

    move-result v1

    if-lt v1, v0, :cond_16

    .line 208
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->copyElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p1

    .line 209
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sort([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    goto :goto_1a

    .line 213
    :cond_16
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->takeElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p1

    .line 216
    :goto_1a
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-nez p2, :cond_23

    .line 217
    array-length p2, p1

    if-ge p2, v0, :cond_22

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :cond_23
    :goto_23
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void

    .line 202
    :cond_26
    const-string p0, "\'elementVector\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method constructor <init>(Z[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 4

    .line 243
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 244
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-nez p1, :cond_d

    .line 245
    array-length p1, p2

    const/4 v0, 0x2

    if-ge p1, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :cond_d
    :goto_d
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method

.method constructor <init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 3

    .line 249
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 250
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 251
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method

.method private static getDEREncoded(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[B
    .registers 2

    .line 450
    :try_start_0
    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    const-string v0, "DER"

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;->getEncoded(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    .line 454
    :catch_b
    const-string p0, "cannot encode object added to SET"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static lessThanOrEqual([B[B)Z
    .registers 8

    const/4 v0, 0x0

    .line 477
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xdf

    .line 478
    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xdf

    const/4 v3, 0x1

    if-eq v1, v2, :cond_10

    if-ge v1, v2, :cond_f

    return v3

    :cond_f
    return v0

    .line 484
    :cond_10
    array-length v1, p0

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v1, v3

    move v2, v3

    :goto_18
    if-ge v2, v1, :cond_2b

    .line 487
    aget-byte v4, p0, v2

    aget-byte v5, p1, v2

    if-eq v4, v5, :cond_28

    and-int/lit16 p0, v4, 0xff

    and-int/lit16 p1, v5, 0xff

    if-ge p0, p1, :cond_27

    return v3

    :cond_27
    return v0

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 492
    :cond_2b
    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    if-gt p0, p1, :cond_36

    return v3

    :cond_36
    return v0
.end method

.method private static sort([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 14

    .line 497
    array-length v0, p0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_5

    return-void

    :cond_5
    const/4 v2, 0x0

    .line 503
    aget-object v2, p0, v2

    const/4 v3, 0x1

    aget-object v4, p0, v3

    .line 504
    invoke-static {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->getDEREncoded(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[B

    move-result-object v5

    invoke-static {v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->getDEREncoded(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[B

    move-result-object v6

    .line 506
    invoke-static {v6, v5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->lessThanOrEqual([B[B)Z

    move-result v7

    if-eqz v7, :cond_1f

    move-object v12, v4

    move-object v4, v2

    move-object v2, v12

    move-object v12, v6

    move-object v6, v5

    move-object v5, v12

    :cond_1f
    :goto_1f
    if-ge v1, v0, :cond_61

    .line 514
    aget-object v7, p0, v1

    .line 515
    invoke-static {v7}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->getDEREncoded(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[B

    move-result-object v8

    .line 517
    invoke-static {v6, v8}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->lessThanOrEqual([B[B)Z

    move-result v9

    if-eqz v9, :cond_36

    add-int/lit8 v5, v1, -0x2

    .line 519
    aput-object v2, p0, v5

    move-object v2, v4

    move-object v5, v6

    move-object v4, v7

    move-object v6, v8

    goto :goto_5e

    .line 525
    :cond_36
    invoke-static {v5, v8}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->lessThanOrEqual([B[B)Z

    move-result v9

    if-eqz v9, :cond_43

    add-int/lit8 v5, v1, -0x2

    .line 527
    aput-object v2, p0, v5

    move-object v2, v7

    move-object v5, v8

    goto :goto_5e

    :cond_43
    add-int/lit8 v9, v1, -0x1

    :goto_45
    add-int/lit8 v10, v9, -0x1

    if-lez v10, :cond_5c

    add-int/lit8 v9, v9, -0x2

    .line 535
    aget-object v9, p0, v9

    .line 536
    invoke-static {v9}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->getDEREncoded(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[B

    move-result-object v11

    .line 538
    invoke-static {v11, v8}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->lessThanOrEqual([B[B)Z

    move-result v11

    if-eqz v11, :cond_58

    goto :goto_5c

    .line 543
    :cond_58
    aput-object v9, p0, v10

    move v9, v10

    goto :goto_45

    .line 546
    :cond_5c
    :goto_5c
    aput-object v7, p0, v10

    :goto_5e
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_61
    add-int/lit8 v1, v0, -0x2

    .line 549
    aput-object v2, p0, v1

    sub-int/2addr v0, v3

    .line 550
    aput-object v4, p0, v0

    return-void
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 7

    .line 383
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 388
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;

    .line 390
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->size()I

    move-result v0

    .line 391
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->size()I

    move-result v2

    if-eq v2, v0, :cond_13

    return v1

    .line 396
    :cond_13
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSet;

    .line 397
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSet;

    move v2, v1

    :goto_20
    if-ge v2, v0, :cond_3e

    .line 401
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-interface {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v3

    .line 402
    iget-object v4, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v4, v4, v2

    invoke-interface {v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v4

    if-eq v3, v4, :cond_3b

    .line 404
    invoke-virtual {v3, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result v3

    if-nez v3, :cond_3b

    return v1

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_3e
    const/4 p0, 0x1

    return p0
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 345
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    add-int/lit8 v1, v0, 0x1

    :goto_5
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_17

    .line 351
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v2, v2, v0

    invoke-interface {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_5

    :cond_17
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 443
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/util/Arrays$Iterator;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->toArray()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays$Iterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 294
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length p0, p0

    return p0
.end method

.method public toArray()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 1

    .line 299
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->cloneElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p0

    return-object p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 363
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-nez v0, :cond_11

    .line 365
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-virtual {v0}, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 366
    invoke-static {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sort([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 369
    :cond_11
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSet;

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSet;-><init>(Z[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 378
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSet;

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->sortedElements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSet;-><init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 420
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->size()I

    move-result v0

    if-nez v0, :cond_9

    .line 423
    const-string p0, "[]"

    return-object p0

    .line 426
    :cond_9
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 430
    :goto_11
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    if-lt v2, v0, :cond_26

    const/16 p0, 0x5d

    .line 437
    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 438
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 435
    :cond_26
    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_11
.end method
