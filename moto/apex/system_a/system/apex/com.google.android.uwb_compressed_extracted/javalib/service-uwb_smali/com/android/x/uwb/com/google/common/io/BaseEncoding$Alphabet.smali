.class final Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;
.super Ljava/lang/Object;
.source "BaseEncoding.java"


# instance fields
.field final bitsPerChar:I

.field final bytesPerChunk:I

.field private final chars:[C

.field final charsPerChunk:I

.field private final decodabet:[B

.field private final ignoreCase:Z

.field final mask:I

.field private final name:Ljava/lang/String;

.field private final validPadding:[Z


# direct methods
.method constructor <init>(Ljava/lang/String;[C)V
    .registers 5

    .line 446
    invoke-static {p2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decodabetFor([C)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;-><init>(Ljava/lang/String;[C[BZ)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;[C[BZ)V
    .registers 8

    .line 449
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 450
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->name:Ljava/lang/String;

    .line 451
    invoke-static {p2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    .line 453
    :try_start_13
    array-length p1, p2

    sget-object v0, Ljava/math/RoundingMode;->UNNECESSARY:Ljava/math/RoundingMode;

    invoke-static {p1, v0}, Lcom/android/x/uwb/com/google/common/math/IntMath;->log2(ILjava/math/RoundingMode;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I
    :try_end_1c
    .catch Ljava/lang/ArithmeticException; {:try_start_13 .. :try_end_1c} :catch_4b

    .line 465
    invoke-static {p1}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    rsub-int/lit8 v1, v0, 0x3

    const/4 v2, 0x1

    shl-int v1, v2, v1

    .line 466
    iput v1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->charsPerChunk:I

    shr-int/2addr p1, v0

    .line 467
    iput p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bytesPerChunk:I

    .line 469
    array-length p1, p2

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->mask:I

    .line 471
    iput-object p3, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decodabet:[B

    .line 473
    new-array p1, v1, [Z

    const/4 p2, 0x0

    .line 474
    :goto_33
    iget p3, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bytesPerChunk:I

    if-ge p2, p3, :cond_46

    mul-int/lit8 p3, p2, 0x8

    .line 475
    iget v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->bitsPerChar:I

    sget-object v1, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    invoke-static {p3, v0, v1}, Lcom/android/x/uwb/com/google/common/math/IntMath;->divide(IILjava/math/RoundingMode;)I

    move-result p3

    aput-boolean v2, p1, p3

    add-int/lit8 p2, p2, 0x1

    goto :goto_33

    .line 477
    :cond_46
    iput-object p1, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->validPadding:[Z

    .line 478
    iput-boolean p4, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->ignoreCase:Z

    return-void

    :catch_4b
    move-exception p0

    .line 455
    new-instance p1, Ljava/lang/IllegalArgumentException;

    array-length p2, p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Illegal alphabet length "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;)[C
    .registers 1

    .line 433
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    return-object p0
.end method

.method private static decodabetFor([C)[B
    .registers 10

    const/16 v0, 0x80

    .line 482
    new-array v1, v0, [B

    const/4 v2, -0x1

    .line 483
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    const/4 v3, 0x0

    move v4, v3

    .line 484
    :goto_a
    array-length v5, p0

    if-ge v4, v5, :cond_2b

    .line 485
    aget-char v5, p0, v4

    const/4 v6, 0x1

    if-ge v5, v0, :cond_14

    move v7, v6

    goto :goto_15

    :cond_14
    move v7, v3

    .line 486
    :goto_15
    const-string v8, "Non-ASCII character: %s"

    invoke-static {v7, v8, v5}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;C)V

    .line 487
    aget-byte v7, v1, v5

    if-ne v7, v2, :cond_1f

    goto :goto_20

    :cond_1f
    move v6, v3

    :goto_20
    const-string v7, "Duplicate character: %s"

    invoke-static {v6, v7, v5}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;C)V

    int-to-byte v6, v4

    .line 488
    aput-byte v6, v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_2b
    return-object v1
.end method


# virtual methods
.method decode(C)I
    .registers 5

    .line 532
    const-string v0, "Unrecognized character: 0x"

    const/16 v1, 0x7f

    if-gt p1, v1, :cond_3f

    .line 535
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decodabet:[B

    aget-byte p0, p0, p1

    const/4 v2, -0x1

    if-ne p0, v2, :cond_3e

    const/16 p0, 0x20

    if-le p1, p0, :cond_28

    if-ne p1, v1, :cond_14

    goto :goto_28

    .line 540
    :cond_14
    new-instance p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized character: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 538
    :cond_28
    :goto_28
    new-instance p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3e
    return p0

    .line 533
    :cond_3f
    new-instance p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$DecodingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method encode(I)C
    .registers 2

    .line 520
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    aget-char p0, p0, p1

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 601
    instance-of v0, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 602
    check-cast p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;

    .line 603
    iget-boolean v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->ignoreCase:Z

    iget-boolean v2, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->ignoreCase:Z

    if-ne v0, v2, :cond_19

    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    iget-object p1, p1, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([C[C)Z

    move-result p0

    if-eqz p0, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_19
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 610
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->chars:[C

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([C)I

    move-result v0

    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->ignoreCase:Z

    if-eqz p0, :cond_d

    const/16 p0, 0x4cf

    goto :goto_f

    :cond_d
    const/16 p0, 0x4d5

    :goto_f
    add-int/2addr v0, p0

    return v0
.end method

.method isValidPaddingStartPosition(I)Z
    .registers 3

    .line 524
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->validPadding:[Z

    iget p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->charsPerChunk:I

    rem-int/2addr p1, p0

    aget-boolean p0, v0, p1

    return p0
.end method

.method public matches(C)Z
    .registers 3

    .line 591
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->decodabet:[B

    array-length v0, p0

    if-ge p1, v0, :cond_c

    aget-byte p0, p0, p1

    const/4 p1, -0x1

    if-eq p0, p1, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 596
    iget-object p0, p0, Lcom/android/x/uwb/com/google/common/io/BaseEncoding$Alphabet;->name:Ljava/lang/String;

    return-object p0
.end method
