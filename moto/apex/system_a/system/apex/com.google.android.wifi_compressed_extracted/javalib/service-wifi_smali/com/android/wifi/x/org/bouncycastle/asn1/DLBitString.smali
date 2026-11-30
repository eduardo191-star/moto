.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
.source "DLBitString.java"


# direct methods
.method constructor <init>([BZ)V
    .registers 3

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;-><init>([BZ)V

    return-void
.end method

.method static encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;ZB[BII)V
    .registers 13

    const/4 v2, 0x3

    move-object v0, p0

    move v1, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 76
    invoke-virtual/range {v0 .. v6}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZIB[BII)V

    return-void
.end method

.method static encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z[BII)V
    .registers 11

    const/4 v2, 0x3

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .line 70
    invoke-virtual/range {v0 .. v5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[BII)V

    return-void
.end method

.method static encodedLength(ZI)I
    .registers 2

    .line 65
    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 v0, 0x3

    .line 55
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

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

    .line 50
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method
