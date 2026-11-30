.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1UTCTime.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 39
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;

    const/16 v2, 0x17

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([B)V
    .registers 4

    .line 163
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 164
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1f

    .line 168
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    const/4 p1, 0x0

    .line 169
    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->isDigit(I)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->isDigit(I)Z

    move-result p0

    if-eqz p0, :cond_18

    return-void

    .line 171
    :cond_18
    const-string p0, "illegal characters in UTCTime string"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 166
    :cond_1f
    const-string p0, "UTCTime string too short"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;
    .registers 2

    .line 331
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;-><init>([B)V

    return-object v0
.end method

.method private isDigit(I)Z
    .registers 3

    .line 290
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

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

    .line 311
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 316
    :cond_6
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x17

    .line 305
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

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

    .line 300
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 321
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 326
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UTCTime;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->fromByteArray([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
