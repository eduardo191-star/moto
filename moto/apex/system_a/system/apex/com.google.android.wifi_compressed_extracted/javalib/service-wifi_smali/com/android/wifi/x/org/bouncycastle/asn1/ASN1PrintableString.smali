.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1PrintableString.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 38
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 3

    .line 118
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p2, :cond_9

    .line 119
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    :cond_9
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;
    .registers 3

    .line 227
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERPrintableString;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERPrintableString;-><init>([BZ)V

    return-object v0
.end method


# virtual methods
.method final asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 149
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;

    .line 156
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method final encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x13

    .line 144
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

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

    .line 139
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public final getString()Ljava/lang/String;
    .registers 1

    .line 124
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->fromByteArray([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 161
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 166
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1PrintableString;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
