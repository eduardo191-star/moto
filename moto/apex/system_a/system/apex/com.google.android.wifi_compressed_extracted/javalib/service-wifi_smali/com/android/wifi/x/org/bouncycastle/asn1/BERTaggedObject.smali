.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BERTaggedObject;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;
.source "BERTaggedObject.java"


# direct methods
.method constructor <init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 5

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-void
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 7

    .line 73
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 74
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz p2, :cond_1e

    .line 78
    iget p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    if-nez v1, :cond_17

    .line 79
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodeConstructed()Z

    move-result v3

    if-eqz v3, :cond_19

    :cond_17
    or-int/lit8 p2, p2, 0x20

    .line 84
    :cond_19
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    invoke-virtual {p1, v2, p2, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZII)V

    :cond_1e
    const/4 p0, 0x0

    if-eqz v1, :cond_30

    const/16 p2, 0x80

    .line 89
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 90
    invoke-virtual {v0, p1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    .line 91
    invoke-virtual {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 92
    invoke-virtual {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void

    .line 96
    :cond_30
    invoke-virtual {v0, p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 2

    .line 49
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodeConstructed()Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method encodedLength(Z)I
    .registers 4

    .line 54
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v1

    .line 57
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result v0

    if-eqz v1, :cond_12

    add-int/lit8 v0, v0, 0x3

    :cond_12
    if-eqz p1, :cond_1b

    .line 64
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfIdentifier(I)I

    move-result p0

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    :goto_1c
    add-int/2addr v0, p0

    return v0
.end method

.method rebuildConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
    .registers 2

    .line 102
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object p0
.end method
