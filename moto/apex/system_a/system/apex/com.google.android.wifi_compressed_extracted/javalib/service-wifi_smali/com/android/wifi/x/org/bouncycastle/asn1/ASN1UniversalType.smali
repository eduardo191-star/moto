.class abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Type;
.source "ASN1UniversalType.java"


# instance fields
.field final tag:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;


# direct methods
.method constructor <init>(Ljava/lang/Class;I)V
    .registers 3

    .line 12
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Type;-><init>(Ljava/lang/Class;)V

    const/4 p1, 0x0

    .line 14
    invoke-static {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;->create(II)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->tag:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;

    return-void
.end method


# virtual methods
.method final checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 19
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Type;->javaClass:Ljava/lang/Class;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    return-object p1

    .line 24
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "unexpected object: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method final fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 39
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0
.end method

.method fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 34
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unexpected implicit constructed encoding"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unexpected implicit primitive encoding"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method final getContextInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    const/16 v0, 0x80

    .line 44
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getTagClass()I

    move-result v1

    if-ne v0, v1, :cond_11

    .line 49
    invoke-virtual {p1, p2, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getBaseUniversal(ZLcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 46
    :cond_11
    const-string p0, "this method only valid for CONTEXT_SPECIFIC tags"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
