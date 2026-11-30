.class abstract Lcom/android/wifi/x/org/bouncycastle/asn1/BERFactory;
.super Ljava/lang/Object;
.source "BERFactory.java"


# static fields
.field static final EMPTY_SEQUENCE:Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

.field static final EMPTY_SET:Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERFactory;->EMPTY_SEQUENCE:Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    .line 6
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;

    invoke-direct {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;-><init>()V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERFactory;->EMPTY_SET:Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;

    return-void
.end method

.method static createSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;
    .registers 3

    .line 10
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    .line 12
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERFactory;->EMPTY_SEQUENCE:Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    return-object p0

    .line 15
    :cond_a
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object v0
.end method
