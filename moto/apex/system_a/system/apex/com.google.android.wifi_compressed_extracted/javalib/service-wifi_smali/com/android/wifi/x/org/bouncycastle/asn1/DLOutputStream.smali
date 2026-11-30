.class Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;
.source "DLOutputStream.java"


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method getDLSubStream()Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;
    .registers 1

    .line 0
    return-object p0
.end method

.method writeElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 6

    .line 25
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_15

    .line 27
    aget-object v2, p1, v1

    invoke-interface {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p0, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_15
    return-void
.end method

.method writePrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;Z)V
    .registers 3

    .line 33
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method writePrimitives([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)V
    .registers 6

    .line 39
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    .line 42
    aget-object v2, p1, v1

    invoke-virtual {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p0, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return-void
.end method
