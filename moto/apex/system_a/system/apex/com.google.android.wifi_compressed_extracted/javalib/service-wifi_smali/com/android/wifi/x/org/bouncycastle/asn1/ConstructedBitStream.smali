.class Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;
.super Ljava/io/InputStream;
.source "ConstructedBitStream.java"


# instance fields
.field private _currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

.field private _currentStream:Ljava/io/InputStream;

.field private _first:Z

.field private final _octetAligned:Z

.field private _padBits:I

.field private final _parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;Z)V
    .registers 4

    .line 19
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    .line 12
    iput-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_first:Z

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    .line 20
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    .line 21
    iput-boolean p2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_octetAligned:Z

    return-void
.end method

.method private getNextParser()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;
    .registers 4

    .line 122
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_parser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1StreamParser;->readObject()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v0

    if-nez v0, :cond_29

    .line 125
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_octetAligned:Z

    if-eqz v0, :cond_27

    iget v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    if-nez v0, :cond_11

    goto :goto_27

    .line 127
    :cond_11
    new-instance v0, Ljava/io/IOException;

    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected octet-aligned bitstring, but found padBits: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27
    :goto_27
    const/4 p0, 0x0

    return-object p0

    .line 133
    :cond_29
    instance-of v1, v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    if-eqz v1, :cond_3c

    .line 135
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    if-nez p0, :cond_34

    .line 140
    check-cast v0, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    return-object v0

    .line 137
    :cond_34
    new-instance p0, Ljava/io/IOException;

    const-string v0, "only the last nested bitstring can have padding"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 143
    :cond_3c
    new-instance p0, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown object encountered: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method getPadBits()I
    .registers 1

    .line 26
    iget p0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    return p0
.end method

.method public read()I
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    const/4 v1, -0x1

    if-nez v0, :cond_1c

    .line 84
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_first:Z

    if-nez v0, :cond_a

    return v1

    .line 89
    :cond_a
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getNextParser()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    if-nez v0, :cond_13

    return v1

    :cond_13
    const/4 v2, 0x0

    .line 95
    iput-boolean v2, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_first:Z

    .line 96
    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getBitStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    .line 101
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_25

    return v0

    .line 108
    :cond_25
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getPadBits()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    .line 109
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getNextParser()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    if-nez v0, :cond_39

    const/4 v0, 0x0

    .line 112
    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    return v1

    .line 116
    :cond_39
    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getBitStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    goto :goto_1c
.end method

.method public read([BII)I
    .registers 9

    .line 31
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-nez v0, :cond_1c

    .line 33
    iget-boolean v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_first:Z

    if-nez v0, :cond_b

    return v2

    .line 38
    :cond_b
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getNextParser()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    if-nez v0, :cond_14

    return v2

    .line 44
    :cond_14
    iput-boolean v1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_first:Z

    .line 45
    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getBitStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    .line 53
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    add-int v3, p2, v1

    sub-int v4, p3, v1

    invoke-virtual {v0, p1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ltz v0, :cond_2c

    add-int/2addr v1, v0

    if-ne v1, p3, :cond_1c

    return v1

    .line 66
    :cond_2c
    iget-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getPadBits()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_padBits:I

    .line 67
    invoke-direct {p0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->getNextParser()Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentParser:Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;

    if-nez v0, :cond_44

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    const/4 p0, 0x1

    if-ge v1, p0, :cond_43

    return v2

    :cond_43
    return v1

    .line 74
    :cond_44
    invoke-interface {v0}, Lcom/android/wifi/x/org/bouncycastle/asn1/ASN1BitStringParser;->getBitStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/asn1/ConstructedBitStream;->_currentStream:Ljava/io/InputStream;

    goto :goto_1c
.end method
