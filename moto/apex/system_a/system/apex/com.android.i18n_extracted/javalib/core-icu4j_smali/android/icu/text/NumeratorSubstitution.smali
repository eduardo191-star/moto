.class Landroid/icu/text/NumeratorSubstitution;
.super Landroid/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# instance fields
.field private final blacklist denominator:D

.field private final blacklist withZeros:Z


# direct methods
.method constructor blacklist <init>(IDLandroid/icu/text/NFRuleSet;Ljava/lang/String;)V
    .registers 7
    .param p1, "pos"    # I
    .param p2, "denominator"    # D
    .param p4, "ruleSet"    # Landroid/icu/text/NFRuleSet;
    .param p5, "description"    # Ljava/lang/String;

    .line 1530
    invoke-static {p5}, Landroid/icu/text/NumeratorSubstitution;->fixdesc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p4, v0}, Landroid/icu/text/NFSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    .line 1535
    iput-wide p2, p0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    .line 1537
    const-string v0, "<<"

    invoke-virtual {p5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    .line 1538
    return-void
.end method

.method static blacklist fixdesc(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "description"    # Ljava/lang/String;

    .line 1541
    const-string v0, "<<"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1542
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 1543
    :cond_14
    move-object v0, p0

    .line 1541
    :goto_15
    return-object v0
.end method


# virtual methods
.method public blacklist calcUpperBound(D)D
    .registers 5
    .param p1, "oldUpperBound"    # D

    .line 1723
    iget-wide v0, p0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    return-wide v0
.end method

.method public blacklist composeRuleValue(DD)D
    .registers 7
    .param p1, "newRuleValue"    # D
    .param p3, "oldRuleValue"    # D

    .line 1713
    div-double v0, p1, p3

    return-wide v0
.end method

.method public blacklist doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;
    .registers 26
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "parsePosition"    # Ljava/text/ParsePosition;
    .param p3, "baseValue"    # D
    .param p5, "upperBound"    # D
    .param p7, "lenientParse"    # Z
    .param p8, "nonNumericalExecutedRuleMask"    # I

    .line 1651
    move-object/from16 v9, p0

    move-object/from16 v10, p2

    const/4 v0, 0x0

    .line 1652
    .local v0, "zeroCount":I
    iget-boolean v1, v9, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    if-eqz v1, :cond_78

    .line 1653
    move-object/from16 v1, p1

    .line 1654
    .local v1, "workText":Ljava/lang/String;
    new-instance v2, Ljava/text/ParsePosition;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1657
    .local v2, "workPos":Ljava/text/ParsePosition;
    :cond_11
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_68

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    if-eqz v4, :cond_68

    .line 1658
    invoke-virtual {v2, v5}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1659
    iget-object v11, v9, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    move-object v12, v1

    move-object v13, v2

    move/from16 v16, p8

    invoke-virtual/range {v11 .. v16}, Landroid/icu/text/NFRuleSet;->parse(Ljava/lang/String;Ljava/text/ParsePosition;DI)Ljava/lang/Number;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 1660
    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    if-nez v4, :cond_37

    .line 1663
    goto :goto_68

    .line 1666
    :cond_37
    add-int/lit8 v0, v0, 0x1

    .line 1667
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v6

    add-int/2addr v4, v6

    invoke-virtual {v10, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1668
    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 1669
    :goto_4d
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_11

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x20

    if-ne v4, v6, :cond_11

    .line 1670
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 1671
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v10, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_4d

    .line 1675
    :cond_68
    :goto_68
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 1676
    .end local p1    # "text":Ljava/lang/String;
    .local v3, "text":Ljava/lang/String;
    invoke-virtual {v10, v5}, Ljava/text/ParsePosition;->setIndex(I)V

    move v12, v0

    move-object v11, v3

    goto :goto_7c

    .line 1652
    .end local v1    # "workText":Ljava/lang/String;
    .end local v2    # "workPos":Ljava/text/ParsePosition;
    .end local v3    # "text":Ljava/lang/String;
    .restart local p1    # "text":Ljava/lang/String;
    :cond_78
    move-object/from16 v4, p1

    move v12, v0

    move-object v11, v4

    .line 1680
    .end local v0    # "zeroCount":I
    .end local p1    # "text":Ljava/lang/String;
    .local v11, "text":Ljava/lang/String;
    .local v12, "zeroCount":I
    :goto_7c
    iget-boolean v0, v9, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    if-eqz v0, :cond_84

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide v3, v0

    goto :goto_86

    :cond_84
    move-wide/from16 v3, p3

    :goto_86
    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object v1, v11

    move-object/from16 v2, p2

    move-wide/from16 v5, p5

    move/from16 v8, p8

    invoke-super/range {v0 .. v8}, Landroid/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;

    move-result-object v0

    .line 1682
    .local v0, "result":Ljava/lang/Number;
    iget-boolean v1, v9, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    if-eqz v1, :cond_b3

    .line 1687
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 1688
    .local v1, "n":J
    const-wide/16 v3, 0x1

    .line 1689
    .local v3, "d":J
    :goto_9e
    cmp-long v5, v3, v1

    const-wide/16 v6, 0xa

    if-gtz v5, :cond_a6

    .line 1690
    mul-long/2addr v3, v6

    goto :goto_9e

    .line 1693
    :cond_a6
    :goto_a6
    if-lez v12, :cond_ac

    .line 1694
    mul-long/2addr v3, v6

    .line 1695
    add-int/lit8 v12, v12, -0x1

    goto :goto_a6

    .line 1698
    :cond_ac
    long-to-double v5, v1

    long-to-double v7, v3

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1701
    .end local v1    # "n":J
    .end local v3    # "d":J
    :cond_b3
    return-object v0
.end method

.method public blacklist doSubstitution(DLjava/lang/StringBuilder;II)V
    .registers 19
    .param p1, "number"    # D
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "position"    # I
    .param p5, "recursionCount"    # I

    .line 1584
    move-object v0, p0

    move-object/from16 v7, p3

    invoke-virtual {p0, p1, p2}, Landroid/icu/text/NumeratorSubstitution;->transformNumber(D)D

    move-result-wide v8

    .line 1586
    .local v8, "numberToFormat":D
    iget-boolean v1, v0, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    if-eqz v1, :cond_42

    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v1, :cond_42

    .line 1588
    double-to-long v1, v8

    .line 1589
    .local v1, "nf":J
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    .line 1590
    .local v10, "len":I
    :goto_14
    const-wide/16 v3, 0xa

    mul-long/2addr v3, v1

    move-wide v11, v3

    .end local v1    # "nf":J
    .local v11, "nf":J
    long-to-double v1, v3

    iget-wide v3, v0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    cmpg-double v1, v1, v3

    if-gez v1, :cond_39

    .line 1591
    iget v1, v0, Landroid/icu/text/NumeratorSubstitution;->pos:I

    add-int v1, p4, v1

    const/16 v2, 0x20

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 1592
    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget v2, v0, Landroid/icu/text/NumeratorSubstitution;->pos:I

    add-int v5, p4, v2

    const-wide/16 v2, 0x0

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRuleSet;->format(JLjava/lang/StringBuilder;II)V

    move-wide v1, v11

    goto :goto_14

    .line 1594
    :cond_39
    invoke-virtual/range {p3 .. p3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v10

    add-int v1, p4, v1

    move v10, v1

    .end local p4    # "position":I
    .local v1, "position":I
    goto :goto_44

    .line 1599
    .end local v1    # "position":I
    .end local v10    # "len":I
    .end local v11    # "nf":J
    .restart local p4    # "position":I
    :cond_42
    move/from16 v10, p4

    .end local p4    # "position":I
    .local v10, "position":I
    :goto_44
    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    cmpl-double v1, v8, v1

    if-nez v1, :cond_5f

    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v1, :cond_5f

    .line 1600
    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    double-to-long v2, v8

    iget v4, v0, Landroid/icu/text/NumeratorSubstitution;->pos:I

    add-int v5, v10, v4

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRuleSet;->format(JLjava/lang/StringBuilder;II)V

    goto :goto_7e

    .line 1606
    :cond_5f
    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v1, :cond_72

    .line 1607
    iget-object v1, v0, Landroid/icu/text/NumeratorSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget v2, v0, Landroid/icu/text/NumeratorSubstitution;->pos:I

    add-int v5, v10, v2

    move-wide v2, v8

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRuleSet;->format(DLjava/lang/StringBuilder;II)V

    goto :goto_7e

    .line 1609
    :cond_72
    iget v1, v0, Landroid/icu/text/NumeratorSubstitution;->pos:I

    add-int/2addr v1, v10

    iget-object v2, v0, Landroid/icu/text/NumeratorSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v2, v8, v9}, Landroid/icu/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 1612
    :goto_7e
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "that"    # Ljava/lang/Object;

    .line 1557
    invoke-super {p0, p1}, Landroid/icu/text/NFSubstitution;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    .line 1558
    move-object v0, p1

    check-cast v0, Landroid/icu/text/NumeratorSubstitution;

    .line 1559
    .local v0, "that2":Landroid/icu/text/NumeratorSubstitution;
    iget-wide v2, p0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    iget-wide v4, v0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_19

    iget-boolean v2, p0, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    iget-boolean v3, v0, Landroid/icu/text/NumeratorSubstitution;->withZeros:Z

    if-ne v2, v3, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1

    .line 1561
    .end local v0    # "that2":Landroid/icu/text/NumeratorSubstitution;
    :cond_1a
    return v1
.end method

.method blacklist tokenChar()C
    .registers 2

    .line 1736
    const/16 v0, 0x3c

    return v0
.end method

.method public blacklist transformNumber(D)D
    .registers 5
    .param p1, "number"    # D

    .line 1631
    iget-wide v0, p0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    mul-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    return-wide v0
.end method

.method public blacklist transformNumber(J)J
    .registers 7
    .param p1, "number"    # J

    .line 1621
    long-to-double v0, p1

    iget-wide v2, p0, Landroid/icu/text/NumeratorSubstitution;->denominator:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    return-wide v0
.end method
