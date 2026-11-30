.class Landroid/icu/number/NumberFormatterImpl;
.super Ljava/lang/Object;
.source "NumberFormatterImpl.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist DEFAULT_CURRENCY:Landroid/icu/util/Currency;


# instance fields
.field final blacklist microPropsGenerator:Landroid/icu/impl/number/MicroPropsGenerator;

.field final blacklist micros:Landroid/icu/impl/number/MicroProps;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 50
    nop

    .line 89
    const-string v0, "XXX"

    invoke-static {v0}, Landroid/icu/util/Currency;->getInstance(Ljava/lang/String;)Landroid/icu/util/Currency;

    move-result-object v0

    sput-object v0, Landroid/icu/number/NumberFormatterImpl;->DEFAULT_CURRENCY:Landroid/icu/util/Currency;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/icu/impl/number/MacroProps;)V
    .registers 4
    .param p1, "macros"    # Landroid/icu/impl/number/MacroProps;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Landroid/icu/impl/number/MicroProps;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/icu/impl/number/MicroProps;-><init>(Z)V

    iput-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->micros:Landroid/icu/impl/number/MicroProps;

    .line 57
    iget-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->micros:Landroid/icu/impl/number/MicroProps;

    invoke-static {p1, v0, v1}, Landroid/icu/number/NumberFormatterImpl;->macrosToMicroGenerator(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/MicroProps;Z)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->microPropsGenerator:Landroid/icu/impl/number/MicroPropsGenerator;

    .line 58
    return-void
.end method

.method public static blacklist formatStatic(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;)Landroid/icu/impl/number/MicroProps;
    .registers 6
    .param p0, "macros"    # Landroid/icu/impl/number/MacroProps;
    .param p1, "inValue"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "outString"    # Landroid/icu/impl/FormattedStringBuilder;

    .line 67
    invoke-static {p0, p1}, Landroid/icu/number/NumberFormatterImpl;->preProcessUnsafe(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v0

    .line 68
    .local v0, "result":Landroid/icu/impl/number/MicroProps;
    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Landroid/icu/number/NumberFormatterImpl;->writeNumber(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I

    move-result v2

    .line 69
    .local v2, "length":I
    invoke-static {v0, p2, v1, v2}, Landroid/icu/number/NumberFormatterImpl;->writeAffixes(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/FormattedStringBuilder;II)I

    .line 70
    return-object v0
.end method

.method private static blacklist getPrefixSuffixImpl(Landroid/icu/impl/number/MicroPropsGenerator;BLandroid/icu/impl/FormattedStringBuilder;)I
    .registers 7
    .param p0, "generator"    # Landroid/icu/impl/number/MicroPropsGenerator;
    .param p1, "signum"    # B
    .param p2, "output"    # Landroid/icu/impl/FormattedStringBuilder;

    .line 139
    new-instance v0, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;-><init>(I)V

    .line 140
    .local v0, "quantity":Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;
    if-gez p1, :cond_b

    .line 141
    invoke-virtual {v0}, Landroid/icu/impl/number/DecimalQuantity_DualStorageBCD;->negate()V

    .line 143
    :cond_b
    invoke-interface {p0, v0}, Landroid/icu/impl/number/MicroPropsGenerator;->processQuantity(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v2

    .line 144
    .local v2, "micros":Landroid/icu/impl/number/MicroProps;
    iget-object v3, v2, Landroid/icu/impl/number/MicroProps;->modMiddle:Landroid/icu/impl/number/Modifier;

    invoke-interface {v3, p2, v1, v1}, Landroid/icu/impl/number/Modifier;->apply(Landroid/icu/impl/FormattedStringBuilder;II)I

    .line 145
    iget-object v1, v2, Landroid/icu/impl/number/MicroProps;->modMiddle:Landroid/icu/impl/number/Modifier;

    invoke-interface {v1}, Landroid/icu/impl/number/Modifier;->getPrefixLength()I

    move-result v1

    return v1
.end method

.method public static blacklist getPrefixSuffixStatic(Landroid/icu/impl/number/MacroProps;BLandroid/icu/impl/StandardPlural;Landroid/icu/impl/FormattedStringBuilder;)I
    .registers 7
    .param p0, "macros"    # Landroid/icu/impl/number/MacroProps;
    .param p1, "signum"    # B
    .param p2, "plural"    # Landroid/icu/impl/StandardPlural;
    .param p3, "output"    # Landroid/icu/impl/FormattedStringBuilder;

    .line 84
    new-instance v0, Landroid/icu/impl/number/MicroProps;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/number/MicroProps;-><init>(Z)V

    .line 85
    .local v0, "micros":Landroid/icu/impl/number/MicroProps;
    invoke-static {p0, v0, v1}, Landroid/icu/number/NumberFormatterImpl;->macrosToMicroGenerator(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/MicroProps;Z)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v1

    .line 86
    .local v1, "microPropsGenerator":Landroid/icu/impl/number/MicroPropsGenerator;
    invoke-static {v1, p1, p3}, Landroid/icu/number/NumberFormatterImpl;->getPrefixSuffixImpl(Landroid/icu/impl/number/MicroPropsGenerator;BLandroid/icu/impl/FormattedStringBuilder;)I

    move-result v2

    return v2
.end method

.method private static blacklist macrosToMicroGenerator(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/MicroProps;Z)Landroid/icu/impl/number/MicroPropsGenerator;
    .registers 39
    .param p0, "macros"    # Landroid/icu/impl/number/MacroProps;
    .param p1, "micros"    # Landroid/icu/impl/number/MicroProps;
    .param p2, "safe"    # Z

    .line 185
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v10, p2

    move-object/from16 v2, p1

    .line 191
    .local v2, "chain":Landroid/icu/impl/number/MicroPropsGenerator;
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-static {v3}, Landroid/icu/number/NumberFormatterImpl;->unitIsCurrency(Landroid/icu/util/MeasureUnit;)Z

    move-result v11

    .line 192
    .local v11, "isCurrency":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-static {v3}, Landroid/icu/number/NumberFormatterImpl;->unitIsBaseUnit(Landroid/icu/util/MeasureUnit;)Z

    move-result v12

    .line 193
    .local v12, "isBaseUnit":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-static {v3}, Landroid/icu/number/NumberFormatterImpl;->unitIsPercent(Landroid/icu/util/MeasureUnit;)Z

    move-result v13

    .line 194
    .local v13, "isPercent":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-static {v3}, Landroid/icu/number/NumberFormatterImpl;->unitIsPermille(Landroid/icu/util/MeasureUnit;)Z

    move-result v14

    .line 195
    .local v14, "isPermille":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->notation:Landroid/icu/number/Notation;

    instance-of v15, v3, Landroid/icu/number/CompactNotation;

    .line 196
    .local v15, "isCompactNotation":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    sget-object v4, Landroid/icu/number/NumberFormatter$SignDisplay;->ACCOUNTING:Landroid/icu/number/NumberFormatter$SignDisplay;

    const/4 v5, 0x1

    if-eq v3, v4, :cond_40

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    sget-object v4, Landroid/icu/number/NumberFormatter$SignDisplay;->ACCOUNTING_ALWAYS:Landroid/icu/number/NumberFormatter$SignDisplay;

    if-eq v3, v4, :cond_40

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    sget-object v4, Landroid/icu/number/NumberFormatter$SignDisplay;->ACCOUNTING_EXCEPT_ZERO:Landroid/icu/number/NumberFormatter$SignDisplay;

    if-eq v3, v4, :cond_40

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    sget-object v4, Landroid/icu/number/NumberFormatter$SignDisplay;->ACCOUNTING_NEGATIVE:Landroid/icu/number/NumberFormatter$SignDisplay;

    if-ne v3, v4, :cond_3e

    goto :goto_40

    :cond_3e
    const/4 v3, 0x0

    goto :goto_41

    :cond_40
    :goto_40
    move v3, v5

    :goto_41
    move/from16 v16, v3

    .line 200
    .local v16, "isAccounting":Z
    if-eqz v11, :cond_4a

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    check-cast v3, Landroid/icu/util/Currency;

    goto :goto_4c

    :cond_4a
    sget-object v3, Landroid/icu/number/NumberFormatterImpl;->DEFAULT_CURRENCY:Landroid/icu/util/Currency;

    :goto_4c
    move-object v9, v3

    .line 201
    .local v9, "currency":Landroid/icu/util/Currency;
    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;

    .line 202
    .local v3, "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->unitWidth:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-eqz v4, :cond_57

    .line 203
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unitWidth:Landroid/icu/number/NumberFormatter$UnitWidth;

    move-object v8, v3

    goto :goto_58

    .line 202
    :cond_57
    move-object v8, v3

    .line 211
    .end local v3    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .local v8, "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    :goto_58
    if-nez v11, :cond_68

    if-nez v12, :cond_68

    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-eq v8, v3, :cond_66

    if-nez v13, :cond_64

    if-eqz v14, :cond_66

    :cond_64
    if-eqz v15, :cond_68

    :cond_66
    move v3, v5

    goto :goto_69

    :cond_68
    const/4 v3, 0x0

    :goto_69
    move/from16 v28, v3

    .line 217
    .local v28, "isCldrUnit":Z
    if-eqz v28, :cond_80

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-virtual {v3}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_80

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    .line 218
    invoke-virtual {v3}, Landroid/icu/util/MeasureUnit;->getComplexity()Landroid/icu/util/MeasureUnit$Complexity;

    move-result-object v3

    sget-object v4, Landroid/icu/util/MeasureUnit$Complexity;->MIXED:Landroid/icu/util/MeasureUnit$Complexity;

    if-ne v3, v4, :cond_80

    goto :goto_81

    :cond_80
    const/4 v5, 0x0

    :goto_81
    move/from16 v29, v5

    .line 220
    .local v29, "isMixedUnit":Z
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->rules:Landroid/icu/text/PluralRules;

    .line 224
    .local v3, "rules":Landroid/icu/text/PluralRules;
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->symbols:Ljava/lang/Object;

    instance-of v4, v4, Landroid/icu/text/NumberingSystem;

    if-eqz v4, :cond_91

    .line 225
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->symbols:Ljava/lang/Object;

    check-cast v4, Landroid/icu/text/NumberingSystem;

    move-object v7, v4

    .local v4, "ns":Landroid/icu/text/NumberingSystem;
    goto :goto_98

    .line 228
    .end local v4    # "ns":Landroid/icu/text/NumberingSystem;
    :cond_91
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v4}, Landroid/icu/text/NumberingSystem;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberingSystem;

    move-result-object v4

    move-object v7, v4

    .line 230
    .local v7, "ns":Landroid/icu/text/NumberingSystem;
    :goto_98
    invoke-virtual {v7}, Landroid/icu/text/NumberingSystem;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->nsName:Ljava/lang/String;

    .line 233
    const-string v4, ""

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->gender:Ljava/lang/String;

    .line 236
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->symbols:Ljava/lang/Object;

    instance-of v4, v4, Landroid/icu/text/DecimalFormatSymbols;

    if-eqz v4, :cond_af

    .line 237
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->symbols:Ljava/lang/Object;

    check-cast v4, Landroid/icu/text/DecimalFormatSymbols;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    goto :goto_be

    .line 239
    :cond_af
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v4, v7}, Landroid/icu/text/DecimalFormatSymbols;->forNumberingSystem(Landroid/icu/util/ULocale;Landroid/icu/text/NumberingSystem;)Landroid/icu/text/DecimalFormatSymbols;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 240
    if-eqz v11, :cond_be

    .line 241
    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4, v9}, Landroid/icu/text/DecimalFormatSymbols;->setCurrency(Landroid/icu/util/Currency;)V

    .line 247
    :cond_be
    :goto_be
    const/4 v4, 0x0

    .line 248
    .local v4, "pattern":Ljava/lang/String;
    if-eqz v11, :cond_cf

    iget-object v5, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Landroid/icu/text/DecimalFormatSymbols;->getCurrencyPattern()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_cf

    .line 249
    iget-object v5, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Landroid/icu/text/DecimalFormatSymbols;->getCurrencyPattern()Ljava/lang/String;

    move-result-object v4

    .line 251
    :cond_cf
    if-nez v4, :cond_f7

    .line 253
    if-eqz v28, :cond_d5

    .line 254
    const/4 v5, 0x0

    .local v5, "patternStyle":I
    goto :goto_ea

    .line 255
    .end local v5    # "patternStyle":I
    :cond_d5
    if-nez v13, :cond_e9

    if-eqz v14, :cond_da

    goto :goto_e9

    .line 257
    :cond_da
    if-eqz v11, :cond_e7

    sget-object v5, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne v8, v5, :cond_e1

    goto :goto_e7

    .line 259
    :cond_e1
    if-eqz v16, :cond_e5

    .line 262
    const/4 v5, 0x7

    .restart local v5    # "patternStyle":I
    goto :goto_ea

    .line 264
    .end local v5    # "patternStyle":I
    :cond_e5
    const/4 v5, 0x1

    .restart local v5    # "patternStyle":I
    goto :goto_ea

    .line 258
    .end local v5    # "patternStyle":I
    :cond_e7
    :goto_e7
    const/4 v5, 0x0

    .restart local v5    # "patternStyle":I
    goto :goto_ea

    .line 256
    .end local v5    # "patternStyle":I
    :cond_e9
    :goto_e9
    const/4 v5, 0x2

    .line 266
    .restart local v5    # "patternStyle":I
    :goto_ea
    iget-object v6, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    move-object/from16 v18, v4

    .end local v4    # "pattern":Ljava/lang/String;
    .local v18, "pattern":Ljava/lang/String;
    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->nsName:Ljava/lang/String;

    .line 267
    invoke-static {v6, v4, v5}, Landroid/icu/text/NumberFormat;->getPatternForStyleAndNumberingSystem(Landroid/icu/util/ULocale;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v30, v4

    .end local v18    # "pattern":Ljava/lang/String;
    .restart local v4    # "pattern":Ljava/lang/String;
    goto :goto_fb

    .line 251
    .end local v5    # "patternStyle":I
    :cond_f7
    move-object/from16 v18, v4

    .end local v4    # "pattern":Ljava/lang/String;
    .restart local v18    # "pattern":Ljava/lang/String;
    move-object/from16 v30, v18

    .line 269
    .end local v18    # "pattern":Ljava/lang/String;
    .local v30, "pattern":Ljava/lang/String;
    :goto_fb
    invoke-static/range {v30 .. v30}, Landroid/icu/impl/number/PatternStringParser;->parseToPatternInfo(Ljava/lang/String;)Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;

    move-result-object v6

    .line 276
    .local v6, "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    const/4 v4, 0x0

    .line 277
    .local v4, "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->usage:Ljava/lang/String;

    if-eqz v5, :cond_125

    .line 278
    if-eqz v28, :cond_11b

    .line 282
    new-instance v5, Landroid/icu/impl/number/UsagePrefsHandler;

    move-object/from16 v18, v4

    .end local v4    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .local v18, "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    move-object/from16 v31, v7

    .end local v7    # "ns":Landroid/icu/text/NumberingSystem;
    .local v31, "ns":Landroid/icu/text/NumberingSystem;
    iget-object v7, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    move/from16 v32, v12

    .end local v12    # "isBaseUnit":Z
    .local v32, "isBaseUnit":Z
    iget-object v12, v0, Landroid/icu/impl/number/MacroProps;->usage:Ljava/lang/String;

    invoke-direct {v5, v4, v7, v12, v2}, Landroid/icu/impl/number/UsagePrefsHandler;-><init>(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Ljava/lang/String;Landroid/icu/impl/number/MicroPropsGenerator;)V

    move-object v4, v5

    .end local v18    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .restart local v4    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    move-object v2, v5

    move-object v12, v4

    goto :goto_13a

    .line 279
    .end local v31    # "ns":Landroid/icu/text/NumberingSystem;
    .end local v32    # "isBaseUnit":Z
    .restart local v7    # "ns":Landroid/icu/text/NumberingSystem;
    .restart local v12    # "isBaseUnit":Z
    :cond_11b
    move-object/from16 v18, v4

    .end local v4    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .restart local v18    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    new-instance v4, Landroid/icu/impl/IllegalIcuArgumentException;

    const-string v5, "We only support \"usage\" when the input unit is specified, and is a CLDR Unit."

    invoke-direct {v4, v5}, Landroid/icu/impl/IllegalIcuArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 283
    .end local v18    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .restart local v4    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    :cond_125
    move-object/from16 v18, v4

    move-object/from16 v31, v7

    move/from16 v32, v12

    .end local v4    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .end local v7    # "ns":Landroid/icu/text/NumberingSystem;
    .end local v12    # "isBaseUnit":Z
    .restart local v18    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .restart local v31    # "ns":Landroid/icu/text/NumberingSystem;
    .restart local v32    # "isBaseUnit":Z
    if-eqz v29, :cond_138

    .line 284
    new-instance v4, Landroid/icu/impl/number/UnitConversionHandler;

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-direct {v4, v5, v2}, Landroid/icu/impl/number/UnitConversionHandler;-><init>(Landroid/icu/util/MeasureUnit;Landroid/icu/impl/number/MicroPropsGenerator;)V

    move-object v2, v4

    move-object/from16 v12, v18

    goto :goto_13a

    .line 283
    :cond_138
    move-object/from16 v12, v18

    .line 288
    .end local v18    # "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    .local v12, "usagePrefsHandler":Landroid/icu/impl/number/UsagePrefsHandler;
    :goto_13a
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->scale:Landroid/icu/number/Scale;

    if-eqz v4, :cond_146

    .line 289
    new-instance v4, Landroid/icu/impl/number/MultiplierFormatHandler;

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->scale:Landroid/icu/number/Scale;

    invoke-direct {v4, v5, v2}, Landroid/icu/impl/number/MultiplierFormatHandler;-><init>(Landroid/icu/number/Scale;Landroid/icu/impl/number/MicroPropsGenerator;)V

    move-object v2, v4

    .line 293
    :cond_146
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->precision:Landroid/icu/number/Precision;

    if-eqz v4, :cond_14f

    .line 294
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->precision:Landroid/icu/number/Precision;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    goto :goto_16a

    .line 295
    :cond_14f
    if-eqz v15, :cond_156

    .line 296
    sget-object v4, Landroid/icu/number/Precision;->COMPACT_STRATEGY:Landroid/icu/number/Precision$FracSigRounderImpl;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    goto :goto_16a

    .line 297
    :cond_156
    if-eqz v11, :cond_15d

    .line 298
    sget-object v4, Landroid/icu/number/Precision;->MONETARY_STANDARD:Landroid/icu/number/Precision$CurrencyRounderImpl;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    goto :goto_16a

    .line 299
    :cond_15d
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->usage:Ljava/lang/String;

    if-eqz v4, :cond_166

    .line 301
    sget-object v4, Landroid/icu/number/Precision;->BOGUS_PRECISION:Landroid/icu/number/Precision$BogusRounder;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    goto :goto_16a

    .line 303
    :cond_166
    sget-object v4, Landroid/icu/number/Precision;->DEFAULT_MAX_FRAC_6:Landroid/icu/number/Precision$FractionRounderImpl;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    .line 305
    :goto_16a
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->roundingMode:Ljava/math/RoundingMode;

    if-eqz v4, :cond_17c

    .line 306
    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->roundingMode:Ljava/math/RoundingMode;

    .line 307
    invoke-static {v5}, Landroid/icu/impl/number/RoundingUtils;->mathContextUnlimited(Ljava/math/RoundingMode;)Ljava/math/MathContext;

    move-result-object v5

    .line 306
    invoke-virtual {v4, v5}, Landroid/icu/number/Precision;->withMode(Ljava/math/MathContext;)Landroid/icu/number/Precision;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    .line 309
    :cond_17c
    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    invoke-virtual {v4, v9}, Landroid/icu/number/Precision;->withLocaleData(Landroid/icu/util/Currency;)Landroid/icu/number/Precision;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    .line 312
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->grouping:Ljava/lang/Object;

    instance-of v4, v4, Landroid/icu/impl/number/Grouper;

    if-eqz v4, :cond_191

    .line 313
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->grouping:Ljava/lang/Object;

    check-cast v4, Landroid/icu/impl/number/Grouper;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    goto :goto_1b5

    .line 314
    :cond_191
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->grouping:Ljava/lang/Object;

    instance-of v4, v4, Landroid/icu/number/NumberFormatter$GroupingStrategy;

    if-eqz v4, :cond_1a2

    .line 315
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->grouping:Ljava/lang/Object;

    check-cast v4, Landroid/icu/number/NumberFormatter$GroupingStrategy;

    invoke-static {v4}, Landroid/icu/impl/number/Grouper;->forStrategy(Landroid/icu/number/NumberFormatter$GroupingStrategy;)Landroid/icu/impl/number/Grouper;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    goto :goto_1b5

    .line 316
    :cond_1a2
    if-eqz v15, :cond_1ad

    .line 318
    sget-object v4, Landroid/icu/number/NumberFormatter$GroupingStrategy;->MIN2:Landroid/icu/number/NumberFormatter$GroupingStrategy;

    invoke-static {v4}, Landroid/icu/impl/number/Grouper;->forStrategy(Landroid/icu/number/NumberFormatter$GroupingStrategy;)Landroid/icu/impl/number/Grouper;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    goto :goto_1b5

    .line 320
    :cond_1ad
    sget-object v4, Landroid/icu/number/NumberFormatter$GroupingStrategy;->AUTO:Landroid/icu/number/NumberFormatter$GroupingStrategy;

    invoke-static {v4}, Landroid/icu/impl/number/Grouper;->forStrategy(Landroid/icu/number/NumberFormatter$GroupingStrategy;)Landroid/icu/impl/number/Grouper;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    .line 322
    :goto_1b5
    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-virtual {v4, v5, v6}, Landroid/icu/impl/number/Grouper;->withLocaleData(Landroid/icu/util/ULocale;Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;)Landroid/icu/impl/number/Grouper;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    .line 325
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->padder:Landroid/icu/impl/number/Padder;

    if-eqz v4, :cond_1c8

    .line 326
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->padder:Landroid/icu/impl/number/Padder;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->padding:Landroid/icu/impl/number/Padder;

    goto :goto_1cc

    .line 328
    :cond_1c8
    sget-object v4, Landroid/icu/impl/number/Padder;->NONE:Landroid/icu/impl/number/Padder;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->padding:Landroid/icu/impl/number/Padder;

    .line 332
    :goto_1cc
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    if-eqz v4, :cond_1d5

    .line 333
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    goto :goto_1d9

    .line 335
    :cond_1d5
    sget-object v4, Landroid/icu/number/IntegerWidth;->DEFAULT:Landroid/icu/number/IntegerWidth;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    .line 339
    :goto_1d9
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    if-eqz v4, :cond_1e2

    .line 340
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    goto :goto_1e6

    .line 342
    :cond_1e2
    sget-object v4, Landroid/icu/number/NumberFormatter$SignDisplay;->AUTO:Landroid/icu/number/NumberFormatter$SignDisplay;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    .line 346
    :goto_1e6
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->decimal:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    if-eqz v4, :cond_1ef

    .line 347
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->decimal:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->decimal:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    goto :goto_1f3

    .line 349
    :cond_1ef
    sget-object v4, Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;->AUTO:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->decimal:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    .line 353
    :goto_1f3
    iput-boolean v11, v1, Landroid/icu/impl/number/MicroProps;->useCurrency:Z

    .line 356
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->notation:Landroid/icu/number/Notation;

    instance-of v4, v4, Landroid/icu/number/ScientificNotation;

    if-eqz v4, :cond_206

    .line 357
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->notation:Landroid/icu/number/Notation;

    check-cast v4, Landroid/icu/number/ScientificNotation;

    iget-object v5, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4, v5, v10, v2}, Landroid/icu/number/ScientificNotation;->withLocaleData(Landroid/icu/text/DecimalFormatSymbols;ZLandroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v2

    goto :goto_20a

    .line 360
    :cond_206
    sget-object v4, Landroid/icu/impl/number/ConstantAffixModifier;->EMPTY:Landroid/icu/impl/number/ConstantAffixModifier;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->modInner:Landroid/icu/impl/number/Modifier;

    .line 365
    :goto_20a
    new-instance v4, Landroid/icu/impl/number/MutablePatternModifier;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Landroid/icu/impl/number/MutablePatternModifier;-><init>(Z)V

    move-object v7, v4

    .line 367
    .local v7, "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->affixProvider:Landroid/icu/impl/number/AffixPatternProvider;

    if-eqz v4, :cond_222

    if-eqz v15, :cond_21f

    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->affixProvider:Landroid/icu/impl/number/AffixPatternProvider;

    .line 369
    invoke-interface {v4}, Landroid/icu/impl/number/AffixPatternProvider;->hasCurrencySign()Z

    move-result v4

    if-ne v11, v4, :cond_222

    .line 370
    :cond_21f
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->affixProvider:Landroid/icu/impl/number/AffixPatternProvider;

    goto :goto_223

    .line 371
    :cond_222
    move-object v4, v6

    :goto_223
    nop

    .line 372
    .local v4, "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    const/4 v5, 0x0

    invoke-virtual {v7, v4, v5}, Landroid/icu/impl/number/MutablePatternModifier;->setPatternInfo(Landroid/icu/impl/number/AffixPatternProvider;Landroid/icu/text/NumberFormat$Field;)V

    .line 373
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->approximately:Ljava/lang/Boolean;

    if-eqz v5, :cond_235

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->approximately:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    move/from16 v17, v5

    goto :goto_237

    :cond_235
    const/16 v17, 0x0

    :goto_237
    move/from16 v5, v17

    .line 374
    .local v5, "approximately":Z
    move-object/from16 v33, v6

    .end local v6    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .local v33, "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    iget-object v6, v1, Landroid/icu/impl/number/MicroProps;->sign:Landroid/icu/number/NumberFormatter$SignDisplay;

    invoke-virtual {v7, v6, v14, v5}, Landroid/icu/impl/number/MutablePatternModifier;->setPatternAttributes(Landroid/icu/number/NumberFormatter$SignDisplay;ZZ)V

    .line 375
    invoke-virtual {v7}, Landroid/icu/impl/number/MutablePatternModifier;->needsPlurals()Z

    move-result v6

    if-eqz v6, :cond_254

    .line 376
    if-nez v3, :cond_24e

    .line 378
    iget-object v6, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v6}, Landroid/icu/text/PluralRules;->forLocale(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;

    move-result-object v3

    .line 380
    :cond_24e
    iget-object v6, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v7, v6, v9, v8, v3}, Landroid/icu/impl/number/MutablePatternModifier;->setSymbols(Landroid/icu/text/DecimalFormatSymbols;Landroid/icu/util/Currency;Landroid/icu/number/NumberFormatter$UnitWidth;Landroid/icu/text/PluralRules;)V

    goto :goto_25e

    .line 382
    :cond_254
    iget-object v6, v1, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    move-object/from16 v17, v3

    const/4 v3, 0x0

    .end local v3    # "rules":Landroid/icu/text/PluralRules;
    .local v17, "rules":Landroid/icu/text/PluralRules;
    invoke-virtual {v7, v6, v9, v8, v3}, Landroid/icu/impl/number/MutablePatternModifier;->setSymbols(Landroid/icu/text/DecimalFormatSymbols;Landroid/icu/util/Currency;Landroid/icu/number/NumberFormatter$UnitWidth;Landroid/icu/text/PluralRules;)V

    move-object/from16 v3, v17

    .line 384
    .end local v17    # "rules":Landroid/icu/text/PluralRules;
    .restart local v3    # "rules":Landroid/icu/text/PluralRules;
    :goto_25e
    const/4 v6, 0x0

    .line 385
    .local v6, "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    if-eqz v10, :cond_265

    .line 386
    invoke-virtual {v7}, Landroid/icu/impl/number/MutablePatternModifier;->createImmutable()Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;

    move-result-object v6

    .line 390
    :cond_265
    invoke-interface {v4}, Landroid/icu/impl/number/AffixPatternProvider;->currencyAsDecimal()Z

    move-result v17

    if-eqz v17, :cond_274

    .line 391
    move-object/from16 v34, v4

    .end local v4    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .local v34, "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    invoke-virtual {v7}, Landroid/icu/impl/number/MutablePatternModifier;->getCurrencySymbolForUnitWidth()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->currencyAsDecimal:Ljava/lang/String;

    goto :goto_276

    .line 390
    .end local v34    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .restart local v4    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    :cond_274
    move-object/from16 v34, v4

    .line 395
    .end local v4    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .restart local v34    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    :goto_276
    if-eqz v28, :cond_327

    .line 396
    const/4 v4, 0x0

    .line 397
    .local v4, "unitDisplayCase":Ljava/lang/String;
    move-object/from16 v17, v4

    .end local v4    # "unitDisplayCase":Ljava/lang/String;
    .local v17, "unitDisplayCase":Ljava/lang/String;
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->unitDisplayCase:Ljava/lang/String;

    if-eqz v4, :cond_282

    .line 398
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->unitDisplayCase:Ljava/lang/String;

    .end local v17    # "unitDisplayCase":Ljava/lang/String;
    .restart local v4    # "unitDisplayCase":Ljava/lang/String;
    goto :goto_284

    .line 397
    .end local v4    # "unitDisplayCase":Ljava/lang/String;
    .restart local v17    # "unitDisplayCase":Ljava/lang/String;
    :cond_282
    move-object/from16 v4, v17

    .line 400
    .end local v17    # "unitDisplayCase":Ljava/lang/String;
    .restart local v4    # "unitDisplayCase":Ljava/lang/String;
    :goto_284
    if-nez v3, :cond_28f

    .line 402
    move/from16 v35, v5

    .end local v5    # "approximately":Z
    .local v35, "approximately":Z
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v5}, Landroid/icu/text/PluralRules;->forLocale(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;

    move-result-object v3

    goto :goto_291

    .line 400
    .end local v35    # "approximately":Z
    .restart local v5    # "approximately":Z
    :cond_28f
    move/from16 v35, v5

    .line 404
    .end local v5    # "approximately":Z
    .restart local v35    # "approximately":Z
    :goto_291
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->rules:Landroid/icu/text/PluralRules;

    if-eqz v5, :cond_29a

    .line 405
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->rules:Landroid/icu/text/PluralRules;

    move-object/from16 v21, v5

    goto :goto_2a2

    .line 406
    :cond_29a
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v5}, Landroid/icu/text/PluralRules;->forLocale(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;

    move-result-object v5

    move-object/from16 v21, v5

    :goto_2a2
    nop

    .line 408
    .local v21, "pluralRules":Landroid/icu/text/PluralRules;
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->usage:Ljava/lang/String;

    if-eqz v5, :cond_2be

    .line 409
    nop

    .line 410
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    .line 412
    invoke-virtual {v12}, Landroid/icu/impl/number/UsagePrefsHandler;->getOutputUnits()Ljava/util/List;

    move-result-object v18

    .line 410
    move-object/from16 v17, v5

    move-object/from16 v19, v8

    move-object/from16 v20, v4

    move-object/from16 v22, v2

    invoke-static/range {v17 .. v22}, Landroid/icu/impl/number/LongNameMultiplexer;->forMeasureUnits(Landroid/icu/util/ULocale;Ljava/util/List;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameMultiplexer;

    move-result-object v2

    move-object/from16 v17, v3

    goto/16 :goto_322

    .line 417
    :cond_2be
    if-eqz v29, :cond_2d7

    .line 418
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    move-object/from16 v17, v3

    .end local v3    # "rules":Landroid/icu/text/PluralRules;
    .local v17, "rules":Landroid/icu/text/PluralRules;
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    move-object/from16 v22, v5

    move-object/from16 v23, v3

    move-object/from16 v24, v8

    move-object/from16 v25, v4

    move-object/from16 v26, v21

    move-object/from16 v27, v2

    invoke-static/range {v22 .. v27}, Landroid/icu/impl/number/MixedUnitLongNameHandler;->forMeasureUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/MixedUnitLongNameHandler;

    move-result-object v2

    goto :goto_322

    .line 426
    .end local v17    # "rules":Landroid/icu/text/PluralRules;
    .restart local v3    # "rules":Landroid/icu/text/PluralRules;
    :cond_2d7
    move-object/from16 v17, v3

    .end local v3    # "rules":Landroid/icu/text/PluralRules;
    .restart local v17    # "rules":Landroid/icu/text/PluralRules;
    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    .line 427
    .local v3, "unit":Landroid/icu/util/MeasureUnit;
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->perUnit:Landroid/icu/util/MeasureUnit;

    if-eqz v5, :cond_310

    .line 428
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->perUnit:Landroid/icu/util/MeasureUnit;

    invoke-virtual {v5}, Landroid/icu/util/MeasureUnit;->reciprocal()Landroid/icu/util/MeasureUnit;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/icu/util/MeasureUnit;->product(Landroid/icu/util/MeasureUnit;)Landroid/icu/util/MeasureUnit;

    move-result-object v3

    .line 433
    invoke-virtual {v3}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_30c

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    invoke-virtual {v5}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_302

    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->perUnit:Landroid/icu/util/MeasureUnit;

    invoke-virtual {v5}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_302

    move-object/from16 v18, v3

    goto :goto_30e

    .line 434
    :cond_302
    new-instance v5, Ljava/lang/UnsupportedOperationException;

    move-object/from16 v18, v3

    .end local v3    # "unit":Landroid/icu/util/MeasureUnit;
    .local v18, "unit":Landroid/icu/util/MeasureUnit;
    const-string v3, "perUnit() can only be used if unit and perUnit are both built-ins, or the combination is a built-in"

    invoke-direct {v5, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 433
    .end local v18    # "unit":Landroid/icu/util/MeasureUnit;
    .restart local v3    # "unit":Landroid/icu/util/MeasureUnit;
    :cond_30c
    move-object/from16 v18, v3

    .line 438
    .end local v3    # "unit":Landroid/icu/util/MeasureUnit;
    .restart local v18    # "unit":Landroid/icu/util/MeasureUnit;
    :goto_30e
    move-object/from16 v3, v18

    .end local v18    # "unit":Landroid/icu/util/MeasureUnit;
    .restart local v3    # "unit":Landroid/icu/util/MeasureUnit;
    :cond_310
    iget-object v5, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    move-object/from16 v22, v5

    move-object/from16 v23, v3

    move-object/from16 v24, v8

    move-object/from16 v25, v4

    move-object/from16 v26, v21

    move-object/from16 v27, v2

    invoke-static/range {v22 .. v27}, Landroid/icu/impl/number/LongNameHandler;->forMeasureUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;

    move-result-object v2

    .line 446
    .end local v3    # "unit":Landroid/icu/util/MeasureUnit;
    .end local v4    # "unitDisplayCase":Ljava/lang/String;
    .end local v21    # "pluralRules":Landroid/icu/text/PluralRules;
    :goto_322
    move-object/from16 v3, v17

    move-object/from16 v17, v2

    goto :goto_346

    .end local v17    # "rules":Landroid/icu/text/PluralRules;
    .end local v35    # "approximately":Z
    .local v3, "rules":Landroid/icu/text/PluralRules;
    .restart local v5    # "approximately":Z
    :cond_327
    move/from16 v35, v5

    .end local v5    # "approximately":Z
    .restart local v35    # "approximately":Z
    if-eqz v11, :cond_340

    sget-object v4, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne v8, v4, :cond_340

    .line 447
    if-nez v3, :cond_337

    .line 449
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v4}, Landroid/icu/text/PluralRules;->forLocale(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;

    move-result-object v3

    .line 451
    :cond_337
    iget-object v4, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v4, v9, v3, v2}, Landroid/icu/impl/number/LongNameHandler;->forCurrencyLongNames(Landroid/icu/util/ULocale;Landroid/icu/util/Currency;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;

    move-result-object v2

    move-object/from16 v17, v2

    goto :goto_346

    .line 454
    :cond_340
    sget-object v4, Landroid/icu/impl/number/ConstantAffixModifier;->EMPTY:Landroid/icu/impl/number/ConstantAffixModifier;

    iput-object v4, v1, Landroid/icu/impl/number/MicroProps;->modOuter:Landroid/icu/impl/number/Modifier;

    move-object/from16 v17, v2

    .line 458
    .end local v2    # "chain":Landroid/icu/impl/number/MicroPropsGenerator;
    .local v17, "chain":Landroid/icu/impl/number/MicroPropsGenerator;
    :goto_346
    if-eqz v15, :cond_38e

    .line 459
    if-nez v3, :cond_353

    .line 461
    iget-object v2, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/PluralRules;->forLocale(Landroid/icu/util/ULocale;)Landroid/icu/text/PluralRules;

    move-result-object v2

    move-object/from16 v18, v2

    .end local v3    # "rules":Landroid/icu/text/PluralRules;
    .local v2, "rules":Landroid/icu/text/PluralRules;
    goto :goto_355

    .line 459
    .end local v2    # "rules":Landroid/icu/text/PluralRules;
    .restart local v3    # "rules":Landroid/icu/text/PluralRules;
    :cond_353
    move-object/from16 v18, v3

    .line 463
    .end local v3    # "rules":Landroid/icu/text/PluralRules;
    .local v18, "rules":Landroid/icu/text/PluralRules;
    :goto_355
    iget-object v2, v0, Landroid/icu/impl/number/MacroProps;->unit:Landroid/icu/util/MeasureUnit;

    instance-of v2, v2, Landroid/icu/util/Currency;

    if-eqz v2, :cond_365

    iget-object v2, v0, Landroid/icu/impl/number/MacroProps;->unitWidth:Landroid/icu/number/NumberFormatter$UnitWidth;

    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-eq v2, v3, :cond_365

    .line 464
    sget-object v2, Landroid/icu/impl/number/CompactData$CompactType;->CURRENCY:Landroid/icu/impl/number/CompactData$CompactType;

    move-object v5, v2

    goto :goto_368

    .line 465
    :cond_365
    sget-object v2, Landroid/icu/impl/number/CompactData$CompactType;->DECIMAL:Landroid/icu/impl/number/CompactData$CompactType;

    move-object v5, v2

    :goto_368
    move/from16 v19, v35

    .line 466
    .end local v35    # "approximately":Z
    .local v5, "compactType":Landroid/icu/impl/number/CompactData$CompactType;
    .local v19, "approximately":Z
    iget-object v2, v0, Landroid/icu/impl/number/MacroProps;->notation:Landroid/icu/number/Notation;

    check-cast v2, Landroid/icu/number/CompactNotation;

    iget-object v3, v0, Landroid/icu/impl/number/MacroProps;->loc:Landroid/icu/util/ULocale;

    iget-object v4, v1, Landroid/icu/impl/number/MicroProps;->nsName:Ljava/lang/String;

    move-object/from16 v20, v34

    .end local v34    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .local v20, "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    move-object v0, v6

    move-object/from16 v21, v33

    .end local v6    # "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .end local v33    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .local v0, "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .local v21, "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    move-object/from16 v6, v18

    move-object/from16 v23, v7

    move-object/from16 v22, v31

    .end local v7    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .end local v31    # "ns":Landroid/icu/text/NumberingSystem;
    .local v22, "ns":Landroid/icu/text/NumberingSystem;
    .local v23, "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    move-object/from16 v24, v8

    .end local v8    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .local v24, "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    move/from16 v8, p2

    move-object/from16 v25, v9

    .end local v9    # "currency":Landroid/icu/util/Currency;
    .local v25, "currency":Landroid/icu/util/Currency;
    move-object/from16 v9, v17

    invoke-virtual/range {v2 .. v9}, Landroid/icu/number/CompactNotation;->withLocaleData(Landroid/icu/util/ULocale;Ljava/lang/String;Landroid/icu/impl/number/CompactData$CompactType;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MutablePatternModifier;ZLandroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v17

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    goto :goto_39f

    .line 458
    .end local v0    # "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .end local v5    # "compactType":Landroid/icu/impl/number/CompactData$CompactType;
    .end local v18    # "rules":Landroid/icu/text/PluralRules;
    .end local v19    # "approximately":Z
    .end local v20    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .end local v21    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .end local v22    # "ns":Landroid/icu/text/NumberingSystem;
    .end local v23    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .end local v24    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .end local v25    # "currency":Landroid/icu/util/Currency;
    .restart local v3    # "rules":Landroid/icu/text/PluralRules;
    .restart local v6    # "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .restart local v7    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .restart local v8    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .restart local v9    # "currency":Landroid/icu/util/Currency;
    .restart local v31    # "ns":Landroid/icu/text/NumberingSystem;
    .restart local v33    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .restart local v34    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .restart local v35    # "approximately":Z
    :cond_38e
    move-object v0, v6

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v25, v9

    move-object/from16 v22, v31

    move-object/from16 v21, v33

    move-object/from16 v20, v34

    move/from16 v19, v35

    .end local v6    # "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .end local v7    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .end local v8    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .end local v9    # "currency":Landroid/icu/util/Currency;
    .end local v31    # "ns":Landroid/icu/text/NumberingSystem;
    .end local v33    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .end local v34    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .end local v35    # "approximately":Z
    .restart local v0    # "immPatternMod":Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;
    .restart local v19    # "approximately":Z
    .restart local v20    # "affixProvider":Landroid/icu/impl/number/AffixPatternProvider;
    .restart local v21    # "patternInfo":Landroid/icu/impl/number/PatternStringParser$ParsedPatternInfo;
    .restart local v22    # "ns":Landroid/icu/text/NumberingSystem;
    .restart local v23    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .restart local v24    # "unitWidth":Landroid/icu/number/NumberFormatter$UnitWidth;
    .restart local v25    # "currency":Landroid/icu/util/Currency;
    move-object/from16 v2, v17

    .line 476
    .end local v17    # "chain":Landroid/icu/impl/number/MicroPropsGenerator;
    .local v2, "chain":Landroid/icu/impl/number/MicroPropsGenerator;
    :goto_39f
    if-eqz v10, :cond_3a8

    .line 477
    invoke-virtual {v0, v2}, Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;->addToChain(Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/MutablePatternModifier$ImmutablePatternModifier;

    move-result-object v2

    move-object/from16 v4, v23

    goto :goto_3ae

    .line 479
    :cond_3a8
    move-object/from16 v4, v23

    .end local v23    # "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    .local v4, "patternMod":Landroid/icu/impl/number/MutablePatternModifier;
    invoke-virtual {v4, v2}, Landroid/icu/impl/number/MutablePatternModifier;->addToChain(Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v2

    .line 482
    :goto_3ae
    return-object v2
.end method

.method private static blacklist preProcessUnsafe(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;
    .registers 6
    .param p0, "macros"    # Landroid/icu/impl/number/MacroProps;
    .param p1, "inValue"    # Landroid/icu/impl/number/DecimalQuantity;

    .line 119
    new-instance v0, Landroid/icu/impl/number/MicroProps;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/number/MicroProps;-><init>(Z)V

    .line 120
    .local v0, "micros":Landroid/icu/impl/number/MicroProps;
    invoke-static {p0, v0, v1}, Landroid/icu/number/NumberFormatterImpl;->macrosToMicroGenerator(Landroid/icu/impl/number/MacroProps;Landroid/icu/impl/number/MicroProps;Z)Landroid/icu/impl/number/MicroPropsGenerator;

    move-result-object v1

    .line 121
    .local v1, "microPropsGenerator":Landroid/icu/impl/number/MicroPropsGenerator;
    invoke-interface {v1, p1}, Landroid/icu/impl/number/MicroPropsGenerator;->processQuantity(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v0

    .line 122
    iget-object v2, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v2, v2, Landroid/icu/number/IntegerWidth;->maxInt:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1d

    .line 123
    iget-object v2, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v2, v2, Landroid/icu/number/IntegerWidth;->minInt:I

    invoke-interface {p1, v2}, Landroid/icu/impl/number/DecimalQuantity;->setMinInteger(I)V

    goto :goto_2b

    .line 125
    :cond_1d
    iget-object v2, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v2, v2, Landroid/icu/number/IntegerWidth;->minInt:I

    invoke-interface {p1, v2}, Landroid/icu/impl/number/DecimalQuantity;->setMinInteger(I)V

    .line 126
    iget-object v2, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v2, v2, Landroid/icu/number/IntegerWidth;->maxInt:I

    invoke-interface {p1, v2}, Landroid/icu/impl/number/DecimalQuantity;->applyMaxInteger(I)V

    .line 128
    :goto_2b
    return-object v0
.end method

.method private static blacklist unitIsBaseUnit(Landroid/icu/util/MeasureUnit;)Z
    .registers 2
    .param p0, "unit"    # Landroid/icu/util/MeasureUnit;

    .line 160
    if-nez p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static blacklist unitIsCurrency(Landroid/icu/util/MeasureUnit;)Z
    .registers 3
    .param p0, "unit"    # Landroid/icu/util/MeasureUnit;

    .line 156
    if-eqz p0, :cond_10

    const-string v0, "currency"

    invoke-virtual {p0}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static blacklist unitIsPercent(Landroid/icu/util/MeasureUnit;)Z
    .registers 3
    .param p0, "unit"    # Landroid/icu/util/MeasureUnit;

    .line 164
    if-eqz p0, :cond_10

    const-string v0, "percent"

    invoke-virtual {p0}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static blacklist unitIsPermille(Landroid/icu/util/MeasureUnit;)Z
    .registers 3
    .param p0, "unit"    # Landroid/icu/util/MeasureUnit;

    .line 168
    if-eqz p0, :cond_10

    const-string v0, "permille"

    invoke-virtual {p0}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist writeAffixes(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/FormattedStringBuilder;II)I
    .registers 12
    .param p0, "micros"    # Landroid/icu/impl/number/MicroProps;
    .param p1, "string"    # Landroid/icu/impl/FormattedStringBuilder;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .line 496
    iget-object v0, p0, Landroid/icu/impl/number/MicroProps;->modInner:Landroid/icu/impl/number/Modifier;

    invoke-interface {v0, p1, p2, p3}, Landroid/icu/impl/number/Modifier;->apply(Landroid/icu/impl/FormattedStringBuilder;II)I

    move-result v0

    .line 497
    .local v0, "length":I
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->padding:Landroid/icu/impl/number/Padder;

    invoke-virtual {v1}, Landroid/icu/impl/number/Padder;->isValid()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 498
    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->padding:Landroid/icu/impl/number/Padder;

    iget-object v3, p0, Landroid/icu/impl/number/MicroProps;->modMiddle:Landroid/icu/impl/number/Modifier;

    iget-object v4, p0, Landroid/icu/impl/number/MicroProps;->modOuter:Landroid/icu/impl/number/Modifier;

    add-int v7, p3, v0

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v7}, Landroid/icu/impl/number/Padder;->padAndApply(Landroid/icu/impl/number/Modifier;Landroid/icu/impl/number/Modifier;Landroid/icu/impl/FormattedStringBuilder;II)I

    goto :goto_2e

    .line 500
    :cond_1c
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->modMiddle:Landroid/icu/impl/number/Modifier;

    add-int v2, p3, v0

    invoke-interface {v1, p1, p2, v2}, Landroid/icu/impl/number/Modifier;->apply(Landroid/icu/impl/FormattedStringBuilder;II)I

    move-result v1

    add-int/2addr v0, v1

    .line 501
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->modOuter:Landroid/icu/impl/number/Modifier;

    add-int v2, p3, v0

    invoke-interface {v1, p1, p2, v2}, Landroid/icu/impl/number/Modifier;->apply(Landroid/icu/impl/FormattedStringBuilder;II)I

    move-result v1

    add-int/2addr v0, v1

    .line 503
    :goto_2e
    return v0
.end method

.method private static blacklist writeFractionDigits(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I
    .registers 11
    .param p0, "micros"    # Landroid/icu/impl/number/MicroProps;
    .param p1, "quantity"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "string"    # Landroid/icu/impl/FormattedStringBuilder;
    .param p3, "index"    # I

    .line 605
    const/4 v0, 0x0

    .line 606
    .local v0, "length":I
    invoke-interface {p1}, Landroid/icu/impl/number/DecimalQuantity;->getLowerDisplayMagnitude()I

    move-result v1

    neg-int v1, v1

    .line 607
    .local v1, "fractionCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_7
    if-ge v2, v1, :cond_3e

    .line 609
    neg-int v3, v2

    add-int/lit8 v3, v3, -0x1

    invoke-interface {p1, v3}, Landroid/icu/impl/number/DecimalQuantity;->getDigit(I)B

    move-result v3

    .line 610
    .local v3, "nextDigit":B
    iget-object v4, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2a

    .line 611
    add-int v4, v0, p3

    iget-object v5, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v5

    add-int/2addr v5, v3

    sget-object v6, Landroid/icu/text/NumberFormat$Field;->FRACTION:Landroid/icu/text/NumberFormat$Field;

    invoke-virtual {p2, v4, v5, v6}, Landroid/icu/impl/FormattedStringBuilder;->insertCodePoint(IILjava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    goto :goto_3b

    .line 614
    :cond_2a
    add-int v4, v0, p3

    iget-object v5, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v5}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v3

    sget-object v6, Landroid/icu/text/NumberFormat$Field;->FRACTION:Landroid/icu/text/NumberFormat$Field;

    invoke-virtual {p2, v4, v5, v6}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    .line 607
    .end local v3    # "nextDigit":B
    :goto_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 618
    .end local v2    # "i":I
    :cond_3e
    return v0
.end method

.method private static blacklist writeIntegerDigits(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I
    .registers 10
    .param p0, "micros"    # Landroid/icu/impl/number/MicroProps;
    .param p1, "quantity"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "string"    # Landroid/icu/impl/FormattedStringBuilder;
    .param p3, "index"    # I

    .line 574
    const/4 v0, 0x0

    .line 575
    .local v0, "length":I
    invoke-interface {p1}, Landroid/icu/impl/number/DecimalQuantity;->getUpperDisplayMagnitude()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 576
    .local v1, "integerCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    if-ge v2, v1, :cond_59

    .line 578
    iget-object v3, p0, Landroid/icu/impl/number/MicroProps;->grouping:Landroid/icu/impl/number/Grouper;

    invoke-virtual {v3, v2, p1}, Landroid/icu/impl/number/Grouper;->groupAtPosition(ILandroid/icu/impl/number/DecimalQuantity;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 579
    nop

    .line 580
    iget-boolean v3, p0, Landroid/icu/impl/number/MicroProps;->useCurrency:Z

    if-eqz v3, :cond_1e

    iget-object v3, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Landroid/icu/text/DecimalFormatSymbols;->getMonetaryGroupingSeparatorString()Ljava/lang/String;

    move-result-object v3

    goto :goto_24

    .line 581
    :cond_1e
    iget-object v3, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v3}, Landroid/icu/text/DecimalFormatSymbols;->getGroupingSeparatorString()Ljava/lang/String;

    move-result-object v3

    :goto_24
    sget-object v4, Landroid/icu/text/NumberFormat$Field;->GROUPING_SEPARATOR:Landroid/icu/text/NumberFormat$Field;

    .line 579
    invoke-virtual {p2, p3, v3, v4}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v0, v3

    .line 586
    :cond_2b
    invoke-interface {p1, v2}, Landroid/icu/impl/number/DecimalQuantity;->getDigit(I)B

    move-result v3

    .line 587
    .local v3, "nextDigit":B
    iget-object v4, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v4}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_47

    .line 588
    iget-object v4, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 589
    invoke-virtual {v4}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v4

    add-int/2addr v4, v3

    sget-object v5, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    .line 588
    invoke-virtual {p2, p3, v4, v5}, Landroid/icu/impl/FormattedStringBuilder;->insertCodePoint(IILjava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    goto :goto_56

    .line 592
    :cond_47
    iget-object v4, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 593
    invoke-virtual {v4}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v3

    sget-object v5, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    .line 592
    invoke-virtual {p2, p3, v4, v5}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    .line 576
    .end local v3    # "nextDigit":B
    :goto_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 597
    .end local v2    # "i":I
    :cond_59
    return v0
.end method

.method public static blacklist writeNumber(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I
    .registers 8
    .param p0, "micros"    # Landroid/icu/impl/number/MicroProps;
    .param p1, "quantity"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "string"    # Landroid/icu/impl/FormattedStringBuilder;
    .param p3, "index"    # I

    .line 515
    const/4 v0, 0x0

    .line 516
    .local v0, "length":I
    invoke-interface {p1}, Landroid/icu/impl/number/DecimalQuantity;->isInfinite()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 517
    add-int v1, v0, p3

    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Landroid/icu/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    invoke-virtual {p2, v1, v2, v3}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    goto/16 :goto_a5

    .line 519
    :cond_18
    invoke-interface {p1}, Landroid/icu/impl/number/DecimalQuantity;->isNaN()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 520
    add-int v1, v0, p3

    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v2}, Landroid/icu/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    invoke-virtual {p2, v1, v2, v3}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    goto/16 :goto_a5

    .line 524
    :cond_2f
    add-int v1, v0, p3

    invoke-static {p0, p1, p2, v1}, Landroid/icu/number/NumberFormatterImpl;->writeIntegerDigits(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I

    move-result v1

    add-int/2addr v0, v1

    .line 527
    invoke-interface {p1}, Landroid/icu/impl/number/DecimalQuantity;->getLowerDisplayMagnitude()I

    move-result v1

    if-ltz v1, :cond_42

    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->decimal:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    sget-object v2, Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;->ALWAYS:Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;

    if-ne v1, v2, :cond_75

    .line 529
    :cond_42
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->currencyAsDecimal:Ljava/lang/String;

    if-eqz v1, :cond_52

    .line 532
    add-int v1, v0, p3

    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->currencyAsDecimal:Ljava/lang/String;

    sget-object v3, Landroid/icu/text/NumberFormat$Field;->CURRENCY:Landroid/icu/text/NumberFormat$Field;

    invoke-virtual {p2, v1, v2, v3}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_75

    .line 536
    :cond_52
    iget-boolean v1, p0, Landroid/icu/impl/number/MicroProps;->useCurrency:Z

    if-eqz v1, :cond_66

    .line 537
    add-int v1, v0, p3

    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 539
    invoke-virtual {v2}, Landroid/icu/text/DecimalFormatSymbols;->getMonetaryDecimalSeparatorString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/icu/text/NumberFormat$Field;->DECIMAL_SEPARATOR:Landroid/icu/text/NumberFormat$Field;

    .line 537
    invoke-virtual {p2, v1, v2, v3}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_75

    .line 542
    :cond_66
    add-int v1, v0, p3

    iget-object v2, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 544
    invoke-virtual {v2}, Landroid/icu/text/DecimalFormatSymbols;->getDecimalSeparatorString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/icu/text/NumberFormat$Field;->DECIMAL_SEPARATOR:Landroid/icu/text/NumberFormat$Field;

    .line 542
    invoke-virtual {p2, v1, v2, v3}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    .line 550
    :cond_75
    :goto_75
    add-int v1, v0, p3

    invoke-static {p0, p1, p2, v1}, Landroid/icu/number/NumberFormatterImpl;->writeFractionDigits(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I

    move-result v1

    add-int/2addr v0, v1

    .line 552
    if-nez v0, :cond_a5

    .line 554
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_95

    .line 555
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 556
    invoke-virtual {v1}, Landroid/icu/text/DecimalFormatSymbols;->getCodePointZero()I

    move-result v1

    sget-object v2, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    .line 555
    invoke-virtual {p2, p3, v1, v2}, Landroid/icu/impl/FormattedStringBuilder;->insertCodePoint(IILjava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_a5

    .line 559
    :cond_95
    iget-object v1, p0, Landroid/icu/impl/number/MicroProps;->symbols:Landroid/icu/text/DecimalFormatSymbols;

    .line 560
    invoke-virtual {v1}, Landroid/icu/text/DecimalFormatSymbols;->getDigitStringsLocal()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    sget-object v2, Landroid/icu/text/NumberFormat$Field;->INTEGER:Landroid/icu/text/NumberFormat$Field;

    .line 559
    invoke-virtual {p2, p3, v1, v2}, Landroid/icu/impl/FormattedStringBuilder;->insert(ILjava/lang/CharSequence;Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    .line 566
    :cond_a5
    :goto_a5
    return v0
.end method


# virtual methods
.method public blacklist format(Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;)Landroid/icu/impl/number/MicroProps;
    .registers 6
    .param p1, "inValue"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "outString"    # Landroid/icu/impl/FormattedStringBuilder;

    .line 98
    invoke-virtual {p0, p1}, Landroid/icu/number/NumberFormatterImpl;->preProcess(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v0

    .line 99
    .local v0, "result":Landroid/icu/impl/number/MicroProps;
    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Landroid/icu/number/NumberFormatterImpl;->writeNumber(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/FormattedStringBuilder;I)I

    move-result v2

    .line 100
    .local v2, "length":I
    invoke-static {v0, p2, v1, v2}, Landroid/icu/number/NumberFormatterImpl;->writeAffixes(Landroid/icu/impl/number/MicroProps;Landroid/icu/impl/FormattedStringBuilder;II)I

    .line 101
    return-object v0
.end method

.method public blacklist getPrefixSuffix(BLandroid/icu/impl/StandardPlural;Landroid/icu/impl/FormattedStringBuilder;)I
    .registers 5
    .param p1, "signum"    # B
    .param p2, "plural"    # Landroid/icu/impl/StandardPlural;
    .param p3, "output"    # Landroid/icu/impl/FormattedStringBuilder;

    .line 132
    iget-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->microPropsGenerator:Landroid/icu/impl/number/MicroPropsGenerator;

    invoke-static {v0, p1, p3}, Landroid/icu/number/NumberFormatterImpl;->getPrefixSuffixImpl(Landroid/icu/impl/number/MicroPropsGenerator;BLandroid/icu/impl/FormattedStringBuilder;)I

    move-result v0

    return v0
.end method

.method public blacklist getRawMicroProps()Landroid/icu/impl/number/MicroProps;
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->micros:Landroid/icu/impl/number/MicroProps;

    return-object v0
.end method

.method public blacklist preProcess(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;
    .registers 5
    .param p1, "inValue"    # Landroid/icu/impl/number/DecimalQuantity;

    .line 108
    iget-object v0, p0, Landroid/icu/number/NumberFormatterImpl;->microPropsGenerator:Landroid/icu/impl/number/MicroPropsGenerator;

    invoke-interface {v0, p1}, Landroid/icu/impl/number/MicroPropsGenerator;->processQuantity(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v0

    .line 109
    .local v0, "micros":Landroid/icu/impl/number/MicroProps;
    iget-object v1, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v1, v1, Landroid/icu/number/IntegerWidth;->maxInt:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_15

    .line 110
    iget-object v1, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v1, v1, Landroid/icu/number/IntegerWidth;->minInt:I

    invoke-interface {p1, v1}, Landroid/icu/impl/number/DecimalQuantity;->setMinInteger(I)V

    goto :goto_23

    .line 112
    :cond_15
    iget-object v1, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v1, v1, Landroid/icu/number/IntegerWidth;->minInt:I

    invoke-interface {p1, v1}, Landroid/icu/impl/number/DecimalQuantity;->setMinInteger(I)V

    .line 113
    iget-object v1, v0, Landroid/icu/impl/number/MicroProps;->integerWidth:Landroid/icu/number/IntegerWidth;

    iget v1, v1, Landroid/icu/number/IntegerWidth;->maxInt:I

    invoke-interface {p1, v1}, Landroid/icu/impl/number/DecimalQuantity;->applyMaxInteger(I)V

    .line 115
    :goto_23
    return-object v0
.end method
