.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;
.super Ljava/lang/Object;
.source "BEROctetStringParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetStringParser;


# instance fields
.field private _parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    return-void
.end method

.method static parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetString;
    .registers 3

    .line 65
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetString;

    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedOctetStream;

    invoke-direct {v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedOctetStream;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V

    invoke-static {v1}, Lcom/android/wifi/x/org/bouncycastle/util/io/Streams;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetString;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;->parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetString;

    move-result-object p0

    return-object p0
.end method

.method public getOctetStream()Ljava/io/InputStream;
    .registers 2

    .line 31
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedOctetStream;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedOctetStream;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V

    return-object v0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 55
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BEROctetStringParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 59
    const-string v0, "IOException converting stream to byte array: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
