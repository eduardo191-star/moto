.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;
.source "ASN1Primitive.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;-><init>()V

    return-void
.end method

.method public static fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 40
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V

    .line 44
    :try_start_5
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    .line 46
    invoke-virtual {v0}, Ljava/io/FilterInputStream;->available()I

    move-result v0

    if-nez v0, :cond_10

    return-object p0

    .line 48
    :cond_10
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Extra data detected in stream"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_18
    .catch Ljava/lang/ClassCastException; {:try_start_5 .. :try_end_18} :catch_18

    .line 55
    :catch_18
    new-instance p0, Ljava/io/IOException;

    const-string v0, "cannot recognise object in stream"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method abstract asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
.end method

.method abstract encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
.end method

.method abstract encodeConstructed()Z
.end method

.method public encodeTo(Ljava/io/OutputStream;)V
    .registers 3

    .line 18
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->create(Ljava/io/OutputStream;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;

    move-result-object p1

    const/4 v0, 0x1

    .line 19
    invoke-virtual {p1, p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writePrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;Z)V

    .line 20
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->flushInternal()V

    return-void
.end method

.method public encodeTo(Ljava/io/OutputStream;Ljava/lang/String;)V
    .registers 3

    .line 25
    invoke-static {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->create(Ljava/io/OutputStream;Ljava/lang/String;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;

    move-result-object p1

    const/4 p2, 0x1

    .line 26
    invoke-virtual {p1, p0, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writePrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;Z)V

    .line 27
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->flushInternal()V

    return-void
.end method

.method abstract encodedLength(Z)I
.end method

.method public final equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 2

    if-eq p0, p1, :cond_b

    .line 76
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 66
    :cond_4
    instance-of v1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-eqz v1, :cond_15

    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result p0

    if-eqz p0, :cond_15

    return v0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public abstract hashCode()I
.end method

.method public final toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method
