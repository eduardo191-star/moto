.class public abstract Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
.source "ASN1External.java"


# static fields
.field static final TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;


# instance fields
.field dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

.field directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

.field encoding:I

.field externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

.field indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 13
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External$1;

    const-class v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External$1;-><init>(Ljava/lang/Class;I)V

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    return-void
.end method

.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;ILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)V
    .registers 6

    .line 112
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    .line 113
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 114
    iput-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    .line 115
    iput-object p3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    .line 116
    invoke-static {p4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->checkEncoding(I)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    .line 117
    invoke-static {p4, p5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->checkExternalContent(ILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    return-void
.end method

.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;)V
    .registers 6

    .line 64
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;-><init>()V

    const/4 v0, 0x0

    .line 67
    invoke-static {p1, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->getObjFromSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    .line 68
    instance-of v2, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const/4 v3, 0x1

    if-eqz v2, :cond_16

    .line 70
    check-cast v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    iput-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 71
    invoke-static {p1, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->getObjFromSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    move v0, v3

    .line 73
    :cond_16
    instance-of v2, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    if-eqz v2, :cond_24

    .line 75
    check-cast v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    iput-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    add-int/lit8 v0, v0, 0x1

    .line 76
    invoke-static {p1, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->getObjFromSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    .line 78
    :cond_24
    instance-of v2, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;

    if-nez v2, :cond_30

    .line 80
    iput-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    add-int/lit8 v0, v0, 0x1

    .line 81
    invoke-static {p1, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->getObjFromSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v1

    .line 84
    :cond_30
    invoke-virtual {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result p1

    add-int/2addr v0, v3

    if-ne p1, v0, :cond_55

    .line 89
    instance-of p1, v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;

    if-eqz p1, :cond_4e

    .line 95
    check-cast v1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;

    .line 96
    invoke-virtual {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getTagNo()I

    move-result p1

    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->checkEncoding(I)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    .line 97
    invoke-static {v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->getExternalContent(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    return-void

    .line 91
    :cond_4e
    const-string p0, "No tagged object found in sequence. Structure doesn\'t seem to be of type External"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 86
    :cond_55
    const-string p0, "input sequence too large"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static checkEncoding(I)I
    .registers 2

    if-ltz p0, :cond_6

    const/4 v0, 0x2

    if-gt p0, v0, :cond_6

    return p0

    .line 240
    :cond_6
    const-string v0, "invalid encoding value: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method private static checkExternalContent(ILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_7

    return-object p1

    .line 253
    :cond_7
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 251
    :cond_e
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->TYPE:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1UniversalType;->checkedCast(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0
.end method

.method private static getExternalContent(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 6

    .line 261
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getTagClass()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getTagNo()I

    move-result v1

    const/16 v2, 0x80

    .line 262
    const-string v3, "invalid tag: "

    if-ne v2, v0, :cond_33

    if-eqz v1, :cond_2a

    const/4 v2, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_25

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1c

    .line 274
    invoke-static {p0, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->getInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    move-result-object p0

    return-object p0

    .line 276
    :cond_1c
    invoke-static {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Util;->getTagText(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 272
    :cond_25
    invoke-static {p0, v4}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;Z)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object p0

    return-object p0

    .line 270
    :cond_2a
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1TaggedObject;->getExplicitBaseObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Object;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 264
    :cond_33
    invoke-static {v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Util;->getTagText(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getObjFromSequence(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 3

    .line 282
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v0

    if-le v0, p1, :cond_f

    .line 287
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    return-object p0

    .line 284
    :cond_f
    const-string p0, "too few objects in input sequence"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method asn1Equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 163
    :cond_4
    instance-of v1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 168
    :cond_a
    check-cast p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;

    .line 170
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    iget-object v3, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-static {v1, v3}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    iget-object v3, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    .line 171
    invoke-static {v1, v3}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    iget-object v3, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    .line 172
    invoke-static {v1, v3}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    iget v3, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    if-ne v1, v3, :cond_3b

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    iget-object p1, p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    .line 174
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->equals(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)Z

    move-result p0

    if-eqz p0, :cond_3b

    return v0

    :cond_3b
    return v2
.end method

.method abstract buildSequence()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;
.end method

.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 4

    const/16 v0, 0x28

    .line 129
    invoke-virtual {p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    .line 130
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->buildSequence()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method encodedLength(Z)I
    .registers 2

    .line 124
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->buildSequence()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-static {v0}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    .line 146
    invoke-static {v1}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    .line 147
    invoke-static {v1}, Lcom/android/wifi/x/org/bouncycastle/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v0, v1

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    xor-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    .line 149
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method toDERObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;
    .registers 7

    .line 135
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternal;

    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->directReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->indirectReference:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;

    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->dataValueDescriptor:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    iget v4, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->encoding:I

    iget-object v5, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1External;->externalContent:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    invoke-direct/range {v0 .. v5}, Lcom/android/wifi/x/org/bouncycastle/asn1/DERExternal;-><init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1ObjectIdentifier;Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Integer;Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;ILcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)V

    return-object v0
.end method
