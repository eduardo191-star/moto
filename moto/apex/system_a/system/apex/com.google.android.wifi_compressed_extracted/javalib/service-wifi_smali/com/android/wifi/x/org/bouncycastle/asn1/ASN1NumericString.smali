.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1NumericString.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field final contents:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 22
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 3

    .line 101
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p2, :cond_9

    .line 102
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    :cond_9
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    return-void
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;
    .registers 3

    .line 211
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNumericString;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERNumericString;-><init>([BZ)V

    return-object v0
.end method


# virtual methods
.method final asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 142
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 147
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;

    .line 149
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method final encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x12

    .line 132
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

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

    .line 127
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfEncodingDL(ZI)I

    move-result p0

    return p0
.end method

.method public final getString()Ljava/lang/String;
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->fromByteArray([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->contents:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 112
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1NumericString;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
