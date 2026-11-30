.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DERTaggedObject;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;
.source "DERTaggedObject.java"


# direct methods
.method constructor <init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 5

    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-void
.end method

.method public constructor <init>(ZILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;-><init>(ZILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-void
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 7

    .line 69
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 70
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz p2, :cond_22

    .line 74
    iget p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    if-nez v1, :cond_1b

    .line 75
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodeConstructed()Z

    move-result v3

    if-eqz v3, :cond_1d

    :cond_1b
    or-int/lit8 p2, p2, 0x20

    .line 80
    :cond_1d
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    invoke-virtual {p1, v2, p2, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZII)V

    :cond_22
    if-eqz v1, :cond_2b

    .line 85
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    .line 88
    :cond_2b
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getDERSubStream()Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 2

    .line 45
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodeConstructed()Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x1

    return p0
.end method

.method encodedLength(Z)I
    .registers 4

    .line 50
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 51
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v1

    .line 53
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result v0

    if-eqz v1, :cond_19

    .line 57
    invoke-static {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfDL(I)I

    move-result v1

    add-int/2addr v0, v1

    :cond_19
    if-eqz p1, :cond_22

    .line 60
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfIdentifier(I)I

    move-result p0

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    add-int/2addr v0, p0

    return v0
.end method

.method rebuildConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
    .registers 2

    .line 93
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object p0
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
