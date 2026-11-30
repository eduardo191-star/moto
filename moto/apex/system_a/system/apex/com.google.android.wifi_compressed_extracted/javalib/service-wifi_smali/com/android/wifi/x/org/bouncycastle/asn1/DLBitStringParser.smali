.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;
.super Ljava/lang/Object;
.source "DLBitStringParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;


# instance fields
.field private padBits:I

.field private final stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->padBits:I

    .line 20
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    return-void
.end method

.method private getBitStream(Z)Ljava/io/InputStream;
    .registers 5

    .line 58
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->getRemaining()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_42

    .line 64
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->read()I

    move-result v1

    iput v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->padBits:I

    if-lez v1, :cond_3f

    const/4 v2, 0x2

    if-lt v0, v2, :cond_39

    const/4 v0, 0x7

    if-gt v1, v0, :cond_32

    if-nez p1, :cond_1c

    goto :goto_3f

    .line 77
    :cond_1c
    new-instance p1, Ljava/io/IOException;

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->padBits:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected octet-aligned bitstring, but found padBits: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 73
    :cond_32
    const-string p0, "pad bits cannot be greater than 7 or less than 0"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_37
    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_39
    const-string p0, "zero length data with non-zero pad bits"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_37

    .line 81
    :cond_3f
    :goto_3f
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    return-object p0

    .line 61
    :cond_42
    const-string p0, "content octets cannot be empty"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_37
.end method


# virtual methods
.method public getBitStream()Ljava/io/InputStream;
    .registers 2

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->getBitStream(Z)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    move-result-object p0

    return-object p0
.end method

.method public getPadBits()I
    .registers 1

    .line 35
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->padBits:I

    return p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 48
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitStringParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 52
    const-string v0, "IOException converting stream to byte array: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
