.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1OctetString.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetStringParser;


# static fields
.field static final EMPTY_OCTETS:[B

.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field string:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 103
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    const/4 v0, 0x0

    .line 166
    new-array v0, v0, [B

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->EMPTY_OCTETS:[B

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    .line 177
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_8

    .line 182
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    return-void

    .line 180
    :cond_8
    const-string p0, "\'string\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 2

    .line 260
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0
.end method

.method public static getInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 3

    .line 127
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    invoke-virtual {v0, p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->getContextInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    return-object p0
.end method

.method public static getInstance(Ljava/lang/Object;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    .registers 3

    if-eqz p0, :cond_46

    .line 138
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    if-eqz v0, :cond_7

    goto :goto_46

    .line 143
    :cond_7
    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    if-eqz v0, :cond_19

    .line 145
    move-object v0, p0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 146
    instance-of v1, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    if-eqz v1, :cond_34

    .line 148
    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    return-object v0

    .line 151
    :cond_19
    instance-of v0, p0, [B

    if-eqz v0, :cond_34

    .line 155
    :try_start_1d
    sget-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    check-cast p0, [B

    invoke-virtual {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromByteArray([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    move-exception p0

    .line 159
    const-string v0, "failed to construct OCTET STRING from byte[]: "

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_32
    const/4 p0, 0x0

    return-object p0

    .line 163
    :cond_34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "illegal object in getInstance: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_32

    .line 140
    :cond_46
    :goto_46
    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 228
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 233
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    .line 235
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method public getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 240
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0
.end method

.method public getOctetStream()Ljava/io/InputStream;
    .registers 2

    .line 192
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0
.end method

.method public getOctets()[B
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 222
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 245
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 2

    .line 250
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->string:[B

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/Hex;->encode([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/util/Strings;->fromByteArray([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
