.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1Enumerated.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

.field private static final cache:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;


# instance fields
.field private final contents:[B

.field private final start:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 14
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    const/16 v0, 0xc

    .line 190
    new-array v0, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->cache:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 4

    .line 113
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 114
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->isMalformed([B)Z

    move-result v0

    if-nez v0, :cond_28

    const/4 v0, 0x0

    .line 118
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_21

    if-eqz p2, :cond_17

    .line 123
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p2

    goto :goto_18

    :cond_17
    move-object p2, p1

    :goto_18
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

    .line 124
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;->signBytesToSkip([B)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->start:I

    return-void

    .line 120
    :cond_21
    const-string p0, "enumerated must be non-negative"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 116
    :cond_28
    const-string p0, "malformed enumerated"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([BZ)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;
    .registers 5

    .line 194
    array-length v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a

    .line 196
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;-><init>([BZ)V

    return-object v0

    .line 199
    :cond_a
    array-length v0, p0

    if-eqz v0, :cond_29

    const/4 v0, 0x0

    .line 203
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 205
    sget-object v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->cache:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    array-length v2, v1

    if-lt v0, v2, :cond_1d

    .line 207
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;-><init>([BZ)V

    return-object v0

    .line 210
    :cond_1d
    aget-object v2, v1, v0

    if-nez v2, :cond_28

    .line 214
    new-instance v2, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v2, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;-><init>([BZ)V

    aput-object v2, v1, v0

    :cond_28
    return-object v2

    .line 201
    :cond_29
    const-string p0, "ENUMERATED has zero length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 175
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 180
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;

    .line 182
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0xa

    .line 169
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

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

    .line 164
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 187
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Enumerated;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method
