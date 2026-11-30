.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BERSetParser;
.super Ljava/lang/Object;
.source "BERSetParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/InMemoryRepresentable;


# instance fields
.field private _parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSetParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    return-void
.end method

.method static parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;
    .registers 2

    .line 63
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;->readVector()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object v0
.end method


# virtual methods
.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSetParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSetParser;->parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSet;

    move-result-object p0

    return-object p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSetParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 57
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
