.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1GeneralizedTime.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 49
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;

    const/16 v2, 0x18

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([B)V
    .registers 4

    .line 174
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 175
    array-length v0, p1

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2d

    .line 179
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    const/4 p1, 0x0

    .line 181
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p0

    if-eqz p0, :cond_26

    return-void

    .line 183
    :cond_26
    const-string p0, "illegal characters in GeneralizedTime string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 177
    :cond_2d
    const-string p0, "GeneralizedTime string too short"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;
    .registers 2

    .line 498
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;-><init>([B)V

    return-object v0
.end method

.method private isDigit(I)Z
    .registers 3

    .line 458
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    array-length v0, p0

    if-le v0, p1, :cond_11

    aget-byte p0, p0, p1

    const/16 p1, 0x30

    if-lt p0, p1, :cond_11

    const/16 p1, 0x39

    if-gt p0, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 483
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 488
    :cond_6
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x18

    .line 473
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    invoke-virtual {p1, p2, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[B)V

    return-void
.end method

.method final encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method encodedLength(Z)I
    .registers 2

    .line 468
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method protected hasFractionalSeconds()Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 433
    :goto_2
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    array-length v3, v2

    if-eq v1, v3, :cond_16

    .line 435
    aget-byte v2, v2, v1

    const/16 v3, 0x2e

    if-ne v2, v3, :cond_13

    const/16 v2, 0xe

    if-ne v1, v2, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    return v0
.end method

.method protected hasMinutes()Z
    .registers 2

    const/16 v0, 0xa

    .line 453
    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result v0

    if-eqz v0, :cond_12

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method protected hasSeconds()Z
    .registers 2

    const/16 v0, 0xc

    .line 448
    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result v0

    if-eqz v0, :cond_12

    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->isDigit(I)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 493
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 478
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERGeneralizedTime;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GeneralizedTime;->contents:[B

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERGeneralizedTime;-><init>([B)V

    return-object v0
.end method
