.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;
.super Ljava/lang/Object;
.source "BERBitStringParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;


# instance fields
.field private _bitStream:Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;

.field private _parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    return-void
.end method

.method static parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;
    .registers 3

    .line 61
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;Z)V

    .line 62
    invoke-static {v0}, Lcom/android/wifi/x/org/bouncycastle/util/io/Streams;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 63
    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getPadBits()I

    move-result v0

    .line 64
    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;

    invoke-direct {v1, p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;-><init>([BI)V

    return-object v1
.end method


# virtual methods
.method public getBitStream()Ljava/io/InputStream;
    .registers 4

    .line 33
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;Z)V

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->_bitStream:Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;

    return-object v0
.end method

.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;

    move-result-object p0

    return-object p0
.end method

.method public getPadBits()I
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->_bitStream:Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getPadBits()I

    move-result p0

    return p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 51
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitStringParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 55
    const-string v0, "IOException converting stream to byte array: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
