.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;
.super Ljava/lang/Object;
.source "ASN1EncodableVector.java"


# static fields
.field static final EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;


# instance fields
.field private copyOnWrite:Z

.field private elementCount:I

.field private elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 8
    new-array v0, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/16 v0, 0xa

    .line 18
    invoke-direct {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_14

    if-nez p1, :cond_a

    .line 28
    sget-object p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    goto :goto_c

    :cond_a
    new-array p1, p1, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    :goto_c
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    .line 30
    iput-boolean p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->copyOnWrite:Z

    return-void

    .line 25
    :cond_14
    const-string p0, "\'initialCapacity\' must not be negative"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method static cloneElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 3

    .line 172
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_7

    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-object p0

    :cond_7
    invoke-virtual {p0}, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-object p0
.end method

.method private reallocate(I)V
    .registers 5

    .line 160
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    shr-int/lit8 v1, p1, 0x1

    add-int/2addr p1, v1

    .line 161
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 163
    new-array p1, p1, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 164
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 166
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 167
    iput-boolean v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->copyOnWrite:Z

    return-void
.end method


# virtual methods
.method public add(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 5

    if-eqz p1, :cond_1e

    .line 40
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v0, v0

    .line 41
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-le v1, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    .line 42
    :goto_d
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->copyOnWrite:Z

    or-int/2addr v0, v2

    if-eqz v0, :cond_15

    .line 44
    invoke-direct {p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->reallocate(I)V

    .line 47
    :cond_15
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    aput-object p1, v0, v2

    .line 48
    iput v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    return-void

    .line 37
    :cond_1e
    const-string p0, "\'element\' cannot be null"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    return-void
.end method

.method copyElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 4

    .line 130
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    if-nez v0, :cond_7

    .line 132
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-object p0

    .line 135
    :cond_7
    new-array v1, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    .line 136
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public get(I)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 4

    .line 110
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    if-ge p1, v0, :cond_9

    .line 115
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    aget-object p0, p0, p1

    return-object p0

    .line 112
    :cond_9
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " >= "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 1

    .line 125
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    return p0
.end method

.method takeElements()[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;
    .registers 4

    .line 142
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elementCount:I

    if-nez v0, :cond_7

    .line 144
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->EMPTY_ELEMENTS:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    return-object p0

    .line 147
    :cond_7
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    array-length v2, v1

    if-ne v2, v0, :cond_10

    const/4 v0, 0x1

    .line 149
    iput-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1EncodableVector;->copyOnWrite:Z

    return-object v1

    .line 153
    :cond_10
    new-array p0, v0, [Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v2, 0x0

    .line 154
    invoke-static {v1, v2, p0, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method
