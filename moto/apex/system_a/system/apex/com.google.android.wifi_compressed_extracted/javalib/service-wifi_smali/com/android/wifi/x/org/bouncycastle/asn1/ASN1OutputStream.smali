.class public Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;
.super Ljava/lang/Object;
.source "ASN1OutputStream.java"


# instance fields
.field private os:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->os:Ljava/io/OutputStream;

    return-void
.end method

.method public static create(Ljava/io/OutputStream;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;
    .registers 2

    .line 14
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public static create(Ljava/io/OutputStream;Ljava/lang/String;)Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;
    .registers 3

    .line 19
    const-string v0, "DER"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 21
    new-instance p1, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;

    invoke-direct {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object p1

    .line 23
    :cond_e
    const-string v0, "DL"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 25
    new-instance p1, Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;

    invoke-direct {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object p1

    .line 29
    :cond_1c
    new-instance p1, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;

    invoke-direct {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object p1
.end method

.method static getLengthOfDL(I)I
    .registers 2

    .line 0
    const/16 v0, 0x80

    if-ge p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 v0, 0x2

    :goto_7
    ushr-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_e
    return v0
.end method

.method static getLengthOfEncodingDL(ZI)I
    .registers 3

    .line 253
    invoke-static {p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->getLengthOfDL(I)I

    move-result v0

    add-int/2addr p0, v0

    add-int/2addr p0, p1

    return p0
.end method

.method static getLengthOfIdentifier(I)I
    .registers 2

    .line 0
    const/16 v0, 0x1f

    if-ge p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 v0, 0x2

    :goto_7
    ushr-int/lit8 p0, p0, 0x7

    if-eqz p0, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_e
    return v0
.end method


# virtual methods
.method flushInternal()V
    .registers 1

    .line 0
    return-void
.end method

.method getDERSubStream()Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;
    .registers 2

    .line 79
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->os:Ljava/io/OutputStream;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DEROutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method getDLSubStream()Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;
    .registers 2

    .line 84
    new-instance v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;

    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->os:Ljava/io/OutputStream;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DLOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method final write(I)V
    .registers 2

    .line 114
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->os:Ljava/io/OutputStream;

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method final write([BII)V
    .registers 4

    .line 119
    iget-object p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->os:Ljava/io/OutputStream;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method final writeDL(I)V
    .registers 7

    const/16 v0, 0x80

    if-ge p1, v0, :cond_8

    .line 91
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void

    :cond_8
    const/4 v1, 0x5

    .line 95
    new-array v2, v1, [B

    :goto_b
    add-int/lit8 v3, v1, -0x1

    int-to-byte v4, p1

    .line 100
    aput-byte v4, v2, v3

    ushr-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_22

    rsub-int/lit8 p1, v3, 0x5

    add-int/lit8 v1, v1, -0x2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    .line 106
    aput-byte p1, v2, v1

    rsub-int/lit8 p1, v3, 0x6

    .line 108
    invoke-virtual {p0, v2, v1, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    return-void

    :cond_22
    move v1, v3

    goto :goto_b
.end method

.method writeElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 6

    .line 125
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_11

    .line 127
    aget-object v2, p1, v1

    invoke-interface {v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;->toASN1Primitive()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p0, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return-void
.end method

.method final writeEncodingDL(ZIB)V
    .registers 4

    .line 133
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    const/4 p1, 0x1

    .line 134
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    .line 135
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void
.end method

.method final writeEncodingDL(ZIB[BII)V
    .registers 7

    .line 156
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    add-int/lit8 p1, p6, 0x1

    .line 157
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    .line 158
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 159
    invoke-virtual {p0, p4, p5, p6}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    return-void
.end method

.method final writeEncodingDL(ZI[B)V
    .registers 4

    .line 140
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    .line 141
    array-length p1, p3

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    const/4 p1, 0x0

    .line 142
    array-length p2, p3

    invoke-virtual {p0, p3, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    return-void
.end method

.method final writeEncodingDL(ZI[BII)V
    .registers 6

    .line 148
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    .line 149
    invoke-virtual {p0, p5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    .line 150
    invoke-virtual {p0, p3, p4, p5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    return-void
.end method

.method final writeEncodingDL(ZI[BIIB)V
    .registers 7

    .line 165
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    add-int/lit8 p1, p5, 0x1

    .line 166
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeDL(I)V

    .line 167
    invoke-virtual {p0, p3, p4, p5}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    .line 168
    invoke-virtual {p0, p6}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void
.end method

.method final writeEncodingIL(ZI[Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V
    .registers 4

    .line 180
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    const/16 p1, 0x80

    .line 181
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 182
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->writeElements([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;)V

    const/4 p1, 0x0

    .line 183
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    .line 184
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void
.end method

.method final writeIdentifier(ZI)V
    .registers 3

    if-eqz p1, :cond_5

    .line 191
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    :cond_5
    return-void
.end method

.method final writeIdentifier(ZII)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/16 p1, 0x1f

    if-ge p3, p1, :cond_d

    or-int p1, p2, p3

    .line 203
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void

    :cond_d
    const/4 v0, 0x6

    .line 207
    new-array v0, v0, [B

    and-int/lit8 v1, p3, 0x7f

    int-to-byte v1, v1

    const/4 v2, 0x5

    .line 210
    aput-byte v1, v0, v2

    :goto_16
    const/16 v1, 0x7f

    if-le p3, v1, :cond_26

    ushr-int/lit8 p3, p3, 0x7

    add-int/lit8 v2, v2, -0x1

    and-int/lit8 v1, p3, 0x7f

    or-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    .line 214
    aput-byte v1, v0, v2

    goto :goto_16

    :cond_26
    add-int/lit8 v2, v2, -0x1

    or-int/2addr p1, p2

    int-to-byte p1, p1

    .line 217
    aput-byte p1, v0, v2

    rsub-int/lit8 p1, v2, 0x6

    .line 219
    invoke-virtual {p0, v0, v2, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;->write([BII)V

    return-void
.end method

.method writePrimitive(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;Z)V
    .registers 3

    .line 225
    invoke-virtual {p1, p0, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    return-void
.end method

.method writePrimitives([Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;)V
    .registers 6

    .line 230
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_d

    .line 232
    aget-object v2, p1, v1

    const/4 v3, 0x1

    invoke-virtual {v2, p0, v3}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Primitive;->encode(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1OutputStream;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_d
    return-void
.end method
