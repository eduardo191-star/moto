.class public final Landroid/icu/impl/coll/CollationFastLatin;
.super Ljava/lang/Object;
.source "CollationFastLatin.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist BAIL_OUT:I = 0x1

.field public static final blacklist BAIL_OUT_RESULT:I = -0x2

.field static final blacklist CASE_AND_TERTIARY_MASK:I = 0x1f

.field static final blacklist CASE_MASK:I = 0x18

.field static final blacklist COMMON_SEC:I = 0xa0

.field static final blacklist COMMON_SEC_PLUS_OFFSET:I = 0xc0

.field static final blacklist COMMON_TER:I = 0x0

.field static final blacklist COMMON_TER_PLUS_OFFSET:I = 0x20

.field static final blacklist CONTRACTION:I = 0x400

.field static final blacklist CONTR_CHAR_MASK:I = 0x1ff

.field static final blacklist CONTR_LENGTH_SHIFT:I = 0x9

.field static final blacklist EOS:I = 0x2

.field static final blacklist EXPANSION:I = 0x800

.field static final blacklist INDEX_MASK:I = 0x3ff

.field public static final blacklist LATIN_LIMIT:I = 0x180

.field public static final blacklist LATIN_MAX:I = 0x17f

.field static final blacklist LATIN_MAX_UTF8_LEAD:I = 0xc5

.field static final blacklist LONG_INC:I = 0x8

.field static final blacklist LONG_PRIMARY_MASK:I = 0xfff8

.field static final blacklist LOWER_CASE:I = 0x8

.field static final blacklist MAX_LONG:I = 0xff8

.field static final blacklist MAX_SEC_AFTER:I = 0x160

.field static final blacklist MAX_SEC_BEFORE:I = 0x80

.field static final blacklist MAX_SEC_HIGH:I = 0x3e0

.field static final blacklist MAX_SHORT:I = 0xfc00

.field static final blacklist MAX_TER_AFTER:I = 0x7

.field static final blacklist MERGE_WEIGHT:I = 0x3

.field static final blacklist MIN_LONG:I = 0xc00

.field static final blacklist MIN_SEC_AFTER:I = 0xc0

.field static final blacklist MIN_SEC_BEFORE:I = 0x0

.field static final blacklist MIN_SEC_HIGH:I = 0x180

.field static final blacklist MIN_SHORT:I = 0x1000

.field static final blacklist NUM_FAST_CHARS:I = 0x1c0

.field static final blacklist PUNCT_LIMIT:I = 0x2040

.field static final blacklist PUNCT_START:I = 0x2000

.field static final blacklist SECONDARY_MASK:I = 0x3e0

.field static final blacklist SEC_INC:I = 0x20

.field static final blacklist SEC_OFFSET:I = 0x20

.field static final blacklist SHORT_INC:I = 0x400

.field static final blacklist SHORT_PRIMARY_MASK:I = 0xfc00

.field static final blacklist TERTIARY_MASK:I = 0x7

.field static final blacklist TER_OFFSET:I = 0x20

.field static final blacklist TWO_CASES_MASK:I = 0x180018

.field static final blacklist TWO_COMMON_SEC_PLUS_OFFSET:I = 0xc000c0

.field static final blacklist TWO_COMMON_TER_PLUS_OFFSET:I = 0x200020

.field static final blacklist TWO_LONG_PRIMARIES_MASK:I = -0x70008

.field static final blacklist TWO_LOWER_CASES:I = 0x80008

.field static final blacklist TWO_SECONDARIES_MASK:I = 0x3e003e0

.field static final blacklist TWO_SEC_OFFSETS:I = 0x200020

.field static final blacklist TWO_SHORT_PRIMARIES_MASK:I = -0x3ff0400

.field static final blacklist TWO_TERTIARIES_MASK:I = 0x70007

.field static final blacklist TWO_TER_OFFSETS:I = 0x200020

.field public static final blacklist VERSION:I = 0x2


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 23
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 909
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist compareUTF16([C[CILjava/lang/CharSequence;Ljava/lang/CharSequence;I)I
    .registers 30
    .param p0, "table"    # [C
    .param p1, "primaries"    # [C
    .param p2, "options"    # I
    .param p3, "left"    # Ljava/lang/CharSequence;
    .param p4, "right"    # Ljava/lang/CharSequence;
    .param p5, "startIndex"    # I

    .line 296
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    shr-int/lit8 v3, p2, 0x10

    .line 297
    .local v3, "variableTop":I
    const v4, 0xffff

    and-int v5, p2, v4

    .line 300
    .end local p2    # "options":I
    .local v5, "options":I
    move/from16 v6, p5

    .local v6, "leftIndex":I
    move/from16 v7, p5

    .line 306
    .local v7, "rightIndex":I
    const/4 v8, 0x0

    .local v8, "leftPair":I
    const/4 v9, 0x0

    .line 309
    .local v9, "rightPair":I
    :goto_13
    const/16 v12, 0x30

    const/16 v13, 0x39

    const/16 v14, 0x1000

    const/16 v15, 0x2040

    const/16 v16, -0x2

    const/16 v4, 0x2000

    const-wide/16 v17, 0x0

    const/16 v10, 0x17f

    if-nez v8, :cond_7f

    .line 310
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v6, v11, :cond_2d

    .line 311
    const/4 v8, 0x2

    .line 312
    goto :goto_7f

    .line 314
    :cond_2d
    add-int/lit8 v11, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v11, "leftIndex":I
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 315
    .local v6, "c":I
    if-gt v6, v10, :cond_47

    .line 316
    aget-char v8, p1, v6

    .line 317
    if-eqz v8, :cond_3b

    move v6, v11

    goto :goto_7f

    .line 318
    :cond_3b
    if-gt v6, v13, :cond_44

    if-lt v6, v12, :cond_44

    and-int/lit8 v21, v5, 0x2

    if-eqz v21, :cond_44

    .line 319
    return v16

    .line 321
    :cond_44
    aget-char v8, v0, v6

    goto :goto_56

    .line 322
    :cond_47
    if-gt v4, v6, :cond_52

    if-ge v6, v15, :cond_52

    .line 323
    add-int/lit16 v15, v6, -0x2000

    add-int/lit16 v15, v15, 0x180

    aget-char v8, v0, v15

    goto :goto_56

    .line 325
    :cond_52
    invoke-static {v0, v6}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v8

    .line 327
    :goto_56
    if-lt v8, v14, :cond_5e

    .line 328
    const v15, 0xfc00

    and-int/2addr v8, v15

    .line 329
    move v6, v11

    goto :goto_7f

    .line 330
    :cond_5e
    if-le v8, v3, :cond_66

    .line 331
    const v15, 0xfff8

    and-int/2addr v8, v15

    .line 332
    move v6, v11

    goto :goto_7f

    .line 334
    :cond_66
    invoke-static {v0, v6, v8, v1, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v12

    .line 335
    .local v12, "pairAndInc":J
    cmp-long v4, v12, v17

    if-gez v4, :cond_71

    .line 336
    add-int/lit8 v11, v11, 0x1

    .line 337
    not-long v12, v12

    .line 339
    :cond_71
    long-to-int v4, v12

    .line 340
    .end local v8    # "leftPair":I
    .local v4, "leftPair":I
    const/4 v8, 0x1

    if-ne v4, v8, :cond_76

    return v16

    .line 341
    :cond_76
    invoke-static {v3, v4}, Landroid/icu/impl/coll/CollationFastLatin;->getPrimaries(II)I

    move-result v8

    .line 343
    .end local v4    # "leftPair":I
    .end local v6    # "c":I
    .end local v12    # "pairAndInc":J
    .restart local v8    # "leftPair":I
    move v6, v11

    const v4, 0xffff

    goto :goto_13

    .line 345
    .end local v11    # "leftIndex":I
    .local v6, "leftIndex":I
    :cond_7f
    :goto_7f
    if-nez v9, :cond_e5

    .line 346
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v7, v11, :cond_89

    .line 347
    const/4 v9, 0x2

    .line 348
    goto :goto_e5

    .line 350
    :cond_89
    add-int/lit8 v11, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v11, "rightIndex":I
    invoke-interface {v2, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 351
    .local v7, "c":I
    if-gt v7, v10, :cond_a3

    .line 352
    aget-char v9, p1, v7

    .line 353
    if-eqz v9, :cond_97

    move v7, v11

    goto :goto_e5

    .line 354
    :cond_97
    if-gt v7, v13, :cond_a0

    if-lt v7, v12, :cond_a0

    and-int/lit8 v15, v5, 0x2

    if-eqz v15, :cond_a0

    .line 355
    return v16

    .line 357
    :cond_a0
    aget-char v9, v0, v7

    goto :goto_b4

    .line 358
    :cond_a3
    if-gt v4, v7, :cond_b0

    const/16 v15, 0x2040

    if-ge v7, v15, :cond_b0

    .line 359
    add-int/lit16 v15, v7, -0x2000

    add-int/lit16 v15, v15, 0x180

    aget-char v9, v0, v15

    goto :goto_b4

    .line 361
    :cond_b0
    invoke-static {v0, v7}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v9

    .line 363
    :goto_b4
    if-lt v9, v14, :cond_bc

    .line 364
    const v15, 0xfc00

    and-int/2addr v9, v15

    .line 365
    move v7, v11

    goto :goto_e5

    .line 366
    :cond_bc
    const v15, 0xfc00

    if-le v9, v3, :cond_c8

    .line 367
    const v19, 0xfff8

    and-int v9, v9, v19

    .line 368
    move v7, v11

    goto :goto_e5

    .line 370
    :cond_c8
    const v19, 0xfff8

    invoke-static {v0, v7, v9, v2, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v12

    .line 371
    .restart local v12    # "pairAndInc":J
    cmp-long v23, v12, v17

    if-gez v23, :cond_d6

    .line 372
    add-int/lit8 v11, v11, 0x1

    .line 373
    not-long v12, v12

    .line 375
    :cond_d6
    long-to-int v9, v12

    .line 376
    const/4 v15, 0x1

    if-ne v9, v15, :cond_db

    return v16

    .line 377
    :cond_db
    invoke-static {v3, v9}, Landroid/icu/impl/coll/CollationFastLatin;->getPrimaries(II)I

    move-result v9

    .line 379
    .end local v7    # "c":I
    .end local v12    # "pairAndInc":J
    move v7, v11

    const/16 v12, 0x30

    const/16 v13, 0x39

    goto :goto_7f

    .line 381
    .end local v11    # "rightIndex":I
    .local v7, "rightIndex":I
    :cond_e5
    :goto_e5
    const/4 v12, 0x0

    const/4 v13, 0x2

    if-ne v8, v9, :cond_f3

    .line 382
    if-ne v8, v13, :cond_ec

    goto :goto_106

    .line 383
    :cond_ec
    move v9, v12

    move v8, v12

    .line 384
    const v4, 0xffff

    goto/16 :goto_13

    .line 386
    :cond_f3
    const v15, 0xffff

    and-int v11, v8, v15

    .line 387
    .local v11, "leftPrimary":I
    and-int v14, v9, v15

    .line 388
    .local v14, "rightPrimary":I
    if-eq v11, v14, :cond_104

    .line 390
    if-ge v11, v14, :cond_101

    const/16 v20, -0x1

    goto :goto_103

    :cond_101
    const/16 v20, 0x1

    :goto_103
    return v20

    .line 392
    :cond_104
    if-ne v8, v13, :cond_3ae

    .line 402
    .end local v11    # "leftPrimary":I
    .end local v14    # "rightPrimary":I
    :goto_106
    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v11

    const/4 v14, 0x1

    if-lt v11, v14, :cond_1dd

    .line 403
    move/from16 v7, p5

    move/from16 v6, p5

    .line 404
    move v9, v12

    move v8, v12

    .line 406
    :goto_113
    if-nez v8, :cond_15c

    .line 407
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v6, v11, :cond_11d

    .line 408
    const/4 v8, 0x2

    .line 409
    goto :goto_15c

    .line 411
    :cond_11d
    add-int/lit8 v11, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v11, "leftIndex":I
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 412
    .local v6, "c":I
    if-gt v6, v10, :cond_128

    .line 413
    aget-char v8, v0, v6

    goto :goto_139

    .line 414
    :cond_128
    if-gt v4, v6, :cond_135

    const/16 v14, 0x2040

    if-ge v6, v14, :cond_135

    .line 415
    add-int/lit16 v14, v6, -0x2000

    add-int/lit16 v14, v14, 0x180

    aget-char v8, v0, v14

    goto :goto_139

    .line 417
    :cond_135
    invoke-static {v0, v6}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v8

    .line 419
    :goto_139
    const/16 v14, 0x1000

    if-lt v8, v14, :cond_143

    .line 420
    invoke-static {v8}, Landroid/icu/impl/coll/CollationFastLatin;->getSecondariesFromOneShortCE(I)I

    move-result v8

    .line 421
    move v6, v11

    goto :goto_15c

    .line 422
    :cond_143
    if-le v8, v3, :cond_149

    .line 423
    const/16 v8, 0xc0

    .line 424
    move v6, v11

    goto :goto_15c

    .line 426
    :cond_149
    invoke-static {v0, v6, v8, v1, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v14

    .line 427
    .local v14, "pairAndInc":J
    cmp-long v22, v14, v17

    if-gez v22, :cond_154

    .line 428
    add-int/lit8 v11, v11, 0x1

    .line 429
    not-long v14, v14

    .line 431
    :cond_154
    long-to-int v12, v14

    invoke-static {v3, v12}, Landroid/icu/impl/coll/CollationFastLatin;->getSecondaries(II)I

    move-result v8

    .line 433
    .end local v6    # "c":I
    .end local v14    # "pairAndInc":J
    move v6, v11

    const/4 v12, 0x0

    goto :goto_113

    .line 435
    .end local v11    # "leftIndex":I
    .local v6, "leftIndex":I
    :cond_15c
    :goto_15c
    if-nez v9, :cond_1ac

    .line 436
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v7, v11, :cond_168

    .line 437
    const/4 v9, 0x2

    .line 438
    const/16 v12, 0x2040

    goto :goto_1ae

    .line 440
    :cond_168
    add-int/lit8 v11, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v11, "rightIndex":I
    invoke-interface {v2, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 441
    .local v7, "c":I
    if-gt v7, v10, :cond_175

    .line 442
    aget-char v9, v0, v7

    const/16 v12, 0x2040

    goto :goto_188

    .line 443
    :cond_175
    if-gt v4, v7, :cond_182

    const/16 v12, 0x2040

    if-ge v7, v12, :cond_184

    .line 444
    add-int/lit16 v14, v7, -0x2000

    add-int/lit16 v14, v14, 0x180

    aget-char v9, v0, v14

    goto :goto_188

    .line 443
    :cond_182
    const/16 v12, 0x2040

    .line 446
    :cond_184
    invoke-static {v0, v7}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v9

    .line 448
    :goto_188
    const/16 v14, 0x1000

    if-lt v9, v14, :cond_192

    .line 449
    invoke-static {v9}, Landroid/icu/impl/coll/CollationFastLatin;->getSecondariesFromOneShortCE(I)I

    move-result v9

    .line 450
    move v7, v11

    goto :goto_1ae

    .line 451
    :cond_192
    if-le v9, v3, :cond_198

    .line 452
    const/16 v9, 0xc0

    .line 453
    move v7, v11

    goto :goto_1ae

    .line 455
    :cond_198
    invoke-static {v0, v7, v9, v2, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v14

    .line 456
    .restart local v14    # "pairAndInc":J
    cmp-long v21, v14, v17

    if-gez v21, :cond_1a3

    .line 457
    add-int/lit8 v11, v11, 0x1

    .line 458
    not-long v14, v14

    .line 460
    :cond_1a3
    long-to-int v4, v14

    invoke-static {v3, v4}, Landroid/icu/impl/coll/CollationFastLatin;->getSecondaries(II)I

    move-result v9

    .line 462
    .end local v7    # "c":I
    .end local v14    # "pairAndInc":J
    move v7, v11

    const/16 v4, 0x2000

    goto :goto_15c

    .line 435
    .end local v11    # "rightIndex":I
    .local v7, "rightIndex":I
    :cond_1ac
    const/16 v12, 0x2040

    .line 464
    :goto_1ae
    if-ne v8, v9, :cond_1bb

    .line 465
    if-ne v8, v13, :cond_1b3

    goto :goto_1dd

    .line 466
    :cond_1b3
    const/4 v4, 0x0

    move v9, v4

    move v8, v4

    .line 467
    const/16 v4, 0x2000

    const/4 v12, 0x0

    goto/16 :goto_113

    .line 469
    :cond_1bb
    const v4, 0xffff

    and-int v11, v8, v4

    .line 470
    .local v11, "leftSecondary":I
    and-int v14, v9, v4

    .line 471
    .local v14, "rightSecondary":I
    if-eq v11, v14, :cond_1d1

    .line 472
    and-int/lit16 v4, v5, 0x800

    if-eqz v4, :cond_1c9

    .line 475
    return v16

    .line 477
    :cond_1c9
    if-ge v11, v14, :cond_1ce

    const/16 v20, -0x1

    goto :goto_1d0

    :cond_1ce
    const/16 v20, 0x1

    :goto_1d0
    return v20

    .line 479
    :cond_1d1
    if-ne v8, v13, :cond_1d4

    goto :goto_1dd

    .line 480
    :cond_1d4
    ushr-int/lit8 v8, v8, 0x10

    .line 481
    ushr-int/lit8 v9, v9, 0x10

    .line 482
    .end local v11    # "leftSecondary":I
    .end local v14    # "rightSecondary":I
    const/16 v4, 0x2000

    const/4 v12, 0x0

    goto/16 :goto_113

    .line 485
    :cond_1dd
    :goto_1dd
    and-int/lit16 v4, v5, 0x400

    const/16 v12, 0xc00

    if-eqz v4, :cond_27a

    .line 486
    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v4

    if-nez v4, :cond_1eb

    const/4 v4, 0x1

    goto :goto_1ec

    :cond_1eb
    const/4 v4, 0x0

    .line 487
    .local v4, "strengthIsPrimary":Z
    :goto_1ec
    move/from16 v7, p5

    move/from16 v6, p5

    .line 488
    const/4 v11, 0x0

    move v9, v11

    move v8, v11

    .line 490
    :goto_1f3
    if-nez v8, :cond_221

    .line 491
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v6, v11, :cond_1fd

    .line 492
    const/4 v8, 0x2

    .line 493
    goto :goto_221

    .line 495
    :cond_1fd
    add-int/lit8 v11, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v11, "leftIndex":I
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 496
    .local v6, "c":I
    if-gt v6, v10, :cond_208

    aget-char v14, v0, v6

    goto :goto_20c

    :cond_208
    invoke-static {v0, v6}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v14

    :goto_20c
    move v8, v14

    .line 497
    if-ge v8, v12, :cond_21b

    .line 498
    invoke-static {v0, v6, v8, v1, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v14

    .line 499
    .local v14, "pairAndInc":J
    cmp-long v16, v14, v17

    if-gez v16, :cond_21a

    .line 500
    add-int/lit8 v11, v11, 0x1

    .line 501
    not-long v14, v14

    .line 503
    :cond_21a
    long-to-int v8, v14

    .line 505
    .end local v14    # "pairAndInc":J
    :cond_21b
    invoke-static {v3, v4, v8}, Landroid/icu/impl/coll/CollationFastLatin;->getCases(IZI)I

    move-result v8

    .line 506
    .end local v6    # "c":I
    move v6, v11

    goto :goto_1f3

    .line 508
    .end local v11    # "leftIndex":I
    .local v6, "leftIndex":I
    :cond_221
    :goto_221
    if-nez v9, :cond_24f

    .line 509
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ne v7, v11, :cond_22b

    .line 510
    const/4 v9, 0x2

    .line 511
    goto :goto_24f

    .line 513
    :cond_22b
    add-int/lit8 v11, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v11, "rightIndex":I
    invoke-interface {v2, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 514
    .local v7, "c":I
    if-gt v7, v10, :cond_236

    aget-char v14, v0, v7

    goto :goto_23a

    :cond_236
    invoke-static {v0, v7}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v14

    :goto_23a
    move v9, v14

    .line 515
    if-ge v9, v12, :cond_249

    .line 516
    invoke-static {v0, v7, v9, v2, v11}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v14

    .line 517
    .restart local v14    # "pairAndInc":J
    cmp-long v16, v14, v17

    if-gez v16, :cond_248

    .line 518
    add-int/lit8 v11, v11, 0x1

    .line 519
    not-long v14, v14

    .line 521
    :cond_248
    long-to-int v9, v14

    .line 523
    .end local v14    # "pairAndInc":J
    :cond_249
    invoke-static {v3, v4, v9}, Landroid/icu/impl/coll/CollationFastLatin;->getCases(IZI)I

    move-result v9

    .line 524
    .end local v7    # "c":I
    move v7, v11

    goto :goto_221

    .line 526
    .end local v11    # "rightIndex":I
    .local v7, "rightIndex":I
    :cond_24f
    :goto_24f
    if-ne v8, v9, :cond_258

    .line 527
    if-ne v8, v13, :cond_254

    goto :goto_27a

    .line 528
    :cond_254
    const/4 v11, 0x0

    move v9, v11

    move v8, v11

    .line 529
    goto :goto_1f3

    .line 531
    :cond_258
    const v11, 0xffff

    and-int v14, v8, v11

    .line 532
    .local v14, "leftCase":I
    and-int v15, v9, v11

    .line 533
    .local v15, "rightCase":I
    if-eq v14, v15, :cond_271

    .line 534
    and-int/lit16 v10, v5, 0x100

    if-nez v10, :cond_26b

    .line 535
    if-ge v14, v15, :cond_269

    const/4 v11, -0x1

    goto :goto_26a

    :cond_269
    const/4 v11, 0x1

    :goto_26a
    return v11

    .line 537
    :cond_26b
    if-ge v14, v15, :cond_26f

    const/4 v11, 0x1

    goto :goto_270

    :cond_26f
    const/4 v11, -0x1

    :goto_270
    return v11

    .line 540
    :cond_271
    if-ne v8, v13, :cond_274

    goto :goto_27a

    .line 541
    :cond_274
    ushr-int/lit8 v8, v8, 0x10

    .line 542
    ushr-int/lit8 v9, v9, 0x10

    .line 543
    .end local v14    # "leftCase":I
    .end local v15    # "rightCase":I
    goto/16 :goto_1f3

    .line 545
    .end local v4    # "strengthIsPrimary":Z
    :cond_27a
    :goto_27a
    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v4

    const/4 v15, 0x1

    if-gt v4, v15, :cond_283

    const/4 v4, 0x0

    return v4

    .line 548
    :cond_283
    const/4 v4, 0x0

    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->isTertiaryWithCaseBits(I)Z

    move-result v11

    .line 550
    .local v11, "withCaseBits":Z
    move/from16 v7, p5

    move/from16 v6, p5

    .line 551
    move v9, v4

    move v8, v4

    .line 553
    :goto_28e
    if-nez v8, :cond_2bd

    .line 554
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ne v6, v4, :cond_298

    .line 555
    const/4 v8, 0x2

    .line 556
    goto :goto_2bd

    .line 558
    :cond_298
    add-int/lit8 v4, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v4, "leftIndex":I
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 559
    .local v6, "c":I
    if-gt v6, v10, :cond_2a3

    aget-char v14, v0, v6

    goto :goto_2a7

    :cond_2a3
    invoke-static {v0, v6}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v14

    :goto_2a7
    move v8, v14

    .line 560
    if-ge v8, v12, :cond_2b6

    .line 561
    invoke-static {v0, v6, v8, v1, v4}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v13

    .line 562
    .local v13, "pairAndInc":J
    cmp-long v19, v13, v17

    if-gez v19, :cond_2b5

    .line 563
    add-int/lit8 v4, v4, 0x1

    .line 564
    not-long v13, v13

    .line 566
    :cond_2b5
    long-to-int v8, v13

    .line 568
    .end local v13    # "pairAndInc":J
    :cond_2b6
    invoke-static {v3, v11, v8}, Landroid/icu/impl/coll/CollationFastLatin;->getTertiaries(IZI)I

    move-result v8

    .line 569
    .end local v6    # "c":I
    move v6, v4

    const/4 v13, 0x2

    goto :goto_28e

    .line 571
    .end local v4    # "leftIndex":I
    .local v6, "leftIndex":I
    :cond_2bd
    :goto_2bd
    if-nez v9, :cond_2eb

    .line 572
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ne v7, v4, :cond_2c7

    .line 573
    const/4 v9, 0x2

    .line 574
    goto :goto_2eb

    .line 576
    :cond_2c7
    add-int/lit8 v4, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v4, "rightIndex":I
    invoke-interface {v2, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 577
    .local v7, "c":I
    if-gt v7, v10, :cond_2d2

    aget-char v13, v0, v7

    goto :goto_2d6

    :cond_2d2
    invoke-static {v0, v7}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v13

    :goto_2d6
    move v9, v13

    .line 578
    if-ge v9, v12, :cond_2e5

    .line 579
    invoke-static {v0, v7, v9, v2, v4}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v13

    .line 580
    .restart local v13    # "pairAndInc":J
    cmp-long v19, v13, v17

    if-gez v19, :cond_2e4

    .line 581
    add-int/lit8 v4, v4, 0x1

    .line 582
    not-long v13, v13

    .line 584
    :cond_2e4
    long-to-int v9, v13

    .line 586
    .end local v13    # "pairAndInc":J
    :cond_2e5
    invoke-static {v3, v11, v9}, Landroid/icu/impl/coll/CollationFastLatin;->getTertiaries(IZI)I

    move-result v9

    .line 587
    .end local v7    # "c":I
    move v7, v4

    goto :goto_2bd

    .line 589
    .end local v4    # "rightIndex":I
    .local v7, "rightIndex":I
    :cond_2eb
    :goto_2eb
    if-ne v8, v9, :cond_2f7

    .line 590
    const/4 v4, 0x2

    if-ne v8, v4, :cond_2f2

    const/4 v4, 0x2

    goto :goto_316

    .line 591
    :cond_2f2
    const/4 v4, 0x0

    move v9, v4

    move v8, v4

    .line 592
    const/4 v13, 0x2

    goto :goto_28e

    .line 594
    :cond_2f7
    const v4, 0xffff

    and-int v13, v8, v4

    .line 595
    .local v13, "leftTertiary":I
    and-int v14, v9, v4

    .line 596
    .local v14, "rightTertiary":I
    if-eq v13, v14, :cond_313

    .line 597
    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->sortsTertiaryUpperCaseFirst(I)Z

    move-result v4

    if-eqz v4, :cond_30f

    .line 601
    const/4 v4, 0x3

    if-le v13, v4, :cond_30b

    .line 602
    xor-int/lit8 v13, v13, 0x18

    .line 604
    :cond_30b
    if-le v14, v4, :cond_30f

    .line 605
    xor-int/lit8 v14, v14, 0x18

    .line 608
    :cond_30f
    if-ge v13, v14, :cond_312

    const/4 v15, -0x1

    :cond_312
    return v15

    .line 610
    :cond_313
    const/4 v4, 0x2

    if-ne v8, v4, :cond_3a5

    .line 614
    .end local v13    # "leftTertiary":I
    .end local v14    # "rightTertiary":I
    :goto_316
    invoke-static {v5}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v13

    if-gt v13, v4, :cond_31e

    const/4 v4, 0x0

    return v4

    .line 616
    :cond_31e
    const/4 v4, 0x0

    move/from16 v7, p5

    move/from16 v6, p5

    .line 617
    move v9, v4

    move v8, v4

    .line 619
    :goto_325
    if-nez v8, :cond_353

    .line 620
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ne v6, v4, :cond_32f

    .line 621
    const/4 v8, 0x2

    .line 622
    goto :goto_353

    .line 624
    :cond_32f
    add-int/lit8 v4, v6, 0x1

    .end local v6    # "leftIndex":I
    .local v4, "leftIndex":I
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 625
    .local v6, "c":I
    if-gt v6, v10, :cond_33a

    aget-char v13, v0, v6

    goto :goto_33e

    :cond_33a
    invoke-static {v0, v6}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v13

    :goto_33e
    move v8, v13

    .line 626
    if-ge v8, v12, :cond_34d

    .line 627
    invoke-static {v0, v6, v8, v1, v4}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v13

    .line 628
    .local v13, "pairAndInc":J
    cmp-long v19, v13, v17

    if-gez v19, :cond_34c

    .line 629
    add-int/lit8 v4, v4, 0x1

    .line 630
    not-long v13, v13

    .line 632
    :cond_34c
    long-to-int v8, v13

    .line 634
    .end local v13    # "pairAndInc":J
    :cond_34d
    invoke-static {v3, v8}, Landroid/icu/impl/coll/CollationFastLatin;->getQuaternaries(II)I

    move-result v8

    .line 635
    .end local v6    # "c":I
    move v6, v4

    goto :goto_325

    .line 637
    .end local v4    # "leftIndex":I
    .local v6, "leftIndex":I
    :cond_353
    :goto_353
    if-nez v9, :cond_381

    .line 638
    invoke-interface/range {p4 .. p4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ne v7, v4, :cond_35d

    .line 639
    const/4 v9, 0x2

    .line 640
    goto :goto_381

    .line 642
    :cond_35d
    add-int/lit8 v4, v7, 0x1

    .end local v7    # "rightIndex":I
    .local v4, "rightIndex":I
    invoke-interface {v2, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 643
    .local v7, "c":I
    if-gt v7, v10, :cond_368

    aget-char v13, v0, v7

    goto :goto_36c

    :cond_368
    invoke-static {v0, v7}, Landroid/icu/impl/coll/CollationFastLatin;->lookup([CI)I

    move-result v13

    :goto_36c
    move v9, v13

    .line 644
    if-ge v9, v12, :cond_37b

    .line 645
    invoke-static {v0, v7, v9, v2, v4}, Landroid/icu/impl/coll/CollationFastLatin;->nextPair([CIILjava/lang/CharSequence;I)J

    move-result-wide v13

    .line 646
    .restart local v13    # "pairAndInc":J
    cmp-long v19, v13, v17

    if-gez v19, :cond_37a

    .line 647
    add-int/lit8 v4, v4, 0x1

    .line 648
    not-long v13, v13

    .line 650
    :cond_37a
    long-to-int v9, v13

    .line 652
    .end local v13    # "pairAndInc":J
    :cond_37b
    invoke-static {v3, v9}, Landroid/icu/impl/coll/CollationFastLatin;->getQuaternaries(II)I

    move-result v9

    .line 653
    .end local v7    # "c":I
    move v7, v4

    goto :goto_353

    .line 655
    .end local v4    # "rightIndex":I
    .local v7, "rightIndex":I
    :cond_381
    :goto_381
    if-ne v8, v9, :cond_38b

    .line 656
    const/4 v4, 0x2

    if-ne v8, v4, :cond_387

    goto :goto_39b

    .line 657
    :cond_387
    const/4 v4, 0x0

    move v9, v4

    move v8, v4

    .line 658
    goto :goto_325

    .line 660
    :cond_38b
    const v4, 0xffff

    and-int v13, v8, v4

    .line 661
    .local v13, "leftQuaternary":I
    and-int v14, v9, v4

    .line 662
    .local v14, "rightQuaternary":I
    if-eq v13, v14, :cond_398

    .line 663
    if-ge v13, v14, :cond_397

    const/4 v15, -0x1

    :cond_397
    return v15

    .line 665
    :cond_398
    const/4 v4, 0x2

    if-ne v8, v4, :cond_39e

    .line 669
    .end local v13    # "leftQuaternary":I
    .end local v14    # "rightQuaternary":I
    :goto_39b
    const/16 v16, 0x0

    return v16

    .line 666
    .restart local v13    # "leftQuaternary":I
    .restart local v14    # "rightQuaternary":I
    :cond_39e
    const/16 v16, 0x0

    ushr-int/lit8 v8, v8, 0x10

    .line 667
    ushr-int/lit8 v9, v9, 0x10

    .line 668
    .end local v13    # "leftQuaternary":I
    .end local v14    # "rightQuaternary":I
    goto :goto_325

    .line 611
    .local v13, "leftTertiary":I
    .local v14, "rightTertiary":I
    :cond_3a5
    const/16 v16, 0x0

    ushr-int/lit8 v8, v8, 0x10

    .line 612
    ushr-int/lit8 v9, v9, 0x10

    .line 613
    .end local v13    # "leftTertiary":I
    .end local v14    # "rightTertiary":I
    move v13, v4

    goto/16 :goto_28e

    .line 393
    .local v11, "leftPrimary":I
    .local v14, "rightPrimary":I
    :cond_3ae
    ushr-int/lit8 v8, v8, 0x10

    .line 394
    ushr-int/lit8 v9, v9, 0x10

    .line 395
    .end local v11    # "leftPrimary":I
    .end local v14    # "rightPrimary":I
    const v4, 0xffff

    goto/16 :goto_13
.end method

.method private static blacklist getCases(IZI)I
    .registers 6
    .param p0, "variableTop"    # I
    .param p1, "strengthIsPrimary"    # Z
    .param p2, "pair"    # I

    .line 792
    const/16 v0, 0x1000

    const v1, 0xffff

    if-gt p2, v1, :cond_23

    .line 794
    if-lt p2, v0, :cond_18

    .line 797
    move v0, p2

    .line 798
    .local v0, "ce":I
    and-int/lit8 p2, p2, 0x18

    .line 799
    if-nez p1, :cond_17

    and-int/lit16 v1, v0, 0x3e0

    const/16 v2, 0x180

    if-lt v1, v2, :cond_17

    .line 800
    const/high16 v1, 0x80000

    or-int/2addr p2, v1

    .line 802
    .end local v0    # "ce":I
    :cond_17
    goto :goto_3d

    :cond_18
    if-le p2, p0, :cond_1d

    .line 803
    const/16 p2, 0x8

    goto :goto_3d

    .line 804
    :cond_1d
    const/16 v0, 0xc00

    if-lt p2, v0, :cond_3d

    .line 805
    const/4 p2, 0x0

    goto :goto_3d

    .line 810
    :cond_23
    and-int/2addr v1, p2

    .line 811
    .local v1, "ce":I
    if-lt v1, v0, :cond_35

    .line 812
    if-eqz p1, :cond_30

    const/high16 v0, -0x4000000

    and-int/2addr v0, p2

    if-nez v0, :cond_30

    .line 813
    and-int/lit8 p2, p2, 0x18

    goto :goto_3d

    .line 815
    :cond_30
    const v0, 0x180018

    and-int/2addr p2, v0

    goto :goto_3d

    .line 817
    :cond_35
    if-le v1, p0, :cond_3b

    .line 818
    const p2, 0x80008

    goto :goto_3d

    .line 820
    :cond_3b
    nop

    .line 821
    const/4 p2, 0x0

    .line 824
    .end local v1    # "ce":I
    :cond_3d
    :goto_3d
    return p2
.end method

.method static blacklist getCharIndex(C)I
    .registers 2
    .param p0, "c"    # C

    .line 188
    const/16 v0, 0x17f

    if-gt p0, v0, :cond_5

    .line 189
    return p0

    .line 190
    :cond_5
    const/16 v0, 0x2000

    if-gt v0, p0, :cond_10

    const/16 v0, 0x2040

    if-ge p0, v0, :cond_10

    .line 191
    add-int/lit16 v0, p0, -0x1e80

    return v0

    .line 196
    :cond_10
    const/4 v0, -0x1

    return v0
.end method

.method public static blacklist getOptions(Landroid/icu/impl/coll/CollationData;Landroid/icu/impl/coll/CollationSettings;[C)I
    .registers 25
    .param p0, "data"    # Landroid/icu/impl/coll/CollationData;
    .param p1, "settings"    # Landroid/icu/impl/coll/CollationSettings;
    .param p2, "primaries"    # [C

    .line 208
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Landroid/icu/impl/coll/CollationData;->fastLatinTableHeader:[C

    .line 209
    .local v3, "header":[C
    const/4 v4, -0x1

    if-nez v3, :cond_c

    return v4

    .line 210
    :cond_c
    nop

    .line 211
    array-length v5, v2

    const/16 v6, 0x180

    if-eq v5, v6, :cond_14

    .line 212
    nop

    .line 213
    return v4

    .line 217
    :cond_14
    iget v5, v1, Landroid/icu/impl/coll/CollationSettings;->options:I

    and-int/lit8 v5, v5, 0xc

    const/4 v7, 0x0

    if-nez v5, :cond_1e

    .line 220
    const/16 v5, 0xbff

    .local v5, "miniVarTop":I
    goto :goto_2e

    .line 222
    .end local v5    # "miniVarTop":I
    :cond_1e
    aget-char v5, v3, v7

    and-int/lit16 v5, v5, 0xff

    .line 223
    .local v5, "headerLength":I
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/coll/CollationSettings;->getMaxVariable()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    .line 224
    .local v8, "i":I
    if-lt v8, v5, :cond_2b

    .line 225
    return v4

    .line 227
    :cond_2b
    aget-char v9, v3, v8

    move v5, v9

    .line 230
    .end local v8    # "i":I
    .local v5, "miniVarTop":I
    :goto_2e
    const/4 v8, 0x0

    .line 231
    .local v8, "digitsAreReordered":Z
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/coll/CollationSettings;->hasReordering()Z

    move-result v9

    if-eqz v9, :cond_99

    .line 232
    const-wide/16 v9, 0x0

    .line 233
    .local v9, "prevStart":J
    const-wide/16 v11, 0x0

    .line 234
    .local v11, "beforeDigitStart":J
    const-wide/16 v13, 0x0

    .line 235
    .local v13, "digitStart":J
    const-wide/16 v15, 0x0

    .line 236
    .local v15, "afterDigitStart":J
    const/16 v17, 0x1000

    move/from16 v7, v17

    .line 237
    .local v7, "group":I
    :goto_41
    const/16 v6, 0x1008

    const-wide/16 v18, 0x0

    if-ge v7, v6, :cond_78

    .line 239
    move/from16 v20, v5

    .end local v5    # "miniVarTop":I
    .local v20, "miniVarTop":I
    invoke-virtual {v0, v7}, Landroid/icu/impl/coll/CollationData;->getFirstPrimaryForGroup(I)J

    move-result-wide v4

    .line 240
    .local v4, "start":J
    invoke-virtual {v1, v4, v5}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v4

    .line 241
    const/16 v6, 0x1004

    if-ne v7, v6, :cond_58

    .line 242
    move-wide v11, v9

    .line 243
    move-wide v13, v4

    goto :goto_70

    .line 244
    :cond_58
    cmp-long v6, v4, v18

    if-eqz v6, :cond_70

    .line 245
    cmp-long v6, v4, v9

    if-gez v6, :cond_62

    .line 247
    const/4 v6, -0x1

    return v6

    .line 250
    :cond_62
    cmp-long v21, v13, v18

    if-eqz v21, :cond_6f

    cmp-long v18, v15, v18

    if-nez v18, :cond_6f

    cmp-long v18, v9, v11

    if-nez v18, :cond_6f

    .line 251
    move-wide v15, v4

    .line 253
    :cond_6f
    move-wide v9, v4

    .line 238
    .end local v4    # "start":J
    :cond_70
    :goto_70
    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v20

    const/4 v4, -0x1

    const/16 v6, 0x180

    goto :goto_41

    .line 237
    .end local v20    # "miniVarTop":I
    .restart local v5    # "miniVarTop":I
    :cond_78
    move/from16 v20, v5

    .line 256
    .end local v5    # "miniVarTop":I
    .end local v7    # "group":I
    .restart local v20    # "miniVarTop":I
    const/16 v4, 0x19

    invoke-virtual {v0, v4}, Landroid/icu/impl/coll/CollationData;->getFirstPrimaryForGroup(I)J

    move-result-wide v4

    .line 257
    .local v4, "latinStart":J
    invoke-virtual {v1, v4, v5}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v4

    .line 258
    cmp-long v7, v4, v9

    if-gez v7, :cond_8a

    .line 259
    const/4 v6, -0x1

    return v6

    .line 261
    :cond_8a
    cmp-long v6, v15, v18

    if-nez v6, :cond_8f

    .line 262
    move-wide v15, v4

    .line 264
    :cond_8f
    cmp-long v6, v11, v13

    if-gez v6, :cond_97

    cmp-long v6, v13, v15

    if-ltz v6, :cond_9b

    .line 265
    :cond_97
    const/4 v8, 0x1

    goto :goto_9b

    .line 231
    .end local v4    # "latinStart":J
    .end local v9    # "prevStart":J
    .end local v11    # "beforeDigitStart":J
    .end local v13    # "digitStart":J
    .end local v15    # "afterDigitStart":J
    .end local v20    # "miniVarTop":I
    .restart local v5    # "miniVarTop":I
    :cond_99
    move/from16 v20, v5

    .line 269
    .end local v5    # "miniVarTop":I
    .restart local v20    # "miniVarTop":I
    :cond_9b
    :goto_9b
    iget-object v4, v0, Landroid/icu/impl/coll/CollationData;->fastLatinTable:[C

    .line 270
    .local v4, "table":[C
    const/4 v5, 0x0

    .local v5, "c":I
    :goto_9e
    const/16 v6, 0x180

    if-ge v5, v6, :cond_c1

    .line 271
    aget-char v7, v4, v5

    .line 272
    .local v7, "p":I
    const/16 v9, 0x1000

    if-lt v7, v9, :cond_af

    .line 273
    const v9, 0xfc00

    and-int/2addr v7, v9

    move/from16 v9, v20

    goto :goto_b9

    .line 274
    :cond_af
    move/from16 v9, v20

    .end local v20    # "miniVarTop":I
    .local v9, "miniVarTop":I
    if-le v7, v9, :cond_b8

    .line 275
    const v10, 0xfff8

    and-int/2addr v7, v10

    goto :goto_b9

    .line 277
    :cond_b8
    const/4 v7, 0x0

    .line 279
    :goto_b9
    int-to-char v10, v7

    aput-char v10, v2, v5

    .line 270
    .end local v7    # "p":I
    add-int/lit8 v5, v5, 0x1

    move/from16 v20, v9

    goto :goto_9e

    .end local v9    # "miniVarTop":I
    .restart local v20    # "miniVarTop":I
    :cond_c1
    move/from16 v9, v20

    .line 281
    .end local v5    # "c":I
    .end local v20    # "miniVarTop":I
    .restart local v9    # "miniVarTop":I
    if-nez v8, :cond_cb

    iget v5, v1, Landroid/icu/impl/coll/CollationSettings;->options:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_d7

    .line 283
    :cond_cb
    const/16 v5, 0x30

    .restart local v5    # "c":I
    :goto_cd
    const/16 v6, 0x39

    if-gt v5, v6, :cond_d7

    const/4 v6, 0x0

    aput-char v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_cd

    .line 287
    .end local v5    # "c":I
    :cond_d7
    shl-int/lit8 v5, v9, 0x10

    iget v6, v1, Landroid/icu/impl/coll/CollationSettings;->options:I

    or-int/2addr v5, v6

    return v5
.end method

.method private static blacklist getPrimaries(II)I
    .registers 4
    .param p0, "variableTop"    # I
    .param p1, "pair"    # I

    .line 746
    const v0, 0xffff

    and-int/2addr v0, p1

    .line 747
    .local v0, "ce":I
    const/16 v1, 0x1000

    if-lt v0, v1, :cond_d

    const v1, -0x3ff0400

    and-int/2addr v1, p1

    return v1

    .line 748
    :cond_d
    if-le v0, p0, :cond_14

    const v1, -0x70008

    and-int/2addr v1, p1

    return v1

    .line 749
    :cond_14
    const/16 v1, 0xc00

    if-lt v0, v1, :cond_1a

    const/4 v1, 0x0

    return v1

    .line 750
    :cond_1a
    return p1
.end method

.method private static blacklist getQuaternaries(II)I
    .registers 4
    .param p0, "variableTop"    # I
    .param p1, "pair"    # I

    .line 880
    const v0, 0xffff

    if-gt p1, v0, :cond_26

    .line 882
    const/16 v0, 0x1000

    if-lt p1, v0, :cond_17

    .line 885
    and-int/lit16 v0, p1, 0x3e0

    const/16 v1, 0x180

    if-lt v0, v1, :cond_13

    .line 886
    const p1, -0x3ff0400

    goto :goto_32

    .line 888
    :cond_13
    const p1, 0xfc00

    goto :goto_32

    .line 890
    :cond_17
    if-le p1, p0, :cond_1d

    .line 891
    const p1, 0xfc00

    goto :goto_32

    .line 892
    :cond_1d
    const/16 v0, 0xc00

    if-lt p1, v0, :cond_32

    .line 893
    const v0, 0xfff8

    and-int/2addr p1, v0

    goto :goto_32

    .line 898
    :cond_26
    and-int/2addr v0, p1

    .line 899
    .local v0, "ce":I
    if-le v0, p0, :cond_2d

    .line 900
    const p1, -0x3ff0400

    goto :goto_32

    .line 902
    :cond_2d
    nop

    .line 903
    const v1, -0x70008

    and-int/2addr p1, v1

    .line 906
    .end local v0    # "ce":I
    :cond_32
    :goto_32
    return p1
.end method

.method private static blacklist getSecondaries(II)I
    .registers 5
    .param p0, "variableTop"    # I
    .param p1, "pair"    # I

    .line 763
    const/16 v0, 0x1000

    const v1, 0xffff

    if-gt p1, v1, :cond_19

    .line 765
    if-lt p1, v0, :cond_e

    .line 766
    invoke-static {p1}, Landroid/icu/impl/coll/CollationFastLatin;->getSecondariesFromOneShortCE(I)I

    move-result p1

    goto :goto_2e

    .line 767
    :cond_e
    if-le p1, p0, :cond_13

    .line 768
    const/16 p1, 0xc0

    goto :goto_2e

    .line 769
    :cond_13
    const/16 v0, 0xc00

    if-lt p1, v0, :cond_2e

    .line 770
    const/4 p1, 0x0

    goto :goto_2e

    .line 774
    :cond_19
    and-int/2addr v1, p1

    .line 775
    .local v1, "ce":I
    if-lt v1, v0, :cond_26

    .line 776
    const v0, 0x3e003e0

    and-int/2addr v0, p1

    const v2, 0x200020

    add-int p1, v0, v2

    goto :goto_2e

    .line 777
    :cond_26
    if-le v1, p0, :cond_2c

    .line 778
    const p1, 0xc000c0

    goto :goto_2e

    .line 780
    :cond_2c
    nop

    .line 781
    const/4 p1, 0x0

    .line 784
    .end local v1    # "ce":I
    :cond_2e
    :goto_2e
    return p1
.end method

.method private static blacklist getSecondariesFromOneShortCE(I)I
    .registers 2
    .param p0, "ce"    # I

    .line 754
    and-int/lit16 p0, p0, 0x3e0

    .line 755
    const/16 v0, 0x180

    if-ge p0, v0, :cond_9

    .line 756
    add-int/lit8 v0, p0, 0x20

    return v0

    .line 758
    :cond_9
    add-int/lit8 v0, p0, 0x20

    shl-int/lit8 v0, v0, 0x10

    or-int/lit16 v0, v0, 0xc0

    return v0
.end method

.method private static blacklist getTertiaries(IZI)I
    .registers 7
    .param p0, "variableTop"    # I
    .param p1, "withCaseBits"    # Z
    .param p2, "pair"    # I

    .line 828
    const/16 v0, 0x1000

    const v1, 0xffff

    if-gt p2, v1, :cond_3b

    .line 830
    if-lt p2, v0, :cond_2a

    .line 833
    move v0, p2

    .line 834
    .local v0, "ce":I
    const/16 v1, 0x180

    if-eqz p1, :cond_1c

    .line 835
    and-int/lit8 v2, p2, 0x1f

    add-int/lit8 v2, v2, 0x20

    .line 836
    .end local p2    # "pair":I
    .local v2, "pair":I
    and-int/lit16 p2, v0, 0x3e0

    if-lt p2, v1, :cond_1a

    .line 837
    const/high16 p2, 0x280000

    or-int/2addr p2, v2

    .end local v2    # "pair":I
    .restart local p2    # "pair":I
    goto :goto_29

    .line 836
    .end local p2    # "pair":I
    .restart local v2    # "pair":I
    :cond_1a
    move p2, v2

    goto :goto_29

    .line 840
    .end local v2    # "pair":I
    .restart local p2    # "pair":I
    :cond_1c
    and-int/lit8 v2, p2, 0x7

    add-int/lit8 v2, v2, 0x20

    .line 841
    .end local p2    # "pair":I
    .restart local v2    # "pair":I
    and-int/lit16 p2, v0, 0x3e0

    if-lt p2, v1, :cond_28

    .line 842
    const/high16 p2, 0x200000

    or-int/2addr p2, v2

    .end local v2    # "pair":I
    .restart local p2    # "pair":I
    goto :goto_29

    .line 841
    .end local p2    # "pair":I
    .restart local v2    # "pair":I
    :cond_28
    move p2, v2

    .line 845
    .end local v0    # "ce":I
    .end local v2    # "pair":I
    .restart local p2    # "pair":I
    :goto_29
    goto :goto_5d

    :cond_2a
    if-le p2, p0, :cond_35

    .line 846
    and-int/lit8 v0, p2, 0x7

    add-int/lit8 p2, v0, 0x20

    .line 847
    if-eqz p1, :cond_5d

    .line 848
    or-int/lit8 p2, p2, 0x8

    goto :goto_5d

    .line 850
    :cond_35
    const/16 v0, 0xc00

    if-lt p2, v0, :cond_5d

    .line 851
    const/4 p2, 0x0

    goto :goto_5d

    .line 856
    :cond_3b
    and-int/2addr v1, p2

    .line 857
    .local v1, "ce":I
    const v2, 0x200020

    const v3, 0x70007

    if-lt v1, v0, :cond_4e

    .line 858
    if-eqz p1, :cond_4b

    .line 859
    const v0, 0x1f001f

    and-int/2addr p2, v0

    goto :goto_4c

    .line 861
    :cond_4b
    and-int/2addr p2, v3

    .line 863
    :goto_4c
    add-int/2addr p2, v2

    goto :goto_5d

    .line 864
    :cond_4e
    if-le v1, p0, :cond_5b

    .line 865
    and-int v0, p2, v3

    add-int p2, v0, v2

    .line 866
    if-eqz p1, :cond_5d

    .line 867
    const v0, 0x80008

    or-int/2addr p2, v0

    goto :goto_5d

    .line 870
    :cond_5b
    nop

    .line 871
    const/4 p2, 0x0

    .line 874
    .end local v1    # "ce":I
    :cond_5d
    :goto_5d
    return p2
.end method

.method private static blacklist lookup([CI)I
    .registers 3
    .param p0, "table"    # [C
    .param p1, "c"    # I

    .line 673
    nop

    .line 674
    const/16 v0, 0x2000

    if-gt v0, p1, :cond_10

    const/16 v0, 0x2040

    if-ge p1, v0, :cond_10

    .line 675
    add-int/lit16 v0, p1, -0x2000

    add-int/lit16 v0, v0, 0x180

    aget-char v0, p0, v0

    return v0

    .line 676
    :cond_10
    const v0, 0xfffe

    if-ne p1, v0, :cond_17

    .line 677
    const/4 v0, 0x3

    return v0

    .line 678
    :cond_17
    const v0, 0xffff

    if-ne p1, v0, :cond_20

    .line 679
    const v0, 0xfca8

    return v0

    .line 681
    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method private static blacklist nextPair([CIILjava/lang/CharSequence;I)J
    .registers 15
    .param p0, "table"    # [C
    .param p1, "c"    # I
    .param p2, "ce"    # I
    .param p3, "s16"    # Ljava/lang/CharSequence;
    .param p4, "sIndex"    # I

    .line 690
    const/16 v0, 0xc00

    if-ge p2, v0, :cond_81

    const/16 v0, 0x400

    if-ge p2, v0, :cond_a

    goto/16 :goto_81

    .line 692
    :cond_a
    const/16 v0, 0x800

    const/16 v1, 0x10

    if-lt p2, v0, :cond_20

    .line 693
    and-int/lit16 v0, p2, 0x3ff

    add-int/lit16 v0, v0, 0x1c0

    .line 694
    .local v0, "index":I
    add-int/lit8 v2, v0, 0x1

    aget-char v2, p0, v2

    int-to-long v2, v2

    shl-long v1, v2, v1

    aget-char v3, p0, v0

    int-to-long v3, v3

    or-long/2addr v1, v3

    return-wide v1

    .line 698
    .end local v0    # "index":I
    :cond_20
    and-int/lit16 v0, p2, 0x3ff

    add-int/lit16 v0, v0, 0x1c0

    .line 699
    .restart local v0    # "index":I
    const/4 v2, 0x0

    .line 700
    .local v2, "inc":Z
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const-wide/16 v4, 0x1

    if-eq p4, v3, :cond_62

    .line 703
    move v3, p4

    .line 704
    .local v3, "nextIndex":I
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "nextIndex":I
    .local v6, "nextIndex":I
    invoke-interface {p3, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 705
    .local v3, "c2":I
    const/16 v7, 0x17f

    if-le v3, v7, :cond_52

    .line 706
    const/16 v7, 0x2000

    if-gt v7, v3, :cond_45

    const/16 v7, 0x2040

    if-ge v3, v7, :cond_45

    .line 707
    add-int/lit16 v7, v3, -0x2000

    add-int/lit16 v3, v7, 0x180

    goto :goto_52

    .line 708
    :cond_45
    const v7, 0xfffe

    if-eq v3, v7, :cond_51

    const v7, 0xffff

    if-ne v3, v7, :cond_50

    goto :goto_51

    .line 711
    :cond_50
    return-wide v4

    .line 709
    :cond_51
    :goto_51
    const/4 v3, -0x1

    .line 716
    :cond_52
    :goto_52
    move v7, v0

    .line 717
    .local v7, "i":I
    aget-char v8, p0, v7

    .line 720
    .local v8, "head":I
    :cond_55
    shr-int/lit8 v9, v8, 0x9

    add-int/2addr v7, v9

    .line 721
    aget-char v8, p0, v7

    .line 722
    and-int/lit16 v9, v8, 0x1ff

    .line 723
    .local v9, "x":I
    if-lt v9, v3, :cond_55

    .line 724
    if-ne v9, v3, :cond_62

    .line 725
    move v0, v7

    .line 726
    const/4 v2, 0x1

    .line 730
    .end local v3    # "c2":I
    .end local v6    # "nextIndex":I
    .end local v7    # "i":I
    .end local v8    # "head":I
    .end local v9    # "x":I
    :cond_62
    aget-char v3, p0, v0

    shr-int/lit8 v3, v3, 0x9

    .line 731
    .local v3, "length":I
    const/4 v6, 0x1

    if-ne v3, v6, :cond_6a

    .line 732
    return-wide v4

    .line 734
    :cond_6a
    add-int/lit8 v4, v0, 0x1

    aget-char p2, p0, v4

    .line 736
    const/4 v4, 0x2

    if-ne v3, v4, :cond_73

    .line 737
    int-to-long v4, p2

    .local v4, "result":J
    goto :goto_7b

    .line 739
    .end local v4    # "result":J
    :cond_73
    add-int/lit8 v4, v0, 0x2

    aget-char v4, p0, v4

    int-to-long v4, v4

    shl-long/2addr v4, v1

    int-to-long v6, p2

    or-long/2addr v4, v6

    .line 741
    .restart local v4    # "result":J
    :goto_7b
    if-eqz v2, :cond_7f

    not-long v6, v4

    goto :goto_80

    :cond_7f
    move-wide v6, v4

    :goto_80
    return-wide v6

    .line 691
    .end local v0    # "index":I
    .end local v2    # "inc":Z
    .end local v3    # "length":I
    .end local v4    # "result":J
    :cond_81
    :goto_81
    int-to-long v0, p2

    return-wide v0
.end method
