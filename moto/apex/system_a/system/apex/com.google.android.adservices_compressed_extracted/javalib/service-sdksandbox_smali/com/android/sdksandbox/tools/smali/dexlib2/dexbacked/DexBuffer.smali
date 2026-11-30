.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
.super Ljava/lang/Object;
.source "DexBuffer.java"


# instance fields
.field final baseOffset:I

.field final buf:[B


# direct methods
.method public constructor <init>([B)V
    .registers 3

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 47
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    return-void
.end method


# virtual methods
.method public readByte(I)I
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p0, p1

    aget-byte p0, v0, p0

    return p0
.end method

.method public readInt(I)I
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 119
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 120
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, v0, p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public readLong(I)J
    .registers 9

    .line 88
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 89
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 90
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    int-to-long v1, p0

    add-int/lit8 p0, p1, 0x3

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 p0, 0x18

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x4

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x20

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x5

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x28

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x6

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x30

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, v0, p1

    int-to-long p0, p0

    const/16 v0, 0x38

    shl-long/2addr p0, v0

    or-long/2addr p0, v1

    return-wide p0
.end method

.method public readLongAsSmallUint(I)I
    .registers 9

    .line 101
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 102
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 103
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    int-to-long v1, p0

    add-int/lit8 p0, p1, 0x3

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 p0, 0x18

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x4

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x20

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x5

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x28

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x6

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x30

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x7

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const/16 p0, 0x38

    shl-long/2addr v3, p0

    or-long v0, v1, v3

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_5f

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-gtz p0, :cond_5f

    long-to-int p0, v0

    return p0

    .line 112
    :cond_5f
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered out-of-range ulong at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public readSmallUint(I)I
    .registers 4

    .line 51
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 52
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 53
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr p0, v0

    if-ltz p0, :cond_25

    return p0

    .line 58
    :cond_25
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered small uint that is out of range at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public readUbyte(I)I
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public readUshort(I)I
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 78
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 79
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    return p0
.end method

.method public readerAt(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;
    .registers 3

    .line 144
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;I)V

    return-object v0
.end method
