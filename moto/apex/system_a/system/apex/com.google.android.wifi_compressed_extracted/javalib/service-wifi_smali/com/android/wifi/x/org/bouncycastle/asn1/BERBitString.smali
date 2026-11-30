.class public Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;
.source "BERBitString.java"


# instance fields
.field private final elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

.field private final segmentLimit:I


# direct methods
.method public constructor <init>([BI)V
    .registers 4

    const/16 v0, 0x3e8

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .registers 4

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;-><init>([BI)V

    const/4 p1, 0x0

    .line 83
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    .line 84
    iput p3, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    return-void
.end method

.method public constructor <init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;)V
    .registers 3

    const/16 v0, 0x3e8

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;-><init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;I)V

    return-void
.end method

.method public constructor <init>([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;I)V
    .registers 5

    .line 99
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->flattenBitStrings([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;-><init>([BZ)V

    .line 100
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    .line 101
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    return-void
.end method

.method static flattenBitStrings([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;)[B
    .registers 9

    .line 18
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_44

    if-eq v0, v2, :cond_3f

    add-int/lit8 v3, v0, -0x1

    move v4, v1

    move v5, v4

    :goto_b
    if-ge v4, v3, :cond_22

    .line 31
    aget-object v6, p0, v4

    iget-object v6, v6, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    .line 32
    aget-byte v7, v6, v1

    if-nez v7, :cond_1b

    .line 37
    array-length v6, v6

    sub-int/2addr v6, v2

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 34
    :cond_1b
    const-string p0, "only the last nested bitstring can have padding"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 41
    :cond_22
    aget-object v3, p0, v3

    iget-object v3, v3, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    .line 42
    aget-byte v4, v3, v1

    .line 43
    array-length v3, v3

    add-int/2addr v5, v3

    .line 45
    new-array v3, v5, [B

    .line 46
    aput-byte v4, v3, v1

    move v4, v2

    :goto_2f
    if-ge v1, v0, :cond_3e

    .line 51
    aget-object v5, p0, v1

    iget-object v5, v5, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    .line 52
    array-length v6, v5

    sub-int/2addr v6, v2

    .line 53
    invoke-static {v5, v2, v3, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v4, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    :cond_3e
    return-object v3

    .line 25
    :cond_3f
    aget-object p0, p0, v1

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    return-object p0

    .line 23
    :cond_44
    new-array p0, v2, [B

    aput-byte v1, p0, v1

    return-object p0
.end method


# virtual methods
.method encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 15

    .line 151
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->encodeConstructed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    .line 153
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v0, p0

    invoke-static {p1, p2, p0, v1, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z[BII)V

    return-void

    :cond_e
    const/16 v0, 0x23

    .line 157
    invoke-virtual {p1, p2, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    const/16 p2, 0x80

    .line 158
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 160
    iget-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    if-eqz p2, :cond_21

    .line 162
    invoke-virtual {p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writePrimitives([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)V

    :goto_1f
    move-object v3, p1

    goto :goto_4a

    .line 164
    :cond_21
    iget-object p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v0, p2

    const/4 v2, 0x2

    if-ge v0, v2, :cond_28

    goto :goto_1f

    .line 170
    :cond_28
    aget-byte v5, p2, v1

    .line 171
    array-length p2, p2

    add-int/lit8 v0, p2, -0x1

    .line 173
    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    add-int/lit8 v11, v2, -0x1

    .line 181
    :goto_31
    iget-object v6, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    if-le v0, v11, :cond_42

    const/4 v8, 0x0

    sub-int v10, p2, v0

    const/4 v7, 0x1

    move-object v9, v6

    move-object v6, p1

    .line 177
    invoke-static/range {v6 .. v11}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;ZB[BII)V

    move-object v3, v6

    sub-int/2addr v0, v11

    move-object p1, v3

    goto :goto_31

    :cond_42
    move-object v3, p1

    const/4 v4, 0x1

    sub-int v7, p2, v0

    move v8, v0

    .line 181
    invoke-static/range {v3 .. v8}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;ZB[BII)V

    .line 184
    :goto_4a
    invoke-virtual {v3, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 185
    invoke-virtual {v3, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v0, v0

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    if-le v0, p0, :cond_c

    goto :goto_e

    :cond_c
    const/4 p0, 0x0

    return p0

    :cond_e
    :goto_e
    const/4 p0, 0x1

    return p0
.end method

.method encodedLength(Z)I
    .registers 6

    .line 119
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->encodeConstructed()Z

    move-result v0

    if-nez v0, :cond_e

    .line 121
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length p0, p0

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encodedLength(ZI)I

    move-result p0

    return p0

    :cond_e
    if-eqz p1, :cond_12

    const/4 p1, 0x4

    goto :goto_13

    :cond_12
    const/4 p1, 0x3

    .line 126
    :goto_13
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    const/4 v0, 0x0

    .line 128
    :goto_19
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->elements:[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;

    array-length v3, v2

    if-ge v0, v3, :cond_28

    .line 130
    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encodedLength(Z)I

    move-result v2

    add-int/2addr p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_28
    return p1

    .line 133
    :cond_29
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v2, v0

    const/4 v3, 0x2

    if-ge v2, v3, :cond_30

    return p1

    .line 139
    :cond_30
    array-length v0, v0

    sub-int/2addr v0, v3

    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    add-int/lit8 v3, v2, -0x1

    div-int/2addr v0, v3

    .line 140
    invoke-static {v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encodedLength(ZI)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr p1, v2

    .line 142
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitString;->contents:[B

    array-length v2, v2

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/BERBitString;->segmentLimit:I

    sub-int/2addr p0, v1

    mul-int/2addr v0, p0

    sub-int/2addr v2, v0

    .line 143
    invoke-static {v1, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLBitString;->encodedLength(ZI)I

    move-result p0

    add-int/2addr p1, p0

    return p1
.end method
