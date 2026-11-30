.class public Landroid/icu/impl/number/PatternStringUtils;
.super Ljava/lang/Object;
.source "PatternStringUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/number/PatternStringUtils$PatternSignType;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 18
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist convertLocalized(Ljava/lang/String;Landroid/icu/text/DecimalFormatSymbols;Z)Ljava/lang/String;
    .registers 21
    .param p0, "input"    # Ljava/lang/String;
    .param p1, "symbols"    # Landroid/icu/text/DecimalFormatSymbols;
    .param p2, "toLocalized"    # Z

    .line 301
    move-object/from16 v0, p0

    if-nez v0, :cond_6

    .line 302
    const/4 v1, 0x0

    return-object v1

    .line 305
    :cond_6
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v1, v2, v3

    const/4 v4, 0x0

    const/16 v5, 0x15

    aput v5, v2, v4

    const-class v5, Ljava/lang/String;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Ljava/lang/String;

    .line 306
    .local v2, "table":[[Ljava/lang/String;
    xor-int/lit8 v5, p2, 0x1

    .line 307
    .local v5, "standIdx":I
    move/from16 v6, p2

    .line 309
    .local v6, "localIdx":I
    aget-object v7, v2, v4

    const-string v8, "%"

    aput-object v8, v7, v5

    .line 310
    aget-object v7, v2, v4

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getPercentString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v6

    .line 311
    aget-object v7, v2, v3

    const-string v8, "\u2030"

    aput-object v8, v7, v5

    .line 312
    aget-object v7, v2, v3

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getPerMillString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v6

    .line 313
    aget-object v7, v2, v1

    const-string v8, "."

    aput-object v8, v7, v5

    .line 314
    aget-object v7, v2, v1

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getDecimalSeparatorString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v6

    .line 315
    const/4 v7, 0x3

    aget-object v8, v2, v7

    const-string v9, ","

    aput-object v9, v8, v5

    .line 316
    aget-object v8, v2, v7

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getGroupingSeparatorString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v6

    .line 317
    const/4 v8, 0x4

    aget-object v9, v2, v8

    const-string v10, "-"

    aput-object v10, v9, v5

    .line 318
    aget-object v9, v2, v8

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getMinusSignString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 319
    const/4 v9, 0x5

    aget-object v10, v2, v9

    const-string v11, "+"

    aput-object v11, v10, v5

    .line 320
    aget-object v9, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getPlusSignString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 321
    const/4 v9, 0x6

    aget-object v10, v2, v9

    const-string v11, ";"

    aput-object v11, v10, v5

    .line 322
    aget-object v9, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getPatternSeparator()C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 323
    const/4 v9, 0x7

    aget-object v10, v2, v9

    const-string v11, "@"

    aput-object v11, v10, v5

    .line 324
    aget-object v9, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getSignificantDigit()C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 325
    const/16 v9, 0x8

    aget-object v10, v2, v9

    const-string v11, "E"

    aput-object v11, v10, v5

    .line 326
    aget-object v9, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 327
    const/16 v9, 0x9

    aget-object v10, v2, v9

    const-string v11, "*"

    aput-object v11, v10, v5

    .line 328
    aget-object v9, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getPadEscape()C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    .line 329
    const/16 v9, 0xa

    aget-object v10, v2, v9

    const-string v11, "#"

    aput-object v11, v10, v5

    .line 330
    aget-object v10, v2, v9

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getDigit()C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    .line 331
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_d3
    if-ge v10, v9, :cond_f1

    .line 332
    add-int/lit8 v11, v10, 0xb

    aget-object v11, v2, v11

    add-int/lit8 v12, v10, 0x30

    int-to-char v12, v12

    invoke-static {v12}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v5

    .line 333
    add-int/lit8 v11, v10, 0xb

    aget-object v11, v2, v11

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v12

    aget-object v12, v12, v10

    aput-object v12, v11, v6

    .line 331
    add-int/lit8 v10, v10, 0x1

    goto :goto_d3

    .line 338
    .end local v10    # "i":I
    :cond_f1
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_f2
    array-length v10, v2

    const/16 v11, 0x27

    if-ge v9, v10, :cond_108

    .line 339
    aget-object v10, v2, v9

    aget-object v12, v2, v9

    aget-object v12, v12, v6

    const/16 v13, 0x2019

    invoke-virtual {v12, v11, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    .line 338
    add-int/lit8 v9, v9, 0x1

    goto :goto_f2

    .line 352
    .end local v9    # "i":I
    :cond_108
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 353
    .local v9, "result":Ljava/lang/StringBuilder;
    const/4 v10, 0x0

    .line 354
    .local v10, "state":I
    const/4 v12, 0x0

    .local v12, "offset":I
    :goto_10f
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_1c2

    .line 355
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 358
    .local v13, "ch":C
    if-ne v13, v11, :cond_14a

    .line 359
    if-nez v10, :cond_123

    .line 360
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    const/4 v10, 0x1

    .line 362
    goto/16 :goto_1ba

    .line 363
    :cond_123
    if-ne v10, v3, :cond_12b

    .line 364
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 365
    const/4 v10, 0x0

    .line 366
    goto/16 :goto_1ba

    .line 367
    :cond_12b
    if-ne v10, v1, :cond_130

    .line 368
    const/4 v10, 0x3

    .line 369
    goto/16 :goto_1ba

    .line 370
    :cond_130
    if-ne v10, v7, :cond_13b

    .line 371
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 372
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 373
    const/4 v10, 0x1

    .line 374
    goto/16 :goto_1ba

    .line 375
    :cond_13b
    if-ne v10, v8, :cond_140

    .line 376
    const/4 v10, 0x5

    .line 377
    goto/16 :goto_1ba

    .line 379
    :cond_140
    nop

    .line 380
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 382
    const/4 v10, 0x4

    .line 383
    goto/16 :goto_1ba

    .line 387
    :cond_14a
    if-eqz v10, :cond_157

    if-eq v10, v7, :cond_157

    if-ne v10, v8, :cond_151

    goto :goto_157

    .line 419
    :cond_151
    nop

    .line 420
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 421
    const/4 v10, 0x2

    goto :goto_1ba

    .line 388
    :cond_157
    :goto_157
    array-length v14, v2

    move v15, v4

    :goto_159
    if-ge v15, v14, :cond_189

    aget-object v16, v2, v15

    .line 390
    .local v16, "pair":[Ljava/lang/String;
    aget-object v1, v16, v4

    aget-object v17, v16, v4

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v0, v12, v1, v4, v11}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_183

    .line 392
    aget-object v1, v16, v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    add-int/2addr v12, v1

    .line 393
    if-eq v10, v7, :cond_177

    if-ne v10, v8, :cond_17d

    .line 394
    :cond_177
    const/16 v1, 0x27

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 395
    const/4 v10, 0x0

    .line 397
    :cond_17d
    aget-object v1, v16, v3

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    goto :goto_1ba

    .line 388
    .end local v16    # "pair":[Ljava/lang/String;
    :cond_183
    add-int/lit8 v15, v15, 0x1

    const/4 v1, 0x2

    const/16 v11, 0x27

    goto :goto_159

    .line 402
    :cond_189
    array-length v1, v2

    move v11, v4

    :goto_18b
    if-ge v11, v1, :cond_1ad

    aget-object v14, v2, v11

    .line 403
    .local v14, "pair":[Ljava/lang/String;
    aget-object v15, v14, v3

    aget-object v16, v14, v3

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v12, v15, v4, v3}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v3

    if-eqz v3, :cond_1a9

    .line 404
    if-nez v10, :cond_1a5

    .line 405
    const/16 v1, 0x27

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 406
    const/4 v10, 0x4

    .line 408
    :cond_1a5
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 409
    goto :goto_1ba

    .line 402
    .end local v14    # "pair":[Ljava/lang/String;
    :cond_1a9
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    goto :goto_18b

    .line 413
    :cond_1ad
    if-eq v10, v7, :cond_1b1

    if-ne v10, v8, :cond_1b7

    .line 414
    :cond_1b1
    const/16 v1, 0x27

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 415
    const/4 v10, 0x0

    .line 417
    :cond_1b7
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 354
    .end local v13    # "ch":C
    :goto_1ba
    const/4 v1, 0x1

    add-int/2addr v12, v1

    move v3, v1

    const/4 v1, 0x2

    const/16 v11, 0x27

    goto/16 :goto_10f

    .line 425
    .end local v12    # "offset":I
    :cond_1c2
    if-eq v10, v7, :cond_1c6

    if-ne v10, v8, :cond_1cc

    .line 426
    :cond_1c6
    const/16 v1, 0x27

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 427
    const/4 v10, 0x0

    .line 429
    :cond_1cc
    if-nez v10, :cond_1d3

    .line 432
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 430
    :cond_1d3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v3, "Malformed localized pattern: unterminated quote"

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist escapePaddingString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;I)I
    .registers 10
    .param p0, "input"    # Ljava/lang/CharSequence;
    .param p1, "output"    # Ljava/lang/StringBuilder;
    .param p2, "startIndex"    # I

    .line 243
    if-eqz p0, :cond_8

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_a

    .line 244
    :cond_8
    const-string p0, " "

    .line 245
    :cond_a
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 246
    .local v0, "startLength":I
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-string v2, "\'\'"

    const/4 v3, 0x1

    if-ne v1, v3, :cond_27

    .line 247
    const-string v1, "\'"

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 248
    invoke-virtual {p1, p2, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_51

    .line 250
    :cond_23
    invoke-virtual {p1, p2, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_51

    .line 253
    :cond_27
    const/16 v1, 0x27

    invoke-virtual {p1, p2, v1}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 254
    const/4 v3, 0x1

    .line 255
    .local v3, "offset":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2e
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v4, v5, :cond_4c

    .line 257
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .line 258
    .local v5, "ch":C
    if-ne v5, v1, :cond_42

    .line 259
    add-int v6, p2, v3

    invoke-virtual {p1, v6, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    add-int/lit8 v3, v3, 0x2

    goto :goto_49

    .line 262
    :cond_42
    add-int v6, p2, v3

    invoke-virtual {p1, v6, v5}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 263
    add-int/lit8 v3, v3, 0x1

    .line 255
    .end local v5    # "ch":C
    :goto_49
    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    .line 266
    .end local v4    # "i":I
    :cond_4c
    add-int v2, p2, v3

    invoke-virtual {p1, v2, v1}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 268
    .end local v3    # "offset":I
    :goto_51
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v0

    return v1
.end method

.method public static blacklist ignoreRoundingIncrement(Ljava/math/BigDecimal;I)Z
    .registers 9
    .param p0, "roundIncrDec"    # Ljava/math/BigDecimal;
    .param p1, "maxFrac"    # I

    .line 55
    invoke-virtual {p0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    .line 56
    .local v0, "roundIncr":D
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    const/4 v3, 0x1

    if-nez v2, :cond_c

    .line 57
    return v3

    .line 59
    :cond_c
    const/4 v2, 0x0

    if-gez p1, :cond_10

    .line 60
    return v2

    .line 62
    :cond_10
    const/4 v4, 0x0

    .line 63
    .local v4, "frac":I
    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v5

    .line 64
    const/4 v4, 0x0

    :goto_15
    if-gt v4, p1, :cond_23

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpg-double v5, v0, v5

    if-gtz v5, :cond_23

    add-int/lit8 v4, v4, 0x1

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, v5

    goto :goto_15

    .line 65
    :cond_23
    if-le v4, p1, :cond_26

    goto :goto_27

    :cond_26
    move v3, v2

    :goto_27
    return v3
.end method

.method public static blacklist patternInfoToStringBuilder(Landroid/icu/impl/number/AffixPatternProvider;ZLandroid/icu/impl/number/PatternStringUtils$PatternSignType;ZLandroid/icu/impl/StandardPlural;ZLjava/lang/StringBuilder;)V
    .registers 21
    .param p0, "patternInfo"    # Landroid/icu/impl/number/AffixPatternProvider;
    .param p1, "isPrefix"    # Z
    .param p2, "patternSignType"    # Landroid/icu/impl/number/PatternStringUtils$PatternSignType;
    .param p3, "approximately"    # Z
    .param p4, "plural"    # Landroid/icu/impl/StandardPlural;
    .param p5, "perMilleReplacesPercent"    # Z
    .param p6, "output"    # Ljava/lang/StringBuilder;

    .line 449
    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    sget-object v3, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS_SIGN:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v3, :cond_13

    .line 450
    invoke-interface {p0}, Landroid/icu/impl/number/AffixPatternProvider;->positiveHasPlusSign()Z

    move-result v3

    if-nez v3, :cond_13

    move v3, v5

    goto :goto_14

    :cond_13
    move v3, v4

    .line 454
    .local v3, "plusReplacesMinusSign":Z
    :goto_14
    invoke-interface {p0}, Landroid/icu/impl/number/AffixPatternProvider;->hasNegativeSubpattern()Z

    move-result v6

    if-eqz v6, :cond_2a

    sget-object v6, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    if-eq v1, v6, :cond_28

    .line 456
    invoke-interface {p0}, Landroid/icu/impl/number/AffixPatternProvider;->negativeHasMinusSign()Z

    move-result v6

    if-eqz v6, :cond_2a

    if-nez v3, :cond_28

    if-eqz p3, :cond_2a

    :cond_28
    move v6, v5

    goto :goto_2b

    :cond_2a
    move v6, v4

    .line 459
    .local v6, "useNegativeAffixPattern":Z
    :goto_2b
    const/4 v7, 0x0

    .line 460
    .local v7, "flags":I
    if-eqz v6, :cond_30

    .line 461
    or-int/lit16 v7, v7, 0x200

    .line 463
    :cond_30
    if-eqz p1, :cond_34

    .line 464
    or-int/lit16 v7, v7, 0x100

    .line 466
    :cond_34
    if-eqz p4, :cond_3c

    .line 467
    nop

    .line 468
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v8

    or-int/2addr v7, v8

    .line 473
    :cond_3c
    if-eqz p1, :cond_50

    if-eqz v6, :cond_41

    goto :goto_50

    .line 475
    :cond_41
    sget-object v8, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    if-ne v1, v8, :cond_47

    .line 476
    const/4 v8, 0x1

    .local v8, "prependSign":Z
    goto :goto_51

    .line 478
    .end local v8    # "prependSign":Z
    :cond_47
    if-nez v3, :cond_4e

    if-eqz p3, :cond_4c

    goto :goto_4e

    :cond_4c
    move v8, v4

    goto :goto_4f

    :cond_4e
    :goto_4e
    move v8, v5

    .restart local v8    # "prependSign":Z
    :goto_4f
    goto :goto_51

    .line 474
    .end local v8    # "prependSign":Z
    :cond_50
    :goto_50
    const/4 v8, 0x0

    .line 483
    .restart local v8    # "prependSign":Z
    :goto_51
    const-string v9, "-"

    .line 484
    .local v9, "signSymbols":Ljava/lang/String;
    if-eqz p3, :cond_64

    .line 485
    if-eqz v3, :cond_5a

    .line 486
    const-string v9, "~+"

    goto :goto_68

    .line 487
    :cond_5a
    sget-object v10, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    if-ne v1, v10, :cond_61

    .line 488
    const-string v9, "~-"

    goto :goto_68

    .line 490
    :cond_61
    const-string v9, "~"

    goto :goto_68

    .line 492
    :cond_64
    if-eqz v3, :cond_68

    .line 493
    const-string v9, "+"

    .line 497
    :cond_68
    :goto_68
    invoke-interface {p0, v7}, Landroid/icu/impl/number/AffixPatternProvider;->length(I)I

    move-result v10

    if-eqz v8, :cond_70

    move v11, v5

    goto :goto_71

    :cond_70
    move v11, v4

    :goto_71
    add-int/2addr v10, v11

    .line 500
    .local v10, "length":I
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 501
    const/4 v11, 0x0

    .local v11, "index":I
    :goto_76
    if-ge v11, v10, :cond_b4

    .line 503
    if-eqz v8, :cond_7f

    if-nez v11, :cond_7f

    .line 504
    const/16 v12, 0x2d

    .local v12, "candidate":C
    goto :goto_8c

    .line 505
    .end local v12    # "candidate":C
    :cond_7f
    if-eqz v8, :cond_88

    .line 506
    add-int/lit8 v12, v11, -0x1

    invoke-interface {p0, v7, v12}, Landroid/icu/impl/number/AffixPatternProvider;->charAt(II)C

    move-result v12

    .restart local v12    # "candidate":C
    goto :goto_8c

    .line 508
    .end local v12    # "candidate":C
    :cond_88
    invoke-interface {p0, v7, v11}, Landroid/icu/impl/number/AffixPatternProvider;->charAt(II)C

    move-result v12

    .line 510
    .restart local v12    # "candidate":C
    :goto_8c
    const/16 v13, 0x2d

    if-ne v12, v13, :cond_a6

    .line 511
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v13, v5, :cond_9b

    .line 512
    invoke-virtual {v9, v4}, Ljava/lang/String;->charAt(I)C

    move-result v12

    goto :goto_a6

    .line 514
    :cond_9b
    invoke-virtual {v9, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 515
    invoke-virtual {v9, v5}, Ljava/lang/String;->charAt(I)C

    move-result v12

    .line 518
    :cond_a6
    :goto_a6
    if-eqz p5, :cond_ae

    const/16 v13, 0x25

    if-ne v12, v13, :cond_ae

    .line 519
    const/16 v12, 0x2030

    .line 521
    :cond_ae
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 501
    .end local v12    # "candidate":C
    add-int/lit8 v11, v11, 0x1

    goto :goto_76

    .line 523
    .end local v11    # "index":I
    :cond_b4
    return-void
.end method

.method public static blacklist propertiesToPatternString(Landroid/icu/impl/number/DecimalFormatProperties;)Ljava/lang/String;
    .registers 34
    .param p0, "properties"    # Landroid/icu/impl/number/DecimalFormatProperties;

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 85
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/16 v1, 0x64

    .line 86
    .local v1, "dosMax":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getGroupingSize()I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 87
    .local v2, "grouping1":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getSecondaryGroupingSize()I

    move-result v4

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 88
    .local v4, "grouping2":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getGroupingUsed()Z

    move-result v5

    .line 89
    .local v5, "useGrouping":Z
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getFormatWidth()I

    move-result v6

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 90
    .local v6, "paddingWidth":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getPadPosition()Landroid/icu/impl/number/Padder$PadPosition;

    move-result-object v7

    .line 91
    .local v7, "paddingLocation":Landroid/icu/impl/number/Padder$PadPosition;
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getPadString()Ljava/lang/String;

    move-result-object v8

    .line 92
    .local v8, "paddingString":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMinimumIntegerDigits()I

    move-result v9

    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 93
    .local v9, "minInt":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMaximumIntegerDigits()I

    move-result v10

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 94
    .local v10, "maxInt":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMinimumFractionDigits()I

    move-result v11

    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 95
    .local v11, "minFrac":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMaximumFractionDigits()I

    move-result v12

    invoke-static {v12, v1}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 96
    .local v12, "maxFrac":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMinimumSignificantDigits()I

    move-result v13

    invoke-static {v13, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 97
    .local v13, "minSig":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMaximumSignificantDigits()I

    move-result v14

    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 98
    .local v14, "maxSig":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getDecimalSeparatorAlwaysShown()Z

    move-result v15

    .line 99
    .local v15, "alwaysShowDecimal":Z
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getCurrencyAsDecimal()Z

    move-result v16

    .line 100
    .local v16, "currencyAsDecimal":Z
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getMinimumExponentDigits()I

    move-result v3

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 101
    .local v3, "exponentDigits":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getExponentSignAlwaysShown()Z

    move-result v18

    .line 102
    .local v18, "exponentShowPlusSign":Z
    move-object/from16 v19, v8

    .end local v8    # "paddingString":Ljava/lang/String;
    .local v19, "paddingString":Ljava/lang/String;
    invoke-static/range {p0 .. p0}, Landroid/icu/impl/number/PropertiesAffixPatternProvider;->forProperties(Landroid/icu/impl/number/DecimalFormatProperties;)Landroid/icu/impl/number/AffixPatternProvider;

    move-result-object v8

    .line 105
    .local v8, "affixes":Landroid/icu/impl/number/AffixPatternProvider;
    move-object/from16 v20, v7

    .end local v7    # "paddingLocation":Landroid/icu/impl/number/Padder$PadPosition;
    .local v20, "paddingLocation":Landroid/icu/impl/number/Padder$PadPosition;
    const/16 v7, 0x100

    invoke-interface {v8, v7}, Landroid/icu/impl/number/AffixPatternProvider;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    .line 109
    .local v7, "afterPrefixPos":I
    if-nez v5, :cond_9a

    .line 110
    const/4 v2, 0x0

    .line 111
    const/4 v4, 0x0

    goto :goto_9d

    .line 112
    :cond_9a
    if-ne v2, v4, :cond_9d

    .line 113
    const/4 v2, 0x0

    .line 115
    :cond_9d
    :goto_9d
    add-int v21, v2, v4

    move/from16 v22, v7

    .end local v7    # "afterPrefixPos":I
    .local v22, "afterPrefixPos":I
    const/4 v7, 0x1

    move/from16 v23, v6

    .end local v6    # "paddingWidth":I
    .local v23, "paddingWidth":I
    add-int/lit8 v6, v21, 0x1

    .line 118
    .local v6, "groupingLength":I
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/number/DecimalFormatProperties;->getRoundingIncrement()Ljava/math/BigDecimal;

    move-result-object v7

    .line 119
    .local v7, "roundingInterval":Ljava/math/BigDecimal;
    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v24

    .line 120
    .local v25, "digitsString":Ljava/lang/StringBuilder;
    const/16 v24, 0x0

    .line 121
    .local v24, "digitsStringScale":I
    move-object/from16 v26, v8

    .end local v8    # "affixes":Landroid/icu/impl/number/AffixPatternProvider;
    .local v26, "affixes":Landroid/icu/impl/number/AffixPatternProvider;
    const/4 v8, -0x1

    move/from16 v27, v3

    .end local v3    # "exponentDigits":I
    .local v27, "exponentDigits":I
    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-eq v14, v3, :cond_df

    .line 123
    :goto_be
    invoke-virtual/range {v25 .. v25}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ge v3, v13, :cond_cc

    .line 124
    const/16 v3, 0x40

    move-object/from16 v8, v25

    .end local v25    # "digitsString":Ljava/lang/StringBuilder;
    .local v8, "digitsString":Ljava/lang/StringBuilder;
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_be

    .line 123
    .end local v8    # "digitsString":Ljava/lang/StringBuilder;
    .restart local v25    # "digitsString":Ljava/lang/StringBuilder;
    :cond_cc
    move-object/from16 v8, v25

    .line 126
    .end local v25    # "digitsString":Ljava/lang/StringBuilder;
    .restart local v8    # "digitsString":Ljava/lang/StringBuilder;
    :goto_ce
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ge v3, v14, :cond_da

    .line 127
    const/16 v3, 0x23

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ce

    .line 126
    :cond_da
    move-object/from16 v25, v7

    move/from16 v28, v13

    goto :goto_11a

    .line 129
    .end local v8    # "digitsString":Ljava/lang/StringBuilder;
    .restart local v25    # "digitsString":Ljava/lang/StringBuilder;
    :cond_df
    move-object/from16 v8, v25

    .end local v25    # "digitsString":Ljava/lang/StringBuilder;
    .restart local v8    # "digitsString":Ljava/lang/StringBuilder;
    if-eqz v7, :cond_116

    invoke-static {v7, v12}, Landroid/icu/impl/number/PatternStringUtils;->ignoreRoundingIncrement(Ljava/math/BigDecimal;I)Z

    move-result v3

    if-nez v3, :cond_116

    .line 131
    invoke-virtual {v7}, Ljava/math/BigDecimal;->scale()I

    move-result v3

    neg-int v3, v3

    .line 133
    .end local v24    # "digitsStringScale":I
    .local v3, "digitsStringScale":I
    move/from16 v24, v3

    .end local v3    # "digitsStringScale":I
    .restart local v24    # "digitsStringScale":I
    invoke-virtual {v7}, Ljava/math/BigDecimal;->scale()I

    move-result v3

    invoke-virtual {v7, v3}, Ljava/math/BigDecimal;->scaleByPowerOfTen(I)Ljava/math/BigDecimal;

    move-result-object v3

    invoke-virtual {v3}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v3

    .line 134
    .local v3, "str":Ljava/lang/String;
    move-object/from16 v25, v7

    move/from16 v28, v13

    const/4 v7, 0x0

    .end local v7    # "roundingInterval":Ljava/math/BigDecimal;
    .end local v13    # "minSig":I
    .local v25, "roundingInterval":Ljava/math/BigDecimal;
    .local v28, "minSig":I
    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v7, 0x2d

    if-ne v13, v7, :cond_112

    .line 136
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v13, 0x1

    invoke-virtual {v8, v3, v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_11a

    .line 138
    :cond_112
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11a

    .line 129
    .end local v3    # "str":Ljava/lang/String;
    .end local v25    # "roundingInterval":Ljava/math/BigDecimal;
    .end local v28    # "minSig":I
    .restart local v7    # "roundingInterval":Ljava/math/BigDecimal;
    .restart local v13    # "minSig":I
    :cond_116
    move-object/from16 v25, v7

    move/from16 v28, v13

    .line 141
    .end local v7    # "roundingInterval":Ljava/math/BigDecimal;
    .end local v13    # "minSig":I
    .restart local v25    # "roundingInterval":Ljava/math/BigDecimal;
    .restart local v28    # "minSig":I
    :goto_11a
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int v3, v3, v24

    const/16 v7, 0x30

    if-ge v3, v9, :cond_129

    .line 142
    const/4 v3, 0x0

    invoke-virtual {v8, v3, v7}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    goto :goto_11a

    .line 141
    :cond_129
    move/from16 v3, v24

    .line 144
    .end local v24    # "digitsStringScale":I
    .local v3, "digitsStringScale":I
    :goto_12b
    neg-int v13, v3

    if-ge v13, v11, :cond_134

    .line 145
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    add-int/lit8 v3, v3, -0x1

    goto :goto_12b

    .line 150
    :cond_134
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    add-int/2addr v13, v3

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 151
    .local v13, "m0":I
    if-eq v10, v1, :cond_148

    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v24

    const/16 v21, 0x1

    add-int/lit8 v24, v24, -0x1

    goto :goto_14a

    :cond_148
    add-int/lit8 v24, v13, -0x1

    :goto_14a
    move/from16 v13, v24

    .line 152
    if-eq v12, v1, :cond_154

    neg-int v7, v12

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_155

    :cond_154
    move v7, v3

    .line 153
    .local v7, "mN":I
    :goto_155
    move/from16 v29, v13

    move/from16 v30, v6

    move/from16 v6, v29

    .local v6, "magnitude":I
    .local v30, "groupingLength":I
    :goto_15b
    if-lt v6, v7, :cond_1b8

    .line 154
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v29

    add-int v29, v29, v3

    sub-int v29, v29, v6

    move/from16 v31, v3

    const/16 v21, 0x1

    .end local v3    # "digitsStringScale":I
    .local v31, "digitsStringScale":I
    add-int/lit8 v3, v29, -0x1

    .line 155
    .local v3, "di":I
    if-ltz v3, :cond_17e

    move/from16 v29, v9

    .end local v9    # "minInt":I
    .local v29, "minInt":I
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lt v3, v9, :cond_176

    goto :goto_180

    .line 158
    :cond_176
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_185

    .line 155
    .end local v29    # "minInt":I
    .restart local v9    # "minInt":I
    :cond_17e
    move/from16 v29, v9

    .line 156
    .end local v9    # "minInt":I
    .restart local v29    # "minInt":I
    :goto_180
    const/16 v9, 0x23

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 161
    :goto_185
    if-nez v6, :cond_198

    if-nez v15, :cond_18b

    if-gez v7, :cond_198

    .line 162
    :cond_18b
    if-eqz v16, :cond_193

    .line 163
    const/16 v9, 0xa4

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_198

    .line 165
    :cond_193
    const/16 v9, 0x2e

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 168
    :cond_198
    :goto_198
    if-nez v5, :cond_19b

    .line 169
    goto :goto_1b1

    .line 172
    :cond_19b
    const/16 v9, 0x2c

    if-lez v6, :cond_1a4

    if-ne v6, v2, :cond_1a4

    .line 173
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 176
    :cond_1a4
    if-le v6, v2, :cond_1b1

    if-lez v4, :cond_1b1

    sub-int v32, v6, v2

    rem-int v32, v32, v4

    if-nez v32, :cond_1b1

    .line 177
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 153
    .end local v3    # "di":I
    :cond_1b1
    :goto_1b1
    add-int/lit8 v6, v6, -0x1

    move/from16 v9, v29

    move/from16 v3, v31

    goto :goto_15b

    .end local v29    # "minInt":I
    .end local v31    # "digitsStringScale":I
    .local v3, "digitsStringScale":I
    .restart local v9    # "minInt":I
    :cond_1b8
    move/from16 v31, v3

    move/from16 v29, v9

    .line 182
    .end local v3    # "digitsStringScale":I
    .end local v6    # "magnitude":I
    .end local v9    # "minInt":I
    .restart local v29    # "minInt":I
    .restart local v31    # "digitsStringScale":I
    const/4 v3, -0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    move/from16 v6, v27

    .end local v27    # "exponentDigits":I
    .local v6, "exponentDigits":I
    if-eq v6, v3, :cond_1dc

    .line 183
    const/16 v3, 0x45

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 184
    if-eqz v18, :cond_1d1

    .line 185
    const/16 v3, 0x2b

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 187
    :cond_1d1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d2
    if-ge v3, v6, :cond_1dc

    .line 188
    const/16 v9, 0x30

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 187
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d2

    .line 193
    .end local v3    # "i":I
    :cond_1dc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    .line 194
    .local v3, "beforeSuffixPos":I
    move/from16 v21, v1

    move/from16 v24, v2

    move-object/from16 v9, v26

    const/4 v1, 0x0

    .end local v1    # "dosMax":I
    .end local v2    # "grouping1":I
    .end local v26    # "affixes":Landroid/icu/impl/number/AffixPatternProvider;
    .local v9, "affixes":Landroid/icu/impl/number/AffixPatternProvider;
    .local v21, "dosMax":I
    .local v24, "grouping1":I
    invoke-interface {v9, v1}, Landroid/icu/impl/number/AffixPatternProvider;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    if-lez v23, :cond_257

    .line 198
    :goto_1f0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int v1, v23, v1

    if-lez v1, :cond_202

    .line 199
    move/from16 v1, v22

    const/16 v2, 0x23

    .end local v22    # "afterPrefixPos":I
    .local v1, "afterPrefixPos":I
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 200
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f0

    .line 203
    .end local v1    # "afterPrefixPos":I
    .restart local v22    # "afterPrefixPos":I
    :cond_202
    move/from16 v1, v22

    .end local v22    # "afterPrefixPos":I
    .restart local v1    # "afterPrefixPos":I
    sget-object v2, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$impl$number$Padder$PadPosition:[I

    invoke-virtual/range {v20 .. v20}, Landroid/icu/impl/number/Padder$PadPosition;->ordinal()I

    move-result v22

    aget v2, v2, v22

    move/from16 v22, v4

    .end local v4    # "grouping2":I
    .local v22, "grouping2":I
    const/16 v4, 0x2a

    packed-switch v2, :pswitch_data_282

    move-object/from16 v26, v19

    .end local v19    # "paddingString":Ljava/lang/String;
    .local v26, "paddingString":Ljava/lang/String;
    goto :goto_25d

    .line 221
    .end local v26    # "paddingString":Ljava/lang/String;
    .restart local v19    # "paddingString":Ljava/lang/String;
    :pswitch_216
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    move-object/from16 v4, v19

    .end local v19    # "paddingString":Ljava/lang/String;
    .local v4, "paddingString":Ljava/lang/String;
    invoke-static {v4, v0, v2}, Landroid/icu/impl/number/PatternStringUtils;->escapePaddingString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;I)I

    move-object/from16 v26, v4

    goto :goto_25d

    .line 217
    .end local v4    # "paddingString":Ljava/lang/String;
    .restart local v19    # "paddingString":Ljava/lang/String;
    :pswitch_225
    move-object/from16 v2, v19

    .end local v19    # "paddingString":Ljava/lang/String;
    .local v2, "paddingString":Ljava/lang/String;
    invoke-static {v2, v0, v3}, Landroid/icu/impl/number/PatternStringUtils;->escapePaddingString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;I)I

    .line 218
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 219
    move-object/from16 v26, v2

    goto :goto_25d

    .line 211
    .end local v2    # "paddingString":Ljava/lang/String;
    .restart local v19    # "paddingString":Ljava/lang/String;
    :pswitch_230
    move-object/from16 v2, v19

    .end local v19    # "paddingString":Ljava/lang/String;
    .restart local v2    # "paddingString":Ljava/lang/String;
    invoke-static {v2, v0, v1}, Landroid/icu/impl/number/PatternStringUtils;->escapePaddingString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;I)I

    move-result v17

    .line 212
    .local v17, "addedLength":I
    invoke-virtual {v0, v1, v4}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 213
    add-int/lit8 v4, v17, 0x1

    add-int/2addr v1, v4

    .line 214
    add-int/lit8 v4, v17, 0x1

    add-int/2addr v3, v4

    .line 215
    move-object/from16 v26, v2

    goto :goto_25d

    .line 205
    .end local v2    # "paddingString":Ljava/lang/String;
    .end local v17    # "addedLength":I
    .restart local v19    # "paddingString":Ljava/lang/String;
    :pswitch_242
    move-object/from16 v2, v19

    .end local v19    # "paddingString":Ljava/lang/String;
    .restart local v2    # "paddingString":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-static {v2, v0, v4}, Landroid/icu/impl/number/PatternStringUtils;->escapePaddingString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;I)I

    move-result v17

    .line 206
    .restart local v17    # "addedLength":I
    move-object/from16 v26, v2

    const/16 v2, 0x2a

    .end local v2    # "paddingString":Ljava/lang/String;
    .restart local v26    # "paddingString":Ljava/lang/String;
    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 207
    add-int/lit8 v2, v17, 0x1

    add-int/2addr v1, v2

    .line 208
    add-int/lit8 v2, v17, 0x1

    add-int/2addr v3, v2

    .line 209
    goto :goto_25d

    .line 197
    .end local v1    # "afterPrefixPos":I
    .end local v17    # "addedLength":I
    .end local v26    # "paddingString":Ljava/lang/String;
    .local v4, "grouping2":I
    .restart local v19    # "paddingString":Ljava/lang/String;
    .local v22, "afterPrefixPos":I
    :cond_257
    move-object/from16 v26, v19

    move/from16 v1, v22

    move/from16 v22, v4

    .line 229
    .end local v4    # "grouping2":I
    .end local v19    # "paddingString":Ljava/lang/String;
    .restart local v1    # "afterPrefixPos":I
    .local v22, "grouping2":I
    .restart local v26    # "paddingString":Ljava/lang/String;
    :goto_25d
    invoke-interface {v9}, Landroid/icu/impl/number/AffixPatternProvider;->hasNegativeSubpattern()Z

    move-result v2

    if-eqz v2, :cond_27d

    .line 230
    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 231
    const/16 v2, 0x300

    invoke-interface {v9, v2}, Landroid/icu/impl/number/AffixPatternProvider;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    invoke-virtual {v0, v0, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 235
    const/16 v2, 0x200

    invoke-interface {v9, v2}, Landroid/icu/impl/number/AffixPatternProvider;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    :cond_27d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    :pswitch_data_282
    .packed-switch 0x1
        :pswitch_242
        :pswitch_230
        :pswitch_225
        :pswitch_216
    .end packed-switch
.end method

.method public static blacklist resolveSignDisplay(Landroid/icu/number/NumberFormatter$SignDisplay;Landroid/icu/impl/number/Modifier$Signum;)Landroid/icu/impl/number/PatternStringUtils$PatternSignType;
    .registers 4
    .param p0, "signDisplay"    # Landroid/icu/number/NumberFormatter$SignDisplay;
    .param p1, "signum"    # Landroid/icu/impl/number/Modifier$Signum;

    .line 526
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$number$NumberFormatter$SignDisplay:[I

    invoke-virtual {p0}, Landroid/icu/number/NumberFormatter$SignDisplay;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_62

    goto :goto_5a

    .line 577
    :pswitch_c
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 566
    :pswitch_f
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$impl$number$Modifier$Signum:[I

    invoke-virtual {p1}, Landroid/icu/impl/number/Modifier$Signum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_78

    .line 574
    goto :goto_5a

    .line 572
    :pswitch_1b
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 568
    :pswitch_1e
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 553
    :pswitch_21
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$impl$number$Modifier$Signum:[I

    invoke-virtual {p1}, Landroid/icu/impl/number/Modifier$Signum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_84

    .line 562
    goto :goto_5a

    .line 560
    :pswitch_2d
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS_SIGN:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 558
    :pswitch_30
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 555
    :pswitch_33
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 541
    :pswitch_36
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$impl$number$Modifier$Signum:[I

    invoke-virtual {p1}, Landroid/icu/impl/number/Modifier$Signum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_90

    .line 549
    goto :goto_5a

    .line 547
    :pswitch_42
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS_SIGN:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 544
    :pswitch_45
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 529
    :pswitch_48
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$1;->$SwitchMap$android$icu$impl$number$Modifier$Signum:[I

    invoke-virtual {p1}, Landroid/icu/impl/number/Modifier$Signum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_9c

    .line 537
    goto :goto_5a

    .line 535
    :pswitch_54
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->POS:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 532
    :pswitch_57
    sget-object v0, Landroid/icu/impl/number/PatternStringUtils$PatternSignType;->NEG:Landroid/icu/impl/number/PatternStringUtils$PatternSignType;

    return-object v0

    .line 583
    :goto_5a
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Unreachable"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_48
        :pswitch_48
        :pswitch_36
        :pswitch_36
        :pswitch_21
        :pswitch_21
        :pswitch_f
        :pswitch_f
        :pswitch_c
    .end packed-switch

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
    .end packed-switch

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_33
        :pswitch_30
        :pswitch_30
        :pswitch_2d
    .end packed-switch

    :pswitch_data_90
    .packed-switch 0x1
        :pswitch_45
        :pswitch_45
        :pswitch_42
        :pswitch_42
    .end packed-switch

    :pswitch_data_9c
    .packed-switch 0x1
        :pswitch_57
        :pswitch_57
        :pswitch_54
        :pswitch_54
    .end packed-switch
.end method
