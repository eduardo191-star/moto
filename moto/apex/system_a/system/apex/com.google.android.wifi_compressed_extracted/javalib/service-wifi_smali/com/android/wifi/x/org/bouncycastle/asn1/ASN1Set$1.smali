.class Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set$1;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;
.source "ASN1Set.java"


# direct methods
.method constructor <init>(Ljava/lang/Class;I)V
    .registers 3

    .line 102
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 105
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->toASN1Set()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Set;

    move-result-object p0

    return-object p0
.end method
