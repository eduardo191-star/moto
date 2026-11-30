.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
.source "DERSequence.java"


# instance fields
.field private contentsLength:I


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 2

    .line 34
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    const/4 p1, -0x1

    .line 19
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V

    const/4 p1, -0x1

    .line 19
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    return-void
.end method

.method constructor <init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;Z)V
    .registers 3

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;-><init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;Z)V

    const/4 p1, -0x1

    .line 19
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    return-void
.end method

.method private getContentsLength()I
    .registers 6

    .line 62
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    if-gez v0, :cond_22

    .line 64
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    if-ge v1, v0, :cond_20

    .line 69
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v3, v3, v1

    invoke-interface {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v3

    const/4 v4, 0x1

    .line 70
    invoke-virtual {v3, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 73
    :cond_20
    iput v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    .line 76
    :cond_22
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    return p0
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 10

    const/16 v0, 0x30

    .line 94
    invoke-virtual {p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    .line 96
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getDERSubStream()Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;

    move-result-object p2

    .line 98
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    .line 99
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gez v1, :cond_42

    const/16 v1, 0x10

    if-le v0, v1, :cond_17

    goto :goto_42

    .line 113
    :cond_17
    new-array v1, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move v4, v2

    move v5, v4

    :goto_1b
    if-ge v4, v0, :cond_33

    .line 116
    iget-object v6, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object v6, v6, v4

    invoke-interface {v6}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v6

    .line 117
    aput-object v6, v1, v4

    .line 118
    invoke-virtual {v6, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 121
    :cond_33
    iput v5, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->contentsLength:I

    .line 122
    invoke-virtual {p1, v5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    :goto_38
    if-ge v2, v0, :cond_5d

    .line 126
    aget-object p0, v1, v2

    invoke-virtual {p0, p2, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    .line 101
    :cond_42
    :goto_42
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->getContentsLength()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    :goto_49
    if-ge v2, v0, :cond_5d

    .line 105
    iget-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object p1, p1, v2

    invoke-interface {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    .line 106
    invoke-virtual {p1, p2, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    :cond_5d
    return-void
.end method

.method encodedLength(Z)I
    .registers 2

    .line 81
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;->getContentsLength()I

    move-result p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method toASN1BitString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
    .registers 3

    .line 133
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getConstructedBitStrings()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->flattenBitStrings([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;)[B

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERBitString;-><init>([BZ)V

    return-object v0
.end method

.method toASN1External()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;
    .registers 2

    .line 138
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternal;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternal;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;)V

    return-object v0
.end method

.method toASN1OctetString()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 2

    .line 143
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getConstructedOctetStrings()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetString;->flattenOctetStrings([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0
.end method

.method toASN1Set()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;
    .registers 3

    .line 149
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSet;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toArrayInternal()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSet;-><init>(Z[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method
