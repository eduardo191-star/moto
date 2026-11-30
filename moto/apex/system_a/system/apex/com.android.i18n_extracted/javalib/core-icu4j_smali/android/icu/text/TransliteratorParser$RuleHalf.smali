.class Landroid/icu/text/TransliteratorParser$RuleHalf;
.super Ljava/lang/Object;
.source "TransliteratorParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/text/TransliteratorParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RuleHalf"
.end annotation


# instance fields
.field public blacklist anchorEnd:Z

.field public blacklist anchorStart:Z

.field public blacklist ante:I

.field public blacklist cursor:I

.field public blacklist cursorOffset:I

.field private blacklist cursorOffsetPos:I

.field private blacklist nextSegmentNumber:I

.field public blacklist post:I

.field public blacklist text:Ljava/lang/String;


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 372
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 376
    const/4 v0, -0x1

    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    .line 377
    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    .line 378
    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    .line 389
    const/4 v0, 0x0

    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    .line 393
    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffsetPos:I

    .line 395
    iput-boolean v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorStart:Z

    .line 396
    iput-boolean v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorEnd:Z

    .line 402
    const/4 v0, 0x1

    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->nextSegmentNumber:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/icu/text/TransliteratorParser$RuleHalf-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/icu/text/TransliteratorParser$RuleHalf;-><init>()V

    return-void
.end method

.method private blacklist parseSection(Ljava/lang/String;IILandroid/icu/text/TransliteratorParser;Ljava/lang/StringBuffer;Landroid/icu/text/UnicodeSet;Z)I
    .registers 36
    .param p1, "rule"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I
    .param p4, "parser"    # Landroid/icu/text/TransliteratorParser;
    .param p5, "buf"    # Ljava/lang/StringBuffer;
    .param p6, "illegal"    # Landroid/icu/text/UnicodeSet;
    .param p7, "isSegment"    # Z

    .line 452
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move/from16 v14, p2

    .line 453
    .local v14, "start":I
    const/4 v0, 0x0

    .line 454
    .local v0, "pp":Ljava/text/ParsePosition;
    const/4 v1, -0x1

    .line 455
    .local v1, "quoteStart":I
    const/4 v2, -0x1

    .line 456
    .local v2, "quoteLimit":I
    const/4 v3, -0x1

    .line 457
    .local v3, "varStart":I
    const/4 v4, -0x1

    .line 458
    .local v4, "varLimit":I
    const/4 v15, 0x1

    new-array v8, v15, [I

    .line 459
    .local v8, "iref":[I
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    move-object/from16 v16, v0

    move/from16 v17, v1

    move v6, v2

    move/from16 v18, v3

    move v5, v4

    move/from16 v0, p2

    .line 462
    .end local v1    # "quoteStart":I
    .end local v2    # "quoteLimit":I
    .end local v3    # "varStart":I
    .end local v4    # "varLimit":I
    .end local p2    # "pos":I
    .local v0, "pos":I
    .local v5, "varLimit":I
    .local v6, "quoteLimit":I
    .local v7, "bufStart":I
    .local v16, "pp":Ljava/text/ParsePosition;
    .local v17, "quoteStart":I
    .local v18, "varStart":I
    :goto_22
    if-ge v0, v11, :cond_51e

    .line 465
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "pos":I
    .local v4, "pos":I
    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 466
    .local v3, "c":C
    invoke-static {v3}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 467
    move v0, v4

    goto :goto_22

    .line 470
    :cond_32
    const-string v0, "=><\u2190\u2192\u2194;"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_4d

    .line 473
    if-eqz p7, :cond_47

    .line 474
    const-string v0, "Unclosed segment"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    move/from16 v21, v5

    move/from16 v23, v6

    goto/16 :goto_389

    .line 473
    :cond_47
    move/from16 v21, v5

    move/from16 v23, v6

    goto/16 :goto_389

    .line 479
    :cond_4d
    iget-boolean v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorEnd:Z

    if-eqz v0, :cond_56

    .line 481
    const-string v0, "Malformed variable reference"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 483
    :cond_56
    add-int/lit8 v0, v4, -0x1

    invoke-static {v10, v0}, Landroid/icu/text/UnicodeSet;->resemblesPattern(Ljava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7d

    .line 484
    if-nez v16, :cond_67

    .line 485
    new-instance v0, Ljava/text/ParsePosition;

    invoke-direct {v0, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .end local v16    # "pp":Ljava/text/ParsePosition;
    .local v0, "pp":Ljava/text/ParsePosition;
    goto :goto_69

    .line 484
    .end local v0    # "pp":Ljava/text/ParsePosition;
    .restart local v16    # "pp":Ljava/text/ParsePosition;
    :cond_67
    move-object/from16 v0, v16

    .line 487
    .end local v16    # "pp":Ljava/text/ParsePosition;
    .restart local v0    # "pp":Ljava/text/ParsePosition;
    :goto_69
    add-int/lit8 v1, v4, -0x1

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 488
    invoke-static {v12, v10, v0}, Landroid/icu/text/TransliteratorParser;->-$$Nest$mparseSet(Landroid/icu/text/TransliteratorParser;Ljava/lang/String;Ljava/text/ParsePosition;)C

    move-result v1

    invoke-virtual {v13, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 489
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    .line 490
    .end local v4    # "pos":I
    .local v1, "pos":I
    move-object/from16 v16, v0

    move v0, v1

    goto :goto_22

    .line 493
    .end local v0    # "pp":Ljava/text/ParsePosition;
    .end local v1    # "pos":I
    .restart local v4    # "pos":I
    .restart local v16    # "pp":Ljava/text/ParsePosition;
    :cond_7d
    const/16 v0, 0x5c

    if-ne v3, v0, :cond_a5

    .line 494
    if-ne v4, v11, :cond_88

    .line 495
    const-string v0, "Trailing backslash"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 497
    :cond_88
    invoke-static {v10, v4}, Landroid/icu/impl/Utility;->unescapeAndLengthAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 498
    .local v0, "cpAndLength":I
    if-gez v0, :cond_93

    .line 499
    const-string v1, "Malformed escape"

    invoke-static {v1, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 501
    :cond_93
    invoke-static {v0}, Landroid/icu/impl/Utility;->cpFromCodePointAndLength(I)I

    move-result v1

    .line 502
    .local v1, "escaped":I
    invoke-static {v0}, Landroid/icu/impl/Utility;->lengthFromCodePointAndLength(I)I

    move-result v2

    add-int/2addr v2, v4

    .line 503
    .end local v4    # "pos":I
    .local v2, "pos":I
    invoke-static {v12, v1, v10, v14}, Landroid/icu/text/TransliteratorParser;->-$$Nest$mcheckVariableRange(Landroid/icu/text/TransliteratorParser;ILjava/lang/String;I)V

    .line 504
    invoke-static {v13, v1}, Landroid/icu/text/UTF16;->append(Ljava/lang/StringBuffer;I)Ljava/lang/StringBuffer;

    .line 505
    move v0, v2

    goto/16 :goto_22

    .line 508
    .end local v0    # "cpAndLength":I
    .end local v1    # "escaped":I
    .end local v2    # "pos":I
    .restart local v4    # "pos":I
    :cond_a5
    const/16 v0, 0x27

    if-ne v3, v0, :cond_ee

    .line 509
    invoke-virtual {v10, v0, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 510
    .local v1, "iq":I
    if-ne v1, v4, :cond_b6

    .line 511
    invoke-virtual {v13, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 512
    add-int/lit8 v0, v4, 0x1

    .end local v4    # "pos":I
    .local v0, "pos":I
    goto/16 :goto_22

    .line 520
    .end local v0    # "pos":I
    .restart local v4    # "pos":I
    :cond_b6
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v17

    .line 522
    :goto_ba
    if-gez v1, :cond_c1

    .line 523
    const-string v2, "Unterminated quote"

    invoke-static {v2, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 525
    :cond_c1
    invoke-virtual {v10, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 526
    add-int/lit8 v4, v1, 0x1

    .line 527
    if-ge v4, v11, :cond_d9

    invoke-virtual {v10, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v0, :cond_d9

    .line 529
    add-int/lit8 v2, v4, 0x1

    invoke-virtual {v10, v0, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    goto :goto_ba

    .line 535
    :cond_d9
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v6

    .line 537
    move/from16 v0, v17

    .end local v1    # "iq":I
    .local v0, "iq":I
    :goto_df
    if-ge v0, v6, :cond_eb

    .line 538
    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v1

    invoke-static {v12, v1, v10, v14}, Landroid/icu/text/TransliteratorParser;->-$$Nest$mcheckVariableRange(Landroid/icu/text/TransliteratorParser;ILjava/lang/String;I)V

    .line 537
    add-int/lit8 v0, v0, 0x1

    goto :goto_df

    :cond_eb
    move v0, v4

    goto/16 :goto_22

    .line 544
    .end local v0    # "iq":I
    :cond_ee
    invoke-static {v12, v3, v10, v14}, Landroid/icu/text/TransliteratorParser;->-$$Nest$mcheckVariableRange(Landroid/icu/text/TransliteratorParser;ILjava/lang/String;I)V

    .line 546
    move-object/from16 v2, p6

    invoke-virtual {v2, v3}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v19

    if-eqz v19, :cond_113

    .line 547
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Illegal character \'"

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 550
    :cond_113
    sparse-switch v3, :sswitch_data_528

    .line 805
    move/from16 v27, v3

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    .end local v3    # "c":C
    .end local v4    # "pos":I
    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .end local v7    # "bufStart":I
    .end local v8    # "iref":[I
    .local v2, "iref":[I
    .local v15, "pos":I
    .local v20, "varLimit":I
    .local v21, "quoteLimit":I
    .local v23, "bufStart":I
    .local v27, "c":C
    const/16 v0, 0x21

    .end local v27    # "c":C
    .restart local v3    # "c":C
    if-lt v3, v0, :cond_50f

    const/16 v0, 0x7e

    if-gt v3, v0, :cond_50f

    const/16 v0, 0x30

    if-lt v3, v0, :cond_4e9

    const/16 v0, 0x39

    if-le v3, v0, :cond_50f

    goto/16 :goto_4e9

    .line 764
    .end local v2    # "iref":[I
    .end local v15    # "pos":I
    .end local v20    # "varLimit":I
    .end local v21    # "quoteLimit":I
    .end local v23    # "bufStart":I
    .restart local v4    # "pos":I
    .restart local v5    # "varLimit":I
    .restart local v6    # "quoteLimit":I
    .restart local v7    # "bufStart":I
    .restart local v8    # "iref":[I
    :sswitch_134
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    if-ltz v0, :cond_13d

    .line 765
    const-string v0, "Multiple post contexts"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 767
    :cond_13d
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    .line 768
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 770
    :sswitch_14f
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    if-ltz v0, :cond_158

    .line 771
    const-string v0, "Multiple cursors"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 773
    :cond_158
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    .line 774
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 758
    :sswitch_16a
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    if-ltz v0, :cond_173

    .line 759
    const-string v0, "Multiple ante contexts"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 761
    :cond_173
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    .line 762
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 556
    :sswitch_185
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_19e

    iget-boolean v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorStart:Z

    if-nez v0, :cond_19e

    .line 557
    const/4 v0, 0x1

    iput-boolean v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorStart:Z

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    move v6, v0

    goto/16 :goto_512

    .line 559
    :cond_19e
    const-string v0, "Misplaced anchor start"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 562
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 776
    :sswitch_1af
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    const-string v1, "Misplaced "

    if-gez v0, :cond_1e1

    .line 777
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-lez v0, :cond_1cf

    .line 778
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 780
    :cond_1cf
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 781
    :cond_1e1
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    if-lez v0, :cond_217

    .line 782
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iget v15, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffsetPos:I

    if-ne v0, v15, :cond_1f1

    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    if-ltz v0, :cond_205

    .line 783
    :cond_1f1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 785
    :cond_205
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 787
    :cond_217
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    if-nez v0, :cond_230

    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_230

    .line 788
    const/4 v0, -0x1

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 789
    :cond_230
    iget v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    if-gez v0, :cond_249

    .line 790
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffsetPos:I

    .line 791
    const/4 v0, 0x1

    iput v0, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    move v6, v0

    goto/16 :goto_512

    .line 793
    :cond_249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 796
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 678
    :sswitch_269
    invoke-virtual/range {p4 .. p4}, Landroid/icu/text/TransliteratorParser;->getDotStandIn()C

    move-result v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 679
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 692
    :sswitch_27c
    if-eqz p7, :cond_295

    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-ne v0, v7, :cond_295

    .line 694
    const-string v0, "Misplaced quantifier"

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 695
    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 702
    :cond_295
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-ne v0, v6, :cond_2a1

    .line 704
    move/from16 v0, v17

    .line 705
    .local v0, "qstart":I
    move v1, v6

    move v15, v1

    move v1, v0

    .local v1, "qlimit":I
    goto :goto_2b7

    .line 706
    .end local v0    # "qstart":I
    .end local v1    # "qlimit":I
    :cond_2a1
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-ne v0, v5, :cond_2ad

    .line 708
    move/from16 v0, v18

    .line 709
    .restart local v0    # "qstart":I
    move v1, v5

    move v15, v1

    move v1, v0

    .restart local v1    # "qlimit":I
    goto :goto_2b7

    .line 713
    .end local v0    # "qstart":I
    .end local v1    # "qlimit":I
    :cond_2ad
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 714
    .restart local v0    # "qstart":I
    add-int/lit8 v1, v0, 0x1

    move v15, v1

    move v1, v0

    .line 719
    .end local v0    # "qstart":I
    .local v1, "qstart":I
    .local v15, "qlimit":I
    :goto_2b7
    :try_start_2b7
    new-instance v0, Landroid/icu/text/StringMatcher;

    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {p4 .. p4}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetcurData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/RuleBasedTransliterator$Data;

    move-result-object v25

    const/16 v24, 0x0

    move-object/from16 v20, v0

    move/from16 v22, v1

    move/from16 v23, v15

    invoke-direct/range {v20 .. v25}, Landroid/icu/text/StringMatcher;-><init>(Ljava/lang/String;IIILandroid/icu/text/RuleBasedTransliterator$Data;)V
    :try_end_2cc
    .catch Ljava/lang/RuntimeException; {:try_start_2b7 .. :try_end_2cc} :catch_30d

    .line 726
    .local v0, "m":Landroid/icu/text/UnicodeMatcher;
    nop

    .line 727
    const/16 v20, 0x0

    .line 728
    .local v20, "min":I
    const v21, 0x7fffffff

    .line 729
    .local v21, "max":I
    sparse-switch v3, :sswitch_data_562

    move/from16 v2, v20

    move/from16 v20, v3

    move/from16 v3, v21

    goto :goto_2ef

    .line 734
    :sswitch_2dc
    const/16 v20, 0x0

    .line 735
    const/16 v21, 0x1

    move/from16 v2, v20

    move/from16 v20, v3

    move/from16 v3, v21

    goto :goto_2ef

    .line 731
    :sswitch_2e7
    const/16 v20, 0x1

    .line 732
    move/from16 v2, v20

    move/from16 v20, v3

    move/from16 v3, v21

    .line 740
    .end local v21    # "max":I
    .local v2, "min":I
    .local v3, "max":I
    .local v20, "c":C
    :goto_2ef
    move/from16 v21, v5

    .end local v5    # "varLimit":I
    .local v21, "varLimit":I
    new-instance v5, Landroid/icu/text/Quantifier;

    invoke-direct {v5, v0, v2, v3}, Landroid/icu/text/Quantifier;-><init>(Landroid/icu/text/UnicodeMatcher;II)V

    move-object v0, v5

    .line 741
    invoke-virtual {v13, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 742
    invoke-virtual {v12, v0}, Landroid/icu/text/TransliteratorParser;->generateStandInFor(Ljava/lang/Object;)C

    move-result v5

    invoke-virtual {v13, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 744
    .end local v0    # "m":Landroid/icu/text/UnicodeMatcher;
    .end local v1    # "qstart":I
    .end local v2    # "min":I
    .end local v3    # "max":I
    .end local v15    # "qlimit":I
    move v15, v4

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    move/from16 v20, v21

    move/from16 v21, v6

    const/4 v6, 0x1

    goto/16 :goto_512

    .line 721
    .end local v20    # "c":C
    .end local v21    # "varLimit":I
    .restart local v1    # "qstart":I
    .local v3, "c":C
    .restart local v5    # "varLimit":I
    .restart local v15    # "qlimit":I
    :catch_30d
    move-exception v0

    move/from16 v20, v3

    move/from16 v21, v5

    .line 722
    .end local v3    # "c":C
    .end local v5    # "varLimit":I
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v20    # "c":C
    .restart local v21    # "varLimit":I
    const-string v2, "..."

    const/16 v3, 0x32

    if-ge v4, v3, :cond_31e

    const/4 v5, 0x0

    invoke-virtual {v10, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_335

    :cond_31e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v3, v4, -0x32

    invoke-virtual {v10, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_335
    move-object v3, v5

    .line 723
    .local v3, "precontext":Ljava/lang/String;
    sub-int v5, v11, v4

    move/from16 v22, v1

    const/16 v1, 0x32

    .end local v1    # "qstart":I
    .local v22, "qstart":I
    if-gt v5, v1, :cond_343

    invoke-virtual {v10, v4, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_35a

    :cond_343
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v4, 0x32

    invoke-virtual {v10, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 724
    .local v1, "postContext":Ljava/lang/String;
    :goto_35a
    new-instance v2, Landroid/icu/impl/IllegalIcuArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v6

    .end local v6    # "quoteLimit":I
    .local v23, "quoteLimit":I
    const-string v6, "Failure in rule: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "$$$"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/icu/impl/IllegalIcuArgumentException;-><init>(Ljava/lang/String;)V

    .line 725
    invoke-virtual {v2, v0}, Landroid/icu/impl/IllegalIcuArgumentException;->initCause(Ljava/lang/Throwable;)Landroid/icu/impl/IllegalIcuArgumentException;

    move-result-object v2

    throw v2

    .line 752
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v1    # "postContext":Ljava/lang/String;
    .end local v15    # "qlimit":I
    .end local v20    # "c":C
    .end local v21    # "varLimit":I
    .end local v22    # "qstart":I
    .end local v23    # "quoteLimit":I
    .local v3, "c":C
    .restart local v5    # "varLimit":I
    .restart local v6    # "quoteLimit":I
    :sswitch_383
    move/from16 v20, v3

    move/from16 v21, v5

    move/from16 v23, v6

    .line 815
    .end local v3    # "c":C
    :goto_389
    move v0, v4

    move-object v2, v8

    move-object v1, v9

    move/from16 v20, v21

    move/from16 v21, v23

    move/from16 v23, v7

    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .restart local v21    # "varLimit":I
    .restart local v23    # "quoteLimit":I
    goto/16 :goto_526

    .line 567
    .end local v21    # "varLimit":I
    .end local v23    # "quoteLimit":I
    .restart local v3    # "c":C
    .restart local v5    # "varLimit":I
    .restart local v6    # "quoteLimit":I
    :sswitch_394
    move/from16 v20, v3

    move/from16 v21, v5

    move/from16 v23, v6

    .end local v3    # "c":C
    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .restart local v20    # "c":C
    .restart local v21    # "varLimit":I
    .restart local v23    # "quoteLimit":I
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    .line 572
    .local v0, "bufSegStart":I
    iget v1, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->nextSegmentNumber:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v9, Landroid/icu/text/TransliteratorParser$RuleHalf;->nextSegmentNumber:I

    move v15, v1

    .line 575
    .local v15, "segmentNumber":I
    invoke-static {}, Landroid/icu/text/TransliteratorParser;->-$$Nest$sfgetILLEGAL_SEG()Landroid/icu/text/UnicodeSet;

    move-result-object v22

    const/16 v24, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v6, v20

    .end local v20    # "c":C
    .local v6, "c":C
    move v3, v4

    move v5, v4

    .end local v4    # "pos":I
    .local v5, "pos":I
    move/from16 v4, p3

    move/from16 v26, v5

    move/from16 v20, v21

    .end local v5    # "pos":I
    .end local v21    # "varLimit":I
    .local v20, "varLimit":I
    .local v26, "pos":I
    move-object/from16 v5, p4

    move/from16 v27, v6

    move/from16 v21, v23

    .end local v6    # "c":C
    .end local v23    # "quoteLimit":I
    .local v21, "quoteLimit":I
    .restart local v27    # "c":C
    move-object/from16 v6, p5

    move/from16 v23, v7

    .end local v7    # "bufStart":I
    .local v23, "bufStart":I
    move-object/from16 v7, v22

    move-object v9, v8

    .end local v8    # "iref":[I
    .local v9, "iref":[I
    move/from16 v8, v24

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/TransliteratorParser$RuleHalf;->parseSection(Ljava/lang/String;IILandroid/icu/text/TransliteratorParser;Ljava/lang/StringBuffer;Landroid/icu/text/UnicodeSet;Z)I

    move-result v1

    .line 581
    .end local v26    # "pos":I
    .local v1, "pos":I
    new-instance v2, Landroid/icu/text/StringMatcher;

    .line 582
    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p4 .. p4}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetcurData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/RuleBasedTransliterator$Data;

    move-result-object v4

    invoke-direct {v2, v3, v15, v4}, Landroid/icu/text/StringMatcher;-><init>(Ljava/lang/String;ILandroid/icu/text/RuleBasedTransliterator$Data;)V

    .line 586
    .local v2, "m":Landroid/icu/text/StringMatcher;
    invoke-virtual {v12, v15, v2}, Landroid/icu/text/TransliteratorParser;->setSegmentObject(ILandroid/icu/text/StringMatcher;)V

    .line 587
    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 588
    invoke-virtual {v12, v15}, Landroid/icu/text/TransliteratorParser;->getSegmentStandin(I)C

    move-result v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 590
    .end local v0    # "bufSegStart":I
    .end local v2    # "m":Landroid/icu/text/StringMatcher;
    .end local v15    # "segmentNumber":I
    const/4 v6, 0x1

    move v0, v1

    move-object v2, v9

    move/from16 v5, v20

    move-object/from16 v1, p0

    goto/16 :goto_515

    .line 594
    .end local v1    # "pos":I
    .end local v9    # "iref":[I
    .end local v20    # "varLimit":I
    .end local v21    # "quoteLimit":I
    .end local v23    # "bufStart":I
    .end local v27    # "c":C
    .restart local v3    # "c":C
    .restart local v4    # "pos":I
    .local v5, "varLimit":I
    .local v6, "quoteLimit":I
    .restart local v7    # "bufStart":I
    .restart local v8    # "iref":[I
    :sswitch_3ef
    move/from16 v27, v3

    move/from16 v26, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v9, v8

    .end local v3    # "c":C
    .end local v4    # "pos":I
    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .end local v7    # "bufStart":I
    .end local v8    # "iref":[I
    .restart local v9    # "iref":[I
    .restart local v20    # "varLimit":I
    .restart local v21    # "quoteLimit":I
    .restart local v23    # "bufStart":I
    .restart local v26    # "pos":I
    .restart local v27    # "c":C
    move/from16 v15, v26

    const/4 v1, 0x0

    .end local v26    # "pos":I
    .local v15, "pos":I
    aput v15, v9, v1

    .line 595
    invoke-static {v10, v9}, Landroid/icu/text/TransliteratorIDParser;->parseFilterID(Ljava/lang/String;[I)Landroid/icu/text/TransliteratorIDParser$SingleID;

    move-result-object v0

    .line 597
    .local v0, "single":Landroid/icu/text/TransliteratorIDParser$SingleID;
    if-eqz v0, :cond_40d

    .line 598
    const/16 v1, 0x28

    invoke-static {v10, v9, v1}, Landroid/icu/impl/Utility;->parseChar(Ljava/lang/String;[IC)Z

    move-result v1

    if-nez v1, :cond_412

    .line 599
    :cond_40d
    const-string v1, "Invalid function"

    invoke-static {v1, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 602
    :cond_412
    invoke-virtual {v0}, Landroid/icu/text/TransliteratorIDParser$SingleID;->getInstance()Landroid/icu/text/Transliterator;

    move-result-object v8

    .line 603
    .local v8, "t":Landroid/icu/text/Transliterator;
    if-nez v8, :cond_41d

    .line 604
    const-string v1, "Invalid function ID"

    invoke-static {v1, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 609
    :cond_41d
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    .line 612
    .local v7, "bufSegStart":I
    const/4 v1, 0x0

    aget v3, v9, v1

    invoke-static {}, Landroid/icu/text/TransliteratorParser;->-$$Nest$sfgetILLEGAL_FUNC()Landroid/icu/text/UnicodeSet;

    move-result-object v22

    const/16 v24, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 p2, v0

    move v0, v7

    .end local v7    # "bufSegStart":I
    .local v0, "bufSegStart":I
    .local p2, "single":Landroid/icu/text/TransliteratorIDParser$SingleID;
    move-object/from16 v7, v22

    move-object/from16 v22, v9

    move-object v9, v8

    .end local v8    # "t":Landroid/icu/text/Transliterator;
    .local v9, "t":Landroid/icu/text/Transliterator;
    .local v22, "iref":[I
    move/from16 v8, v24

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/TransliteratorParser$RuleHalf;->parseSection(Ljava/lang/String;IILandroid/icu/text/TransliteratorParser;Ljava/lang/StringBuffer;Landroid/icu/text/UnicodeSet;Z)I

    move-result v1

    .line 616
    .end local v15    # "pos":I
    .restart local v1    # "pos":I
    new-instance v2, Landroid/icu/text/FunctionReplacer;

    new-instance v3, Landroid/icu/text/StringReplacer;

    .line 618
    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static/range {p4 .. p4}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetcurData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/RuleBasedTransliterator$Data;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/icu/text/StringReplacer;-><init>(Ljava/lang/String;Landroid/icu/text/RuleBasedTransliterator$Data;)V

    invoke-direct {v2, v9, v3}, Landroid/icu/text/FunctionReplacer;-><init>(Landroid/icu/text/Transliterator;Landroid/icu/text/UnicodeReplacer;)V

    .line 621
    .local v2, "r":Landroid/icu/text/FunctionReplacer;
    invoke-virtual {v13, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 622
    invoke-virtual {v12, v2}, Landroid/icu/text/TransliteratorParser;->generateStandInFor(Ljava/lang/Object;)C

    move-result v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 624
    .end local v0    # "bufSegStart":I
    .end local v2    # "r":Landroid/icu/text/FunctionReplacer;
    .end local v9    # "t":Landroid/icu/text/Transliterator;
    .end local p2    # "single":Landroid/icu/text/TransliteratorIDParser$SingleID;
    const/4 v6, 0x1

    move v0, v1

    move/from16 v5, v20

    move-object/from16 v2, v22

    move-object/from16 v1, p0

    goto/16 :goto_515

    .line 632
    .end local v1    # "pos":I
    .end local v20    # "varLimit":I
    .end local v21    # "quoteLimit":I
    .end local v22    # "iref":[I
    .end local v23    # "bufStart":I
    .end local v27    # "c":C
    .restart local v3    # "c":C
    .restart local v4    # "pos":I
    .restart local v5    # "varLimit":I
    .restart local v6    # "quoteLimit":I
    .local v7, "bufStart":I
    .local v8, "iref":[I
    :sswitch_468
    move/from16 v27, v3

    move v15, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object/from16 v22, v8

    .end local v3    # "c":C
    .end local v4    # "pos":I
    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .end local v7    # "bufStart":I
    .end local v8    # "iref":[I
    .restart local v15    # "pos":I
    .restart local v20    # "varLimit":I
    .restart local v21    # "quoteLimit":I
    .restart local v22    # "iref":[I
    .restart local v23    # "bufStart":I
    .restart local v27    # "c":C
    if-ne v15, v11, :cond_47f

    .line 635
    const/4 v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v22

    .end local v22    # "iref":[I
    .local v2, "iref":[I
    iput-boolean v0, v1, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorEnd:Z

    .line 636
    move v6, v0

    goto/16 :goto_512

    .line 639
    .end local v2    # "iref":[I
    .restart local v22    # "iref":[I
    :cond_47f
    const/4 v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v22

    .end local v22    # "iref":[I
    .restart local v2    # "iref":[I
    invoke-virtual {v10, v15}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 640
    .end local v27    # "c":C
    .restart local v3    # "c":C
    const/16 v4, 0xa

    invoke-static {v3, v4}, Landroid/icu/lang/UCharacter;->digit(II)I

    move-result v5

    .line 641
    .local v5, "r":I
    if-lt v5, v0, :cond_4b0

    const/16 v0, 0x9

    if-gt v5, v0, :cond_4b0

    .line 642
    const/4 v6, 0x0

    aput v15, v2, v6

    .line 643
    invoke-static {v10, v2, v4}, Landroid/icu/impl/Utility;->parseNumber(Ljava/lang/String;[II)I

    move-result v0

    .line 644
    .end local v5    # "r":I
    .local v0, "r":I
    if-gez v0, :cond_4a2

    .line 645
    const-string v4, "Undefined segment reference"

    invoke-static {v4, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 648
    :cond_4a2
    const/4 v4, 0x0

    aget v4, v2, v4

    .line 649
    .end local v15    # "pos":I
    .restart local v4    # "pos":I
    invoke-virtual {v12, v0}, Landroid/icu/text/TransliteratorParser;->getSegmentStandin(I)C

    move-result v5

    invoke-virtual {v13, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move/from16 v5, v20

    const/4 v6, 0x1

    goto :goto_4e7

    .line 651
    .end local v0    # "r":I
    .end local v4    # "pos":I
    .restart local v5    # "r":I
    .restart local v15    # "pos":I
    :cond_4b0
    if-nez v16, :cond_4bb

    .line 652
    new-instance v0, Ljava/text/ParsePosition;

    const/4 v4, 0x0

    invoke-direct {v0, v4}, Ljava/text/ParsePosition;-><init>(I)V

    move-object/from16 v16, v0

    goto :goto_4bd

    .line 651
    :cond_4bb
    move-object/from16 v0, v16

    .line 654
    .end local v16    # "pp":Ljava/text/ParsePosition;
    .local v0, "pp":Ljava/text/ParsePosition;
    :goto_4bd
    invoke-virtual {v0, v15}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 655
    invoke-static/range {p4 .. p4}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetparseData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/TransliteratorParser$ParseData;

    move-result-object v4

    .line 656
    invoke-virtual {v4, v10, v0, v11}, Landroid/icu/text/TransliteratorParser$ParseData;->parseReference(Ljava/lang/String;Ljava/text/ParsePosition;I)Ljava/lang/String;

    move-result-object v4

    .line 657
    .local v4, "name":Ljava/lang/String;
    if-nez v4, :cond_4d3

    .line 663
    const/4 v6, 0x1

    iput-boolean v6, v1, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorEnd:Z

    .line 664
    move-object/from16 v16, v0

    move v0, v15

    move/from16 v5, v20

    goto :goto_515

    .line 666
    :cond_4d3
    const/4 v6, 0x1

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    .line 671
    .end local v15    # "pos":I
    .local v7, "pos":I
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v18

    .line 672
    invoke-static {v12, v4, v13}, Landroid/icu/text/TransliteratorParser;->-$$Nest$mappendVariableDef(Landroid/icu/text/TransliteratorParser;Ljava/lang/String;Ljava/lang/StringBuffer;)V

    .line 673
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuffer;->length()I

    move-result v8

    move-object/from16 v16, v0

    move v4, v7

    move v5, v8

    .line 676
    .end local v0    # "pp":Ljava/text/ParsePosition;
    .end local v7    # "pos":I
    .end local v20    # "varLimit":I
    .local v4, "pos":I
    .local v5, "varLimit":I
    .restart local v16    # "pp":Ljava/text/ParsePosition;
    :goto_4e7
    move v0, v4

    goto :goto_515

    .line 805
    .end local v4    # "pos":I
    .end local v5    # "varLimit":I
    .restart local v15    # "pos":I
    .restart local v20    # "varLimit":I
    :cond_4e9
    :goto_4e9
    const/16 v0, 0x41

    if-lt v3, v0, :cond_4f1

    const/16 v0, 0x5a

    if-le v3, v0, :cond_50f

    :cond_4f1
    const/16 v0, 0x61

    if-lt v3, v0, :cond_4f9

    const/16 v0, 0x7a

    if-le v3, v0, :cond_50f

    .line 809
    :cond_4f9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unquoted "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10, v14}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 811
    :cond_50f
    invoke-virtual {v13, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 814
    .end local v2    # "iref":[I
    .end local v3    # "c":C
    .end local v15    # "pos":I
    .end local v20    # "varLimit":I
    .end local v21    # "quoteLimit":I
    .end local v23    # "bufStart":I
    .restart local v4    # "pos":I
    .restart local v5    # "varLimit":I
    .restart local v6    # "quoteLimit":I
    .local v7, "bufStart":I
    .restart local v8    # "iref":[I
    :goto_512
    move v0, v15

    move/from16 v5, v20

    .end local v4    # "pos":I
    .end local v6    # "quoteLimit":I
    .end local v7    # "bufStart":I
    .end local v8    # "iref":[I
    .local v0, "pos":I
    .restart local v2    # "iref":[I
    .restart local v21    # "quoteLimit":I
    .restart local v23    # "bufStart":I
    :goto_515
    move-object v9, v1

    move-object v8, v2

    move v15, v6

    move/from16 v6, v21

    move/from16 v7, v23

    goto/16 :goto_22

    .line 462
    .end local v2    # "iref":[I
    .end local v21    # "quoteLimit":I
    .end local v23    # "bufStart":I
    .restart local v6    # "quoteLimit":I
    .restart local v7    # "bufStart":I
    .restart local v8    # "iref":[I
    :cond_51e
    move/from16 v20, v5

    move/from16 v21, v6

    move/from16 v23, v7

    move-object v2, v8

    move-object v1, v9

    .line 815
    .end local v5    # "varLimit":I
    .end local v6    # "quoteLimit":I
    .end local v7    # "bufStart":I
    .end local v8    # "iref":[I
    .restart local v2    # "iref":[I
    .restart local v20    # "varLimit":I
    .restart local v21    # "quoteLimit":I
    .restart local v23    # "bufStart":I
    :goto_526
    return v0

    nop

    :sswitch_data_528
    .sparse-switch
        0x24 -> :sswitch_468
        0x26 -> :sswitch_3ef
        0x28 -> :sswitch_394
        0x29 -> :sswitch_383
        0x2a -> :sswitch_27c
        0x2b -> :sswitch_27c
        0x2e -> :sswitch_269
        0x3f -> :sswitch_27c
        0x40 -> :sswitch_1af
        0x5e -> :sswitch_185
        0x7b -> :sswitch_16a
        0x7c -> :sswitch_14f
        0x7d -> :sswitch_134
        0x2206 -> :sswitch_3ef
    .end sparse-switch

    :sswitch_data_562
    .sparse-switch
        0x2b -> :sswitch_2e7
        0x3f -> :sswitch_2dc
    .end sparse-switch
.end method


# virtual methods
.method public blacklist isValidInput(Landroid/icu/text/TransliteratorParser;)Z
    .registers 5
    .param p1, "parser"    # Landroid/icu/text/TransliteratorParser;

    .line 848
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 849
    iget-object v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    .line 850
    .local v1, "c":I
    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 851
    invoke-static {p1}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetparseData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/TransliteratorParser$ParseData;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/icu/text/TransliteratorParser$ParseData;->isMatcher(I)Z

    move-result v2

    if-nez v2, :cond_20

    .line 852
    const/4 v2, 0x0

    return v2

    .line 854
    .end local v1    # "c":I
    :cond_20
    goto :goto_1

    .line 855
    .end local v0    # "i":I
    :cond_21
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isValidOutput(Landroid/icu/text/TransliteratorParser;)Z
    .registers 5
    .param p1, "parser"    # Landroid/icu/text/TransliteratorParser;

    .line 833
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 834
    iget-object v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    .line 835
    .local v1, "c":I
    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 836
    invoke-static {p1}, Landroid/icu/text/TransliteratorParser;->-$$Nest$fgetparseData(Landroid/icu/text/TransliteratorParser;)Landroid/icu/text/TransliteratorParser$ParseData;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/icu/text/TransliteratorParser$ParseData;->isReplacer(I)Z

    move-result v2

    if-nez v2, :cond_20

    .line 837
    const/4 v2, 0x0

    return v2

    .line 839
    .end local v1    # "c":I
    :cond_20
    goto :goto_1

    .line 840
    .end local v0    # "i":I
    :cond_21
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist parse(Ljava/lang/String;IILandroid/icu/text/TransliteratorParser;)I
    .registers 14
    .param p1, "rule"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I
    .param p4, "parser"    # Landroid/icu/text/TransliteratorParser;

    .line 412
    move v0, p2

    .line 413
    .local v0, "start":I
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    .line 414
    .local v6, "buf":Ljava/lang/StringBuffer;
    invoke-static {}, Landroid/icu/text/TransliteratorParser;->-$$Nest$sfgetILLEGAL_TOP()Landroid/icu/text/UnicodeSet;

    move-result-object v7

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v8}, Landroid/icu/text/TransliteratorParser$RuleHalf;->parseSection(Ljava/lang/String;IILandroid/icu/text/TransliteratorParser;Ljava/lang/StringBuffer;Landroid/icu/text/UnicodeSet;Z)I

    move-result p2

    .line 415
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    .line 417
    iget v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffset:I

    if-lez v1, :cond_29

    iget v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursor:I

    iget v2, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->cursorOffsetPos:I

    if-eq v1, v2, :cond_29

    .line 418
    const-string v1, "Misplaced |"

    invoke-static {v1, p1, v0}, Landroid/icu/text/TransliteratorParser;->syntaxError(Ljava/lang/String;Ljava/lang/String;I)V

    .line 421
    :cond_29
    return p2
.end method

.method blacklist removeContext()V
    .registers 5

    .line 822
    iget-object v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    iget v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    const/4 v2, 0x0

    if-gez v1, :cond_9

    move v1, v2

    goto :goto_b

    :cond_9
    iget v1, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    .line 823
    :goto_b
    iget v3, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    if-gez v3, :cond_16

    iget-object v3, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    goto :goto_18

    :cond_16
    iget v3, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    .line 822
    :goto_18
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->text:Ljava/lang/String;

    .line 824
    const/4 v0, -0x1

    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->post:I

    iput v0, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->ante:I

    .line 825
    iput-boolean v2, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorEnd:Z

    iput-boolean v2, p0, Landroid/icu/text/TransliteratorParser$RuleHalf;->anchorStart:Z

    .line 826
    return-void
.end method
