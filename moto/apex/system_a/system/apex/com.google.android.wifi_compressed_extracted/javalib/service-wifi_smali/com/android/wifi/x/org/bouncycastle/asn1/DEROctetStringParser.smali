.class public Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetStringParser;
.super Ljava/lang/Object;
.source "DEROctetStringParser.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetStringParser;


# instance fields
.field private stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    return-void
.end method


# virtual methods
.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 41
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->toByteArray()[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0
.end method

.method public getOctetStream()Ljava/io/InputStream;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetStringParser;->stream:Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;

    return-object p0
.end method

.method public toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetStringParser;->getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 57
    const-string v0, "IOException converting stream to byte array: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
