.class final Landroid/icu/text/NFRule;
.super Ljava/lang/Object;
.source "NFRule.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist DEFAULT_RULE:I = -0x4

.field static final greylist-max-o IMPROPER_FRACTION_RULE:I = -0x2

.field static final greylist-max-o INFINITY_RULE:I = -0x5

.field static final greylist-max-o NAN_RULE:I = -0x6

.field static final greylist-max-o NEGATIVE_NUMBER_RULE:I = -0x1

.field static final greylist-max-o PROPER_FRACTION_RULE:I = -0x3

.field private static final greylist-max-o RULE_PREFIXES:[Ljava/lang/String;

.field static final greylist-max-o ZERO:Ljava/lang/Long;


# instance fields
.field private greylist-max-o baseValue:J

.field private greylist-max-o decimalPoint:C

.field private greylist-max-o exponent:S

.field final greylist-max-o formatter:Landroid/icu/text/RuleBasedNumberFormat;

.field private greylist-max-o radix:I

.field private greylist-max-o rulePatternFormat:Landroid/icu/text/PluralFormat;

.field private greylist-max-o ruleText:Ljava/lang/String;

.field private greylist-max-o sub1:Landroid/icu/text/NFSubstitution;

.field private greylist-max-o sub2:Landroid/icu/text/NFSubstitution;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 12

    .line 24
    nop

    .line 59
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Landroid/icu/text/NFRule;->ZERO:Ljava/lang/Long;

    .line 578
    const-string v10, "=#"

    const-string v11, "=0"

    const-string v1, "<<"

    const-string v2, "<%"

    const-string v3, "<#"

    const-string v4, "<0"

    const-string v5, ">>"

    const-string v6, ">%"

    const-string v7, ">#"

    const-string v8, ">0"

    const-string v9, "=%"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/NFRule;->RULE_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V
    .registers 4
    .param p1, "formatter"    # Landroid/icu/text/RuleBasedNumberFormat;
    .param p2, "ruleText"    # Ljava/lang/String;

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const/16 v0, 0xa

    iput v0, p0, Landroid/icu/text/NFRule;->radix:I

    .line 80
    const/4 v0, 0x0

    iput-short v0, p0, Landroid/icu/text/NFRule;->exponent:S

    .line 85
    iput-char v0, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    .line 92
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 99
    iput-object v0, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    .line 105
    iput-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    .line 111
    iput-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    .line 254
    iput-object p1, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    .line 255
    if-nez p2, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-direct {p0, p2}, Landroid/icu/text/NFRule;->parseRuleDescriptor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1e
    iput-object v0, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 256
    return-void
.end method

.method private greylist-max-o allIgnorable(Ljava/lang/String;)Z
    .registers 5
    .param p1, "str"    # Ljava/lang/String;

    .line 1329
    const/4 v0, 0x1

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_1b

    .line 1332
    :cond_a
    iget-object v1, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v1}, Landroid/icu/text/RuleBasedNumberFormat;->getLenientScanner()Landroid/icu/text/RbnfLenientScanner;

    move-result-object v1

    .line 1333
    .local v1, "scanner":Landroid/icu/text/RbnfLenientScanner;
    if-eqz v1, :cond_19

    invoke-interface {v1, p1}, Landroid/icu/text/RbnfLenientScanner;->allIgnorable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    return v0

    .line 1330
    .end local v1    # "scanner":Landroid/icu/text/RbnfLenientScanner;
    :cond_1b
    :goto_1b
    return v0
.end method

.method private greylist-max-o expectedExponent()S
    .registers 6

    .line 563
    iget v0, p0, Landroid/icu/text/NFRule;->radix:I

    if-eqz v0, :cond_33

    iget-wide v0, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-gez v0, :cond_d

    goto :goto_33

    .line 570
    :cond_d
    iget-wide v0, p0, Landroid/icu/text/NFRule;->baseValue:J

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    iget v2, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    int-to-short v0, v0

    .line 571
    .local v0, "tempResult":S
    iget v1, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v1, v1

    add-int/lit8 v3, v0, 0x1

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v1

    iget-wide v3, p0, Landroid/icu/text/NFRule;->baseValue:J

    cmp-long v1, v1, v3

    if-gtz v1, :cond_32

    .line 572
    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    return v1

    .line 574
    :cond_32
    return v0

    .line 564
    .end local v0    # "tempResult":S
    :cond_33
    :goto_33
    const/4 v0, 0x0

    return v0
.end method

.method private greylist-max-o extractSubstitution(Landroid/icu/text/NFRuleSet;Landroid/icu/text/NFRule;)Landroid/icu/text/NFSubstitution;
    .registers 11
    .param p1, "owner"    # Landroid/icu/text/NFRuleSet;
    .param p2, "predecessor"    # Landroid/icu/text/NFRule;

    .line 470
    iget-object v0, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-static {v0}, Landroid/icu/text/NFRule;->indexOfAnyRulePrefix(Ljava/lang/String;)I

    move-result v0

    .line 474
    .local v0, "subStart":I
    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_b

    .line 475
    return-object v1

    .line 480
    :cond_b
    iget-object v3, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v4, ">>>"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 481
    add-int/lit8 v3, v0, 0x2

    move v7, v3

    .local v3, "subEnd":I
    goto :goto_46

    .line 486
    .end local v3    # "subEnd":I
    :cond_19
    iget-object v3, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 487
    .local v3, "c":C
    iget-object v4, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 489
    .local v4, "subEnd":I
    const/16 v5, 0x3c

    if-ne v3, v5, :cond_45

    if-eq v4, v2, :cond_45

    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_45

    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_45

    .line 494
    add-int/lit8 v4, v4, 0x1

    move v7, v4

    goto :goto_46

    .line 501
    .end local v3    # "c":C
    :cond_45
    move v7, v4

    .end local v4    # "subEnd":I
    .local v7, "subEnd":I
    :goto_46
    if-ne v7, v2, :cond_49

    .line 502
    return-object v1

    .line 508
    :cond_49
    iget-object v5, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    iget-object v1, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v2, v7, 0x1

    .line 509
    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 508
    move v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    invoke-static/range {v1 .. v6}, Landroid/icu/text/NFSubstitution;->makeSubstitution(ILandroid/icu/text/NFRule;Landroid/icu/text/NFRule;Landroid/icu/text/NFRuleSet;Landroid/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)Landroid/icu/text/NFSubstitution;

    move-result-object v1

    .line 512
    .local v1, "result":Landroid/icu/text/NFSubstitution;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v4, v7, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 513
    return-object v1
.end method

.method private greylist-max-o extractSubstitutions(Landroid/icu/text/NFRuleSet;Ljava/lang/String;Landroid/icu/text/NFRule;)V
    .registers 11
    .param p1, "owner"    # Landroid/icu/text/NFRuleSet;
    .param p2, "ruleText"    # Ljava/lang/String;
    .param p3, "predecessor"    # Landroid/icu/text/NFRule;

    .line 418
    iput-object p2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 419
    invoke-direct {p0, p1, p3}, Landroid/icu/text/NFRule;->extractSubstitution(Landroid/icu/text/NFRuleSet;Landroid/icu/text/NFRule;)Landroid/icu/text/NFSubstitution;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    .line 420
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-nez v0, :cond_10

    .line 422
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    goto :goto_16

    .line 425
    :cond_10
    invoke-direct {p0, p1, p3}, Landroid/icu/text/NFRule;->extractSubstitution(Landroid/icu/text/NFRuleSet;Landroid/icu/text/NFRule;)Landroid/icu/text/NFSubstitution;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    .line 427
    :goto_16
    iget-object p2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 428
    const-string v0, "$("

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 429
    .local v0, "pluralRuleStart":I
    if-ltz v0, :cond_27

    const-string v1, ")$"

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    goto :goto_28

    :cond_27
    const/4 v1, -0x1

    .line 430
    .local v1, "pluralRuleEnd":I
    :goto_28
    if-ltz v1, :cond_96

    .line 431
    const/16 v2, 0x2c

    invoke-virtual {p2, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 432
    .local v2, "endType":I
    if-ltz v2, :cond_77

    .line 435
    iget-object v3, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v4, v0, 0x2

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 437
    .local v3, "type":Ljava/lang/String;
    const-string v4, "cardinal"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 438
    sget-object v4, Landroid/icu/text/PluralRules$PluralType;->CARDINAL:Landroid/icu/text/PluralRules$PluralType;

    .local v4, "pluralType":Landroid/icu/text/PluralRules$PluralType;
    goto :goto_4f

    .line 440
    .end local v4    # "pluralType":Landroid/icu/text/PluralRules$PluralType;
    :cond_45
    const-string v4, "ordinal"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 441
    sget-object v4, Landroid/icu/text/PluralRules$PluralType;->ORDINAL:Landroid/icu/text/PluralRules$PluralType;

    .line 446
    .restart local v4    # "pluralType":Landroid/icu/text/PluralRules$PluralType;
    :goto_4f
    iget-object v5, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    add-int/lit8 v6, v2, 0x1

    .line 447
    invoke-virtual {p2, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 446
    invoke-virtual {v5, v4, v6}, Landroid/icu/text/RuleBasedNumberFormat;->createPluralFormat(Landroid/icu/text/PluralRules$PluralType;Ljava/lang/String;)Landroid/icu/text/PluralFormat;

    move-result-object v5

    iput-object v5, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    goto :goto_96

    .line 444
    .end local v4    # "pluralType":Landroid/icu/text/PluralRules$PluralType;
    :cond_5e
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is an unknown type"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 433
    .end local v3    # "type":Ljava/lang/String;
    :cond_77
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Rule \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\" does not have a defined type"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 449
    .end local v2    # "endType":I
    :cond_96
    :goto_96
    return-void
.end method

.method private greylist-max-o findText(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/PluralFormat;I)[I
    .registers 16
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "pluralFormatKey"    # Landroid/icu/text/PluralFormat;
    .param p4, "startingAt"    # I

    .line 1283
    iget-object v0, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v0}, Landroid/icu/text/RuleBasedNumberFormat;->getLenientScanner()Landroid/icu/text/RbnfLenientScanner;

    move-result-object v0

    .line 1284
    .local v0, "scanner":Landroid/icu/text/RbnfLenientScanner;
    const/4 v1, 0x0

    if-eqz p3, :cond_74

    .line 1285
    new-instance v2, Ljava/text/FieldPosition;

    invoke-direct {v2, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 1286
    .local v2, "position":Ljava/text/FieldPosition;
    invoke-virtual {v2, p4}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1287
    invoke-virtual {p3, p1, v0, v2}, Landroid/icu/text/PluralFormat;->parseType(Ljava/lang/String;Landroid/icu/text/RbnfLenientScanner;Ljava/text/FieldPosition;)Ljava/lang/String;

    .line 1288
    invoke-virtual {v2}, Ljava/text/FieldPosition;->getBeginIndex()I

    move-result v3

    .line 1289
    .local v3, "start":I
    if-ltz v3, :cond_6e

    .line 1290
    iget-object v4, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v5, "$("

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 1291
    .local v4, "pluralRuleStart":I
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v6, ")$"

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    add-int/lit8 v5, v5, 0x2

    .line 1292
    .local v5, "pluralRuleSuffix":I
    invoke-virtual {v2}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v6

    sub-int/2addr v6, v3

    .line 1293
    .local v6, "matchLen":I
    iget-object v7, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v7, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 1294
    .local v7, "prefix":Ljava/lang/String;
    iget-object v8, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 1295
    .local v8, "suffix":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    sub-int v9, v3, v9

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {p1, v9, v7, v1, v10}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v9

    if-eqz v9, :cond_6e

    add-int v9, v3, v6

    .line 1296
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {p1, v9, v8, v1, v10}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v9

    if-eqz v9, :cond_6e

    .line 1298
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v1

    sub-int v1, v3, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v6

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v9, v10

    filled-new-array {v1, v9}, [I

    move-result-object v1

    return-object v1

    .line 1301
    .end local v4    # "pluralRuleStart":I
    .end local v5    # "pluralRuleSuffix":I
    .end local v6    # "matchLen":I
    .end local v7    # "prefix":Ljava/lang/String;
    .end local v8    # "suffix":Ljava/lang/String;
    :cond_6e
    const/4 v4, -0x1

    filled-new-array {v4, v1}, [I

    move-result-object v1

    return-object v1

    .line 1304
    .end local v2    # "position":Ljava/text/FieldPosition;
    .end local v3    # "start":I
    :cond_74
    if-eqz v0, :cond_8c

    .line 1306
    invoke-virtual {p1, p2, p4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 1307
    .local v2, "pos":[I
    aget v1, v2, v1

    if-ltz v1, :cond_87

    .line 1308
    return-object v2

    .line 1311
    :cond_87
    invoke-interface {v0, p1, p2, p4}, Landroid/icu/text/RbnfLenientScanner;->findText(Ljava/lang/String;Ljava/lang/String;I)[I

    move-result-object v1

    return-object v1

    .line 1316
    .end local v2    # "pos":[I
    :cond_8c
    invoke-virtual {p1, p2, p4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    return-object v1
.end method

.method private static greylist-max-o indexOfAnyRulePrefix(Ljava/lang/String;)I
    .registers 8
    .param p0, "ruleText"    # Ljava/lang/String;

    .line 592
    const/4 v0, -0x1

    .line 593
    .local v0, "result":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1e

    .line 595
    sget-object v1, Landroid/icu/text/NFRule;->RULE_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_1e

    aget-object v4, v1, v3

    .line 596
    .local v4, "string":Ljava/lang/String;
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 597
    .local v5, "pos":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_1b

    if-eq v0, v6, :cond_1a

    if-ge v5, v0, :cond_1b

    .line 598
    :cond_1a
    move v0, v5

    .line 595
    .end local v4    # "string":Ljava/lang/String;
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 602
    .end local v5    # "pos":I
    :cond_1e
    return v0
.end method

.method public static greylist-max-o makeRules(Ljava/lang/String;Landroid/icu/text/NFRuleSet;Landroid/icu/text/NFRule;Landroid/icu/text/RuleBasedNumberFormat;Ljava/util/List;)V
    .registers 22
    .param p0, "description"    # Ljava/lang/String;
    .param p1, "owner"    # Landroid/icu/text/NFRuleSet;
    .param p2, "predecessor"    # Landroid/icu/text/NFRule;
    .param p3, "ownersOwner"    # Landroid/icu/text/RuleBasedNumberFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/icu/text/NFRuleSet;",
            "Landroid/icu/text/NFRule;",
            "Landroid/icu/text/RuleBasedNumberFormat;",
            "Ljava/util/List<",
            "Landroid/icu/text/NFRule;",
            ">;)V"
        }
    .end annotation

    .line 141
    .local p4, "returnList":Ljava/util/List;, "Ljava/util/List<Landroid/icu/text/NFRule;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    new-instance v4, Landroid/icu/text/NFRule;

    move-object/from16 v5, p0

    invoke-direct {v4, v2, v5}, Landroid/icu/text/NFRule;-><init>(Landroid/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    .line 142
    .local v4, "rule1":Landroid/icu/text/NFRule;
    iget-object v5, v4, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 146
    .end local p0    # "description":Ljava/lang/String;
    .local v5, "description":Ljava/lang/String;
    const/16 v6, 0x5b

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 147
    .local v6, "brack1":I
    if-gez v6, :cond_1b

    const/4 v7, -0x1

    goto :goto_21

    :cond_1b
    const/16 v7, 0x5d

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 153
    .local v7, "brack2":I
    :goto_21
    const-wide/16 v8, 0x0

    if-ltz v7, :cond_119

    if-gt v6, v7, :cond_119

    iget-wide v10, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, -0x3

    cmp-long v10, v10, v12

    if-eqz v10, :cond_119

    iget-wide v10, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v14, -0x1

    cmp-long v10, v10, v14

    if-eqz v10, :cond_119

    iget-wide v10, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v14, -0x5

    cmp-long v10, v10, v14

    if-eqz v10, :cond_119

    iget-wide v10, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v14, -0x6

    cmp-long v10, v10, v14

    if-nez v10, :cond_49

    goto/16 :goto_119

    .line 164
    :cond_49
    const/4 v10, 0x0

    .line 165
    .local v10, "rule2":Landroid/icu/text/NFRule;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 170
    .local v11, "sbuf":Ljava/lang/StringBuilder;
    iget-wide v14, v4, Landroid/icu/text/NFRule;->baseValue:J

    cmp-long v14, v14, v8

    const-wide/16 v15, -0x4

    if-lez v14, :cond_69

    iget-wide v12, v4, Landroid/icu/text/NFRule;->baseValue:J

    iget v14, v4, Landroid/icu/text/NFRule;->radix:I

    int-to-long v8, v14

    iget-short v14, v4, Landroid/icu/text/NFRule;->exponent:S

    .line 171
    invoke-static {v8, v9, v14}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v8

    rem-long/2addr v12, v8

    const-wide/16 v8, 0x0

    cmp-long v12, v12, v8

    if-eqz v12, :cond_77

    :cond_69
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, -0x2

    cmp-long v8, v8, v12

    if-eqz v8, :cond_77

    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    cmp-long v8, v8, v15

    if-nez v8, :cond_db

    .line 181
    :cond_77
    new-instance v8, Landroid/icu/text/NFRule;

    const/4 v9, 0x0

    invoke-direct {v8, v2, v9}, Landroid/icu/text/NFRule;-><init>(Landroid/icu/text/RuleBasedNumberFormat;Ljava/lang/String;)V

    move-object v10, v8

    .line 182
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, 0x0

    cmp-long v8, v8, v12

    if-ltz v8, :cond_98

    .line 183
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    iput-wide v8, v10, Landroid/icu/text/NFRule;->baseValue:J

    .line 184
    invoke-virtual/range {p1 .. p1}, Landroid/icu/text/NFRuleSet;->isFractionSet()Z

    move-result v8

    if-nez v8, :cond_b3

    .line 185
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, 0x1

    add-long/2addr v8, v12

    iput-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    goto :goto_b3

    .line 188
    :cond_98
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, -0x2

    cmp-long v8, v8, v12

    if-nez v8, :cond_a5

    .line 192
    const-wide/16 v8, -0x3

    iput-wide v8, v10, Landroid/icu/text/NFRule;->baseValue:J

    goto :goto_b3

    .line 194
    :cond_a5
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    cmp-long v8, v8, v15

    if-nez v8, :cond_b3

    .line 198
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    iput-wide v8, v10, Landroid/icu/text/NFRule;->baseValue:J

    .line 199
    const-wide/16 v8, -0x2

    iput-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    .line 204
    :cond_b3
    :goto_b3
    iget v8, v4, Landroid/icu/text/NFRule;->radix:I

    iput v8, v10, Landroid/icu/text/NFRule;->radix:I

    .line 205
    iget-short v8, v4, Landroid/icu/text/NFRule;->exponent:S

    iput-short v8, v10, Landroid/icu/text/NFRule;->exponent:S

    .line 209
    const/4 v8, 0x0

    invoke-virtual {v5, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_d4

    .line 211
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :cond_d4
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v0, v8, v1}, Landroid/icu/text/NFRule;->extractSubstitutions(Landroid/icu/text/NFRuleSet;Ljava/lang/String;Landroid/icu/text/NFRule;)V

    .line 219
    :cond_db
    const/4 v8, 0x0

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 220
    invoke-virtual {v5, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    add-int/lit8 v8, v6, 0x1

    invoke-virtual {v5, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_100

    .line 223
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    :cond_100
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v4, v0, v8, v1}, Landroid/icu/text/NFRule;->extractSubstitutions(Landroid/icu/text/NFRuleSet;Ljava/lang/String;Landroid/icu/text/NFRule;)V

    .line 232
    if-eqz v10, :cond_11c

    .line 233
    iget-wide v8, v10, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v12, 0x0

    cmp-long v8, v8, v12

    if-ltz v8, :cond_115

    .line 234
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11c

    .line 237
    :cond_115
    invoke-virtual {v0, v10}, Landroid/icu/text/NFRuleSet;->setNonNumericalRule(Landroid/icu/text/NFRule;)V

    goto :goto_11c

    .line 159
    .end local v10    # "rule2":Landroid/icu/text/NFRule;
    .end local v11    # "sbuf":Ljava/lang/StringBuilder;
    :cond_119
    :goto_119
    invoke-direct {v4, v0, v5, v1}, Landroid/icu/text/NFRule;->extractSubstitutions(Landroid/icu/text/NFRuleSet;Ljava/lang/String;Landroid/icu/text/NFRule;)V

    .line 241
    :cond_11c
    :goto_11c
    iget-wide v8, v4, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-ltz v8, :cond_128

    .line 242
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12b

    .line 245
    :cond_128
    invoke-virtual {v0, v4}, Landroid/icu/text/NFRuleSet;->setNonNumericalRule(Landroid/icu/text/NFRule;)V

    .line 247
    :goto_12b
    return-void
.end method

.method private blacklist matchToDelimiter(Ljava/lang/String;IDLjava/lang/String;Landroid/icu/text/PluralFormat;Ljava/text/ParsePosition;Landroid/icu/text/NFSubstitution;DI)Ljava/lang/Number;
    .registers 35
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "startPos"    # I
    .param p3, "baseVal"    # D
    .param p5, "delimiter"    # Ljava/lang/String;
    .param p6, "pluralFormatDelimiter"    # Landroid/icu/text/PluralFormat;
    .param p7, "pp"    # Ljava/text/ParsePosition;
    .param p8, "sub"    # Landroid/icu/text/NFSubstitution;
    .param p9, "upperBound"    # D
    .param p11, "nonNumericalExecutedRuleMask"    # I

    .line 1141
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    invoke-direct {v0, v11}, Landroid/icu/text/NFRule;->allIgnorable(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_62

    .line 1142
    new-instance v1, Ljava/text/ParsePosition;

    invoke-direct {v1, v2}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1149
    .local v1, "tempPP":Ljava/text/ParsePosition;
    move/from16 v9, p2

    invoke-direct {v0, v10, v11, v12, v9}, Landroid/icu/text/NFRule;->findText(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/PluralFormat;I)[I

    move-result-object v3

    .line 1150
    .local v3, "temp":[I
    aget v4, v3, v2

    .line 1151
    .local v4, "dPos":I
    const/4 v5, 0x1

    aget v6, v3, v5

    .line 1155
    .local v6, "dLen":I
    :goto_21
    if-ltz v4, :cond_5c

    .line 1156
    invoke-virtual {v10, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 1157
    .local v7, "subText":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_4e

    .line 1158
    iget-object v8, v0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    .line 1159
    invoke-virtual {v8}, Landroid/icu/text/RuleBasedNumberFormat;->lenientParseEnabled()Z

    move-result v21

    .line 1158
    move-object/from16 v14, p8

    move-object v15, v7

    move-object/from16 v16, v1

    move-wide/from16 v17, p3

    move-wide/from16 v19, p9

    move/from16 v22, p11

    invoke-virtual/range {v14 .. v22}, Landroid/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;

    move-result-object v8

    .line 1167
    .local v8, "tempResult":Ljava/lang/Number;
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v14

    if-ne v14, v4, :cond_4e

    .line 1168
    add-int v2, v4, v6

    invoke-virtual {v13, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1169
    return-object v8

    .line 1184
    .end local v8    # "tempResult":Ljava/lang/Number;
    :cond_4e
    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1185
    add-int v8, v4, v6

    invoke-direct {v0, v10, v11, v12, v8}, Landroid/icu/text/NFRule;->findText(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/PluralFormat;I)[I

    move-result-object v3

    .line 1186
    aget v4, v3, v2

    .line 1187
    aget v6, v3, v5

    .line 1188
    .end local v7    # "subText":Ljava/lang/String;
    goto :goto_21

    .line 1191
    :cond_5c
    invoke-virtual {v13, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1192
    sget-object v2, Landroid/icu/text/NFRule;->ZERO:Ljava/lang/Long;

    return-object v2

    .line 1199
    .end local v1    # "tempPP":Ljava/text/ParsePosition;
    .end local v3    # "temp":[I
    .end local v4    # "dPos":I
    .end local v6    # "dLen":I
    :cond_62
    move/from16 v9, p2

    if-nez p8, :cond_6b

    .line 1200
    invoke-static/range {p3 .. p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    return-object v1

    .line 1203
    :cond_6b
    new-instance v3, Ljava/text/ParsePosition;

    invoke-direct {v3, v2}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1204
    .local v3, "tempPP":Ljava/text/ParsePosition;
    sget-object v14, Landroid/icu/text/NFRule;->ZERO:Ljava/lang/Long;

    .line 1206
    .local v14, "result":Ljava/lang/Number;
    iget-object v1, v0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    .line 1207
    invoke-virtual {v1}, Landroid/icu/text/RuleBasedNumberFormat;->lenientParseEnabled()Z

    move-result v8

    .line 1206
    move-object/from16 v1, p8

    move-object/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p9

    move/from16 v9, p11

    invoke-virtual/range {v1 .. v9}, Landroid/icu/text/NFSubstitution;->doParse(Ljava/lang/String;Ljava/text/ParsePosition;DDZI)Ljava/lang/Number;

    move-result-object v1

    .line 1208
    .local v1, "tempResult":Ljava/lang/Number;
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-eqz v2, :cond_96

    .line 1213
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v13, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1214
    if-eqz v1, :cond_96

    .line 1215
    move-object v14, v1

    .line 1225
    :cond_96
    return-object v14
.end method

.method private greylist-max-o parseRuleDescriptor(Ljava/lang/String;)Ljava/lang/String;
    .registers 22
    .param p1, "description"    # Ljava/lang/String;

    .line 276
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 277
    .local v2, "p":I
    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_18b

    .line 281
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 282
    .local v3, "descriptor":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    .line 283
    :goto_14
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v2, v6, :cond_27

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v6

    if-eqz v6, :cond_27

    .line 284
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 286
    :cond_27
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 291
    .end local p1    # "description":Ljava/lang/String;
    .local v1, "description":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    .line 292
    .local v6, "descriptorLength":I
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 293
    .local v7, "firstChar":C
    add-int/lit8 v8, v6, -0x1

    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 294
    .local v8, "lastChar":C
    const/16 v9, 0x78

    const/16 v10, 0x30

    if-lt v7, v10, :cond_128

    const/16 v11, 0x39

    if-gt v7, v11, :cond_128

    if-eq v8, v9, :cond_128

    .line 297
    const-wide/16 v12, 0x0

    .line 298
    .local v12, "tempValue":J
    const/4 v9, 0x0

    .line 299
    .local v9, "c":C
    const/4 v2, 0x0

    .line 305
    :goto_49
    const-string v14, " in rule descriptor"

    const-string v15, "Illegal character "

    const-wide/16 v16, 0xa

    const/16 v4, 0x2f

    const/16 v5, 0x3e

    if-ge v2, v6, :cond_9a

    .line 306
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 307
    if-lt v9, v10, :cond_67

    if-gt v9, v11, :cond_67

    .line 308
    mul-long v16, v16, v12

    add-int/lit8 v4, v9, -0x30

    int-to-long v4, v4

    add-long v16, v16, v4

    move-wide/from16 v12, v16

    .end local v12    # "tempValue":J
    .local v16, "tempValue":J
    goto :goto_96

    .line 310
    .end local v16    # "tempValue":J
    .restart local v12    # "tempValue":J
    :cond_67
    if-eq v9, v4, :cond_9a

    if-ne v9, v5, :cond_6c

    .line 311
    goto :goto_9a

    .line 313
    :cond_6c
    invoke-static {v9}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v4

    if-nez v4, :cond_96

    const/16 v4, 0x2c

    if-eq v9, v4, :cond_96

    const/16 v4, 0x2e

    if-ne v9, v4, :cond_7b

    goto :goto_96

    .line 314
    :cond_7b
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 316
    :cond_96
    :goto_96
    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x0

    goto :goto_49

    .line 320
    :cond_9a
    :goto_9a
    invoke-virtual {v0, v12, v13}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    .line 326
    if-ne v9, v4, :cond_107

    .line 327
    const-wide/16 v12, 0x0

    .line 328
    add-int/lit8 v2, v2, 0x1

    .line 329
    :goto_a3
    if-ge v2, v6, :cond_f1

    .line 330
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 331
    if-lt v9, v10, :cond_b9

    if-gt v9, v11, :cond_b9

    .line 332
    mul-long v18, v12, v16

    add-int/lit8 v4, v9, -0x30

    int-to-long v10, v4

    add-long v12, v18, v10

    const/16 v4, 0x2c

    const/16 v10, 0x2e

    goto :goto_ea

    .line 334
    :cond_b9
    if-ne v9, v5, :cond_bc

    .line 335
    goto :goto_f1

    .line 337
    :cond_bc
    invoke-static {v9}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v4

    if-nez v4, :cond_e6

    const/16 v4, 0x2c

    if-eq v9, v4, :cond_e8

    const/16 v10, 0x2e

    if-ne v9, v10, :cond_cb

    goto :goto_ea

    .line 338
    :cond_cb
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 337
    :cond_e6
    const/16 v4, 0x2c

    :cond_e8
    const/16 v10, 0x2e

    .line 340
    :goto_ea
    add-int/lit8 v2, v2, 0x1

    const/16 v10, 0x30

    const/16 v11, 0x39

    goto :goto_a3

    .line 345
    :cond_f1
    :goto_f1
    long-to-int v4, v12

    iput v4, v0, Landroid/icu/text/NFRule;->radix:I

    .line 346
    iget v4, v0, Landroid/icu/text/NFRule;->radix:I

    if-eqz v4, :cond_ff

    .line 349
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/NFRule;->expectedExponent()S

    move-result v4

    iput-short v4, v0, Landroid/icu/text/NFRule;->exponent:S

    goto :goto_107

    .line 347
    :cond_ff
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Rule can\'t have radix of 0"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 357
    :cond_107
    :goto_107
    if-ne v9, v5, :cond_127

    .line 358
    :goto_109
    if-ge v2, v6, :cond_127

    .line 359
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    .line 360
    if-ne v9, v5, :cond_11f

    iget-short v4, v0, Landroid/icu/text/NFRule;->exponent:S

    if-lez v4, :cond_11f

    .line 361
    iget-short v4, v0, Landroid/icu/text/NFRule;->exponent:S

    const/4 v10, 0x1

    sub-int/2addr v4, v10

    int-to-short v4, v4

    iput-short v4, v0, Landroid/icu/text/NFRule;->exponent:S

    .line 365
    add-int/lit8 v2, v2, 0x1

    goto :goto_109

    .line 363
    :cond_11f
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Illegal character in rule descriptor"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 368
    .end local v9    # "c":C
    .end local v12    # "tempValue":J
    :cond_127
    goto :goto_18b

    .line 369
    :cond_128
    const-string v4, "-x"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_136

    .line 370
    const-wide/16 v4, -0x1

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    goto :goto_18b

    .line 372
    :cond_136
    const/4 v4, 0x3

    if-ne v6, v4, :cond_18b

    .line 373
    const/16 v4, 0x30

    if-ne v7, v4, :cond_14c

    if-ne v8, v9, :cond_14c

    .line 374
    const-wide/16 v4, -0x3

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    .line 375
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    iput-char v5, v0, Landroid/icu/text/NFRule;->decimalPoint:C

    goto :goto_18b

    .line 377
    :cond_14c
    if-ne v7, v9, :cond_15d

    if-ne v8, v9, :cond_15d

    .line 378
    const-wide/16 v4, -0x2

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    .line 379
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    iput-char v5, v0, Landroid/icu/text/NFRule;->decimalPoint:C

    goto :goto_18b

    .line 381
    :cond_15d
    if-ne v7, v9, :cond_170

    const/16 v4, 0x30

    if-ne v8, v4, :cond_170

    .line 382
    const-wide/16 v4, -0x4

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    .line 383
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    iput-char v5, v0, Landroid/icu/text/NFRule;->decimalPoint:C

    goto :goto_18b

    .line 385
    :cond_170
    const-string v4, "NaN"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17e

    .line 386
    const-wide/16 v4, -0x6

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    goto :goto_18b

    .line 388
    :cond_17e
    const-string v4, "Inf"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18b

    .line 389
    const-wide/16 v4, -0x5

    invoke-virtual {v0, v4, v5}, Landroid/icu/text/NFRule;->setBaseValue(J)V

    .line 398
    .end local v3    # "descriptor":Ljava/lang/String;
    .end local v6    # "descriptorLength":I
    .end local v7    # "firstChar":C
    .end local v8    # "lastChar":C
    :cond_18b
    :goto_18b
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_19f

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x27

    if-ne v3, v4, :cond_19f

    .line 399
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 404
    :cond_19f
    return-object v1
.end method

.method static greylist-max-o power(JS)J
    .registers 7
    .param p0, "base"    # J
    .param p2, "exponent"    # S

    .line 845
    if-ltz p2, :cond_20

    .line 848
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_18

    .line 851
    const-wide/16 v0, 0x1

    .line 852
    .local v0, "result":J
    :goto_a
    if-lez p2, :cond_17

    .line 853
    and-int/lit8 v2, p2, 0x1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_12

    .line 854
    mul-long/2addr v0, p0

    .line 856
    :cond_12
    mul-long/2addr p0, p0

    .line 857
    shr-int/lit8 v2, p2, 0x1

    int-to-short p2, v2

    goto :goto_a

    .line 859
    :cond_17
    return-wide v0

    .line 849
    .end local v0    # "result":J
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Base can not be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 846
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Exponent can not be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o prefixLength(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1246
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1247
    return v1

    .line 1250
    :cond_8
    iget-object v0, p0, Landroid/icu/text/NFRule;->formatter:Landroid/icu/text/RuleBasedNumberFormat;

    invoke-virtual {v0}, Landroid/icu/text/RuleBasedNumberFormat;->getLenientScanner()Landroid/icu/text/RbnfLenientScanner;

    move-result-object v0

    .line 1251
    .local v0, "scanner":Landroid/icu/text/RbnfLenientScanner;
    if-eqz v0, :cond_20

    .line 1253
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1254
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    return v1

    .line 1256
    :cond_1b
    invoke-interface {v0, p1, p2}, Landroid/icu/text/RbnfLenientScanner;->prefixLength(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    return v1

    .line 1261
    :cond_20
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 1262
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    return v1

    .line 1264
    :cond_2b
    return v1
.end method

.method private greylist-max-o stripPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/String;
    .registers 6
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "pp"    # Ljava/text/ParsePosition;

    .line 1087
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 1088
    return-object p1

    .line 1094
    :cond_7
    invoke-direct {p0, p1, p2}, Landroid/icu/text/NFRule;->prefixLength(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1095
    .local v0, "pfl":I
    if-eqz v0, :cond_1a

    .line 1098
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p3, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1099
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1103
    :cond_1a
    return-object p1
.end method


# virtual methods
.method public greylist-max-o doFormat(DLjava/lang/StringBuilder;II)V
    .registers 16
    .param p1, "number"    # D
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "pos"    # I
    .param p5, "recursionCount"    # I

    .line 802
    iget-object v0, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 803
    .local v0, "pluralRuleStart":I
    const/4 v1, 0x0

    .line 804
    .local v1, "lengthOffset":I
    iget-object v2, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    const/4 v3, 0x0

    if-nez v2, :cond_13

    .line 805
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {p3, p4, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_88

    .line 808
    :cond_13
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v4, "$("

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 809
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v4, ")$"

    invoke-virtual {v2, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 810
    .local v2, "pluralRuleEnd":I
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    .line 811
    .local v4, "initialLength":I
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v2, v5, :cond_3c

    .line 812
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v6, v2, 0x2

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, p4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 814
    :cond_3c
    move-wide v5, p1

    .line 815
    .local v5, "pluralVal":D
    const-wide/16 v7, 0x0

    cmpg-double v7, v7, v5

    if-gtz v7, :cond_5a

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpg-double v7, v5, v7

    if-gez v7, :cond_5a

    .line 818
    iget v7, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v7, v7

    iget-short v9, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-static {v7, v8, v9}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v7

    long-to-double v7, v7

    mul-double/2addr v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-double v5, v7

    goto :goto_65

    .line 821
    :cond_5a
    iget v7, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v7, v7

    iget-short v9, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-static {v7, v8, v9}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v7

    long-to-double v7, v7

    div-double/2addr v5, v7

    .line 823
    :goto_65
    iget-object v7, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    double-to-long v8, v5

    long-to-double v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/icu/text/PluralFormat;->format(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3, p4, v7}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 824
    if-lez v0, :cond_7b

    .line 825
    iget-object v7, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v7, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3, p4, v7}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 827
    :cond_7b
    iget-object v7, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    sub-int/2addr v8, v4

    sub-int v1, v7, v8

    .line 829
    .end local v2    # "pluralRuleEnd":I
    .end local v4    # "initialLength":I
    .end local v5    # "pluralVal":D
    :goto_88
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_a1

    .line 830
    iget-object v4, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    if-le v2, v0, :cond_98

    move v2, v1

    goto :goto_99

    :cond_98
    move v2, v3

    :goto_99
    sub-int v8, p4, v2

    move-wide v5, p1

    move-object v7, p3

    move v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/icu/text/NFSubstitution;->doSubstitution(DLjava/lang/StringBuilder;II)V

    .line 832
    :cond_a1
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_b8

    .line 833
    iget-object v4, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    if-le v2, v0, :cond_b0

    move v3, v1

    :cond_b0
    sub-int v8, p4, v3

    move-wide v5, p1

    move-object v7, p3

    move v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/icu/text/NFSubstitution;->doSubstitution(DLjava/lang/StringBuilder;II)V

    .line 835
    :cond_b8
    return-void
.end method

.method public greylist-max-o doFormat(JLjava/lang/StringBuilder;II)V
    .registers 16
    .param p1, "number"    # J
    .param p3, "toInsertInto"    # Ljava/lang/StringBuilder;
    .param p4, "pos"    # I
    .param p5, "recursionCount"    # I

    .line 760
    iget-object v0, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 761
    .local v0, "pluralRuleStart":I
    const/4 v1, 0x0

    .line 762
    .local v1, "lengthOffset":I
    iget-object v2, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    const/4 v3, 0x0

    if-nez v2, :cond_12

    .line 763
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {p3, p4, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_68

    .line 766
    :cond_12
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v4, "$("

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 767
    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v4, ")$"

    invoke-virtual {v2, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 768
    .local v2, "pluralRuleEnd":I
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    .line 769
    .local v4, "initialLength":I
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v2, v5, :cond_3b

    .line 770
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    add-int/lit8 v6, v2, 0x2

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, p4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 772
    :cond_3b
    iget-object v5, p0, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    iget v6, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v6, v6

    iget-short v8, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-static {v6, v7, v8}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v6

    div-long v6, p1, v6

    long-to-double v6, v6

    invoke-virtual {v5, v6, v7}, Landroid/icu/text/PluralFormat;->format(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, p4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 773
    if-lez v0, :cond_5b

    .line 774
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v5, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, p4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    :cond_5b
    iget-object v5, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    sub-int/2addr v6, v4

    sub-int v1, v5, v6

    .line 778
    .end local v2    # "pluralRuleEnd":I
    .end local v4    # "initialLength":I
    :goto_68
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_81

    .line 779
    iget-object v4, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    if-le v2, v0, :cond_78

    move v2, v1

    goto :goto_79

    :cond_78
    move v2, v3

    :goto_79
    sub-int v8, p4, v2

    move-wide v5, p1

    move-object v7, p3

    move v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/icu/text/NFSubstitution;->doSubstitution(JLjava/lang/StringBuilder;II)V

    .line 781
    :cond_81
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_98

    .line 782
    iget-object v4, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    if-le v2, v0, :cond_90

    move v3, v1

    :cond_90
    sub-int v8, p4, v3

    move-wide v5, p1

    move-object v7, p3

    move v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/icu/text/NFSubstitution;->doSubstitution(JLjava/lang/StringBuilder;II)V

    .line 784
    :cond_98
    return-void
.end method

.method public blacklist doParse(Ljava/lang/String;Ljava/text/ParsePosition;ZDI)Ljava/lang/Number;
    .registers 35
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "parsePosition"    # Ljava/text/ParsePosition;
    .param p3, "isFractionRule"    # Z
    .param p4, "upperBound"    # D
    .param p6, "nonNumericalExecutedRuleMask"    # I

    .line 921
    move-object/from16 v12, p0

    move-object/from16 v13, p2

    new-instance v0, Ljava/text/ParsePosition;

    const/4 v14, 0x0

    invoke-direct {v0, v14}, Ljava/text/ParsePosition;-><init>(I)V

    move-object v15, v0

    .line 927
    .local v15, "pp":Ljava/text/ParsePosition;
    iget-object v0, v12, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_16

    iget-object v0, v12, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v0

    goto :goto_1c

    :cond_16
    iget-object v0, v12, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_1c
    move v11, v0

    .line 928
    .local v11, "sub1Pos":I
    iget-object v0, v12, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_28

    iget-object v0, v12, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v0

    goto :goto_2e

    :cond_28
    iget-object v0, v12, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_2e
    move v9, v0

    .line 929
    .local v9, "sub2Pos":I
    iget-object v0, v12, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-virtual {v0, v14, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v10, p1

    invoke-direct {v12, v10, v0, v15}, Landroid/icu/text/NFRule;->stripPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/String;

    move-result-object v8

    .line 930
    .local v8, "workText":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    sub-int v16, v0, v1

    .line 932
    .local v16, "prefixLength":I
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-nez v0, :cond_50

    if-eqz v11, :cond_50

    .line 935
    sget-object v0, Landroid/icu/text/NFRule;->ZERO:Ljava/lang/Long;

    return-object v0

    .line 937
    :cond_50
    iget-wide v0, v12, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v2, -0x5

    cmp-long v0, v0, v2

    if-nez v0, :cond_66

    .line 939
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    invoke-virtual {v13, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 940
    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 942
    :cond_66
    iget-wide v0, v12, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v2, -0x6

    cmp-long v0, v0, v2

    if-nez v0, :cond_7c

    .line 944
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    invoke-virtual {v13, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 945
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 977
    :cond_7c
    const/4 v0, 0x0

    .line 978
    .local v0, "highWaterMark":I
    const-wide/16 v1, 0x0

    .line 979
    .local v1, "result":D
    const/4 v3, 0x0

    .line 980
    .local v3, "start":I
    const-wide/16 v4, 0x0

    iget-wide v6, v12, Landroid/icu/text/NFRule;->baseValue:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-double v6, v4

    move v5, v0

    move-wide/from16 v17, v1

    move/from16 v19, v3

    .line 987
    .end local v0    # "highWaterMark":I
    .end local v1    # "result":D
    .end local v3    # "start":I
    .local v5, "highWaterMark":I
    .local v6, "tempBaseValue":D
    .local v17, "result":D
    .local v19, "start":I
    :goto_8e
    invoke-virtual {v15, v14}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 988
    iget-object v0, v12, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 989
    invoke-virtual {v0, v11, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v20

    iget-object v3, v12, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    iget-object v4, v12, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    .line 988
    move-object/from16 v0, p0

    move-object v1, v8

    move/from16 v2, v19

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-wide v3, v6

    move/from16 v23, v5

    .end local v5    # "highWaterMark":I
    .local v23, "highWaterMark":I
    move-object/from16 v5, v20

    move-wide/from16 v24, v6

    .end local v6    # "tempBaseValue":D
    .local v24, "tempBaseValue":D
    move-object/from16 v6, v21

    move-object v7, v15

    move-object v14, v8

    .end local v8    # "workText":Ljava/lang/String;
    .local v14, "workText":Ljava/lang/String;
    move-object/from16 v8, v22

    move v13, v9

    .end local v9    # "sub2Pos":I
    .local v13, "sub2Pos":I
    move-wide/from16 v9, p4

    move/from16 v26, v11

    .end local v11    # "sub1Pos":I
    .local v26, "sub1Pos":I
    move/from16 v11, p6

    invoke-direct/range {v0 .. v11}, Landroid/icu/text/NFRule;->matchToDelimiter(Ljava/lang/String;IDLjava/lang/String;Landroid/icu/text/PluralFormat;Ljava/text/ParsePosition;Landroid/icu/text/NFSubstitution;DI)Ljava/lang/Number;

    move-result-object v0

    .line 990
    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v21

    .line 996
    .local v21, "partialResult":D
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-nez v0, :cond_d3

    iget-object v0, v12, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-nez v0, :cond_cb

    goto :goto_d3

    :cond_cb
    move/from16 v0, v19

    move/from16 v5, v23

    const/16 v20, 0x0

    goto/16 :goto_136

    .line 997
    :cond_d3
    :goto_d3
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v19

    .line 999
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    invoke-virtual {v14, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v27

    .line 1000
    .local v27, "workText2":Ljava/lang/String;
    new-instance v7, Ljava/text/ParsePosition;

    const/4 v11, 0x0

    invoke-direct {v7, v11}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1006
    .local v7, "pp2":Ljava/text/ParsePosition;
    iget-object v0, v12, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 1007
    invoke-virtual {v0, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v12, Landroid/icu/text/NFRule;->rulePatternFormat:Landroid/icu/text/PluralFormat;

    iget-object v8, v12, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    .line 1006
    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move-wide/from16 v3, v21

    move-wide/from16 v9, p4

    move/from16 v20, v11

    move/from16 v11, p6

    invoke-direct/range {v0 .. v11}, Landroid/icu/text/NFRule;->matchToDelimiter(Ljava/lang/String;IDLjava/lang/String;Landroid/icu/text/PluralFormat;Ljava/text/ParsePosition;Landroid/icu/text/NFSubstitution;DI)Ljava/lang/Number;

    move-result-object v0

    .line 1008
    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 1013
    .end local v21    # "partialResult":D
    .local v0, "partialResult":D
    invoke-virtual {v7}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-nez v2, :cond_112

    iget-object v2, v12, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-nez v2, :cond_10f

    goto :goto_112

    :cond_10f
    move/from16 v3, v23

    goto :goto_133

    .line 1014
    :cond_112
    :goto_112
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int v2, v16, v2

    invoke-virtual {v7}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    add-int/2addr v2, v3

    move/from16 v3, v23

    .end local v23    # "highWaterMark":I
    .local v3, "highWaterMark":I
    if-le v2, v3, :cond_133

    .line 1015
    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int v2, v16, v2

    invoke-virtual {v7}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    add-int/2addr v2, v4

    .line 1016
    .end local v3    # "highWaterMark":I
    .local v2, "highWaterMark":I
    move-wide v3, v0

    move v5, v2

    move-wide/from16 v17, v3

    move/from16 v0, v19

    .end local v17    # "result":D
    .local v3, "result":D
    goto :goto_136

    .line 1038
    .end local v0    # "partialResult":D
    .end local v2    # "highWaterMark":I
    .end local v7    # "pp2":Ljava/text/ParsePosition;
    .end local v27    # "workText2":Ljava/lang/String;
    .local v3, "highWaterMark":I
    .restart local v17    # "result":D
    :cond_133
    :goto_133
    move v5, v3

    move/from16 v0, v19

    .end local v3    # "highWaterMark":I
    .end local v19    # "start":I
    .local v0, "start":I
    .restart local v5    # "highWaterMark":I
    :goto_136
    move/from16 v1, v26

    .end local v26    # "sub1Pos":I
    .local v1, "sub1Pos":I
    if-eq v1, v13, :cond_160

    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-lez v2, :cond_160

    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    .line 1039
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_160

    invoke-virtual {v15}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-ne v2, v0, :cond_151

    goto :goto_160

    :cond_151
    move-object/from16 v10, p1

    move/from16 v19, v0

    move v11, v1

    move v9, v13

    move-object v8, v14

    move/from16 v14, v20

    move-wide/from16 v6, v24

    move-object/from16 v13, p2

    goto/16 :goto_8e

    .line 1045
    :cond_160
    :goto_160
    move-object/from16 v2, p2

    move v3, v13

    .end local v13    # "sub2Pos":I
    .local v3, "sub2Pos":I
    invoke-virtual {v2, v5}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1057
    if-eqz p3, :cond_175

    if-lez v5, :cond_175

    iget-object v4, v12, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-nez v4, :cond_175

    .line 1058
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double v17, v6, v17

    move-wide/from16 v6, v17

    goto :goto_177

    .line 1062
    :cond_175
    move-wide/from16 v6, v17

    .end local v17    # "result":D
    .local v6, "result":D
    :goto_177
    double-to-long v8, v6

    long-to-double v8, v8

    cmpl-double v4, v6, v8

    if-nez v4, :cond_183

    .line 1063
    double-to-long v8, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    return-object v4

    .line 1065
    :cond_183
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    return-object v4
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "that"    # Ljava/lang/Object;

    .line 616
    instance-of v0, p1, Landroid/icu/text/NFRule;

    const/4 v1, 0x0

    if-eqz v0, :cond_3e

    .line 617
    move-object v0, p1

    check-cast v0, Landroid/icu/text/NFRule;

    .line 619
    .local v0, "that2":Landroid/icu/text/NFRule;
    iget-wide v2, p0, Landroid/icu/text/NFRule;->baseValue:J

    iget-wide v4, v0, Landroid/icu/text/NFRule;->baseValue:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_3c

    iget v2, p0, Landroid/icu/text/NFRule;->radix:I

    iget v3, v0, Landroid/icu/text/NFRule;->radix:I

    if-ne v2, v3, :cond_3c

    iget-short v2, p0, Landroid/icu/text/NFRule;->exponent:S

    iget-short v3, v0, Landroid/icu/text/NFRule;->exponent:S

    if-ne v2, v3, :cond_3c

    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    iget-object v3, v0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    .line 622
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    iget-object v3, v0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    .line 623
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    iget-object v3, v0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    .line 624
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    const/4 v1, 0x1

    goto :goto_3d

    :cond_3c
    nop

    .line 619
    :goto_3d
    return v1

    .line 626
    .end local v0    # "that2":Landroid/icu/text/NFRule;
    :cond_3e
    return v1
.end method

.method public final greylist-max-o getBaseValue()J
    .registers 3

    .line 722
    iget-wide v0, p0, Landroid/icu/text/NFRule;->baseValue:J

    return-wide v0
.end method

.method public final greylist-max-o getDecimalPoint()C
    .registers 2

    .line 714
    iget-char v0, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    return v0
.end method

.method public greylist-max-o getDivisor()J
    .registers 4

    .line 731
    iget v0, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v0, v0

    iget-short v2, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-static {v0, v1, v2}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v0

    return-wide v0
.end method

.method blacklist hasModulusSubstitution()Z
    .registers 2

    .line 738
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    instance-of v0, v0, Landroid/icu/text/ModulusSubstitution;

    if-nez v0, :cond_f

    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    instance-of v0, v0, Landroid/icu/text/ModulusSubstitution;

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 631
    nop

    .line 632
    const/16 v0, 0x2a

    return v0
.end method

.method final greylist-max-o setBaseValue(J)V
    .registers 7
    .param p1, "newBaseValue"    # J

    .line 525
    iput-wide p1, p0, Landroid/icu/text/NFRule;->baseValue:J

    .line 526
    const/16 v0, 0xa

    iput v0, p0, Landroid/icu/text/NFRule;->radix:I

    .line 533
    iget-wide v0, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2f

    .line 534
    invoke-direct {p0}, Landroid/icu/text/NFRule;->expectedExponent()S

    move-result v0

    iput-short v0, p0, Landroid/icu/text/NFRule;->exponent:S

    .line 540
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_21

    .line 541
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    iget v1, p0, Landroid/icu/text/NFRule;->radix:I

    iget-short v2, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-virtual {v0, v1, v2}, Landroid/icu/text/NFSubstitution;->setDivisor(IS)V

    .line 543
    :cond_21
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_32

    .line 544
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    iget v1, p0, Landroid/icu/text/NFRule;->radix:I

    iget-short v2, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-virtual {v0, v1, v2}, Landroid/icu/text/NFSubstitution;->setDivisor(IS)V

    goto :goto_32

    .line 550
    :cond_2f
    const/4 v0, 0x0

    iput-short v0, p0, Landroid/icu/text/NFRule;->exponent:S

    .line 552
    :cond_32
    :goto_32
    return-void
.end method

.method public greylist-max-o setDecimalFormatSymbols(Landroid/icu/text/DecimalFormatSymbols;)V
    .registers 3
    .param p1, "newSymbols"    # Landroid/icu/text/DecimalFormatSymbols;

    .line 1337
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_9

    .line 1338
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0, p1}, Landroid/icu/text/NFSubstitution;->setDecimalFormatSymbols(Landroid/icu/text/DecimalFormatSymbols;)V

    .line 1340
    :cond_9
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_12

    .line 1341
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0, p1}, Landroid/icu/text/NFSubstitution;->setDecimalFormatSymbols(Landroid/icu/text/DecimalFormatSymbols;)V

    .line 1343
    :cond_12
    return-void
.end method

.method public greylist-max-o shouldRollBack(J)Z
    .registers 11
    .param p1, "number"    # J

    .line 887
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    iget-object v0, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0}, Landroid/icu/text/NFSubstitution;->isModulusSubstitution()Z

    move-result v0

    if-nez v0, :cond_1a

    :cond_d
    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v0}, Landroid/icu/text/NFSubstitution;->isModulusSubstitution()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_34

    .line 890
    :cond_1a
    iget v0, p0, Landroid/icu/text/NFRule;->radix:I

    int-to-long v2, v0

    iget-short v0, p0, Landroid/icu/text/NFRule;->exponent:S

    invoke-static {v2, v3, v0}, Landroid/icu/text/NFRule;->power(JS)J

    move-result-wide v2

    .line 891
    .local v2, "divisor":J
    rem-long v4, p1, v2

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_33

    iget-wide v4, p0, Landroid/icu/text/NFRule;->baseValue:J

    rem-long/2addr v4, v2

    cmp-long v0, v4, v6

    if-eqz v0, :cond_33

    const/4 v1, 0x1

    :cond_33
    return v1

    .line 888
    .end local v2    # "divisor":J
    :cond_34
    :goto_34
    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 10

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 646
    .local v0, "result":Ljava/lang/StringBuilder;
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_14

    .line 647
    const-string v1, "-x: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_bd

    .line 649
    :cond_14
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v3, -0x2

    cmp-long v1, v1, v3

    const-string v2, "x: "

    const/16 v3, 0x78

    const/16 v4, 0x2e

    if-nez v1, :cond_36

    .line 650
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-char v3, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    if-nez v3, :cond_2b

    goto :goto_2d

    :cond_2b
    iget-char v4, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    :goto_2d
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_bd

    .line 652
    :cond_36
    iget-wide v5, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v7, -0x3

    cmp-long v1, v5, v7

    if-nez v1, :cond_53

    .line 653
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-char v3, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    if-nez v3, :cond_49

    goto :goto_4b

    :cond_49
    iget-char v4, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    :goto_4b
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 655
    :cond_53
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v5, -0x4

    cmp-long v1, v1, v5

    if-nez v1, :cond_70

    .line 656
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-char v2, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    if-nez v2, :cond_64

    goto :goto_66

    :cond_64
    iget-char v4, p0, Landroid/icu/text/NFRule;->decimalPoint:C

    :goto_66
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 658
    :cond_70
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v3, -0x5

    cmp-long v1, v1, v3

    if-nez v1, :cond_7e

    .line 659
    const-string v1, "Inf: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 661
    :cond_7e
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    const-wide/16 v3, -0x6

    cmp-long v1, v1, v3

    if-nez v1, :cond_8c

    .line 662
    const-string v1, "NaN: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 671
    :cond_8c
    iget-wide v1, p0, Landroid/icu/text/NFRule;->baseValue:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 672
    iget v1, p0, Landroid/icu/text/NFRule;->radix:I

    const/16 v2, 0xa

    if-eq v1, v2, :cond_a6

    .line 673
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/icu/text/NFRule;->radix:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 675
    :cond_a6
    invoke-direct {p0}, Landroid/icu/text/NFRule;->expectedExponent()S

    move-result v1

    iget-short v2, p0, Landroid/icu/text/NFRule;->exponent:S

    sub-int/2addr v1, v2

    .line 676
    .local v1, "numCarets":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_ae
    if-ge v2, v1, :cond_b8

    .line 677
    const/16 v3, 0x3e

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 676
    add-int/lit8 v2, v2, 0x1

    goto :goto_ae

    .line 678
    .end local v2    # "i":I
    :cond_b8
    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 684
    .end local v1    # "numCarets":I
    :goto_bd
    iget-object v1, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d8

    iget-object v1, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v1, :cond_d3

    iget-object v1, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v1}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v1

    if-eqz v1, :cond_d8

    .line 685
    :cond_d3
    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 690
    :cond_d8
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/icu/text/NFRule;->ruleText:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 691
    .local v1, "ruleTextCopy":Ljava/lang/StringBuilder;
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_f2

    .line 692
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    iget-object v3, p0, Landroid/icu/text/NFRule;->sub2:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v3}, Landroid/icu/text/NFSubstitution;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    :cond_f2
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    if-eqz v2, :cond_105

    .line 695
    iget-object v2, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v2}, Landroid/icu/text/NFSubstitution;->getPos()I

    move-result v2

    iget-object v3, p0, Landroid/icu/text/NFRule;->sub1:Landroid/icu/text/NFSubstitution;

    invoke-virtual {v3}, Landroid/icu/text/NFSubstitution;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    :cond_105
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 702
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
