.class abstract Landroid/icu/text/NFSubstitution;
.super Ljava/lang/Object;
.source "NFSubstitution.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o MAX_INT64_IN_DOUBLE:J = 0x1fffffffffffffL


# instance fields
.field final greylist-max-o numberFormat:Landroid/icu/text/DecimalFormat;

.field final greylist-max-o pos:I

.field final greylist-max-o ruleSet:Landroid/icu/text/NFRuleSet;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 27
    return-void
.end method

.method constructor greylist-max-o <init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V
    .registers 10
    .param p1, "pos"    # I
    .param p2, "ruleSet"    # Landroid/icu/text/NFRuleSet;
    .param p3, "description"    # Ljava/lang/String;

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    iput p1, p0, Landroid/icu/text/NFSubstitution;->pos:I

    .line 168
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    .line 174
    .local v0, "descriptionLen":I
    const/4 v1, 0x2

    const-string v2, "Illegal substitution syntax"

    const/4 v3, 0x0

    if-lt v0, v1, :cond_23

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v1, v4, :cond_23

    .line 175
    add-int/lit8 v1, v0, -0x1

    const/4 v4, 0x1

    invoke-virtual {p3, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    goto :goto_25

    .line 177
    :cond_23
    if-nez v0, :cond_7e

    .line 184
    :goto_25
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x0

    if-nez v1, :cond_31

    .line 185
    iput-object p2, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    .line 186
    iput-object v4, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    goto :goto_7d

    .line 188
    :cond_31
    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x25

    if-ne v1, v5, :cond_44

    .line 192
    iget-object v1, p2, Landroid/icu/text/NFRuleSet;->owner:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v1, p3}, Landroid/icu/text/RuleBasedNumberFormat;->findRuleSet(Ljava/lang/String;)Landroid/icu/text/NFRuleSet;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    .line 193
    iput-object v4, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    goto :goto_7d

    .line 195
    :cond_44
    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x23

    if-eq v1, v5, :cond_68

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x30

    if-ne v1, v5, :cond_55

    goto :goto_68

    .line 204
    :cond_55
    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x3e

    if-ne v1, v3, :cond_62

    .line 210
    iput-object p2, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    .line 211
    iput-object v4, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    goto :goto_7d

    .line 215
    :cond_62
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 200
    :cond_68
    :goto_68
    iput-object v4, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    .line 201
    iget-object v1, p2, Landroid/icu/text/NFRuleSet;->owner:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v1}, Landroid/icu/text/RuleBasedNumberFormat;->getDecimalFormat()Landroid/icu/text/DecimalFormat;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormat;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DecimalFormat;

    iput-object v1, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    .line 202
    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v1, p3}, Landroid/icu/text/DecimalFormat;->applyPattern(Ljava/lang/String;)V

    .line 217
    :goto_7d
    return-void

    .line 178
    :cond_7e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static greylist-max-o makeSubstitution(ILandroid/icu/text/NFRule;Landroid/icu/text/NFRule;Landroid/icu/text/NFRuleSet;Landroid/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)Landroid/icu/text/NFSubstitution;
    .registers 21
    .param p0, "pos"    # I
    .param p1, "rule"    # Landroid/icu/text/NFRule;
    .param p2, "rulePredecessor"    # Landroid/icu/text/NFRule;
    .param p3, "ruleSet"    # Landroid/icu/text/NFRuleSet;
    .param p4, "formatter"    # Landroid/icu/text/RuleBasedNumberFormat;
    .param p5, "description"    # Ljava/lang/String;

    .line 78
    move v6, p0

    move-object/from16 v7, p3

    move-object/from16 v8, p5

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    .line 79
    const/4 v0, 0x0

    return-object v0

    .line 82
    :cond_d
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const-wide/16 v1, -0x4

    const-wide/16 v3, -0x3

    const-wide/16 v9, -0x2

    const-wide/16 v11, -0x1

    packed-switch v0, :pswitch_data_d2

    .line 149
    move-object/from16 v1, p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Illegal substitution character"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 113
    :pswitch_27
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v13

    cmp-long v0, v13, v11

    if-nez v0, :cond_35

    .line 116
    new-instance v0, Landroid/icu/text/AbsoluteValueSubstitution;

    invoke-direct {v0, p0, v7, v8}, Landroid/icu/text/AbsoluteValueSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v0

    .line 118
    :cond_35
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-eqz v0, :cond_6c

    .line 119
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v9

    cmp-long v0, v9, v3

    if-eqz v0, :cond_6c

    .line 120
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_4e

    goto :goto_6c

    .line 126
    :cond_4e
    invoke-virtual/range {p3 .. p3}, Landroid/icu/text/NFRuleSet;->isFractionSet()Z

    move-result v0

    if-nez v0, :cond_64

    .line 138
    new-instance v9, Landroid/icu/text/ModulusSubstitution;

    move-object v0, v9

    move v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/ModulusSubstitution;-><init>(ILandroid/icu/text/NFRule;Landroid/icu/text/NFRule;Landroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v9

    .line 133
    :cond_64
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, ">> not allowed in fraction rule set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 124
    :cond_6c
    :goto_6c
    new-instance v0, Landroid/icu/text/FractionalPartSubstitution;

    invoke-direct {v0, p0, v7, v8}, Landroid/icu/text/FractionalPartSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v0

    .line 142
    :pswitch_72
    new-instance v0, Landroid/icu/text/SameValueSubstitution;

    invoke-direct {v0, p0, v7, v8}, Landroid/icu/text/SameValueSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v0

    .line 84
    :pswitch_78
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v13

    cmp-long v0, v13, v11

    if-eqz v0, :cond_c7

    .line 93
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-eqz v0, :cond_bf

    .line 94
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v9

    cmp-long v0, v9, v3

    if-eqz v0, :cond_bc

    .line 95
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_9b

    move-object/from16 v1, p1

    goto :goto_c1

    .line 100
    :cond_9b
    invoke-virtual/range {p3 .. p3}, Landroid/icu/text/NFRuleSet;->isFractionSet()Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 103
    new-instance v9, Landroid/icu/text/NumeratorSubstitution;

    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRule;->getBaseValue()J

    move-result-wide v0

    long-to-double v2, v0

    .line 104
    invoke-virtual/range {p4 .. p4}, Landroid/icu/text/RuleBasedNumberFormat;->getDefaultRuleSet()Landroid/icu/text/NFRuleSet;

    move-result-object v4

    move-object v0, v9

    move v1, p0

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/NumeratorSubstitution;-><init>(IDLandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    .line 103
    return-object v9

    .line 108
    :cond_b4
    new-instance v0, Landroid/icu/text/MultiplierSubstitution;

    move-object/from16 v1, p1

    invoke-direct {v0, p0, v1, v7, v8}, Landroid/icu/text/MultiplierSubstitution;-><init>(ILandroid/icu/text/NFRule;Landroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v0

    .line 94
    :cond_bc
    move-object/from16 v1, p1

    goto :goto_c1

    .line 93
    :cond_bf
    move-object/from16 v1, p1

    .line 98
    :goto_c1
    new-instance v0, Landroid/icu/text/IntegralPartSubstitution;

    invoke-direct {v0, p0, v7, v8}, Landroid/icu/text/IntegralPartSubstitution;-><init>(ILandroid/icu/text/NFRuleSet;Ljava/lang/String;)V

    return-object v0

    .line 90
    :cond_c7
    move-object/from16 v1, p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "<< not allowed in negative-number rule"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_d2
    .packed-switch 0x3c
        :pswitch_78
        :pswitch_72
        :pswitch_27
    .end packed-switch
.end method


# virtual methods
.method public abstract greylist-max-o calcUpperBound(D)D
.end method

.method public abstract greylist-max-o composeRuleValue(DD)D
.end method

.method public blacklist doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;
    .registers 15
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "parsePosition"    # Ljava/text/ParsePosition;
    .param p3, "baseValue"    # D
    .param p5, "upperBound"    # D
    .param p7, "lenientParse"    # Z
    .param p8, "nonNumericalExecutedRuleMask"    # I

    .line 433
    invoke-virtual {p0, p5, p6}, Landroid/icu/text/NFSubstitution;->calcUpperBound(D)D

    move-result-wide p5

    .line 441
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v0, :cond_2f

    .line 442
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p5

    move v5, p8

    invoke-virtual/range {v0 .. v5}, Landroid/icu/text/NFRuleSet;->parse(Ljava/lang/String;Ljava/text/ParsePosition;DI)Ljava/lang/Number;

    move-result-object v0

    .line 443
    .local v0, "tempResult":Ljava/lang/Number;
    if-eqz p7, :cond_35

    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    invoke-virtual {v1}, Landroid/icu/text/NFRuleSet;->isFractionSet()Z

    move-result v1

    if-nez v1, :cond_35

    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-nez v1, :cond_35

    .line 444
    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget-object v1, v1, Landroid/icu/text/NFRuleSet;->owner:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v1}, Landroid/icu/text/RuleBasedNumberFormat;->getDecimalFormat()Landroid/icu/text/DecimalFormat;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v0

    goto :goto_35

    .line 449
    .end local v0    # "tempResult":Ljava/lang/Number;
    :cond_2f
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v0, p1, p2}, Landroid/icu/text/DecimalFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;

    move-result-object v0

    .line 456
    .restart local v0    # "tempResult":Ljava/lang/Number;
    :cond_35
    :goto_35
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-eqz v1, :cond_54

    .line 457
    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    .line 481
    .local v1, "result":D
    invoke-virtual {p0, v1, v2, p3, p4}, Landroid/icu/text/NFSubstitution;->composeRuleValue(DD)D

    move-result-wide v1

    .line 482
    double-to-long v3, v1

    long-to-double v3, v3

    cmpl-double v3, v1, v3

    if-nez v3, :cond_4f

    .line 483
    double-to-long v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 485
    :cond_4f
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    return-object v3

    .line 490
    .end local v1    # "result":D
    :cond_54
    return-object v0
.end method

.method public greylist-max-o doSubstitution(DLjava/lang/StringBuilder;II)V
    .registers 21
    .param p1, "number"    # D
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "position"    # I
    .param p5, "recursionCount"    # I

    .line 342
    move-object v0, p0

    invoke-virtual/range {p0 .. p2}, Landroid/icu/text/NFSubstitution;->transformNumber(D)D

    move-result-wide v7

    .line 344
    .local v7, "numberToFormat":D
    invoke-static {v7, v8}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 346
    iget-object v1, v0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-virtual {v1, v2, v3}, Landroid/icu/text/NFRuleSet;->findRule(D)Landroid/icu/text/NFRule;

    move-result-object v9

    .line 347
    .local v9, "infiniteRule":Landroid/icu/text/NFRule;
    iget v1, v0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int v5, p4, v1

    move-object v1, v9

    move-wide v2, v7

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRule;->doFormat(DLjava/lang/StringBuilder;II)V

    .line 348
    return-void

    .line 353
    .end local v9    # "infiniteRule":Landroid/icu/text/NFRule;
    :cond_21
    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    cmpl-double v1, v7, v1

    if-nez v1, :cond_3e

    iget-object v1, v0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v1, :cond_3e

    .line 354
    iget-object v9, v0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    double-to-long v10, v7

    iget v1, v0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int v13, p4, v1

    move-object/from16 v12, p3

    move/from16 v14, p5

    invoke-virtual/range {v9 .. v14}, Landroid/icu/text/NFRuleSet;->format(JLjava/lang/StringBuilder;II)V

    move-object/from16 v3, p3

    goto :goto_62

    .line 360
    :cond_3e
    iget-object v1, v0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v1, :cond_53

    .line 361
    iget-object v1, v0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget v2, v0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int v5, p4, v2

    move-wide v2, v7

    move-object/from16 v4, p3

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRuleSet;->format(DLjava/lang/StringBuilder;II)V

    move-object/from16 v3, p3

    goto :goto_62

    .line 363
    :cond_53
    iget v1, v0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int v1, p4, v1

    iget-object v2, v0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v2, v7, v8}, Landroid/icu/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    :goto_62
    return-void
.end method

.method public greylist-max-o doSubstitution(JLjava/lang/StringBuilder;II)V
    .registers 15
    .param p1, "number"    # J
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "position"    # I
    .param p5, "recursionCount"    # I

    .line 301
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v0, :cond_15

    .line 305
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/NFSubstitution;->transformNumber(J)J

    move-result-wide v7

    .line 307
    .local v7, "numberToFormat":J
    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    iget v0, p0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int v5, p4, v0

    move-wide v2, v7

    move-object v4, p3

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/icu/text/NFRuleSet;->format(JLjava/lang/StringBuilder;II)V

    .line 308
    .end local v7    # "numberToFormat":J
    goto :goto_40

    .line 309
    :cond_15
    const-wide v0, 0x1fffffffffffffL

    cmp-long v0, p1, v0

    if-gtz v0, :cond_30

    .line 313
    iget v0, p0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int/2addr v0, p4

    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    long-to-double v2, p1

    invoke-virtual {p0, v2, v3}, Landroid/icu/text/NFSubstitution;->transformNumber(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/icu/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_40

    .line 323
    :cond_30
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/NFSubstitution;->transformNumber(J)J

    move-result-wide v0

    .line 324
    .local v0, "numberToFormat":J
    iget v2, p0, Landroid/icu/text/NFSubstitution;->pos:I

    add-int/2addr v2, p4

    iget-object v3, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v3, v0, v1}, Landroid/icu/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    .end local v0    # "numberToFormat":J
    :goto_40
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "that"    # Ljava/lang/Object;

    .line 243
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 244
    return v0

    .line 246
    :cond_4
    const/4 v1, 0x1

    if-ne p0, p1, :cond_8

    .line 247
    return v1

    .line 249
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3a

    .line 250
    move-object v2, p1

    check-cast v2, Landroid/icu/text/NFSubstitution;

    .line 252
    .local v2, "that2":Landroid/icu/text/NFSubstitution;
    iget v3, p0, Landroid/icu/text/NFSubstitution;->pos:I

    iget v4, v2, Landroid/icu/text/NFSubstitution;->pos:I

    if-ne v3, v4, :cond_38

    iget-object v3, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-nez v3, :cond_23

    iget-object v3, v2, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-nez v3, :cond_38

    :cond_23
    iget-object v3, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    if-nez v3, :cond_2c

    iget-object v3, v2, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    if-nez v3, :cond_38

    goto :goto_36

    :cond_2c
    iget-object v3, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    iget-object v4, v2, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    .line 254
    invoke-virtual {v3, v4}, Landroid/icu/text/DecimalFormat;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    :goto_36
    move v0, v1

    goto :goto_39

    :cond_38
    nop

    .line 252
    :goto_39
    return v0

    .line 256
    .end local v2    # "that2":Landroid/icu/text/NFSubstitution;
    :cond_3a
    return v0
.end method

.method public final greylist-max-o getPos()I
    .registers 2

    .line 526
    iget v0, p0, Landroid/icu/text/NFSubstitution;->pos:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 261
    nop

    .line 262
    const/16 v0, 0x2a

    return v0
.end method

.method public greylist-max-o isModulusSubstitution()Z
    .registers 2

    .line 543
    const/4 v0, 0x0

    return v0
.end method

.method public greylist-max-o setDecimalFormatSymbols(Landroid/icu/text/DecimalFormatSymbols;)V
    .registers 3
    .param p1, "newSymbols"    # Landroid/icu/text/DecimalFormatSymbols;

    .line 548
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    if-eqz v0, :cond_9

    .line 549
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v0, p1}, Landroid/icu/text/DecimalFormat;->setDecimalFormatSymbols(Landroid/icu/text/DecimalFormatSymbols;)V

    .line 551
    :cond_9
    return-void
.end method

.method public greylist-max-o setDivisor(IS)V
    .registers 3
    .param p1, "radix"    # I
    .param p2, "exponent"    # S

    .line 228
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 277
    iget-object v0, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    if-eqz v0, :cond_28

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/icu/text/NFSubstitution;->tokenChar()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->ruleSet:Landroid/icu/text/NFRuleSet;

    invoke-virtual {v1}, Landroid/icu/text/NFRuleSet;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/icu/text/NFSubstitution;->tokenChar()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 280
    :cond_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/icu/text/NFSubstitution;->tokenChar()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/icu/text/NFSubstitution;->numberFormat:Landroid/icu/text/DecimalFormat;

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormat;->toPattern()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/icu/text/NFSubstitution;->tokenChar()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method abstract greylist-max-o tokenChar()C
.end method

.method public abstract greylist-max-o transformNumber(D)D
.end method

.method public abstract greylist-max-o transformNumber(J)J
.end method
