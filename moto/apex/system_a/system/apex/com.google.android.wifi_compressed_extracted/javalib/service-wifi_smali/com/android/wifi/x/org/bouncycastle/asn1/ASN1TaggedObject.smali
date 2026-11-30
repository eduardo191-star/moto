.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1TaggedObject.java"

# interfaces
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
.implements Lcom/android/wifi/x/org/bouncycastle/asn1/InMemoryRepresentable;


# instance fields
.field final explicitness:I

.field final obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

.field final tagClass:I

.field final tagNo:I


# direct methods
.method constructor <init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 6

    .line 125
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    if-eqz p4, :cond_1b

    if-eqz p2, :cond_14

    and-int/lit16 v0, p2, 0xc0

    if-ne v0, p2, :cond_14

    .line 135
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    .line 136
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    .line 137
    iput p3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    .line 138
    iput-object p4, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void

    .line 132
    :cond_14
    const-string p0, "invalid tag class: "

    invoke-static {p0, p2}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 128
    :cond_1b
    const-string p0, "\'obj\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method protected constructor <init>(ZIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 5

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x2

    .line 121
    :goto_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-void
.end method

.method protected constructor <init>(ZILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 5

    const/16 v0, 0x80

    .line 116
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;-><init>(ZIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-void
.end method

.method static createConstructedDL(IILcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 458
    invoke-virtual {p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    .line 461
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->get(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p2

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0

    .line 462
    :cond_13
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    const/4 v1, 0x4

    invoke-static {p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLFactory;->createSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)Lcom/android/wifi/x/org/bouncycastle/asn1/DLSequence;

    move-result-object p2

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method static createConstructedIL(IILcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 467
    invoke-virtual {p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    .line 470
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERTaggedObject;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->get(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p2

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0

    .line 471
    :cond_13
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERTaggedObject;

    const/4 v1, 0x4

    invoke-static {p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERFactory;->createSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;)Lcom/android/wifi/x/org/bouncycastle/asn1/BERSequence;

    move-result-object p2

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method static createPrimitive(II[B)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 477
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    new-instance v1, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    const/4 p2, 0x4

    invoke-direct {v0, p2, p0, p1, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method


# virtual methods
.method final asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 6

    .line 143
    instance-of v0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 148
    :cond_6
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;

    .line 150
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    iget v2, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    if-ne v0, v2, :cond_4f

    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    iget v2, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    if-eq v0, v2, :cond_15

    goto :goto_4f

    .line 156
    :cond_15
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    iget v2, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    if-eq v0, v2, :cond_26

    .line 162
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v0

    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v2

    if-eq v0, v2, :cond_26

    return v1

    .line 168
    :cond_26
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 169
    iget-object v2, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    if-ne v0, v2, :cond_36

    const/4 p0, 0x1

    return p0

    .line 176
    :cond_36
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v3

    if-nez v3, :cond_4a

    .line 180
    :try_start_3c
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;->getEncoded()[B

    move-result-object p0

    .line 181
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;->getEncoded()[B

    move-result-object p1

    .line 183
    invoke-static {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result p0
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_48} :catch_49

    return p0

    :catch_49
    return v1

    .line 191
    :cond_4a
    invoke-virtual {v0, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result p0

    return p0

    :cond_4f
    :goto_4f
    return v1
.end method

.method getBaseUniversal(ZLcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 365
    const-string v0, "object explicit - implicit expected."

    if-eqz p1, :cond_1a

    .line 367
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 372
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 369
    :cond_15
    invoke-static {v0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_1a
    const/4 p1, 0x1

    .line 375
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    if-eq p1, v1, :cond_4d

    .line 380
    iget-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    .line 381
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_44

    const/4 p0, 0x4

    if-eq v0, p0, :cond_32

    .line 394
    invoke-virtual {p2, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 387
    :cond_32
    instance-of p0, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    if-eqz p0, :cond_3d

    .line 389
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    invoke-virtual {p2, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 391
    :cond_3d
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;

    invoke-virtual {p2, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromImplicitPrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/DEROctetString;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 384
    :cond_44
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->rebuildConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->fromImplicitConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 377
    :cond_4d
    invoke-static {v0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getExplicitBaseObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;
    .registers 2

    .line 299
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 304
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    instance-of v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;

    if-eqz v0, :cond_f

    check-cast p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;

    return-object p0

    :cond_f
    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 301
    :cond_14
    const-string p0, "object implicit - explicit expected."

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getLoadedObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 0
    return-object p0
.end method

.method public getObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 1

    .line 243
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0
.end method

.method public getTagClass()I
    .registers 1

    .line 201
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    return p0
.end method

.method public getTagNo()I
    .registers 1

    .line 211
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 196
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    mul-int/lit16 v0, v0, 0x1eef

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    xor-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->isExplicit()Z

    move-result v1

    if-eqz v1, :cond_10

    const/16 v1, 0xf

    goto :goto_12

    :cond_10
    const/16 v1, 0xf0

    :goto_12
    xor-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isExplicit()Z
    .registers 3

    .line 258
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v1, 0x3

    if-eq p0, v1, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    return v0
.end method

.method abstract rebuildConstructed(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 443
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERTaggedObject;

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    iget v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method toDLObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 5

    .line 448
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->explicitness:I

    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    iget v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLTaggedObject;-><init>(IIILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagClass:I

    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->tagNo:I

    invoke-static {v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Util;->getTagText(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->obj:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
