.class Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;
.super Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;
.source "IndefiniteLengthInputStream.java"


# instance fields
.field private _b1:I

.field private _b2:I

.field private _eofOn00:Z

.field private _eofReached:Z


# direct methods
.method constructor <init>(Ljava/io/InputStream;I)V
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;-><init>(Ljava/io/InputStream;I)V

    const/4 p2, 0x0

    .line 12
    iput-boolean p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofReached:Z

    const/4 p2, 0x1

    .line 13
    iput-boolean p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofOn00:Z

    .line 22
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p2

    iput p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    .line 23
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    if-ltz p1, :cond_1b

    .line 31
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->checkForEof()Z

    return-void

    .line 28
    :cond_1b
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method private checkForEof()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofReached:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofOn00:Z

    if-eqz v0, :cond_16

    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    if-nez v0, :cond_16

    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    if-nez v0, :cond_16

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofReached:Z

    .line 46
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->setParentEofDetect(Z)V

    .line 48
    :cond_16
    iget-boolean p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofReached:Z

    return p0
.end method


# virtual methods
.method public read()I
    .registers 4

    .line 91
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->checkForEof()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 96
    :cond_8
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_19

    .line 104
    iget v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    .line 106
    iget v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    iput v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    .line 107
    iput v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    return v1

    .line 101
    :cond_19
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public read([BII)I
    .registers 6

    .line 55
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofOn00:Z

    if-nez v0, :cond_47

    const/4 v0, 0x3

    if-ge p3, v0, :cond_8

    goto :goto_47

    .line 60
    :cond_8
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofReached:Z

    if-eqz v0, :cond_e

    const/4 p0, -0x1

    return p0

    .line 65
    :cond_e
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    add-int/lit8 v1, p2, 0x2

    add-int/lit8 p3, p3, -0x2

    invoke-virtual {v0, p1, v1, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p3

    if-ltz p3, :cond_41

    .line 73
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    .line 74
    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    .line 76
    iget-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b1:I

    .line 77
    iget-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/LimitedInputStream;->_in:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_b2:I

    if-ltz p1, :cond_3b

    add-int/lit8 p3, p3, 0x2

    return p3

    .line 82
    :cond_3b
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 70
    :cond_41
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 57
    :cond_47
    :goto_47
    invoke-super {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    return p0
.end method

.method setEofOn00(Z)V
    .registers 2

    .line 37
    iput-boolean p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->_eofOn00:Z

    .line 38
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/IndefiniteLengthInputStream;->checkForEof()Z

    return-void
.end method
