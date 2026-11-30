.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;
.super Ljava/lang/Object;
.source "DexReader.java"


# instance fields
.field public final dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private offset:I


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;I)V
    .registers 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    .line 44
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method private readUleb128(Z)I
    .registers 13

    .line 126
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int v3, v1, v2

    .line 129
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v4, v3, 0x1

    .line 131
    aget-byte v5, v0, v3

    and-int/lit16 v6, v5, 0xff

    const/16 v7, 0x7f

    if-le v6, v7, :cond_70

    add-int/lit8 v6, v3, 0x2

    .line 133
    aget-byte v4, v0, v4

    and-int/lit16 v8, v4, 0xff

    and-int/2addr v5, v7

    and-int/2addr v4, v7

    const/4 v9, 0x7

    shl-int/2addr v4, v9

    or-int/2addr v4, v5

    if-le v8, v7, :cond_6d

    add-int/lit8 v5, v3, 0x3

    .line 136
    aget-byte v6, v0, v6

    and-int/lit16 v8, v6, 0xff

    and-int/2addr v6, v7

    shl-int/lit8 v6, v6, 0xe

    or-int/2addr v6, v4

    if-le v8, v7, :cond_6b

    add-int/lit8 v4, v3, 0x4

    .line 139
    aget-byte v5, v0, v5

    and-int/lit16 v8, v5, 0xff

    and-int/2addr v5, v7

    shl-int/lit8 v5, v5, 0x15

    or-int/2addr v6, v5

    if-le v8, v7, :cond_70

    add-int/lit8 v3, v3, 0x5

    .line 142
    aget-byte v0, v0, v4

    if-ltz v0, :cond_5b

    and-int/lit8 v4, v0, 0xf

    if-le v4, v9, :cond_56

    if-eqz p1, :cond_46

    goto :goto_56

    .line 152
    :cond_46
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered valid uleb128 that is out of range at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_56
    :goto_56
    shl-int/lit8 p1, v0, 0x1c

    or-int/2addr v6, p1

    move v4, v3

    goto :goto_70

    .line 146
    :cond_5b
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 147
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_6b
    move v4, v5

    goto :goto_70

    :cond_6d
    move v10, v6

    move v6, v4

    move v4, v10

    :cond_70
    :goto_70
    sub-int/2addr v4, v1

    .line 162
    iput v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v6
.end method


# virtual methods
.method public getOffset()I
    .registers 1

    .line 47
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return p0
.end method

.method public moveRelative(I)V
    .registers 3

    .line 373
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public readByte()I
    .registers 3

    .line 366
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    .line 367
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 368
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readSizedInt(I)I
    .registers 7

    .line 384
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, v1

    .line 385
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v3, 0x1

    if-eq p1, v3, :cond_68

    const/4 v3, 0x2

    if-eq p1, v3, :cond_5d

    const/4 v3, 0x3

    if-eq p1, v3, :cond_49

    const/4 v3, 0x4

    if-ne p1, v3, :cond_33

    .line 390
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x3

    aget-byte v0, v0, v4

    shl-int/lit8 v0, v0, 0x18

    :goto_31
    or-int/2addr v0, v3

    goto :goto_6a

    .line 408
    :cond_33
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized int at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 396
    :cond_49
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v0, v0, v4

    shl-int/lit8 v0, v0, 0x10

    goto :goto_31

    .line 401
    :cond_5d
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v0, v0, v4

    shl-int/lit8 v0, v0, 0x8

    goto :goto_31

    .line 405
    :cond_68
    aget-byte v0, v0, v2

    :goto_6a
    add-int/2addr v2, p1

    sub-int/2addr v2, v1

    .line 410
    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v0
.end method

.method public readSizedLong(I)J
    .registers 15

    .line 543
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, v1

    .line 544
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/16 v3, 0x30

    const/16 v4, 0x28

    const/16 v5, 0x20

    const/16 v6, 0x18

    const-wide/16 v7, 0xff

    packed-switch p1, :pswitch_data_152

    .line 601
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized long at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 549
    :pswitch_2c
    aget-byte v9, v0, v2

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v10, v2, 0x1

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v9, v10

    add-int/lit8 v10, v2, 0x2

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v9, v10

    int-to-long v9, v9

    add-int/lit8 v11, v2, 0x3

    aget-byte v11, v0, v11

    int-to-long v11, v11

    and-long/2addr v11, v7

    shl-long/2addr v11, v6

    or-long/2addr v9, v11

    add-int/lit8 v6, v2, 0x4

    aget-byte v6, v0, v6

    int-to-long v11, v6

    and-long/2addr v11, v7

    shl-long v5, v11, v5

    or-long/2addr v5, v9

    add-int/lit8 v9, v2, 0x5

    aget-byte v9, v0, v9

    int-to-long v9, v9

    and-long/2addr v9, v7

    shl-long/2addr v9, v4

    or-long v4, v5, v9

    add-int/lit8 v6, v2, 0x6

    aget-byte v6, v0, v6

    int-to-long v9, v6

    and-long v6, v9, v7

    shl-long/2addr v6, v3

    or-long v3, v4, v6

    add-int/lit8 v5, v2, 0x7

    aget-byte v0, v0, v5

    int-to-long v5, v0

    const/16 v0, 0x38

    shl-long/2addr v5, v0

    :goto_6f
    or-long/2addr v3, v5

    goto/16 :goto_14c

    .line 559
    :pswitch_72
    aget-byte v9, v0, v2

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v10, v2, 0x1

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v9, v10

    add-int/lit8 v10, v2, 0x2

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v9, v10

    int-to-long v9, v9

    add-int/lit8 v11, v2, 0x3

    aget-byte v11, v0, v11

    int-to-long v11, v11

    and-long/2addr v11, v7

    shl-long/2addr v11, v6

    or-long/2addr v9, v11

    add-int/lit8 v6, v2, 0x4

    aget-byte v6, v0, v6

    int-to-long v11, v6

    and-long/2addr v11, v7

    shl-long v5, v11, v5

    or-long/2addr v5, v9

    add-int/lit8 v9, v2, 0x5

    aget-byte v9, v0, v9

    int-to-long v9, v9

    and-long/2addr v7, v9

    shl-long/2addr v7, v4

    or-long v4, v5, v7

    add-int/lit8 v6, v2, 0x6

    aget-byte v0, v0, v6

    int-to-long v6, v0

    shl-long/2addr v6, v3

    or-long v3, v4, v6

    goto/16 :goto_14c

    .line 568
    :pswitch_ad
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v9, v2, 0x1

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v3, v9

    add-int/lit8 v9, v2, 0x2

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x10

    or-int/2addr v3, v9

    int-to-long v9, v3

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, v0, v3

    int-to-long v11, v3

    and-long/2addr v11, v7

    shl-long/2addr v11, v6

    or-long/2addr v9, v11

    add-int/lit8 v3, v2, 0x4

    aget-byte v3, v0, v3

    int-to-long v11, v3

    and-long v6, v11, v7

    shl-long v5, v6, v5

    or-long/2addr v5, v9

    add-int/lit8 v3, v2, 0x5

    aget-byte v0, v0, v3

    int-to-long v7, v0

    shl-long v3, v7, v4

    or-long/2addr v3, v5

    goto :goto_14c

    .line 576
    :pswitch_df
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    int-to-long v3, v3

    add-int/lit8 v9, v2, 0x3

    aget-byte v9, v0, v9

    int-to-long v9, v9

    and-long/2addr v7, v9

    shl-long v6, v7, v6

    or-long/2addr v3, v6

    add-int/lit8 v6, v2, 0x4

    aget-byte v0, v0, v6

    int-to-long v6, v0

    shl-long v5, v6, v5

    goto/16 :goto_6f

    .line 583
    :pswitch_108
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    int-to-long v3, v3

    add-int/lit8 v5, v2, 0x3

    aget-byte v0, v0, v5

    int-to-long v7, v0

    shl-long v5, v7, v6

    goto/16 :goto_6f

    .line 589
    :pswitch_128
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v0, v0, v4

    shl-int/lit8 v0, v0, 0x10

    :goto_13b
    or-int/2addr v0, v3

    :goto_13c
    int-to-long v3, v0

    goto :goto_14c

    .line 594
    :pswitch_13e
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v0, v0, v4

    shl-int/lit8 v0, v0, 0x8

    goto :goto_13b

    .line 598
    :pswitch_149
    aget-byte v0, v0, v2

    goto :goto_13c

    :goto_14c
    add-int/2addr v2, p1

    sub-int/2addr v2, v1

    .line 604
    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-wide v3

    nop

    :pswitch_data_152
    .packed-switch 0x1
        :pswitch_149
        :pswitch_13e
        :pswitch_128
        :pswitch_108
        :pswitch_df
        :pswitch_ad
        :pswitch_72
        :pswitch_2c
    .end packed-switch
.end method

.method public readSizedRightExtendedInt(I)I
    .registers 7

    .line 445
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, v1

    .line 446
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v3, 0x1

    if-eq p1, v3, :cond_68

    const/4 v3, 0x2

    if-eq p1, v3, :cond_5d

    const/4 v3, 0x3

    if-eq p1, v3, :cond_49

    const/4 v3, 0x4

    if-ne p1, v3, :cond_33

    .line 451
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x3

    aget-byte v0, v0, v4

    :goto_2f
    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v3

    goto :goto_6c

    .line 469
    :cond_33
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 470
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized, right extended int at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 457
    :cond_49
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x2

    aget-byte v0, v0, v4

    goto :goto_2f

    .line 462
    :cond_5d
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    add-int/lit8 v4, v2, 0x1

    aget-byte v0, v0, v4

    goto :goto_2f

    .line 466
    :cond_68
    aget-byte v0, v0, v2

    shl-int/lit8 v0, v0, 0x18

    :goto_6c
    add-int/2addr v2, p1

    sub-int/2addr v2, v1

    .line 472
    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v0
.end method

.method public readSizedRightExtendedLong(I)J
    .registers 16

    .line 477
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, v1

    .line 478
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/16 v3, 0x18

    const/16 v4, 0x20

    const/16 v5, 0x28

    const/16 v6, 0x30

    const/16 v7, 0x38

    const-wide/16 v8, 0xff

    packed-switch p1, :pswitch_data_140

    .line 535
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 536
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized, right extended long at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 483
    :pswitch_2e
    aget-byte v10, v0, v2

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v11, v2, 0x1

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v10, v11

    add-int/lit8 v11, v2, 0x2

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x10

    or-int/2addr v10, v11

    int-to-long v10, v10

    add-int/lit8 v12, v2, 0x3

    aget-byte v12, v0, v12

    int-to-long v12, v12

    and-long/2addr v12, v8

    shl-long/2addr v12, v3

    or-long/2addr v10, v12

    add-int/lit8 v3, v2, 0x4

    aget-byte v3, v0, v3

    int-to-long v12, v3

    and-long/2addr v12, v8

    shl-long v3, v12, v4

    or-long/2addr v3, v10

    add-int/lit8 v10, v2, 0x5

    aget-byte v10, v0, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v5

    or-long/2addr v3, v10

    add-int/lit8 v5, v2, 0x6

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x7

    aget-byte v0, v0, v5

    :goto_6b
    int-to-long v5, v0

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    goto/16 :goto_13a

    .line 493
    :pswitch_70
    aget-byte v10, v0, v2

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    add-int/lit8 v11, v2, 0x1

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x10

    or-int/2addr v10, v11

    int-to-long v10, v10

    add-int/lit8 v12, v2, 0x2

    aget-byte v12, v0, v12

    int-to-long v12, v12

    and-long/2addr v12, v8

    shl-long/2addr v12, v3

    or-long/2addr v10, v12

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, v0, v3

    int-to-long v12, v3

    and-long/2addr v12, v8

    shl-long v3, v12, v4

    or-long/2addr v3, v10

    add-int/lit8 v10, v2, 0x4

    aget-byte v10, v0, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v5

    or-long/2addr v3, v10

    add-int/lit8 v5, v2, 0x5

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x6

    aget-byte v0, v0, v5

    goto :goto_6b

    .line 502
    :pswitch_a7
    aget-byte v10, v0, v2

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    int-to-long v10, v10

    add-int/lit8 v12, v2, 0x1

    aget-byte v12, v0, v12

    int-to-long v12, v12

    and-long/2addr v12, v8

    shl-long/2addr v12, v3

    or-long/2addr v10, v12

    add-int/lit8 v3, v2, 0x2

    aget-byte v3, v0, v3

    int-to-long v12, v3

    and-long/2addr v12, v8

    shl-long v3, v12, v4

    or-long/2addr v3, v10

    add-int/lit8 v10, v2, 0x3

    aget-byte v10, v0, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v5

    or-long/2addr v3, v10

    add-int/lit8 v5, v2, 0x4

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x5

    aget-byte v0, v0, v5

    goto :goto_6b

    .line 510
    :pswitch_d5
    aget-byte v10, v0, v2

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v3

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v0, v3

    int-to-long v12, v3

    and-long/2addr v12, v8

    shl-long v3, v12, v4

    or-long/2addr v3, v10

    add-int/lit8 v10, v2, 0x2

    aget-byte v10, v0, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v5

    or-long/2addr v3, v10

    add-int/lit8 v5, v2, 0x3

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x4

    aget-byte v0, v0, v5

    goto/16 :goto_6b

    .line 517
    :pswitch_fa
    aget-byte v3, v0, v2

    int-to-long v10, v3

    and-long/2addr v10, v8

    shl-long v3, v10, v4

    add-int/lit8 v10, v2, 0x1

    aget-byte v10, v0, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    shl-long/2addr v10, v5

    or-long/2addr v3, v10

    add-int/lit8 v5, v2, 0x2

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x3

    aget-byte v0, v0, v5

    goto/16 :goto_6b

    .line 523
    :pswitch_117
    aget-byte v3, v0, v2

    int-to-long v3, v3

    and-long/2addr v3, v8

    shl-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x1

    aget-byte v5, v0, v5

    int-to-long v10, v5

    and-long/2addr v8, v10

    shl-long v5, v8, v6

    or-long/2addr v3, v5

    add-int/lit8 v5, v2, 0x2

    aget-byte v0, v0, v5

    goto/16 :goto_6b

    .line 528
    :pswitch_12b
    aget-byte v3, v0, v2

    int-to-long v3, v3

    and-long/2addr v3, v8

    shl-long/2addr v3, v6

    add-int/lit8 v5, v2, 0x1

    aget-byte v0, v0, v5

    goto/16 :goto_6b

    .line 532
    :pswitch_136
    aget-byte v0, v0, v2

    int-to-long v3, v0

    shl-long/2addr v3, v7

    :goto_13a
    add-int/2addr v2, p1

    sub-int/2addr v2, v1

    .line 538
    iput v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-wide v3

    nop

    :pswitch_data_140
    .packed-switch 0x1
        :pswitch_136
        :pswitch_12b
        :pswitch_117
        :pswitch_fa
        :pswitch_d5
        :pswitch_a7
        :pswitch_70
        :pswitch_2e
    .end packed-switch
.end method

.method public readSizedSmallUint(I)I
    .registers 8

    .line 415
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int v3, v1, v2

    .line 416
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq p1, v4, :cond_58

    const/4 v4, 0x2

    if-eq p1, v4, :cond_4f

    const/4 v4, 0x3

    if-eq p1, v4, :cond_46

    const/4 v4, 0x4

    if-ne p1, v4, :cond_30

    add-int/lit8 v4, v3, 0x3

    .line 421
    aget-byte v4, v0, v4

    if-ltz v4, :cond_20

    shl-int/lit8 v5, v4, 0x18

    goto :goto_46

    .line 423
    :cond_20
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 424
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered valid sized uint that is out of range at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 438
    :cond_30
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized uint at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_46
    :goto_46
    add-int/lit8 v2, v3, 0x2

    .line 429
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v5, v2

    :cond_4f
    add-int/lit8 v2, v3, 0x1

    .line 432
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v5, v2

    .line 435
    :cond_58
    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v5

    add-int/2addr v3, p1

    sub-int/2addr v3, v1

    .line 440
    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v0
.end method

.method public readSmallUleb128()I
    .registers 2

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readUleb128(Z)I

    move-result p0

    return p0
.end method

.method public readString(I)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x1

    .line 609
    new-array v0, v0, [I

    .line 610
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget-object v2, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget v1, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v1, v3

    invoke-static {v2, v1, p1, v0}, Lcom/android/sdksandbox/tools/smali/util/Utf8Utils;->utf8BytesWithUtf16LengthToString([BII[I)Ljava/lang/String;

    move-result-object p1

    .line 612
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    const/4 v2, 0x0

    aget v0, v0, v2

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-object p1
.end method

.method public readUbyte()I
    .registers 3

    .line 338
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    .line 339
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 340
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public setOffset(I)V
    .registers 2

    .line 48
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public skipByte()V
    .registers 2

    .line 372
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public skipUleb128()V
    .registers 7

    .line 283
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->dexBuf:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    add-int v3, v1, v2

    .line 285
    iget-object v0, v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v4, v3, 0x1

    .line 287
    aget-byte v5, v0, v3

    if-gez v5, :cond_3a

    add-int/lit8 v5, v3, 0x2

    .line 289
    aget-byte v4, v0, v4

    if-gez v4, :cond_39

    add-int/lit8 v4, v3, 0x3

    .line 291
    aget-byte v5, v0, v5

    if-gez v5, :cond_3a

    add-int/lit8 v5, v3, 0x4

    .line 293
    aget-byte v4, v0, v4

    if-gez v4, :cond_39

    add-int/lit8 v4, v3, 0x5

    .line 295
    aget-byte v0, v0, v5

    if-ltz v0, :cond_29

    goto :goto_3a

    .line 297
    :cond_29
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 298
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_39
    move v4, v5

    :cond_3a
    :goto_3a
    sub-int/2addr v4, v1

    .line 305
    iput v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method
