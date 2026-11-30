.class Landroid/icu/text/FractionalPartSubstitution;
.super Landroid/icu/text/NFSubstitution;
.source "NFSubstitution.java"


# instance fields
.field private final blacklist byDigits:Z

.field private final blacklist useSpaces:Z


# direct methods
.method constructor blacklist <init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V
    .registers 7
    .param p1, "pos"    # I
    .param p2, "ruleSet"    # Landroid/icu/text/NFRuleSet;
    .param p3, "description"    # Ljava/lang/String;

    .line 1222
    invoke-direct {p0, p1, p2, p3}, Landroid/icu/text/NFSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    .line 1223
    const-string v0, ">>"

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ">>>"

    const/4 v2, 0x1

    if-nez v0, :cond_24

    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Landroid/icu/text/FractionalPartSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-ne p2, v0, :cond_19

    goto :goto_24

    .line 1227
    :cond_19
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/text/FractionalPartSubstitution;->byDigits:Z

    .line 1228
    iput-boolean v2, p0, Landroid/icu/text/FractionalPartSubstitution;->useSpaces:Z

    .line 1229
    iget-object v0, p0, Landroid/icu/text/FractionalPartSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    invoke-virtual {v0}, Landroid/icu/text/NFRuleSet;->makeIntoFractionRuleSet()V

    goto :goto_2d

    .line 1224
    :cond_24
    :goto_24
    iput-boolean v2, p0, Landroid/icu/text/FractionalPartSubstitution;->byDigits:Z

    .line 1225
    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Landroid/icu/text/FractionalPartSubstitution;->useSpaces:Z

    .line 1231
    :goto_2d
    return-void
.end method


# virtual methods
.method public blacklist calcUpperBound(D)D
    .registers 5
    .param p1, "oldUpperBound"    # D

    .line 1386
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public blacklist composeRuleValue(DD)D
    .registers 7
    .param p1, "newRuleValue"    # D
    .param p3, "oldRuleValue"    # D

    .line 1378
    add-double v0, p1, p3

    return-wide v0
.end method

.method public blacklist doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;
    .registers 23
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "parsePosition"    # Ljava/text/ParsePosition;
    .param p3, "baseValue"    # D
    .param p5, "upperBound"    # D
    .param p7, "lenientParse"    # Z
    .param p8, "nonNumericalExecutedRuleMask"    # I

    .line 1324
    move-object v9, p0

    move-object/from16 v10, p2

    iget-boolean v0, v9, Landroid/icu/text/FractionalPartSubstitution;->byDigits:Z

    if-nez v0, :cond_18

    .line 1325
    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-super/range {v0 .. v8}, Landroid/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;

    move-result-object v0

    return-object v0

    .line 1332
    :cond_18
    move-object v0, p1

    .line 1333
    .local v0, "workText":Ljava/lang/String;
    new-instance v1, Ljava/text/ParsePosition;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1337
    .local v1, "workPos":Ljava/text/ParsePosition;
    new-instance v3, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;

    invoke-direct {v3}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;-><init>()V

    move-object v11, v3

    .line 1338
    .local v11, "fq":Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;
    const/4 v3, 0x0

    move v12, v3

    .line 1339
    .local v12, "totalDigits":I
    :cond_27
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9c

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    if-eqz v3, :cond_9c

    .line 1340
    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1341
    iget-object v3, v9, Landroid/icu/text/FractionalPartSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    move-object v4, v0

    move-object v5, v1

    move/from16 v8, p8

    invoke-virtual/range {v3 .. v8}, Landroid/icu/text/NFRuleSet;->parse(Ljava/lang/String;Ljava/text/ParsePosition;DI)Ljava/lang/Number;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 1342
    .local v3, "digit":I
    if-eqz p7, :cond_61

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    if-nez v4, :cond_61

    .line 1343
    iget-object v4, v9, Landroid/icu/text/FractionalPartSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget-object v4, v4, Landroid/icu/text/NFRuleSet;->owner:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v4}, Landroid/icu/text/RuleBasedNumberFormat;->getDecimalFormat()Landroid/icu/text/DecimalFormat;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Landroid/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v4

    .line 1344
    .local v4, "n":Ljava/lang/Number;
    if-eqz v4, :cond_61

    .line 1345
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 1349
    .end local v4    # "n":Ljava/lang/Number;
    :cond_61
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    if-eqz v4, :cond_27

    .line 1350
    int-to-byte v4, v3

    invoke-virtual {v11, v4, v13, v2}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->appendDigit(BIZ)V

    .line 1351
    add-int/lit8 v12, v12, 0x1

    .line 1353
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v10, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1354
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1355
    :goto_81
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_27

    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_27

    .line 1356
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1357
    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {v10, v4}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_81

    .line 1361
    .end local v3    # "digit":I
    :cond_9c
    neg-int v2, v12

    invoke-virtual {v11, v2}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->adjustMagnitude(I)V

    .line 1362
    invoke-virtual {v11}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->toDouble()D

    move-result-wide v2

    .line 1364
    .local v2, "result":D
    move-wide/from16 v4, p3

    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/icu/text/FractionalPartSubstitution;->composeRuleValue(DD)D

    move-result-wide v2

    .line 1365
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    return-object v6
.end method

.method public blacklist doSubstitution(DLjava/lang/StringBuilder;II)V
    .registers 16
    .param p1, "number"    # D
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "position"    # I
    .param p5, "recursionCount"    # I

    .line 1249
    iget-boolean v0, p0, Landroid/icu/text/FractionalPartSubstitution;->byDigits:Z

    if-nez v0, :cond_8

    .line 1252
    invoke-super/range {p0 .. p5}, Landroid/icu/text/NFSubstitution;->doSubstitution(DLjava/lang/StringBuilder;II)V

    goto :goto_3b

    .line 1262
    :cond_8
    new-instance v0, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;

    invoke-direct {v0, p1, p2}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;-><init>(D)V

    .line 1263
    .local v0, "fq":Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;
    invoke-virtual {v0}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->roundToInfinity()V

    .line 1265
    const/4 v1, 0x0

    .line 1266
    .local v1, "pad":Z
    invoke-virtual {v0}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->getLowerDisplayMagnitude()I

    move-result v2

    .line 1267
    .local v2, "mag":I
    :goto_15
    if-gez v2, :cond_3b

    .line 1268
    if-eqz v1, :cond_26

    iget-boolean v3, p0, Landroid/icu/text/FractionalPartSubstitution;->useSpaces:Z

    if-eqz v3, :cond_26

    .line 1269
    iget v3, p0, Landroid/icu/text/FractionalPartSubstitution;->pos:I

    add-int/2addr v3, p4

    const/16 v4, 0x20

    invoke-virtual {p3, v3, v4}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    goto :goto_27

    .line 1271
    :cond_26
    const/4 v1, 0x1

    .line 1273
    :goto_27
    iget-object v3, p0, Landroid/icu/text/FractionalPartSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    add-int/lit8 v9, v2, 0x1

    .end local v2    # "mag":I
    .local v9, "mag":I
    invoke-virtual {v0, v2}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->getDigit(I)B

    move-result v2

    int-to-long v4, v2

    iget v2, p0, Landroid/icu/text/FractionalPartSubstitution;->pos:I

    add-int v7, p4, v2

    move-object v6, p3

    move v8, p5

    invoke-virtual/range {v3 .. v8}, Landroid/icu/text/NFRuleSet;->format(JLjava/lang/StringBuilder;II)V

    move v2, v9

    goto :goto_15

    .line 1276
    .end local v0    # "fq":Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;
    .end local v1    # "pad":Z
    .end local v9    # "mag":I
    :cond_3b
    :goto_3b
    return-void
.end method

.method blacklist tokenChar()C
    .registers 2

    .line 1399
    const/16 v0, 0x3e

    return v0
.end method

.method public blacklist transformNumber(D)D
    .registers 5
    .param p1, "number"    # D

    .line 1296
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    sub-double v0, p1, v0

    return-wide v0
.end method

.method public blacklist transformNumber(J)J
    .registers 5
    .param p1, "number"    # J

    .line 1286
    const-wide/16 v0, 0x0

    return-wide v0
.end method
