.class public final Landroid/icu/impl/coll/CollationKeys;
.super Ljava/lang/Object;
.source "CollationKeys.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;,
        Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;,
        Landroid/icu/impl/coll/CollationKeys$LevelCallback;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist CASE_LOWER_FIRST_COMMON_HIGH:I = 0xd

.field private static final blacklist CASE_LOWER_FIRST_COMMON_LOW:I = 0x1

.field private static final blacklist CASE_LOWER_FIRST_COMMON_MAX_COUNT:I = 0x7

.field private static final blacklist CASE_LOWER_FIRST_COMMON_MIDDLE:I = 0x7

.field private static final blacklist CASE_UPPER_FIRST_COMMON_HIGH:I = 0xf

.field private static final blacklist CASE_UPPER_FIRST_COMMON_LOW:I = 0x3

.field private static final blacklist CASE_UPPER_FIRST_COMMON_MAX_COUNT:I = 0xd

.field private static final blacklist QUAT_COMMON_HIGH:I = 0xfc

.field private static final blacklist QUAT_COMMON_LOW:I = 0x1c

.field private static final blacklist QUAT_COMMON_MAX_COUNT:I = 0x71

.field private static final blacklist QUAT_COMMON_MIDDLE:I = 0x8c

.field private static final blacklist QUAT_SHIFTED_LIMIT_BYTE:I = 0x1b

.field static final blacklist SEC_COMMON_HIGH:I = 0x45

.field private static final blacklist SEC_COMMON_LOW:I = 0x5

.field private static final blacklist SEC_COMMON_MAX_COUNT:I = 0x21

.field private static final blacklist SEC_COMMON_MIDDLE:I = 0x25

.field public static final blacklist SIMPLE_LEVEL_FALLBACK:Landroid/icu/impl/coll/CollationKeys$LevelCallback;

.field private static final blacklist TER_LOWER_FIRST_COMMON_HIGH:I = 0x45

.field private static final blacklist TER_LOWER_FIRST_COMMON_LOW:I = 0x5

.field private static final blacklist TER_LOWER_FIRST_COMMON_MAX_COUNT:I = 0x21

.field private static final blacklist TER_LOWER_FIRST_COMMON_MIDDLE:I = 0x25

.field private static final blacklist TER_ONLY_COMMON_HIGH:I = 0xc5

.field private static final blacklist TER_ONLY_COMMON_LOW:I = 0x5

.field private static final blacklist TER_ONLY_COMMON_MAX_COUNT:I = 0x61

.field private static final blacklist TER_ONLY_COMMON_MIDDLE:I = 0x65

.field private static final blacklist TER_UPPER_FIRST_COMMON_HIGH:I = 0xc5

.field private static final blacklist TER_UPPER_FIRST_COMMON_LOW:I = 0x85

.field private static final blacklist TER_UPPER_FIRST_COMMON_MAX_COUNT:I = 0x21

.field private static final blacklist TER_UPPER_FIRST_COMMON_MIDDLE:I = 0xa5

.field private static final blacklist levelMasks:[I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 22
    nop

    .line 153
    new-instance v0, Landroid/icu/impl/coll/CollationKeys$LevelCallback;

    invoke-direct {v0}, Landroid/icu/impl/coll/CollationKeys$LevelCallback;-><init>()V

    sput-object v0, Landroid/icu/impl/coll/CollationKeys;->SIMPLE_LEVEL_FALLBACK:Landroid/icu/impl/coll/CollationKeys$LevelCallback;

    .line 324
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    sput-object v0, Landroid/icu/impl/coll/CollationKeys;->levelMasks:[I

    return-void

    :array_12
    .array-data 4
        0x2
        0x6
        0x16
        0x36
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x36
    .end array-data
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    return-void
.end method

.method private static blacklist getSortKeyLevel(II)Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .registers 3
    .param p0, "levels"    # I
    .param p1, "level"    # I

    .line 268
    and-int v0, p0, p1

    if-eqz v0, :cond_a

    new-instance v0, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;

    invoke-direct {v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;-><init>()V

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return-object v0
.end method

.method public static blacklist writeSortKeyUpToQuaternary(Landroid/icu/impl/coll/CollationIterator;[ZLandroid/icu/impl/coll/CollationSettings;Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;ILandroid/icu/impl/coll/CollationKeys$LevelCallback;Z)V
    .registers 44
    .param p0, "iter"    # Landroid/icu/impl/coll/CollationIterator;
    .param p1, "compressibleBytes"    # [Z
    .param p2, "settings"    # Landroid/icu/impl/coll/CollationSettings;
    .param p3, "sink"    # Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;
    .param p4, "minLevel"    # I
    .param p5, "callback"    # Landroid/icu/impl/coll/CollationKeys$LevelCallback;
    .param p6, "preflight"    # Z

    .line 344
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    iget v3, v0, Landroid/icu/impl/coll/CollationSettings;->options:I

    .line 346
    .local v3, "options":I
    sget-object v4, Landroid/icu/impl/coll/CollationKeys;->levelMasks:[I

    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v5

    aget v4, v4, v5

    .line 347
    .local v4, "levels":I
    and-int/lit16 v5, v3, 0x400

    if-eqz v5, :cond_16

    .line 348
    or-int/lit8 v4, v4, 0x8

    .line 351
    :cond_16
    const/4 v5, 0x1

    shl-int v6, v5, p4

    sub-int/2addr v6, v5

    not-int v6, v6

    and-int/2addr v4, v6

    .line 352
    if-nez v4, :cond_1f

    .line 353
    return-void

    .line 357
    :cond_1f
    and-int/lit8 v6, v3, 0xc

    const-wide/16 v7, 0x1

    if-nez v6, :cond_28

    .line 358
    const-wide/16 v9, 0x0

    .local v9, "variableTop":J
    goto :goto_2b

    .line 361
    .end local v9    # "variableTop":J
    :cond_28
    iget-wide v9, v0, Landroid/icu/impl/coll/CollationSettings;->variableTop:J

    add-long/2addr v9, v7

    .line 364
    .restart local v9    # "variableTop":J
    :goto_2b
    invoke-static {v3}, Landroid/icu/impl/coll/CollationSettings;->getTertiaryMask(I)I

    move-result v6

    .line 366
    .local v6, "tertiaryMask":I
    const/4 v11, 0x3

    new-array v12, v11, [B

    .line 367
    .local v12, "p234":[B
    const/16 v13, 0x8

    invoke-static {v4, v13}, Landroid/icu/impl/coll/CollationKeys;->getSortKeyLevel(II)Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;

    move-result-object v14

    .line 368
    .local v14, "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const/4 v15, 0x4

    invoke-static {v4, v15}, Landroid/icu/impl/coll/CollationKeys;->getSortKeyLevel(II)Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;

    move-result-object v5

    .line 369
    .local v5, "secondaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const/16 v15, 0x10

    invoke-static {v4, v15}, Landroid/icu/impl/coll/CollationKeys;->getSortKeyLevel(II)Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;

    move-result-object v13

    .line 370
    .local v13, "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const/16 v15, 0x20

    invoke-static {v4, v15}, Landroid/icu/impl/coll/CollationKeys;->getSortKeyLevel(II)Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;

    move-result-object v11

    .line 372
    .local v11, "quaternaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const-wide/16 v18, 0x0

    .line 373
    .local v18, "prevReorderedPrimary":J
    const/16 v20, 0x0

    .line 374
    .local v20, "commonCases":I
    const/16 v21, 0x0

    .line 375
    .local v21, "commonSecondaries":I
    const/16 v22, 0x0

    .line 376
    .local v22, "commonTertiaries":I
    const/16 v23, 0x0

    .line 378
    .local v23, "commonQuaternaries":I
    const/16 v24, 0x0

    .line 379
    .local v24, "prevSecondary":I
    const/16 v25, 0x0

    move-wide/from16 v26, v18

    move/from16 v28, v24

    .line 383
    .end local v18    # "prevReorderedPrimary":J
    .end local v24    # "prevSecondary":I
    .local v25, "secSegmentStart":I
    .local v26, "prevReorderedPrimary":J
    .local v28, "prevSecondary":I
    :goto_5b
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/coll/CollationIterator;->clearCEsIfNoneRemaining()V

    .line 384
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v18

    .line 385
    .local v18, "ce":J
    ushr-long v29, v18, v15

    .line 386
    .local v29, "p":J
    cmp-long v24, v29, v9

    const-wide/16 v31, 0x0

    const-wide/32 v33, 0x2000000

    if-gez v24, :cond_d0

    cmp-long v24, v29, v33

    if-lez v24, :cond_d0

    .line 389
    if-eqz v23, :cond_8f

    .line 390
    add-int/lit8 v23, v23, -0x1

    move/from16 v7, v23

    .line 391
    .end local v23    # "commonQuaternaries":I
    .local v7, "commonQuaternaries":I
    :goto_77
    const/16 v8, 0x71

    if-lt v7, v8, :cond_83

    .line 392
    const/16 v8, 0x8c

    invoke-virtual {v11, v8}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 393
    add-int/lit8 v7, v7, -0x71

    goto :goto_77

    .line 396
    :cond_83
    add-int/lit8 v8, v7, 0x1c

    invoke-virtual {v11, v8}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 397
    const/16 v23, 0x0

    move/from16 v24, v23

    move-wide/from16 v7, v29

    .end local v7    # "commonQuaternaries":I
    .restart local v23    # "commonQuaternaries":I
    goto :goto_93

    .line 389
    :cond_8f
    move/from16 v24, v23

    move-wide/from16 v7, v29

    .line 400
    .end local v23    # "commonQuaternaries":I
    .end local v29    # "p":J
    .local v7, "p":J
    .local v24, "commonQuaternaries":I
    :goto_93
    and-int/lit8 v23, v4, 0x20

    if-eqz v23, :cond_b0

    .line 401
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/coll/CollationSettings;->hasReordering()Z

    move-result v23

    if-eqz v23, :cond_a1

    .line 402
    invoke-virtual {v0, v7, v8}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v7

    .line 404
    :cond_a1
    long-to-int v15, v7

    ushr-int/lit8 v15, v15, 0x18

    const/16 v2, 0x1b

    if-lt v15, v2, :cond_ad

    .line 407
    const/16 v2, 0x1b

    invoke-virtual {v11, v2}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 409
    :cond_ad
    invoke-virtual {v11, v7, v8}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendWeight32(J)V

    .line 412
    :cond_b0
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/coll/CollationIterator;->nextCE()J

    move-result-wide v18

    .line 413
    const/16 v2, 0x20

    ushr-long v7, v18, v2

    .line 414
    cmp-long v15, v7, v31

    if-eqz v15, :cond_b0

    .line 415
    cmp-long v15, v7, v9

    if-gez v15, :cond_c9

    cmp-long v15, v7, v33

    if-gtz v15, :cond_c5

    goto :goto_c9

    :cond_c5
    move v15, v2

    move-object/from16 v2, p5

    goto :goto_93

    .line 421
    :cond_c9
    :goto_c9
    move v15, v3

    move-wide v2, v7

    move-wide/from16 v7, v18

    move/from16 v23, v24

    goto :goto_d6

    .line 386
    .end local v7    # "p":J
    .end local v24    # "commonQuaternaries":I
    .restart local v23    # "commonQuaternaries":I
    .restart local v29    # "p":J
    :cond_d0
    move v2, v15

    .line 421
    move v15, v3

    move-wide/from16 v7, v18

    move-wide/from16 v2, v29

    .end local v3    # "options":I
    .end local v18    # "ce":J
    .end local v29    # "p":J
    .local v2, "p":J
    .local v7, "ce":J
    .local v15, "options":I
    :goto_d6
    const-wide/16 v18, 0x1

    cmp-long v24, v2, v18

    move-wide/from16 v18, v9

    .end local v9    # "variableTop":J
    .local v18, "variableTop":J
    if-lez v24, :cond_161

    and-int/lit8 v10, v4, 0x2

    if-eqz v10, :cond_161

    .line 423
    long-to-int v10, v2

    ushr-int/lit8 v10, v10, 0x18

    aget-boolean v10, p1, v10

    .line 424
    .local v10, "isCompressible":Z
    invoke-virtual/range {p2 .. p2}, Landroid/icu/impl/coll/CollationSettings;->hasReordering()Z

    move-result v24

    if-eqz v24, :cond_f1

    .line 425
    invoke-virtual {v0, v2, v3}, Landroid/icu/impl/coll/CollationSettings;->reorder(J)J

    move-result-wide v2

    .line 427
    :cond_f1
    long-to-int v9, v2

    ushr-int/lit8 v9, v9, 0x18

    .line 428
    .local v9, "p1":I
    if-eqz v10, :cond_105

    move-object/from16 v30, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v26

    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v26    # "prevReorderedPrimary":J
    .local v13, "prevReorderedPrimary":J
    .local v29, "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .local v30, "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    long-to-int v0, v13

    ushr-int/lit8 v0, v0, 0x18

    if-eq v9, v0, :cond_102

    goto :goto_10b

    :cond_102
    move-wide/from16 v26, v13

    goto :goto_12a

    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .local v13, "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v26    # "prevReorderedPrimary":J
    :cond_105
    move-object/from16 v30, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v26

    .line 429
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v26    # "prevReorderedPrimary":J
    .local v13, "prevReorderedPrimary":J
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :goto_10b
    cmp-long v0, v13, v31

    if-eqz v0, :cond_120

    .line 430
    cmp-long v0, v2, v13

    if-gez v0, :cond_11b

    .line 433
    const/4 v0, 0x2

    if-le v9, v0, :cond_120

    .line 434
    const/4 v0, 0x3

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    goto :goto_120

    .line 437
    :cond_11b
    const/16 v0, 0xff

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 440
    :cond_120
    :goto_120
    invoke-virtual {v1, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 441
    if-eqz v10, :cond_128

    .line 442
    move-wide/from16 v26, v2

    .end local v13    # "prevReorderedPrimary":J
    .restart local v26    # "prevReorderedPrimary":J
    goto :goto_12a

    .line 444
    .end local v26    # "prevReorderedPrimary":J
    .restart local v13    # "prevReorderedPrimary":J
    :cond_128
    const-wide/16 v26, 0x0

    .line 447
    .end local v13    # "prevReorderedPrimary":J
    .restart local v26    # "prevReorderedPrimary":J
    :goto_12a
    const/16 v0, 0x10

    ushr-long v13, v2, v0

    long-to-int v13, v13

    int-to-byte v13, v13

    .line 448
    .local v13, "p2":B
    if-eqz v13, :cond_156

    .line 449
    const/4 v14, 0x0

    aput-byte v13, v12, v14

    .line 450
    const/16 v17, 0x8

    ushr-long v0, v2, v17

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x1

    aput-byte v0, v12, v1

    .line 451
    long-to-int v0, v2

    int-to-byte v0, v0

    const/4 v14, 0x2

    aput-byte v0, v12, v14

    .line 452
    aget-byte v0, v12, v1

    if-nez v0, :cond_149

    const/4 v0, 0x1

    goto :goto_150

    :cond_149
    aget-byte v0, v12, v14

    if-nez v0, :cond_14f

    const/4 v0, 0x2

    goto :goto_150

    :cond_14f
    const/4 v0, 0x3

    :goto_150
    move-object/from16 v1, p3

    invoke-virtual {v1, v12, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append([BI)V

    goto :goto_158

    .line 448
    :cond_156
    const/16 v17, 0x8

    .line 457
    :goto_158
    if-nez p6, :cond_16b

    invoke-virtual/range {p3 .. p3}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Overflowed()Z

    move-result v0

    if-eqz v0, :cond_16b

    .line 462
    return-void

    .line 421
    .end local v9    # "p1":I
    .end local v10    # "isCompressible":Z
    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .local v13, "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_161
    move-object/from16 v30, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v26

    const/16 v17, 0x8

    .line 466
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v26    # "prevReorderedPrimary":J
    .local v13, "prevReorderedPrimary":J
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    move-wide/from16 v26, v13

    .end local v13    # "prevReorderedPrimary":J
    .restart local v26    # "prevReorderedPrimary":J
    :cond_16b
    long-to-int v0, v7

    .line 467
    .local v0, "lower32":I
    if-nez v0, :cond_17f

    .line 468
    move-object/from16 v0, p2

    move-object/from16 v2, p5

    move v3, v15

    move-wide/from16 v9, v18

    move-object/from16 v14, v29

    move-object/from16 v13, v30

    const-wide/16 v7, 0x1

    const/16 v15, 0x20

    goto/16 :goto_5b

    .line 471
    :cond_17f
    and-int/lit8 v9, v4, 0x4

    const/16 v10, 0x25

    const/16 v13, 0x21

    const/16 v14, 0x500

    if-eqz v9, :cond_241

    .line 472
    ushr-int/lit8 v9, v0, 0x10

    .line 473
    .local v9, "s":I
    if-nez v9, :cond_195

    move-wide/from16 v35, v7

    move/from16 v14, v28

    const-wide/16 v33, 0x1

    goto/16 :goto_247

    .line 475
    :cond_195
    if-ne v9, v14, :cond_1a9

    and-int/lit16 v14, v15, 0x800

    if-eqz v14, :cond_19f

    cmp-long v14, v2, v33

    if-eqz v14, :cond_1a9

    .line 480
    :cond_19f
    add-int/lit8 v21, v21, 0x1

    move-wide/from16 v35, v7

    move/from16 v13, v28

    const-wide/16 v33, 0x1

    goto/16 :goto_248

    .line 481
    :cond_1a9
    and-int/lit16 v14, v15, 0x800

    if-nez v14, :cond_1d4

    .line 482
    if-eqz v21, :cond_1c9

    .line 483
    add-int/lit8 v21, v21, -0x1

    move/from16 v14, v21

    .line 484
    .end local v21    # "commonSecondaries":I
    .local v14, "commonSecondaries":I
    :goto_1b3
    if-lt v14, v13, :cond_1bb

    .line 485
    invoke-virtual {v5, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 486
    add-int/lit8 v14, v14, -0x21

    goto :goto_1b3

    .line 489
    :cond_1bb
    const/16 v13, 0x500

    if-ge v9, v13, :cond_1c2

    .line 490
    add-int/lit8 v13, v14, 0x5

    .local v13, "b":I
    goto :goto_1c4

    .line 492
    .end local v13    # "b":I
    :cond_1c2
    rsub-int/lit8 v13, v14, 0x45

    .line 494
    .restart local v13    # "b":I
    :goto_1c4
    invoke-virtual {v5, v13}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 495
    const/16 v21, 0x0

    .line 497
    .end local v13    # "b":I
    .end local v14    # "commonSecondaries":I
    .restart local v21    # "commonSecondaries":I
    :cond_1c9
    invoke-virtual {v5, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendWeight16(I)V

    move-wide/from16 v35, v7

    move/from16 v13, v28

    const-wide/16 v33, 0x1

    goto/16 :goto_248

    .line 499
    :cond_1d4
    if-eqz v21, :cond_1fb

    .line 500
    add-int/lit8 v21, v21, -0x1

    .line 502
    rem-int/lit8 v13, v21, 0x21

    .line 504
    .local v13, "remainder":I
    move/from16 v14, v28

    const/16 v10, 0x500

    .end local v28    # "prevSecondary":I
    .local v14, "prevSecondary":I
    if-ge v14, v10, :cond_1e3

    .line 505
    add-int/lit8 v10, v13, 0x5

    .local v10, "b":I
    goto :goto_1e5

    .line 507
    .end local v10    # "b":I
    :cond_1e3
    rsub-int/lit8 v10, v13, 0x45

    .line 509
    .restart local v10    # "b":I
    :goto_1e5
    invoke-virtual {v5, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 510
    sub-int v21, v21, v13

    .line 512
    :goto_1ea
    if-lez v21, :cond_1f8

    .line 513
    move-wide/from16 v35, v7

    const/16 v7, 0x25

    .end local v7    # "ce":J
    .local v35, "ce":J
    invoke-virtual {v5, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 514
    add-int/lit8 v21, v21, -0x21

    move-wide/from16 v7, v35

    goto :goto_1ea

    .line 512
    .end local v35    # "ce":J
    .restart local v7    # "ce":J
    :cond_1f8
    move-wide/from16 v35, v7

    .end local v7    # "ce":J
    .restart local v35    # "ce":J
    goto :goto_1ff

    .line 499
    .end local v10    # "b":I
    .end local v13    # "remainder":I
    .end local v14    # "prevSecondary":I
    .end local v35    # "ce":J
    .restart local v7    # "ce":J
    .restart local v28    # "prevSecondary":I
    :cond_1fb
    move-wide/from16 v35, v7

    move/from16 v14, v28

    .line 518
    .end local v7    # "ce":J
    .end local v28    # "prevSecondary":I
    .restart local v14    # "prevSecondary":I
    .restart local v35    # "ce":J
    :goto_1ff
    cmp-long v7, v31, v2

    if-gez v7, :cond_239

    cmp-long v7, v2, v33

    if-gtz v7, :cond_239

    .line 521
    invoke-virtual {v5}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->data()[B

    move-result-object v7

    .line 522
    .local v7, "secs":[B
    invoke-virtual {v5}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->length()I

    move-result v8

    const/4 v10, 0x1

    sub-int/2addr v8, v10

    move/from16 v10, v25

    .line 523
    .end local v25    # "secSegmentStart":I
    .local v8, "last":I
    .local v10, "secSegmentStart":I
    :goto_213
    if-ge v10, v8, :cond_225

    .line 524
    aget-byte v13, v7, v10

    .line 525
    .local v13, "b":B
    add-int/lit8 v25, v10, 0x1

    .end local v10    # "secSegmentStart":I
    .restart local v25    # "secSegmentStart":I
    aget-byte v33, v7, v8

    aput-byte v33, v7, v10

    .line 526
    add-int/lit8 v10, v8, -0x1

    .end local v8    # "last":I
    .local v10, "last":I
    aput-byte v13, v7, v8

    .line 527
    .end local v13    # "b":B
    move v8, v10

    move/from16 v10, v25

    goto :goto_213

    .line 528
    .end local v25    # "secSegmentStart":I
    .restart local v8    # "last":I
    .local v10, "secSegmentStart":I
    :cond_225
    const-wide/16 v33, 0x1

    cmp-long v13, v2, v33

    if-nez v13, :cond_22d

    .line 529
    const/4 v13, 0x1

    goto :goto_22e

    :cond_22d
    const/4 v13, 0x2

    .line 528
    :goto_22e
    invoke-virtual {v5, v13}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 530
    const/4 v13, 0x0

    .line 531
    .end local v14    # "prevSecondary":I
    .local v13, "prevSecondary":I
    invoke-virtual {v5}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->length()I

    move-result v7

    .line 532
    .end local v8    # "last":I
    .end local v10    # "secSegmentStart":I
    .local v7, "secSegmentStart":I
    move/from16 v25, v7

    goto :goto_248

    .line 518
    .end local v7    # "secSegmentStart":I
    .end local v13    # "prevSecondary":I
    .restart local v14    # "prevSecondary":I
    .restart local v25    # "secSegmentStart":I
    :cond_239
    const-wide/16 v33, 0x1

    .line 533
    invoke-virtual {v5, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendReverseWeight16(I)V

    .line 534
    move v7, v9

    move v13, v7

    .end local v14    # "prevSecondary":I
    .local v7, "prevSecondary":I
    goto :goto_248

    .line 471
    .end local v9    # "s":I
    .end local v35    # "ce":J
    .local v7, "ce":J
    .restart local v28    # "prevSecondary":I
    :cond_241
    move-wide/from16 v35, v7

    move/from16 v14, v28

    const-wide/16 v33, 0x1

    .line 539
    .end local v7    # "ce":J
    .end local v28    # "prevSecondary":I
    .restart local v14    # "prevSecondary":I
    .restart local v35    # "ce":J
    :goto_247
    move v13, v14

    .end local v14    # "prevSecondary":I
    .restart local v13    # "prevSecondary":I
    :goto_248
    and-int/lit8 v7, v4, 0x8

    if-eqz v7, :cond_2e1

    .line 540
    invoke-static {v15}, Landroid/icu/impl/coll/CollationSettings;->getStrength(I)I

    move-result v7

    if-nez v7, :cond_257

    cmp-long v7, v2, v31

    if-nez v7, :cond_25f

    goto :goto_25b

    :cond_257
    ushr-int/lit8 v7, v0, 0x10

    if-nez v7, :cond_25f

    :goto_25b
    move-object/from16 v14, v29

    goto/16 :goto_2e3

    .line 546
    :cond_25f
    ushr-int/lit8 v7, v0, 0x8

    and-int/lit16 v7, v7, 0xff

    .line 547
    .local v7, "c":I
    nop

    .line 548
    and-int/lit16 v8, v7, 0xc0

    if-nez v8, :cond_271

    const/4 v8, 0x1

    if-le v7, v8, :cond_271

    .line 549
    add-int/lit8 v20, v20, 0x1

    move-object/from16 v14, v29

    goto/16 :goto_2e3

    .line 551
    :cond_271
    and-int/lit16 v8, v15, 0x100

    if-nez v8, :cond_2b5

    .line 557
    if-eqz v20, :cond_2a7

    const/4 v8, 0x1

    if-gt v7, v8, :cond_284

    .line 558
    invoke-virtual/range {v29 .. v29}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_281

    goto :goto_284

    :cond_281
    move-object/from16 v14, v29

    goto :goto_2a9

    .line 559
    :cond_284
    :goto_284
    add-int/lit8 v20, v20, -0x1

    move/from16 v8, v20

    .line 560
    .end local v20    # "commonCases":I
    .local v8, "commonCases":I
    :goto_288
    const/4 v10, 0x7

    if-lt v8, v10, :cond_295

    .line 561
    const/16 v10, 0x70

    move-object/from16 v14, v29

    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .local v14, "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    invoke-virtual {v14, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 562
    add-int/lit8 v8, v8, -0x7

    goto :goto_288

    .line 565
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_295
    move-object/from16 v14, v29

    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const/4 v10, 0x1

    if-gt v7, v10, :cond_29d

    .line 566
    add-int/lit8 v10, v8, 0x1

    .local v10, "b":I
    goto :goto_29f

    .line 568
    .end local v10    # "b":I
    :cond_29d
    rsub-int/lit8 v10, v8, 0xd

    .line 570
    .restart local v10    # "b":I
    :goto_29f
    shl-int/lit8 v9, v10, 0x4

    invoke-virtual {v14, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 571
    const/16 v20, 0x0

    .end local v8    # "commonCases":I
    .restart local v20    # "commonCases":I
    goto :goto_2a9

    .line 557
    .end local v10    # "b":I
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_2a7
    move-object/from16 v14, v29

    .line 573
    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :goto_2a9
    const/4 v8, 0x1

    if-le v7, v8, :cond_2dd

    .line 574
    ushr-int/lit8 v8, v7, 0x6

    const/16 v9, 0xd

    add-int/2addr v8, v9

    const/4 v9, 0x4

    shl-int/lit8 v7, v8, 0x4

    goto :goto_2dd

    .line 581
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_2b5
    move-object/from16 v14, v29

    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    if-eqz v20, :cond_2d2

    .line 582
    add-int/lit8 v20, v20, -0x1

    move/from16 v8, v20

    .line 583
    .end local v20    # "commonCases":I
    .restart local v8    # "commonCases":I
    :goto_2bd
    const/16 v9, 0xd

    if-lt v8, v9, :cond_2c9

    .line 584
    const/16 v10, 0x30

    invoke-virtual {v14, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 585
    add-int/lit8 v8, v8, -0xd

    goto :goto_2bd

    .line 587
    :cond_2c9
    add-int/lit8 v9, v8, 0x3

    const/4 v10, 0x4

    shl-int/2addr v9, v10

    invoke-virtual {v14, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 588
    const/16 v20, 0x0

    .line 590
    .end local v8    # "commonCases":I
    .restart local v20    # "commonCases":I
    :cond_2d2
    const/4 v8, 0x1

    if-le v7, v8, :cond_2dd

    .line 591
    ushr-int/lit8 v8, v7, 0x6

    const/4 v9, 0x3

    rsub-int/lit8 v8, v8, 0x3

    const/4 v9, 0x4

    shl-int/lit8 v7, v8, 0x4

    .line 596
    :cond_2dd
    :goto_2dd
    invoke-virtual {v14, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    goto :goto_2e3

    .line 539
    .end local v7    # "c":I
    .end local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_2e1
    move-object/from16 v14, v29

    .line 601
    .end local v29    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v14    # "cases":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :goto_2e3
    and-int/lit8 v7, v4, 0x10

    if-eqz v7, :cond_39b

    .line 602
    and-int v7, v0, v6

    .line 603
    .local v7, "t":I
    nop

    .line 604
    const/16 v9, 0x500

    if-ne v7, v9, :cond_2f4

    .line 605
    add-int/lit8 v22, v22, 0x1

    move-object/from16 v8, v30

    goto/16 :goto_39d

    .line 606
    :cond_2f4
    const v9, 0x8000

    and-int/2addr v9, v6

    if-nez v9, :cond_32e

    .line 609
    if-eqz v22, :cond_31f

    .line 610
    add-int/lit8 v22, v22, -0x1

    move/from16 v9, v22

    .line 611
    .end local v22    # "commonTertiaries":I
    .local v9, "commonTertiaries":I
    :goto_300
    const/16 v10, 0x61

    if-lt v9, v10, :cond_30e

    .line 612
    const/16 v10, 0x65

    move-object/from16 v8, v30

    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .local v8, "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 613
    add-int/lit8 v9, v9, -0x61

    goto :goto_300

    .line 616
    .end local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_30e
    move-object/from16 v8, v30

    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    const/16 v10, 0x500

    if-ge v7, v10, :cond_317

    .line 617
    add-int/lit8 v10, v9, 0x5

    .restart local v10    # "b":I
    goto :goto_319

    .line 619
    .end local v10    # "b":I
    :cond_317
    rsub-int v10, v9, 0xc5

    .line 621
    .restart local v10    # "b":I
    :goto_319
    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 622
    const/16 v22, 0x0

    .end local v9    # "commonTertiaries":I
    .restart local v22    # "commonTertiaries":I
    goto :goto_321

    .line 609
    .end local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .end local v10    # "b":I
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_31f
    move-object/from16 v8, v30

    .line 624
    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :goto_321
    const/16 v9, 0x500

    if-le v7, v9, :cond_329

    .line 625
    const v9, 0xc000

    add-int/2addr v7, v9

    .line 627
    :cond_329
    invoke-virtual {v8, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendWeight16(I)V

    goto/16 :goto_39d

    .line 628
    .end local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_32e
    move-object/from16 v8, v30

    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    and-int/lit16 v9, v15, 0x100

    if-nez v9, :cond_35e

    .line 631
    if-eqz v22, :cond_354

    .line 632
    add-int/lit8 v22, v22, -0x1

    move/from16 v9, v22

    .line 633
    .end local v22    # "commonTertiaries":I
    .restart local v9    # "commonTertiaries":I
    :goto_33a
    const/16 v10, 0x21

    if-lt v9, v10, :cond_346

    .line 634
    const/16 v10, 0x25

    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 635
    add-int/lit8 v9, v9, -0x21

    goto :goto_33a

    .line 638
    :cond_346
    const/16 v10, 0x500

    if-ge v7, v10, :cond_34d

    .line 639
    add-int/lit8 v10, v9, 0x5

    .restart local v10    # "b":I
    goto :goto_34f

    .line 641
    .end local v10    # "b":I
    :cond_34d
    rsub-int/lit8 v10, v9, 0x45

    .line 643
    .restart local v10    # "b":I
    :goto_34f
    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 644
    const/16 v22, 0x0

    .line 646
    .end local v9    # "commonTertiaries":I
    .end local v10    # "b":I
    .restart local v22    # "commonTertiaries":I
    :cond_354
    const/16 v9, 0x500

    if-le v7, v9, :cond_35a

    .line 647
    add-int/lit16 v7, v7, 0x4000

    .line 649
    :cond_35a
    invoke-virtual {v8, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendWeight16(I)V

    goto :goto_39d

    .line 664
    :cond_35e
    const/16 v9, 0x100

    if-gt v7, v9, :cond_363

    goto :goto_376

    .line 666
    :cond_363
    ushr-int/lit8 v9, v0, 0x10

    if-eqz v9, :cond_373

    .line 668
    const v9, 0xc000

    xor-int/2addr v7, v9

    .line 669
    const v9, 0xc500

    if-ge v7, v9, :cond_376

    .line 670
    add-int/lit16 v7, v7, -0x4000

    goto :goto_376

    .line 674
    :cond_373
    nop

    .line 675
    add-int/lit16 v7, v7, 0x4000

    .line 677
    :cond_376
    :goto_376
    if-eqz v22, :cond_397

    .line 678
    add-int/lit8 v22, v22, -0x1

    move/from16 v9, v22

    .line 679
    .end local v22    # "commonTertiaries":I
    .restart local v9    # "commonTertiaries":I
    :goto_37c
    const/16 v10, 0x21

    if-lt v9, v10, :cond_388

    .line 680
    const/16 v10, 0xa5

    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 681
    add-int/lit8 v9, v9, -0x21

    goto :goto_37c

    .line 684
    :cond_388
    const v10, 0x8500

    if-ge v7, v10, :cond_390

    .line 685
    add-int/lit16 v10, v9, 0x85

    .restart local v10    # "b":I
    goto :goto_392

    .line 687
    .end local v10    # "b":I
    :cond_390
    rsub-int v10, v9, 0xc5

    .line 689
    .restart local v10    # "b":I
    :goto_392
    invoke-virtual {v8, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 690
    const/16 v22, 0x0

    .line 692
    .end local v9    # "commonTertiaries":I
    .end local v10    # "b":I
    .restart local v22    # "commonTertiaries":I
    :cond_397
    invoke-virtual {v8, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendWeight16(I)V

    goto :goto_39d

    .line 601
    .end local v7    # "t":I
    .end local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :cond_39b
    move-object/from16 v8, v30

    .line 696
    .end local v30    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    .restart local v8    # "tertiaries":Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;
    :goto_39d
    and-int/lit8 v7, v4, 0x20

    if-eqz v7, :cond_3f2

    .line 697
    const v7, 0xffff

    and-int/2addr v7, v0

    .line 698
    .local v7, "q":I
    and-int/lit16 v9, v7, 0xc0

    if-nez v9, :cond_3b0

    const/16 v9, 0x100

    if-le v7, v9, :cond_3b2

    .line 699
    add-int/lit8 v23, v23, 0x1

    goto :goto_3f2

    .line 698
    :cond_3b0
    const/16 v9, 0x100

    .line 700
    :cond_3b2
    if-ne v7, v9, :cond_3c3

    and-int/lit8 v9, v15, 0xc

    if-nez v9, :cond_3c3

    .line 702
    invoke-virtual {v11}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_3c3

    .line 712
    const/4 v9, 0x1

    invoke-virtual {v11, v9}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    goto :goto_3f2

    .line 714
    :cond_3c3
    const/16 v9, 0x100

    if-ne v7, v9, :cond_3c9

    .line 715
    const/4 v7, 0x1

    goto :goto_3cf

    .line 717
    :cond_3c9
    ushr-int/lit8 v9, v7, 0x6

    const/4 v10, 0x3

    and-int/2addr v9, v10

    add-int/lit16 v7, v9, 0xfc

    .line 719
    :goto_3cf
    if-eqz v23, :cond_3ef

    .line 720
    add-int/lit8 v23, v23, -0x1

    move/from16 v9, v23

    .line 721
    .end local v23    # "commonQuaternaries":I
    .local v9, "commonQuaternaries":I
    :goto_3d5
    const/16 v10, 0x71

    if-lt v9, v10, :cond_3e1

    .line 722
    const/16 v10, 0x8c

    invoke-virtual {v11, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 723
    add-int/lit8 v9, v9, -0x71

    goto :goto_3d5

    .line 726
    :cond_3e1
    const/16 v10, 0x1c

    if-ge v7, v10, :cond_3e8

    .line 727
    add-int/lit8 v10, v9, 0x1c

    .restart local v10    # "b":I
    goto :goto_3ea

    .line 729
    .end local v10    # "b":I
    :cond_3e8
    rsub-int v10, v9, 0xfc

    .line 731
    .restart local v10    # "b":I
    :goto_3ea
    invoke-virtual {v11, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 732
    const/16 v23, 0x0

    .line 734
    .end local v9    # "commonQuaternaries":I
    .end local v10    # "b":I
    .restart local v23    # "commonQuaternaries":I
    :cond_3ef
    invoke-virtual {v11, v7}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendByte(I)V

    .line 738
    .end local v7    # "q":I
    :cond_3f2
    :goto_3f2
    ushr-int/lit8 v7, v0, 0x18

    const/4 v9, 0x1

    if-ne v7, v9, :cond_46a

    .line 739
    nop

    .line 745
    .end local v0    # "lower32":I
    .end local v2    # "p":J
    .end local v35    # "ce":J
    and-int/lit8 v0, v4, 0x4

    if-eqz v0, :cond_40e

    .line 746
    move-object/from16 v7, p5

    const/4 v0, 0x2

    invoke-virtual {v7, v0}, Landroid/icu/impl/coll/CollationKeys$LevelCallback;->needToWrite(I)Z

    move-result v0

    if-nez v0, :cond_406

    .line 747
    return-void

    .line 750
    :cond_406
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 751
    invoke-virtual {v5, v1}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendTo(Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;)V

    goto :goto_410

    .line 745
    :cond_40e
    move-object/from16 v7, p5

    .line 754
    :goto_410
    and-int/lit8 v0, v4, 0x8

    if-eqz v0, :cond_443

    .line 755
    const/4 v9, 0x3

    invoke-virtual {v7, v9}, Landroid/icu/impl/coll/CollationKeys$LevelCallback;->needToWrite(I)Z

    move-result v0

    if-nez v0, :cond_41c

    .line 756
    return-void

    .line 759
    :cond_41c
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 761
    invoke-virtual {v14}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->length()I

    move-result v2

    sub-int/2addr v2, v0

    .line 762
    .local v2, "length":I
    const/4 v0, 0x0

    .line 763
    .local v0, "b":B
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_427
    if-ge v3, v2, :cond_43e

    .line 764
    invoke-virtual {v14, v3}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->getAt(I)B

    move-result v9

    .line 765
    .local v9, "c":B
    nop

    .line 766
    if-nez v0, :cond_432

    .line 767
    move v0, v9

    goto :goto_43b

    .line 769
    :cond_432
    shr-int/lit8 v10, v9, 0x4

    and-int/lit8 v10, v10, 0xf

    or-int/2addr v10, v0

    invoke-virtual {v1, v10}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 770
    const/4 v0, 0x0

    .line 763
    .end local v9    # "c":B
    :goto_43b
    add-int/lit8 v3, v3, 0x1

    goto :goto_427

    .line 773
    .end local v3    # "i":I
    :cond_43e
    if-eqz v0, :cond_443

    .line 774
    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 778
    .end local v0    # "b":B
    .end local v2    # "length":I
    :cond_443
    and-int/lit8 v0, v4, 0x10

    if-eqz v0, :cond_456

    .line 779
    const/4 v10, 0x4

    invoke-virtual {v7, v10}, Landroid/icu/impl/coll/CollationKeys$LevelCallback;->needToWrite(I)Z

    move-result v0

    if-nez v0, :cond_44f

    .line 780
    return-void

    .line 783
    :cond_44f
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 784
    invoke-virtual {v8, v1}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendTo(Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;)V

    .line 787
    :cond_456
    and-int/lit8 v0, v4, 0x20

    if-eqz v0, :cond_469

    .line 788
    const/4 v0, 0x5

    invoke-virtual {v7, v0}, Landroid/icu/impl/coll/CollationKeys$LevelCallback;->needToWrite(I)Z

    move-result v0

    if-nez v0, :cond_462

    .line 789
    return-void

    .line 792
    :cond_462
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;->Append(I)V

    .line 793
    invoke-virtual {v11, v1}, Landroid/icu/impl/coll/CollationKeys$SortKeyLevel;->appendTo(Landroid/icu/impl/coll/CollationKeys$SortKeyByteSink;)V

    .line 800
    :cond_469
    return-void

    .line 738
    .local v0, "lower32":I
    .local v2, "p":J
    .restart local v35    # "ce":J
    :cond_46a
    move-object/from16 v7, p5

    move/from16 v16, v9

    const/4 v9, 0x3

    const/4 v10, 0x4

    .line 741
    .end local v0    # "lower32":I
    .end local v2    # "p":J
    .end local v35    # "ce":J
    move-object/from16 v0, p2

    move-object v2, v7

    move/from16 v28, v13

    move v3, v15

    move-wide/from16 v9, v18

    const/16 v15, 0x20

    move-object v13, v8

    move-wide/from16 v7, v33

    goto/16 :goto_5b
.end method
