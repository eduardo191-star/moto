.class Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;
.source "DefiniteLengthInputStream.java"


# static fields
.field private static final EMPTY_BYTES:[B


# instance fields
.field private final _originalLength:I

.field private _remaining:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 15
    new-array v0, v0, [B

    sput-object v0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->EMPTY_BYTES:[B

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;II)V
    .registers 4

    .line 26
    invoke-direct {p0, p1, p3}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;-><init>(Ljava/io/InputStream;I)V

    if-gtz p2, :cond_13

    if-ltz p2, :cond_c

    const/4 p1, 0x1

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    goto :goto_13

    .line 32
    :cond_c
    const-string p0, "negative lengths not allowed"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 38
    :cond_13
    :goto_13
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_originalLength:I

    .line 39
    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    return-void
.end method


# virtual methods
.method getRemaining()I
    .registers 1

    .line 44
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    return p0
.end method

.method public read()I
    .registers 4

    .line 50
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    .line 55
    :cond_6
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_1a

    .line 62
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v1, :cond_19

    .line 64
    invoke-virtual {p0, v2}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    :cond_19
    return v0

    .line 59
    :cond_1a
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_originalLength:I

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    invoke-static {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream$$ExternalSyntheticBUOutline0;->m(II)V

    const/4 p0, 0x0

    return p0
.end method

.method public read([BII)I
    .registers 5

    .line 73
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    .line 78
    :cond_6
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 79
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ltz p1, :cond_1e

    .line 86
    iget p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    sub-int/2addr p2, p1

    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez p2, :cond_1d

    const/4 p2, 0x1

    .line 88
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    :cond_1d
    return p1

    .line 83
    :cond_1e
    iget p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_originalLength:I

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream$$ExternalSyntheticBUOutline0;->m(II)V

    const/4 p0, 0x0

    return p0
.end method

.method readAllIntoByteArray([B)V
    .registers 6

    .line 97
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    array-length v1, p1

    if-ne v0, v1, :cond_48

    if-nez v0, :cond_8

    return-void

    .line 108
    :cond_8
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->getLimit()I

    move-result v0

    .line 109
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-ge v1, v0, :cond_2a

    .line 114
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    const/4 v2, 0x0

    array-length v3, p1

    invoke-static {v0, p1, v2, v3}, Lcom/android/wifi/x/org/bouncycastle/util/io/Streams;->readFully(Ljava/io/InputStream;[BII)I

    move-result p1

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v1, :cond_22

    const/4 p1, 0x1

    .line 118
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    return-void

    .line 116
    :cond_22
    iget p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_originalLength:I

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    invoke-static {p1, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream$$ExternalSyntheticBUOutline0;->m(II)V

    return-void

    .line 111
    :cond_2a
    new-instance p1, Ljava/io/IOException;

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "corrupted stream - out of bounds length found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " >= "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 99
    :cond_48
    const-string p0, "buffer length not right for data"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method toByteArray()[B
    .registers 5

    .line 124
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v0, :cond_7

    .line 126
    sget-object p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->EMPTY_BYTES:[B

    return-object p0

    .line 130
    :cond_7
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->getLimit()I

    move-result v0

    .line 131
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-ge v1, v0, :cond_2b

    .line 136
    new-array v0, v1, [B

    .line 137
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v1}, Lcom/android/wifi/x/org/bouncycastle/util/io/Streams;->readFully(Ljava/io/InputStream;[BII)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    if-nez v1, :cond_22

    const/4 v1, 0x1

    .line 141
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    return-object v0

    .line 139
    :cond_22
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_originalLength:I

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    invoke-static {v0, p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream$$ExternalSyntheticBUOutline0;->m(II)V

    const/4 p0, 0x0

    return-object p0

    .line 133
    :cond_2b
    new-instance v1, Ljava/io/IOException;

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/DefiniteLengthInputStream;->_remaining:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "corrupted stream - out of bounds length found: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " >= "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
