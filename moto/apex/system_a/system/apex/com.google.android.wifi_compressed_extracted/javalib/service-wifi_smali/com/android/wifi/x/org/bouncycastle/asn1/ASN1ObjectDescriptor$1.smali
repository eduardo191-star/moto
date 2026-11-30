.class Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor$1;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;
.source "ASN1ObjectDescriptor.java"


# direct methods
.method constructor <init>(Ljava/lang/Class;I)V
    .registers 3

    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 18
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    .line 19
    invoke-virtual {v0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V

    return-object p0
.end method

.method fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 12
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    .line 13
    invoke-virtual {v0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V

    return-object p0
.end method
