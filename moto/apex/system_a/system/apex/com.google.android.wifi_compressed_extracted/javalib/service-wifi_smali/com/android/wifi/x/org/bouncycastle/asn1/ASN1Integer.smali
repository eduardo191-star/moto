.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Integer.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field private final bytes:[B

.field private final start:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 15
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 4

    .line 124
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 125
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->isMalformed([B)Z

    move-result v0

    if-nez v0, :cond_1a

    if-eqz p2, :cond_10

    .line 130
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p2

    goto :goto_11

    :cond_10
    move-object p2, p1

    :goto_11
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    .line 131
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->signBytesToSkip([B)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->start:I

    return-void

    .line 127
    :cond_1a
    const-string p0, "malformed integer"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;
    .registers 3

    .line 242
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;-><init>([BZ)V

    return-object v0
.end method

.method static isMalformed([B)Z
    .registers 4

    .line 279
    array-length v0, p0

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    const/4 v2, 0x0

    if-eq v0, v1, :cond_18

    .line 286
    aget-byte v0, p0, v2

    aget-byte p0, p0, v1

    shr-int/lit8 p0, p0, 0x7

    if-ne v0, p0, :cond_18

    const-string p0, "com.android.wifi.x.org.bouncycastle.asn1.allow_unsafe_integer"

    .line 288
    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Properties;->isOverrideSet(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_18

    return v1

    :cond_18
    return v2

    :cond_19
    return v1
.end method

.method static signBytesToSkip([B)I
    .registers 6

    .line 294
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_12

    .line 295
    aget-byte v2, p0, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v4, p0, v3

    shr-int/lit8 v4, v4, 0x7

    if-ne v2, v4, :cond_12

    move v1, v3

    goto :goto_4

    :cond_12
    return v1
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 225
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 230
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    .line 232
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 v0, 0x2

    .line 215
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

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

    .line 210
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public getValue()Ljava/math/BigInteger;
    .registers 2

    .line 147
    new-instance v0, Ljava/math/BigInteger;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    return-object v0
.end method

.method public hashCode()I
    .registers 1

    .line 220
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->bytes:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 237
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->getValue()Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
