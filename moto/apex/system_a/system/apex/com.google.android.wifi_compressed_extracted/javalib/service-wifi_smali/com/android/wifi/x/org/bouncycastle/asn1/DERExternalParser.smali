.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternalParser;
.super Ljava/lang/Object;
.source "DERExternalParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/InMemoryRepresentable;


# instance fields
.field private _parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternalParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    return-void
.end method

.method static parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/DLExternal;
    .registers 3

    .line 66
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLExternal;

    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;->readVector()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-direct {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLExternal;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;)V
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_e} :catch_f

    return-object v0

    :catch_f
    move-exception p0

    .line 70
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Exception;

    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternalParser;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternalParser;->parse(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;)Lcom/android/wifi/x/org/bouncycastle/asn1/DLExternal;

    move-result-object p0

    return-object p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 50
    const-string v0, "unable to get DER object"

    :try_start_2
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternalParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_6} :catch_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 58
    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;

    invoke-direct {v1, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_e
    move-exception p0

    .line 54
    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;

    invoke-direct {v1, v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ParsingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
