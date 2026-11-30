.class public final Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1ObjectDescriptor.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field private final baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 8
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V
    .registers 2

    .line 76
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p1, :cond_8

    .line 82
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    return-void

    .line 79
    :cond_8
    const-string p0, "\'baseGraphicString\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;
    .registers 2

    .line 139
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    invoke-static {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->createPrimitive([B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V

    return-object v0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 3

    .line 122
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 127
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    .line 129
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result p0

    return p0
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/4 v0, 0x7

    .line 102
    invoke-virtual {p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    .line 103
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method encodedLength(Z)I
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->encodedLength(Z)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;->hashCode()I

    move-result p0

    not-int p0, p0

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    .line 110
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    if-ne v0, v1, :cond_d

    return-object p0

    :cond_d
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V

    return-object p0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    .line 117
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;->baseGraphicString:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;

    if-ne v0, v1, :cond_d

    return-object p0

    :cond_d
    new-instance p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectDescriptor;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1GraphicString;)V

    return-object p0
.end method
