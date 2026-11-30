.class Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated$1;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;
.source "ASN1Enumerated.java"


# direct methods
.method constructor <init>(Ljava/lang/Class;I)V
    .registers 3

    .line 15
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 18
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->createPrimitive([BZ)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    move-result-object p0

    return-object p0
.end method
