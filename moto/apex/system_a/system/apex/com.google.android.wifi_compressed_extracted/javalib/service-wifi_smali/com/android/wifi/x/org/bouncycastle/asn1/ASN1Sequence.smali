.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Sequence.java"

# interfaces
.implements Ljava/lang/Iterable;


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 63
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method protected constructor <init>()V
    .registers 2

    .line 137
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 138
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method

.method protected constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 4

    .line 146
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_e

    const/4 v0, 0x1

    .line 152
    new-array v0, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void

    .line 149
    :cond_e
    const-string p0, "\'element\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method protected constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V
    .registers 2

    .line 160
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_c

    .line 166
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->takeElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void

    .line 163
    :cond_c
    const-string p0, "\'elementVector\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method constructor <init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;Z)V
    .registers 3

    .line 184
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p2, :cond_9

    .line 185
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->cloneElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p1

    :cond_9
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 7

    .line 299
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 304
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    .line 307
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v0

    .line 308
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v2

    if-eq v2, v0, :cond_13

    return v1

    :cond_13
    move v2, v1

    :goto_14
    if-ge v2, v0, :cond_32

    .line 315
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-interface {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v3

    .line 316
    iget-object v4, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v4, v4, v2

    invoke-interface {v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v4

    if-eq v3, v4, :cond_2f

    .line 318
    invoke-virtual {v3, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result v3

    if-nez v3, :cond_2f

    return v1

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_32
    const/4 p0, 0x1

    return p0
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method getConstructedBitStrings()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 5

    .line 390
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v0

    .line 391
    new-array v1, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_16

    .line 394
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-static {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_16
    return-object v1
.end method

.method getConstructedOctetStrings()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 5

    .line 402
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v0

    .line 403
    new-array v1, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_16

    .line 406
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-static {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_16
    return-object v1
.end method

.method public getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 2

    .line 269
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    add-int/lit8 v1, v0, 0x1

    :goto_5
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_19

    mul-int/lit16 v1, v1, 0x101

    .line 291
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v2, v2, v0

    invoke-interface {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->hashCode()I

    move-result v2

    xor-int/2addr v1, v2

    goto :goto_5

    :cond_19
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 384
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/util/Arrays$Iterator;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays$Iterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 279
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length p0, p0

    return p0
.end method

.method abstract toASN1BitString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
.end method

.method abstract toASN1External()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;
.end method

.method abstract toASN1OctetString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
.end method

.method abstract toASN1Set()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;
.end method

.method toArrayInternal()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 1

    .line 195
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-object p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 333
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;Z)V

    return-object v0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 342
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;-><init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;Z)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 361
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v0

    if-nez v0, :cond_9

    .line 364
    const-string p0, "[]"

    return-object p0

    .line 367
    :cond_9
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 371
    :goto_11
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    if-lt v2, v0, :cond_26

    const/16 p0, 0x5d

    .line 378
    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 379
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 376
    :cond_26
    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_11
.end method
