.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1IA5String.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 18
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 3

    .line 94
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p2, :cond_9

    .line 95
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    :cond_9
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;
    .registers 3

    .line 168
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERIA5String;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERIA5String;-><init>([BZ)V

    return-object v0
.end method


# virtual methods
.method final asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 130
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 135
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;

    .line 137
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method final encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x16

    .line 125
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    invoke-virtual {p1, p2, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeEncodingDL(ZI[B)V

    return-void
.end method

.method final encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method final encodedLength(Z)I
    .registers 2

    .line 120
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public final getString()Ljava/lang/String;
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->fromByteArray([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 142
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 105
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1IA5String;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
