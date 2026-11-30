.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequenceParser;
.super Ljava/lang/Object;
.source "BERSequenceParser.java"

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
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequenceParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    return-void
.end method

.method static parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;
    .registers 2

    .line 63
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;->readVector()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object v0
.end method


# virtual methods
.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequenceParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequenceParser;->parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    move-result-object p0

    return-object p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequenceParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 57
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
