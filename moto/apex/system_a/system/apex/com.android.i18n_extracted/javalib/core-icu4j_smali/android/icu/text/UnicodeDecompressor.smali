.class public final Landroid/icu/text/UnicodeDecompressor;
.super Ljava/lang/Object;
.source "UnicodeDecompressor.java"

# interfaces
.implements Landroid/icu/text/SCSU;


# static fields
.field private static final greylist-max-o BUFSIZE:I = 0x3


# instance fields
.field private greylist-max-o fBuffer:[B

.field private greylist-max-o fBufferLength:I

.field private greylist-max-o fCurrentWindow:I

.field private greylist-max-o fMode:I

.field private greylist-max-o fOffsets:[I


# direct methods
.method public constructor greylist-max-o <init>()V
    .registers 3

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const/4 v0, 0x0

    iput v0, p0, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 85
    const/16 v1, 0x8

    new-array v1, v1, [I

    iput-object v1, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    .line 88
    iput v0, p0, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 94
    const/4 v1, 0x3

    new-array v1, v1, [B

    iput-object v1, p0, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    .line 97
    iput v0, p0, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 106
    invoke-virtual {p0}, Landroid/icu/text/UnicodeDecompressor;->reset()V

    .line 107
    return-void
.end method

.method public static greylist-max-o decompress([B)Ljava/lang/String;
    .registers 3
    .param p0, "buffer"    # [B

    .line 116
    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/icu/text/UnicodeDecompressor;->decompress([BII)[C

    move-result-object v0

    .line 117
    .local v0, "buf":[C
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    return-object v1
.end method

.method public static greylist-max-o decompress([BII)[C
    .registers 13
    .param p0, "buffer"    # [B
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 129
    new-instance v0, Landroid/icu/text/UnicodeDecompressor;

    invoke-direct {v0}, Landroid/icu/text/UnicodeDecompressor;-><init>()V

    .line 134
    .local v0, "comp":Landroid/icu/text/UnicodeDecompressor;
    sub-int v1, p2, p1

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 135
    .local v8, "len":I
    new-array v9, v8, [C

    .line 137
    .local v9, "temp":[C
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v5, v9

    move v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/icu/text/UnicodeDecompressor;->decompress([BII[I[CII)I

    move-result v1

    .line 140
    .local v1, "charCount":I
    new-array v2, v1, [C

    .line 141
    .local v2, "result":[C
    const/4 v3, 0x0

    invoke-static {v9, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 142
    return-object v2
.end method


# virtual methods
.method public greylist-max-o decompress([BII[I[CII)I
    .registers 26
    .param p1, "byteBuffer"    # [B
    .param p2, "byteBufferStart"    # I
    .param p3, "byteBufferLimit"    # I
    .param p4, "bytesRead"    # [I
    .param p5, "charBuffer"    # [C
    .param p6, "charBufferStart"    # I
    .param p7, "charBufferLimit"    # I

    .line 173
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move-object/from16 v12, p5

    move/from16 v13, p7

    move/from16 v14, p2

    .line 176
    .local v14, "bytePos":I
    move/from16 v15, p6

    .line 179
    .local v15, "ucPos":I
    const/16 v16, 0x0

    .line 183
    .local v16, "aByte":I
    array-length v0, v12

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2b5

    sub-int v0, v13, p6

    if-lt v0, v1, :cond_2b5

    .line 188
    iget v0, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    const/4 v7, 0x0

    if-lez v0, :cond_59

    .line 190
    const/4 v0, 0x0

    .line 193
    .local v0, "newBytes":I
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3d

    .line 194
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    array-length v1, v1

    iget v2, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    sub-int/2addr v1, v2

    .line 197
    .end local v0    # "newBytes":I
    .local v1, "newBytes":I
    sub-int v0, v11, v10

    if-ge v0, v1, :cond_32

    .line 198
    sub-int v0, v11, v10

    .end local v1    # "newBytes":I
    .restart local v0    # "newBytes":I
    goto :goto_33

    .line 197
    .end local v0    # "newBytes":I
    .restart local v1    # "newBytes":I
    :cond_32
    move v0, v1

    .line 200
    .end local v1    # "newBytes":I
    .restart local v0    # "newBytes":I
    :goto_33
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    iget v2, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    invoke-static {v9, v10, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v17, v0

    goto :goto_3f

    .line 193
    :cond_3d
    move/from16 v17, v0

    .line 205
    .end local v0    # "newBytes":I
    .local v17, "newBytes":I
    :goto_3f
    iput v7, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 208
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    iget-object v0, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v5, p5

    move/from16 v6, p6

    move v10, v7

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Landroid/icu/text/UnicodeDecompressor;->decompress([BII[I[CII)I

    move-result v0

    .line 213
    .local v0, "count":I
    add-int/2addr v15, v0

    .line 214
    add-int v14, v14, v17

    goto :goto_5a

    .line 188
    .end local v0    # "count":I
    .end local v17    # "newBytes":I
    :cond_59
    move v10, v7

    .line 219
    :goto_5a
    if-ge v14, v11, :cond_2ab

    if-ge v15, v13, :cond_2ab

    .line 220
    iget v0, v8, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    const/high16 v1, 0x10000

    const/16 v2, 0x80

    packed-switch v0, :pswitch_data_2be

    goto/16 :goto_2a9

    .line 428
    :goto_69
    :pswitch_69
    if-ge v14, v11, :cond_2a9

    if-ge v15, v13, :cond_2a9

    .line 429
    add-int/lit8 v0, v14, 0x1

    .end local v14    # "bytePos":I
    .local v0, "bytePos":I
    aget-byte v3, v9, v14

    and-int/lit16 v3, v3, 0xff

    .line 430
    .end local v16    # "aByte":I
    .local v3, "aByte":I
    packed-switch v3, :pswitch_data_2c6

    .line 506
    if-lt v0, v11, :cond_137

    .line 507
    add-int/lit8 v0, v0, -0x1

    .line 508
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 511
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 512
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 513
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 457
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :pswitch_8d
    add-int/lit8 v4, v0, 0x1

    if-lt v4, v11, :cond_a6

    .line 458
    add-int/lit8 v0, v0, -0x1

    .line 459
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 462
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 463
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 464
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 467
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_a6
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "bytePos":I
    .local v4, "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    .line 468
    .end local v3    # "aByte":I
    .local v0, "aByte":I
    and-int/lit16 v3, v0, 0xe0

    shr-int/lit8 v3, v3, 0x5

    iput v3, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 469
    iget-object v3, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v5, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    and-int/lit8 v6, v0, 0x1f

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v4, 0x1

    .end local v4    # "bytePos":I
    .local v7, "bytePos":I
    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v6

    mul-int/2addr v4, v2

    add-int/2addr v4, v1

    aput v4, v3, v5

    .line 472
    iput v10, v8, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 473
    move/from16 v16, v0

    move v14, v7

    goto/16 :goto_2a9

    .line 488
    .end local v7    # "bytePos":I
    .local v0, "bytePos":I
    .restart local v3    # "aByte":I
    :pswitch_cc
    add-int/lit8 v4, v11, -0x1

    if-lt v0, v4, :cond_e5

    .line 489
    add-int/lit8 v0, v0, -0x1

    .line 490
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 493
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 494
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 495
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 498
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_e5
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "bytePos":I
    .restart local v4    # "bytePos":I
    aget-byte v16, v9, v0

    .line 499
    .end local v3    # "aByte":I
    .restart local v16    # "aByte":I
    add-int/lit8 v0, v15, 0x1

    .end local v15    # "ucPos":I
    .local v0, "ucPos":I
    shl-int/lit8 v3, v16, 0x8

    add-int/lit8 v14, v4, 0x1

    .end local v4    # "bytePos":I
    .restart local v14    # "bytePos":I
    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, v12, v15

    .line 501
    move v15, v0

    goto/16 :goto_69

    .line 436
    .end local v14    # "bytePos":I
    .end local v16    # "aByte":I
    .local v0, "bytePos":I
    .restart local v3    # "aByte":I
    .restart local v15    # "ucPos":I
    :pswitch_fa
    if-lt v0, v11, :cond_111

    .line 437
    add-int/lit8 v0, v0, -0x1

    .line 438
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 441
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 442
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 443
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 446
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_111
    add-int/lit16 v1, v3, -0xe8

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 447
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v2, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    sget-object v4, Landroid/icu/text/UnicodeDecompressor;->sOffsetTable:[I

    add-int/lit8 v5, v0, 0x1

    .end local v0    # "bytePos":I
    .local v5, "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    aget v0, v4, v0

    aput v0, v1, v2

    .line 449
    iput v10, v8, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 450
    move/from16 v16, v3

    move v14, v5

    goto/16 :goto_2a9

    .line 479
    .end local v5    # "bytePos":I
    .restart local v0    # "bytePos":I
    :pswitch_12c
    add-int/lit16 v1, v3, -0xe0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 480
    iput v10, v8, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 481
    move v14, v0

    move/from16 v16, v3

    goto/16 :goto_2a9

    .line 516
    :cond_137
    add-int/lit8 v4, v15, 0x1

    .end local v15    # "ucPos":I
    .local v4, "ucPos":I
    shl-int/lit8 v5, v3, 0x8

    add-int/lit8 v14, v0, 0x1

    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v5

    int-to-char v0, v0

    aput-char v0, v12, v15

    .line 518
    move/from16 v16, v3

    move v15, v4

    goto/16 :goto_69

    .line 224
    .end local v3    # "aByte":I
    .end local v4    # "ucPos":I
    .restart local v15    # "ucPos":I
    .restart local v16    # "aByte":I
    :goto_14a
    :pswitch_14a
    if-ge v14, v11, :cond_2a9

    if-ge v15, v13, :cond_2a9

    .line 225
    add-int/lit8 v0, v14, 0x1

    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    aget-byte v3, v9, v14

    and-int/lit16 v3, v3, 0xff

    .line 226
    .end local v16    # "aByte":I
    .restart local v3    # "aByte":I
    packed-switch v3, :pswitch_data_2ee

    :pswitch_157
    goto/16 :goto_2a4

    .line 259
    :pswitch_159
    iget-object v4, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v5, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    aget v4, v4, v5

    const v5, 0xffff

    if-gt v4, v5, :cond_177

    .line 260
    add-int/lit8 v4, v15, 0x1

    .end local v15    # "ucPos":I
    .restart local v4    # "ucPos":I
    iget-object v5, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v6, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    aget v5, v5, v6

    add-int/2addr v5, v3

    sub-int/2addr v5, v2

    int-to-char v5, v5

    aput-char v5, v12, v15

    move v14, v0

    move/from16 v16, v3

    move v15, v4

    goto/16 :goto_2a7

    .line 272
    .end local v4    # "ucPos":I
    .restart local v15    # "ucPos":I
    :cond_177
    add-int/lit8 v4, v15, 0x1

    if-lt v4, v13, :cond_190

    .line 273
    add-int/lit8 v0, v0, -0x1

    .line 274
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 277
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 278
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 279
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 282
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_190
    iget-object v4, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v5, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    aget v4, v4, v5

    sub-int/2addr v4, v1

    .line 284
    .local v4, "normalizedBase":I
    add-int/lit8 v5, v15, 0x1

    .end local v15    # "ucPos":I
    .local v5, "ucPos":I
    shr-int/lit8 v6, v4, 0xa

    const v7, 0xd800

    add-int/2addr v6, v7

    int-to-char v6, v6

    aput-char v6, v12, v15

    .line 286
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "ucPos":I
    .local v6, "ucPos":I
    and-int/lit16 v7, v4, 0x3ff

    const v14, 0xdc00

    add-int/2addr v7, v14

    and-int/lit8 v14, v3, 0x7f

    add-int/2addr v7, v14

    int-to-char v7, v7

    aput-char v7, v12, v5

    .line 289
    .end local v4    # "normalizedBase":I
    move v14, v0

    move/from16 v16, v3

    move v15, v6

    goto/16 :goto_2a7

    .line 381
    .end local v6    # "ucPos":I
    .restart local v15    # "ucPos":I
    :pswitch_1b6
    if-lt v0, v11, :cond_1cd

    .line 382
    add-int/lit8 v0, v0, -0x1

    .line 383
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 386
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 387
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 388
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 391
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_1cd
    add-int/lit8 v4, v3, -0x18

    iput v4, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 392
    iget-object v4, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v5, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    sget-object v6, Landroid/icu/text/UnicodeDecompressor;->sOffsetTable:[I

    add-int/lit8 v7, v0, 0x1

    .end local v0    # "bytePos":I
    .restart local v7    # "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    aget v0, v6, v0

    aput v0, v4, v5

    .line 394
    move/from16 v16, v3

    move v14, v7

    goto/16 :goto_2a7

    .line 373
    .end local v7    # "bytePos":I
    .restart local v0    # "bytePos":I
    :pswitch_1e6
    add-int/lit8 v4, v3, -0x10

    iput v4, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 374
    goto/16 :goto_2a4

    .line 341
    :pswitch_1ec
    const/4 v1, 0x1

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 342
    move v14, v0

    move/from16 v16, v3

    goto/16 :goto_2a9

    .line 324
    :pswitch_1f4
    add-int/lit8 v4, v0, 0x1

    if-lt v4, v11, :cond_20d

    .line 325
    add-int/lit8 v0, v0, -0x1

    .line 326
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 329
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 330
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 331
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 334
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_20d
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "bytePos":I
    .local v4, "bytePos":I
    aget-byte v0, v9, v0

    .line 335
    .end local v3    # "aByte":I
    .local v0, "aByte":I
    add-int/lit8 v3, v15, 0x1

    .end local v15    # "ucPos":I
    .local v3, "ucPos":I
    shl-int/lit8 v5, v0, 0x8

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "bytePos":I
    .local v6, "bytePos":I
    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v5

    int-to-char v4, v4

    aput-char v4, v12, v15

    .line 337
    move/from16 v16, v0

    move v15, v3

    move v14, v6

    goto/16 :goto_2a7

    .line 400
    .end local v6    # "bytePos":I
    .local v0, "bytePos":I
    .local v3, "aByte":I
    .restart local v15    # "ucPos":I
    :pswitch_225
    add-int/lit8 v4, v0, 0x1

    if-lt v4, v11, :cond_23e

    .line 401
    add-int/lit8 v0, v0, -0x1

    .line 402
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 405
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 406
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 407
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto/16 :goto_2ab

    .line 410
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_23e
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "bytePos":I
    .restart local v4    # "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    .line 411
    .end local v3    # "aByte":I
    .local v0, "aByte":I
    and-int/lit16 v3, v0, 0xe0

    shr-int/lit8 v3, v3, 0x5

    iput v3, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 412
    iget-object v3, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    iget v5, v8, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    and-int/lit8 v6, v0, 0x1f

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v4, 0x1

    .end local v4    # "bytePos":I
    .restart local v7    # "bytePos":I
    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v6

    mul-int/2addr v4, v2

    add-int/2addr v4, v1

    aput v4, v3, v5

    .line 415
    move/from16 v16, v0

    move v14, v7

    goto :goto_2a7

    .line 350
    .end local v7    # "bytePos":I
    .local v0, "bytePos":I
    .restart local v3    # "aByte":I
    :pswitch_261
    if-lt v0, v11, :cond_277

    .line 351
    add-int/lit8 v0, v0, -0x1

    .line 352
    iget-object v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBuffer:[B

    sub-int v2, v11, v0

    invoke-static {v9, v0, v1, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 355
    sub-int v1, v11, v0

    iput v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 356
    iget v1, v8, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    add-int v14, v0, v1

    .line 357
    .end local v0    # "bytePos":I
    .restart local v14    # "bytePos":I
    move/from16 v16, v3

    goto :goto_2ab

    .line 362
    .end local v14    # "bytePos":I
    .restart local v0    # "bytePos":I
    :cond_277
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "bytePos":I
    .restart local v4    # "bytePos":I
    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    .line 363
    .local v0, "dByte":I
    add-int/lit8 v5, v15, 0x1

    .line 364
    .end local v15    # "ucPos":I
    .restart local v5    # "ucPos":I
    if-ltz v0, :cond_28a

    if-ge v0, v2, :cond_28a

    .line 365
    sget-object v6, Landroid/icu/text/UnicodeDecompressor;->sOffsets:[I

    add-int/lit8 v7, v3, -0x1

    aget v6, v6, v7

    goto :goto_291

    .line 366
    :cond_28a
    iget-object v6, v8, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    add-int/lit8 v7, v3, -0x1

    aget v6, v6, v7

    sub-int/2addr v6, v2

    :goto_291
    add-int/2addr v6, v0

    int-to-char v6, v6

    aput-char v6, v12, v15

    .line 368
    move/from16 v16, v3

    move v14, v4

    move v15, v5

    goto :goto_2a7

    .line 317
    .end local v4    # "bytePos":I
    .end local v5    # "ucPos":I
    .local v0, "bytePos":I
    .restart local v15    # "ucPos":I
    :pswitch_29a
    add-int/lit8 v4, v15, 0x1

    .end local v15    # "ucPos":I
    .local v4, "ucPos":I
    int-to-char v5, v3

    aput-char v5, v12, v15

    .line 318
    move v14, v0

    move/from16 v16, v3

    move v15, v4

    goto :goto_2a7

    .line 419
    .end local v4    # "ucPos":I
    .restart local v15    # "ucPos":I
    :goto_2a4
    move v14, v0

    move/from16 v16, v3

    .end local v0    # "bytePos":I
    .end local v3    # "aByte":I
    .restart local v14    # "bytePos":I
    .restart local v16    # "aByte":I
    :goto_2a7
    goto/16 :goto_14a

    .line 522
    :cond_2a9
    :goto_2a9
    goto/16 :goto_5a

    .line 528
    :cond_2ab
    :goto_2ab
    if-eqz p4, :cond_2b2

    .line 529
    move v0, v10

    sub-int v1, v14, p2

    aput v1, p4, v0

    .line 532
    :cond_2b2
    sub-int v0, v15, p6

    return v0

    .line 184
    :cond_2b5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "charBuffer.length < 2"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_2be
    .packed-switch 0x0
        :pswitch_14a
        :pswitch_69
    .end packed-switch

    :pswitch_data_2c6
    .packed-switch 0xe0
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_12c
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
        :pswitch_cc
        :pswitch_8d
    .end packed-switch

    :pswitch_data_2ee
    .packed-switch 0x0
        :pswitch_29a
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_261
        :pswitch_29a
        :pswitch_29a
        :pswitch_225
        :pswitch_157
        :pswitch_29a
        :pswitch_1f4
        :pswitch_1ec
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1e6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_1b6
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_29a
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
        :pswitch_159
    .end packed-switch
.end method

.method public greylist-max-o reset()V
    .registers 5

    .line 541
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/16 v1, 0x80

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 542
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x1

    const/16 v3, 0xc0

    aput v3, v0, v1

    .line 543
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x2

    const/16 v3, 0x400

    aput v3, v0, v1

    .line 544
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x3

    const/16 v3, 0x600

    aput v3, v0, v1

    .line 545
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x4

    const/16 v3, 0x900

    aput v3, v0, v1

    .line 546
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x5

    const/16 v3, 0x3040

    aput v3, v0, v1

    .line 547
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x6

    const/16 v3, 0x30a0

    aput v3, v0, v1

    .line 548
    iget-object v0, p0, Landroid/icu/text/UnicodeDecompressor;->fOffsets:[I

    const/4 v1, 0x7

    const v3, 0xff00

    aput v3, v0, v1

    .line 551
    iput v2, p0, Landroid/icu/text/UnicodeDecompressor;->fCurrentWindow:I

    .line 552
    iput v2, p0, Landroid/icu/text/UnicodeDecompressor;->fMode:I

    .line 553
    iput v2, p0, Landroid/icu/text/UnicodeDecompressor;->fBufferLength:I

    .line 554
    return-void
.end method
