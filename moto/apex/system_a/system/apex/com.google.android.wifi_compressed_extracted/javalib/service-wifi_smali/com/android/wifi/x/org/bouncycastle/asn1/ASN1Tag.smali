.class final Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;
.super Ljava/lang/Object;
.source "ASN1Tag.java"


# instance fields
.field private final tagClass:I

.field private final tagNumber:I


# direct methods
.method private constructor <init>(II)V
    .registers 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;->tagClass:I

    .line 16
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;->tagNumber:I

    return-void
.end method

.method static create(II)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;
    .registers 3

    .line 7
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;

    invoke-direct {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Tag;-><init>(II)V

    return-object v0
.end method
