.class Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null$1;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;
.source "ASN1Null.java"


# direct methods
.method constructor <init>(Ljava/lang/Class;I)V
    .registers 3

    .line 12
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 15
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;->createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Null;

    move-result-object p0

    return-object p0
.end method
