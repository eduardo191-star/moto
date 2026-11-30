.class public Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;
.super Ljava/lang/Object;
.source "HexEncoder.java"


# instance fields
.field protected final decodingTable:[B

.field protected final encodingTable:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 12
    new-array v0, v0, [B

    fill-array-data v0, :array_16

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->encodingTable:[B

    const/16 v0, 0x80

    .line 21
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->decodingTable:[B

    .line 45
    invoke-virtual {p0}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->initialiseDecodingTable()V

    return-void

    :array_16
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data
.end method


# virtual methods
.method public encode([BIILjava/io/OutputStream;)I
    .registers 13

    const/4 v0, 0x0

    if-gez p3, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x48

    .line 88
    new-array v6, v1, [B

    move v4, p2

    move p2, p3

    :goto_a
    if-lez p2, :cond_20

    const/16 v1, 0x24

    .line 92
    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    .line 93
    invoke-virtual/range {v2 .. v7}, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->encode([BII[BI)I

    move-result p0

    .line 94
    invoke-virtual {p4, v6, v0, p0}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr v4, v5

    sub-int/2addr p2, v5

    move-object p0, v2

    goto :goto_a

    :cond_20
    mul-int/lit8 p3, p3, 0x2

    return p3
.end method

.method public encode([BII[BI)I
    .registers 11

    add-int/2addr p3, p2

    move v0, p5

    :goto_2
    if-ge p2, p3, :cond_1e

    add-int/lit8 v1, p2, 0x1

    .line 56
    aget-byte p2, p1, p2

    and-int/lit16 v2, p2, 0xff

    add-int/lit8 v3, v0, 0x1

    .line 58
    iget-object v4, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->encodingTable:[B

    ushr-int/lit8 v2, v2, 0x4

    aget-byte v2, v4, v2

    aput-byte v2, p4, v0

    add-int/lit8 v0, v0, 0x2

    and-int/lit8 p2, p2, 0xf

    .line 59
    aget-byte p2, v4, p2

    aput-byte p2, p4, v3

    move p2, v1

    goto :goto_2

    :cond_1e
    sub-int/2addr v0, p5

    return v0
.end method

.method protected initialiseDecodingTable()V
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 25
    :goto_2
    iget-object v2, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->decodingTable:[B

    array-length v3, v2

    if-ge v1, v3, :cond_d

    const/4 v3, -0x1

    .line 27
    aput-byte v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 30
    :cond_d
    :goto_d
    iget-object v1, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->encodingTable:[B

    array-length v2, v1

    .line 35
    iget-object v3, p0, Lcom/android/wifi/x/org/bouncycastle/util/encoders/HexEncoder;->decodingTable:[B

    if-ge v0, v2, :cond_1c

    .line 32
    aget-byte v1, v1, v0

    int-to-byte v2, v0

    aput-byte v2, v3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_1c
    const/16 p0, 0x61

    .line 35
    aget-byte p0, v3, p0

    const/16 v0, 0x41

    aput-byte p0, v3, v0

    const/16 p0, 0x62

    .line 36
    aget-byte p0, v3, p0

    const/16 v0, 0x42

    aput-byte p0, v3, v0

    const/16 p0, 0x63

    .line 37
    aget-byte p0, v3, p0

    const/16 v0, 0x43

    aput-byte p0, v3, v0

    const/16 p0, 0x64

    .line 38
    aget-byte p0, v3, p0

    const/16 v0, 0x44

    aput-byte p0, v3, v0

    const/16 p0, 0x65

    .line 39
    aget-byte p0, v3, p0

    const/16 v0, 0x45

    aput-byte p0, v3, v0

    const/16 p0, 0x66

    .line 40
    aget-byte p0, v3, p0

    const/16 v0, 0x46

    aput-byte p0, v3, v0

    return-void
.end method
