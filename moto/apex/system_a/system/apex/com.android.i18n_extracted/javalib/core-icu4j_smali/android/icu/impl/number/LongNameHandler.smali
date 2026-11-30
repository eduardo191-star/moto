.class public Landroid/icu/impl/number/LongNameHandler;
.super Ljava/lang/Object;
.source "LongNameHandler.java"

# interfaces
.implements Landroid/icu/impl/number/MicroPropsGenerator;
.implements Landroid/icu/impl/number/ModifierStore;
.implements Landroid/icu/impl/number/LongNameMultiplexer$ParentlessMicroPropsGenerator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;,
        Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;,
        Landroid/icu/impl/number/LongNameHandler$InflectedPluralSink;,
        Landroid/icu/impl/number/LongNameHandler$PluralTableSink;,
        Landroid/icu/impl/number/LongNameHandler$AliasSink;,
        Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field static final blacklist ARRAY_LENGTH:I

.field private static final blacklist DNAM_INDEX:I

.field private static final blacklist GENDER_INDEX:I

.field private static final blacklist PER_INDEX:I

.field private static blacklist i:I


# instance fields
.field private blacklist gender:Ljava/lang/String;

.field private final blacklist modifiers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/icu/impl/StandardPlural;",
            "Landroid/icu/impl/number/SimpleModifier;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist parent:Landroid/icu/impl/number/MicroPropsGenerator;

.field private final blacklist rules:Landroid/icu/text/PluralRules;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smgetIndex(Ljava/lang/String;)I
    .registers 1

    invoke-static {p0}, Landroid/icu/impl/number/LongNameHandler;->getIndex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 37
    nop

    .line 40
    const/4 v0, 0x0

    sput v0, Landroid/icu/impl/number/LongNameHandler;->i:I

    .line 41
    sget v0, Landroid/icu/impl/StandardPlural;->COUNT:I

    sget v1, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/2addr v0, v1

    sput v0, Landroid/icu/impl/number/LongNameHandler;->DNAM_INDEX:I

    .line 42
    sget v0, Landroid/icu/impl/StandardPlural;->COUNT:I

    sget v1, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/2addr v0, v1

    sput v0, Landroid/icu/impl/number/LongNameHandler;->PER_INDEX:I

    .line 43
    sget v0, Landroid/icu/impl/StandardPlural;->COUNT:I

    sget v1, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/2addr v0, v1

    sput v0, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    .line 44
    sget v0, Landroid/icu/impl/StandardPlural;->COUNT:I

    sget v1, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/icu/impl/number/LongNameHandler;->i:I

    add-int/2addr v0, v1

    sput v0, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/Map;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)V
    .registers 5
    .param p2, "rules"    # Landroid/icu/text/PluralRules;
    .param p3, "parent"    # Landroid/icu/impl/number/MicroPropsGenerator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/icu/impl/StandardPlural;",
            "Landroid/icu/impl/number/SimpleModifier;",
            ">;",
            "Landroid/icu/text/PluralRules;",
            "Landroid/icu/impl/number/MicroPropsGenerator;",
            ")V"
        }
    .end annotation

    .line 762
    .local p1, "modifiers":Ljava/util/Map;, "Ljava/util/Map<Landroid/icu/impl/StandardPlural;Landroid/icu/impl/number/SimpleModifier;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 757
    const-string v0, ""

    iput-object v0, p0, Landroid/icu/impl/number/LongNameHandler;->gender:Ljava/lang/String;

    .line 763
    iput-object p1, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    .line 764
    iput-object p2, p0, Landroid/icu/impl/number/LongNameHandler;->rules:Landroid/icu/text/PluralRules;

    .line 765
    iput-object p3, p0, Landroid/icu/impl/number/LongNameHandler;->parent:Landroid/icu/impl/number/MicroPropsGenerator;

    .line 766
    return-void
.end method

.method private static blacklist calculateGenderForUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;
    .registers 13
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;

    .line 661
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getCopyOfMeasureUnitImpl()Landroid/icu/impl/units/MeasureUnitImpl;

    move-result-object v0

    .line 662
    .local v0, "mui":Landroid/icu/impl/units/MeasureUnitImpl;
    invoke-virtual {v0}, Landroid/icu/impl/units/MeasureUnitImpl;->getSingleUnits()Ljava/util/ArrayList;

    move-result-object v1

    .line 663
    .local v1, "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    const/4 v2, 0x0

    .line 664
    .local v2, "singleUnitIndex":I
    invoke-virtual {v0}, Landroid/icu/impl/units/MeasureUnitImpl;->getComplexity()Landroid/icu/util/MeasureUnit$Complexity;

    move-result-object v3

    sget-object v4, Landroid/icu/util/MeasureUnit$Complexity;->COMPOUND:Landroid/icu/util/MeasureUnit$Complexity;

    const-string v5, "gender"

    const/4 v6, 0x1

    if-ne v3, v4, :cond_7f

    .line 665
    const/4 v3, 0x0

    .line 667
    .local v3, "startSlice":I
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v6

    .line 668
    .local v4, "endSlice":I
    nop

    .line 669
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/icu/impl/units/SingleUnitImpl;

    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v7

    const/4 v8, 0x0

    if-gez v7, :cond_62

    .line 671
    const-string v7, "per"

    invoke-static {p0, v5, v7}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 672
    .local v7, "perRule":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v9, v6, :cond_35

    .line 674
    return-object v7

    .line 676
    :cond_35
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x31

    if-ne v9, v10, :cond_4c

    .line 678
    :goto_3d
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/icu/impl/units/SingleUnitImpl;

    invoke-virtual {v9}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v9

    if-ltz v9, :cond_62

    .line 679
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 683
    :cond_4c
    :goto_4c
    if-ltz v4, :cond_5d

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/icu/impl/units/SingleUnitImpl;

    invoke-virtual {v9}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v9

    if-gez v9, :cond_5d

    .line 684
    add-int/lit8 v4, v4, -0x1

    goto :goto_4c

    .line 686
    :cond_5d
    if-gez v4, :cond_62

    .line 690
    const-string v5, ""

    return-object v5

    .line 694
    .end local v7    # "perRule":Ljava/lang/String;
    :cond_62
    if-le v4, v3, :cond_7c

    .line 696
    const-string v7, "times"

    invoke-static {p0, v5, v7}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 697
    .local v7, "timesRule":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v9, v6, :cond_71

    .line 699
    return-object v7

    .line 701
    :cond_71
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x30

    if-ne v8, v9, :cond_7b

    .line 702
    move v4, v3

    goto :goto_7c

    .line 705
    :cond_7b
    move v3, v4

    .line 708
    .end local v7    # "timesRule":Ljava/lang/String;
    :cond_7c
    :goto_7c
    nop

    .line 709
    move v2, v3

    .line 710
    .end local v3    # "startSlice":I
    .end local v4    # "endSlice":I
    goto :goto_89

    :cond_7f
    invoke-virtual {v0}, Landroid/icu/impl/units/MeasureUnitImpl;->getComplexity()Landroid/icu/util/MeasureUnit$Complexity;

    move-result-object v3

    sget-object v4, Landroid/icu/util/MeasureUnit$Complexity;->MIXED:Landroid/icu/util/MeasureUnit$Complexity;

    if-eq v3, v4, :cond_ca

    .line 713
    nop

    .line 714
    nop

    .line 718
    :goto_89
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/units/SingleUnitImpl;

    .line 720
    .local v3, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    invoke-virtual {v3}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-eq v4, v6, :cond_a6

    .line 721
    const-string v4, "power"

    invoke-static {p0, v5, v4}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 722
    .local v4, "powerRule":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v7, v6, :cond_a6

    .line 724
    return-object v4

    .line 729
    .end local v4    # "powerRule":Ljava/lang/String;
    :cond_a6
    invoke-virtual {v3}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-eq v4, v6, :cond_bd

    .line 730
    const-string v4, "prefix"

    invoke-static {p0, v5, v4}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 731
    .local v4, "prefixRule":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v5, v6, :cond_bd

    .line 733
    return-object v4

    .line 738
    .end local v4    # "prefixRule":Ljava/lang/String;
    :cond_bd
    invoke-virtual {v3}, Landroid/icu/impl/units/SingleUnitImpl;->getSimpleUnitID()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/icu/util/MeasureUnit;->forIdentifier(Ljava/lang/String;)Landroid/icu/util/MeasureUnit;

    move-result-object v4

    invoke-static {p0, v4}, Landroid/icu/impl/number/LongNameHandler;->getGenderForBuiltin(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 711
    .end local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    :cond_ca
    new-instance v3, Landroid/icu/util/ICUException;

    const-string v4, "calculateGenderForUnit does not support MIXED units"

    invoke-direct {v3, v4}, Landroid/icu/util/ICUException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static blacklist extractCorePattern(Ljava/lang/String;)Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;
    .registers 6
    .param p0, "pattern"    # Ljava/lang/String;

    .line 93
    new-instance v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;-><init>(Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult-IA;)V

    .line 94
    .local v0, "result":Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;
    const/4 v1, 0x0

    iput-char v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->joinerChar:C

    .line 95
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 96
    .local v2, "len":I
    const-string v3, "{0}"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 97
    sget-object v1, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->BEGINNING:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    .line 98
    const/4 v1, 0x3

    if-le v2, v1, :cond_34

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 99
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iput-char v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->joinerChar:C

    .line 100
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    goto :goto_80

    .line 102
    :cond_34
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    goto :goto_80

    .line 104
    :cond_3b
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 105
    sget-object v3, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->END:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    iput-object v3, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    .line 106
    add-int/lit8 v3, v2, -0x4

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v3

    if-eqz v3, :cond_62

    .line 107
    add-int/lit8 v3, v2, -0x4

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    .line 108
    add-int/lit8 v1, v2, -0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iput-char v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->joinerChar:C

    goto :goto_80

    .line 110
    :cond_62
    add-int/lit8 v3, v2, -0x3

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    goto :goto_80

    .line 112
    :cond_6b
    const/4 v1, 0x1

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_7a

    .line 113
    sget-object v1, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->NONE:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    .line 114
    iput-object p0, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    goto :goto_80

    .line 116
    :cond_7a
    sget-object v1, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->MIDDLE:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    iput-object v1, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    .line 117
    iput-object p0, v0, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    .line 119
    :goto_80
    return-object v0
.end method

.method private static blacklist forArbitraryUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;
    .registers 26
    .param p0, "loc"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;
    .param p3, "unitDisplayCase"    # Ljava/lang/String;
    .param p4, "rules"    # Landroid/icu/text/PluralRules;
    .param p5, "parent"    # Landroid/icu/impl/number/MicroPropsGenerator;

    .line 845
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p1 .. p1}, Landroid/icu/util/MeasureUnit;->getCopyOfMeasureUnitImpl()Landroid/icu/impl/units/MeasureUnitImpl;

    move-result-object v3

    .line 846
    .local v3, "fullUnit":Landroid/icu/impl/units/MeasureUnitImpl;
    const/4 v4, 0x0

    .line 847
    .end local p1    # "unit":Landroid/icu/util/MeasureUnit;
    .local v4, "unit":Landroid/icu/util/MeasureUnit;
    const/4 v5, 0x0

    .line 850
    .local v5, "perUnit":Landroid/icu/util/MeasureUnit;
    invoke-virtual {v3}, Landroid/icu/impl/units/MeasureUnitImpl;->getSingleUnits()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_14
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/icu/impl/units/SingleUnitImpl;

    .line 851
    .local v7, "subUnit":Landroid/icu/impl/units/SingleUnitImpl;
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v8

    if-lez v8, :cond_36

    .line 852
    if-nez v4, :cond_2d

    .line 853
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->build()Landroid/icu/util/MeasureUnit;

    move-result-object v4

    goto :goto_4e

    .line 855
    :cond_2d
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->build()Landroid/icu/util/MeasureUnit;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/icu/util/MeasureUnit;->product(Landroid/icu/util/MeasureUnit;)Landroid/icu/util/MeasureUnit;

    move-result-object v4

    goto :goto_4e

    .line 859
    :cond_36
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v8

    mul-int/lit8 v8, v8, -0x1

    invoke-virtual {v7, v8}, Landroid/icu/impl/units/SingleUnitImpl;->setDimensionality(I)V

    .line 860
    if-nez v5, :cond_46

    .line 861
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->build()Landroid/icu/util/MeasureUnit;

    move-result-object v5

    goto :goto_4e

    .line 863
    :cond_46
    invoke-virtual {v7}, Landroid/icu/impl/units/SingleUnitImpl;->build()Landroid/icu/util/MeasureUnit;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/icu/util/MeasureUnit;->product(Landroid/icu/util/MeasureUnit;)Landroid/icu/util/MeasureUnit;

    move-result-object v5

    .line 866
    .end local v7    # "subUnit":Landroid/icu/impl/units/SingleUnitImpl;
    :goto_4e
    goto :goto_14

    .line 867
    :cond_4f
    const/4 v6, 0x0

    if-nez v4, :cond_54

    move-object v7, v6

    goto :goto_58

    :cond_54
    invoke-virtual {v4}, Landroid/icu/util/MeasureUnit;->getCopyOfMeasureUnitImpl()Landroid/icu/impl/units/MeasureUnitImpl;

    move-result-object v7

    .line 868
    .local v7, "unitImpl":Landroid/icu/impl/units/MeasureUnitImpl;
    :goto_58
    if-nez v5, :cond_5b

    goto :goto_5f

    :cond_5b
    invoke-virtual {v5}, Landroid/icu/util/MeasureUnit;->getCopyOfMeasureUnitImpl()Landroid/icu/impl/units/MeasureUnitImpl;

    move-result-object v6

    .line 875
    .local v6, "perUnitImpl":Landroid/icu/impl/units/MeasureUnitImpl;
    :goto_5f
    new-instance v8, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;

    const-string v9, "case"

    const-string v10, "per"

    invoke-direct {v8, v0, v9, v10}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;-><init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    .line 878
    .local v8, "derivedPerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    sget v9, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v9, v9, [Ljava/lang/String;

    .line 879
    .local v9, "numeratorUnitData":[Ljava/lang/String;
    invoke-virtual {v8, v2}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v0, v1, v11, v9}, Landroid/icu/impl/number/LongNameHandler;->processPatternTimes(Landroid/icu/impl/units/MeasureUnitImpl;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 883
    sget v11, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v11, v11, [Ljava/lang/String;

    .line 884
    .local v11, "denominatorUnitData":[Ljava/lang/String;
    invoke-virtual {v8, v2}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v0, v1, v12, v11}, Landroid/icu/impl/number/LongNameHandler;->processPatternTimes(Landroid/icu/impl/units/MeasureUnitImpl;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 901
    const/4 v12, 0x0

    .line 902
    .local v12, "perUnitPattern":Ljava/lang/String;
    sget v13, Landroid/icu/impl/number/LongNameHandler;->PER_INDEX:I

    aget-object v13, v11, v13

    if-eqz v13, :cond_8c

    .line 904
    sget v13, Landroid/icu/impl/number/LongNameHandler;->PER_INDEX:I

    aget-object v12, v11, v13

    move-object/from16 v16, v3

    goto :goto_c1

    .line 906
    :cond_8c
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 909
    .local v13, "sb":Ljava/lang/StringBuilder;
    invoke-static {v10, v0, v1}, Landroid/icu/impl/number/LongNameHandler;->getCompoundValue(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;)Ljava/lang/String;

    move-result-object v14

    .line 912
    .local v14, "rawPerUnitFormat":Ljava/lang/String;
    nop

    .line 913
    const/4 v15, 0x2

    invoke-static {v14, v13, v15, v15}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v1

    .line 917
    .local v1, "perPatternFormatter":Ljava/lang/String;
    sget-object v15, Landroid/icu/impl/StandardPlural;->ONE:Landroid/icu/impl/StandardPlural;

    invoke-static {v11, v15}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v15

    .line 919
    .local v15, "rawDenominatorFormat":Ljava/lang/String;
    nop

    .line 920
    const/4 v2, 0x0

    move-object/from16 v16, v3

    .end local v3    # "fullUnit":Landroid/icu/impl/units/MeasureUnitImpl;
    .local v16, "fullUnit":Landroid/icu/impl/units/MeasureUnitImpl;
    const/4 v3, 0x1

    invoke-static {v15, v13, v2, v3}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v17

    .line 921
    .local v17, "denominatorFormatter":Ljava/lang/String;
    nop

    .line 922
    invoke-static/range {v17 .. v17}, Landroid/icu/impl/SimpleFormatterImpl;->getTextWithNoArguments(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 921
    invoke-static/range {v18 .. v18}, Landroid/icu/impl/PatternProps;->trimSpaceChar(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 930
    .local v18, "denominatorString":Ljava/lang/String;
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/CharSequence;

    const-string v19, "{0}"

    aput-object v19, v3, v2

    const/4 v2, 0x1

    aput-object v18, v3, v2

    .line 931
    invoke-static {v1, v3}, Landroid/icu/impl/SimpleFormatterImpl;->formatCompiledPattern(Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 933
    .end local v1    # "perPatternFormatter":Ljava/lang/String;
    .end local v13    # "sb":Ljava/lang/StringBuilder;
    .end local v14    # "rawPerUnitFormat":Ljava/lang/String;
    .end local v15    # "rawDenominatorFormat":Ljava/lang/String;
    .end local v17    # "denominatorFormatter":Ljava/lang/String;
    .end local v18    # "denominatorString":Ljava/lang/String;
    :goto_c1
    new-instance v1, Ljava/util/EnumMap;

    const-class v2, Landroid/icu/impl/StandardPlural;

    invoke-direct {v1, v2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 935
    .local v1, "modifiers":Ljava/util/Map;, "Ljava/util/Map<Landroid/icu/impl/StandardPlural;Landroid/icu/impl/number/SimpleModifier;>;"
    new-instance v2, Landroid/icu/impl/number/LongNameHandler;

    move-object/from16 v3, p4

    move-object/from16 v13, p5

    invoke-direct {v2, v1, v3, v13}, Landroid/icu/impl/number/LongNameHandler;-><init>(Ljava/util/Map;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)V

    .line 936
    .local v2, "result":Landroid/icu/impl/number/LongNameHandler;
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_dd

    .line 937
    sget-object v14, Landroid/icu/text/NumberFormat$Field;->MEASURE_UNIT:Landroid/icu/text/NumberFormat$Field;

    invoke-direct {v2, v9, v14}, Landroid/icu/impl/number/LongNameHandler;->simpleFormatsToModifiers([Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V

    goto :goto_e2

    .line 939
    :cond_dd
    sget-object v14, Landroid/icu/text/NumberFormat$Field;->MEASURE_UNIT:Landroid/icu/text/NumberFormat$Field;

    invoke-direct {v2, v9, v12, v14}, Landroid/icu/impl/number/LongNameHandler;->multiSimpleFormatsToModifiers([Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V

    .line 951
    :goto_e2
    invoke-static {v0, v10, v9, v11}, Landroid/icu/impl/number/LongNameHandler;->getDerivedGender(Landroid/icu/util/ULocale;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v2, Landroid/icu/impl/number/LongNameHandler;->gender:Ljava/lang/String;

    .line 952
    return-object v2
.end method

.method public static blacklist forCurrencyLongNames(Landroid/icu/util/ULocale;Landroid/icu/util/Currency;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;
    .registers 8
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "currency"    # Landroid/icu/util/Currency;
    .param p2, "rules"    # Landroid/icu/text/PluralRules;
    .param p3, "parent"    # Landroid/icu/impl/number/MicroPropsGenerator;

    .line 779
    sget v0, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v0, v0, [Ljava/lang/String;

    .line 780
    .local v0, "simpleFormats":[Ljava/lang/String;
    invoke-static {p0, p1, v0}, Landroid/icu/impl/number/LongNameHandler;->getCurrencyLongNameData(Landroid/icu/util/ULocale;Landroid/icu/util/Currency;[Ljava/lang/String;)V

    .line 782
    new-instance v1, Ljava/util/EnumMap;

    const-class v2, Landroid/icu/impl/StandardPlural;

    invoke-direct {v1, v2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 784
    .local v1, "modifiers":Ljava/util/Map;, "Ljava/util/Map<Landroid/icu/impl/StandardPlural;Landroid/icu/impl/number/SimpleModifier;>;"
    new-instance v2, Landroid/icu/impl/number/LongNameHandler;

    invoke-direct {v2, v1, p2, p3}, Landroid/icu/impl/number/LongNameHandler;-><init>(Ljava/util/Map;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)V

    .line 785
    .local v2, "result":Landroid/icu/impl/number/LongNameHandler;
    sget-object v3, Landroid/icu/text/NumberFormat$Field;->CURRENCY:Landroid/icu/text/NumberFormat$Field;

    invoke-direct {v2, v0, v3}, Landroid/icu/impl/number/LongNameHandler;->simpleFormatsToModifiers([Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V

    .line 787
    return-object v2
.end method

.method public static blacklist forMeasureUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;
    .registers 10
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;
    .param p3, "unitDisplayCase"    # Ljava/lang/String;
    .param p4, "rules"    # Landroid/icu/text/PluralRules;
    .param p5, "parent"    # Landroid/icu/impl/number/MicroPropsGenerator;

    .line 815
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 816
    sget v0, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v0, v0, [Ljava/lang/String;

    .line 817
    .local v0, "simpleFormats":[Ljava/lang/String;
    invoke-static {p0, p1, p2, p3, v0}, Landroid/icu/impl/number/LongNameHandler;->getMeasureData(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 818
    invoke-static {p0, p1, v0}, Landroid/icu/impl/number/LongNameHandler;->maybeCalculateGender(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;[Ljava/lang/String;)V

    .line 820
    new-instance v1, Ljava/util/EnumMap;

    const-class v2, Landroid/icu/impl/StandardPlural;

    invoke-direct {v1, v2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 821
    .local v1, "modifiers":Ljava/util/Map;, "Ljava/util/Map<Landroid/icu/impl/StandardPlural;Landroid/icu/impl/number/SimpleModifier;>;"
    new-instance v2, Landroid/icu/impl/number/LongNameHandler;

    invoke-direct {v2, v1, p4, p5}, Landroid/icu/impl/number/LongNameHandler;-><init>(Ljava/util/Map;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)V

    .line 822
    .local v2, "result":Landroid/icu/impl/number/LongNameHandler;
    sget-object v3, Landroid/icu/text/NumberFormat$Field;->MEASURE_UNIT:Landroid/icu/text/NumberFormat$Field;

    invoke-direct {v2, v0, v3}, Landroid/icu/impl/number/LongNameHandler;->simpleFormatsToModifiers([Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V

    .line 823
    sget v3, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v3, v0, v3

    if-eqz v3, :cond_2d

    .line 824
    sget v3, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v3, v0, v3

    iput-object v3, v2, Landroid/icu/impl/number/LongNameHandler;->gender:Ljava/lang/String;

    .line 826
    :cond_2d
    return-object v2

    .line 828
    .end local v0    # "simpleFormats":[Ljava/lang/String;
    .end local v1    # "modifiers":Ljava/util/Map;, "Ljava/util/Map<Landroid/icu/impl/StandardPlural;Landroid/icu/impl/number/SimpleModifier;>;"
    .end local v2    # "result":Landroid/icu/impl/number/LongNameHandler;
    :cond_2e
    nop

    .line 830
    invoke-static/range {p0 .. p5}, Landroid/icu/impl/number/LongNameHandler;->forArbitraryUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/MicroPropsGenerator;)Landroid/icu/impl/number/LongNameHandler;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getCompoundValue(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;)Ljava/lang/String;
    .registers 8
    .param p0, "compoundKey"    # Ljava/lang/String;
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;

    .line 462
    const-string v0, "android/icu/impl/data/icudt75b/unit"

    invoke-static {v0, p1}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 464
    .local v0, "resource":Landroid/icu/impl/ICUResourceBundle;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 465
    .local v1, "key":Ljava/lang/StringBuilder;
    const-string v2, "units"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    sget-object v2, Landroid/icu/number/NumberFormatter$UnitWidth;->NARROW:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v2, :cond_1c

    .line 467
    const-string v2, "Narrow"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25

    .line 468
    :cond_1c
    sget-object v2, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v2, :cond_25

    .line 469
    const-string v2, "Short"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    :cond_25
    :goto_25
    const-string v2, "/compound/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    :try_start_2d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_35
    .catch Ljava/util/MissingResourceException; {:try_start_2d .. :try_end_35} :catch_36

    return-object v2

    .line 475
    :catch_36
    move-exception v2

    .line 476
    .local v2, "e":Ljava/util/MissingResourceException;
    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;

    const-string v4, ""

    if-ne p2, v3, :cond_3e

    .line 477
    return-object v4

    .line 482
    .end local v2    # "e":Ljava/util/MissingResourceException;
    :cond_3e
    :try_start_3e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/icu/impl/ICUResourceBundle;->getStringWithFallback(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_46
    .catch Ljava/util/MissingResourceException; {:try_start_3e .. :try_end_46} :catch_47

    return-object v2

    .line 483
    :catch_47
    move-exception v2

    .line 484
    .restart local v2    # "e":Ljava/util/MissingResourceException;
    return-object v4
.end method

.method private static blacklist getCurrencyLongNameData(Landroid/icu/util/ULocale;Landroid/icu/util/Currency;[Ljava/lang/String;)V
    .registers 11
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "currency"    # Landroid/icu/util/Currency;
    .param p2, "outArray"    # [Ljava/lang/String;

    .line 444
    sget-object v0, Landroid/icu/impl/CurrencyData;->provider:Landroid/icu/impl/CurrencyData$CurrencyDisplayInfoProvider;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/icu/impl/CurrencyData$CurrencyDisplayInfoProvider;->getInstance(Landroid/icu/util/ULocale;Z)Landroid/icu/impl/CurrencyData$CurrencyDisplayInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/impl/CurrencyData$CurrencyDisplayInfo;->getUnitPatterns()Ljava/util/Map;

    move-result-object v0

    .line 445
    .local v0, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 446
    .local v2, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 447
    .local v3, "pluralKeyword":Ljava/lang/String;
    invoke-static {v3}, Landroid/icu/impl/number/LongNameHandler;->getIndex(Ljava/lang/String;)I

    move-result v4

    .line 448
    .local v4, "index":I
    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-virtual {p1, p0, v5, v3, v6}, Landroid/icu/util/Currency;->getName(Landroid/icu/util/ULocale;ILjava/lang/String;[Z)Ljava/lang/String;

    move-result-object v5

    .line 449
    .local v5, "longName":Ljava/lang/String;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 452
    .local v6, "simpleFormat":Ljava/lang/String;
    const-string v7, "{1}"

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 456
    aput-object v6, p2, v4

    .line 457
    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v3    # "pluralKeyword":Ljava/lang/String;
    .end local v4    # "index":I
    .end local v5    # "longName":Ljava/lang/String;
    .end local v6    # "simpleFormat":Ljava/lang/String;
    goto :goto_13

    .line 458
    :cond_3e
    return-void
.end method

.method private static blacklist getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "feature"    # Ljava/lang/String;
    .param p2, "structure"    # Ljava/lang/String;

    .line 575
    nop

    .line 577
    const-string v0, "android/icu/impl/data/icudt75b"

    const-string v1, "grammaticalFeatures"

    invoke-static {v0, v1}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 579
    .local v0, "derivationsBundle":Landroid/icu/impl/ICUResourceBundle;
    const-string v1, "grammaticalData"

    invoke-virtual {v0, v1}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 580
    const-string v1, "derivations"

    invoke-virtual {v0, v1}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 585
    :try_start_1d
    invoke-virtual {p0}, Landroid/icu/util/ULocale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;
    :try_end_27
    .catch Ljava/util/MissingResourceException; {:try_start_1d .. :try_end_27} :catch_28

    .line 588
    .local v1, "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    goto :goto_32

    .line 586
    .end local v1    # "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    :catch_28
    move-exception v1

    .line 587
    .local v1, "e":Ljava/util/MissingResourceException;
    const-string v2, "root"

    invoke-virtual {v0, v2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/ICUResourceBundle;

    move-object v1, v2

    .line 590
    .local v1, "stackBundle":Landroid/icu/impl/ICUResourceBundle;
    :goto_32
    const-string v2, "compound"

    invoke-virtual {v1, v2}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 591
    invoke-virtual {v1, p1}, Landroid/icu/impl/ICUResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 593
    invoke-virtual {v1, p2}, Landroid/icu/impl/ICUResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist getDerivedGender(Landroid/icu/util/ULocale;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "structure"    # Ljava/lang/String;
    .param p2, "data0"    # [Ljava/lang/String;
    .param p3, "data1"    # [Ljava/lang/String;

    .line 611
    const-string v0, "gender"

    invoke-static {p0, v0, p1}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 612
    .local v0, "val":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_24

    .line 613
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    packed-switch v1, :pswitch_data_26

    goto :goto_24

    .line 617
    :pswitch_16
    if-nez p3, :cond_1a

    .line 618
    const/4 v1, 0x0

    return-object v1

    .line 620
    :cond_1a
    sget v1, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v1, p3, v1

    return-object v1

    .line 615
    :pswitch_1f
    sget v1, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v1, p2, v1

    return-object v1

    .line 623
    :cond_24
    :goto_24
    return-object v0

    nop

    :pswitch_data_26
    .packed-switch 0x30
        :pswitch_1f
        :pswitch_16
    .end packed-switch
.end method

.method private static blacklist getGenderForBuiltin(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;
    .registers 7
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "builtinUnit"    # Landroid/icu/util/MeasureUnit;

    .line 129
    const-string v0, "android/icu/impl/data/icudt75b/unit"

    invoke-static {v0, p0}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/ICUResourceBundle;

    .line 131
    .local v0, "unitsBundle":Landroid/icu/impl/ICUResourceBundle;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 132
    .local v1, "key":Ljava/lang/StringBuilder;
    const-string v2, "units/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_43

    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-person"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 139
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x7

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 141
    :cond_43
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :goto_4a
    const-string v2, "/gender"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    :try_start_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v2
    :try_end_5b
    .catch Ljava/util/MissingResourceException; {:try_start_4f .. :try_end_5b} :catch_5c

    return-object v2

    .line 147
    :catch_5c
    move-exception v2

    .line 152
    .local v2, "e":Ljava/util/MissingResourceException;
    const-string v3, ""

    return-object v3
.end method

.method private static blacklist getIndex(Ljava/lang/String;)I
    .registers 2
    .param p0, "pluralKeyword"    # Ljava/lang/String;

    .line 49
    const-string v0, "dnam"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 50
    sget v0, Landroid/icu/impl/number/LongNameHandler;->DNAM_INDEX:I

    return v0

    .line 51
    :cond_b
    const-string v0, "per"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 52
    sget v0, Landroid/icu/impl/number/LongNameHandler;->PER_INDEX:I

    return v0

    .line 53
    :cond_16
    const-string v0, "gender"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 54
    sget v0, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    return v0

    .line 56
    :cond_21
    invoke-static {p0}, Landroid/icu/impl/StandardPlural;->fromString(Ljava/lang/CharSequence;)Landroid/icu/impl/StandardPlural;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v0

    return v0
.end method

.method static blacklist getInflectedMeasureData(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 10
    .param p0, "subKey"    # Ljava/lang/String;
    .param p1, "locale"    # Landroid/icu/util/ULocale;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;
    .param p3, "gender"    # Ljava/lang/String;
    .param p4, "caseVariant"    # Ljava/lang/String;
    .param p5, "outArray"    # [Ljava/lang/String;

    .line 277
    new-instance v0, Landroid/icu/impl/number/LongNameHandler$InflectedPluralSink;

    invoke-direct {v0, p3, p4, p5}, Landroid/icu/impl/number/LongNameHandler$InflectedPluralSink;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 278
    .local v0, "sink":Landroid/icu/impl/number/LongNameHandler$InflectedPluralSink;
    nop

    .line 279
    const-string v1, "android/icu/impl/data/icudt75b/unit"

    invoke-static {v1, p1}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 281
    .local v1, "unitsBundle":Landroid/icu/impl/ICUResourceBundle;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 282
    .local v2, "key":Ljava/lang/StringBuilder;
    const-string v3, "units"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->NARROW:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v3, :cond_22

    .line 284
    const-string v3, "Narrow"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2b

    .line 285
    :cond_22
    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v3, :cond_2b

    .line 286
    const-string v3, "Short"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    :cond_2b
    :goto_2b
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    :try_start_33
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V

    .line 293
    sget-object v3, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;
    :try_end_3c
    .catch Ljava/util/MissingResourceException; {:try_start_33 .. :try_end_3c} :catch_40

    if-ne p2, v3, :cond_3f

    .line 294
    return-void

    .line 298
    :cond_3f
    goto :goto_41

    .line 296
    :catch_40
    move-exception v3

    .line 300
    :goto_41
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V

    .line 301
    return-void
.end method

.method static blacklist getMeasureData(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 16
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;
    .param p3, "unitDisplayCase"    # Ljava/lang/String;
    .param p4, "outArray"    # [Ljava/lang/String;

    .line 356
    new-instance v0, Landroid/icu/impl/number/LongNameHandler$PluralTableSink;

    invoke-direct {v0, p4}, Landroid/icu/impl/number/LongNameHandler$PluralTableSink;-><init>([Ljava/lang/String;)V

    .line 358
    .local v0, "sink":Landroid/icu/impl/number/LongNameHandler$PluralTableSink;
    const-string v1, "android/icu/impl/data/icudt75b/unit"

    invoke-static {v1, p0}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/util/UResourceBundle;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/ICUResourceBundle;

    .line 361
    .local v1, "resource":Landroid/icu/impl/ICUResourceBundle;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 362
    .local v2, "subKey":Ljava/lang/StringBuilder;
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    invoke-virtual {p1}, Landroid/icu/util/MeasureUnit;->getSubtype()Ljava/lang/String;

    move-result-object v3

    .line 368
    .local v3, "unitSubType":Ljava/lang/String;
    const-string v4, "android/icu/impl/data/icudt75b"

    const-string v5, "metadata"

    invoke-static {v4, v5}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v4

    check-cast v4, Landroid/icu/impl/ICUResourceBundle;

    .line 369
    .local v4, "metadataResource":Landroid/icu/impl/ICUResourceBundle;
    new-instance v5, Landroid/icu/impl/number/LongNameHandler$AliasSink;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Landroid/icu/impl/number/LongNameHandler$AliasSink;-><init>(Landroid/icu/impl/number/LongNameHandler$AliasSink-IA;)V

    .line 371
    .local v5, "aliasSink":Landroid/icu/impl/number/LongNameHandler$AliasSink;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "alias/unit/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallbackNoFail(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V

    .line 372
    iget-object v6, v5, Landroid/icu/impl/number/LongNameHandler$AliasSink;->replacement:Ljava/lang/String;

    if-eqz v6, :cond_51

    .line 373
    iget-object v3, v5, Landroid/icu/impl/number/LongNameHandler$AliasSink;->replacement:Ljava/lang/String;

    .line 379
    :cond_51
    if-eqz v3, :cond_66

    const-string v6, "-person"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_66

    .line 380
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x7

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_69

    .line 382
    :cond_66
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    :goto_69
    sget-object v6, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    const-string v7, "units"

    if-eq p2, v6, :cond_91

    .line 386
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 387
    .local v6, "genderKey":Ljava/lang/StringBuilder;
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 389
    const-string v8, "/gender"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    :try_start_7f
    sget v8, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/icu/impl/ICUResourceBundle;->getWithFallback(Ljava/lang/String;)Landroid/icu/impl/ICUResourceBundle;

    move-result-object v9

    invoke-virtual {v9}, Landroid/icu/impl/ICUResourceBundle;->getString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, p4, v8
    :try_end_8f
    .catch Ljava/util/MissingResourceException; {:try_start_7f .. :try_end_8f} :catch_90

    .line 394
    goto :goto_91

    .line 392
    :catch_90
    move-exception v8

    .line 397
    .end local v6    # "genderKey":Ljava/lang/StringBuilder;
    :cond_91
    :goto_91
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 398
    .local v6, "key":Ljava/lang/StringBuilder;
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    sget-object v7, Landroid/icu/number/NumberFormatter$UnitWidth;->NARROW:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v7, :cond_a3

    .line 400
    const-string v7, "Narrow"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_ac

    .line 401
    :cond_a3
    sget-object v7, Landroid/icu/number/NumberFormatter$UnitWidth;->SHORT:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v7, :cond_ac

    .line 402
    const-string v7, "Short"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    :cond_ac
    :goto_ac
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 410
    sget-object v7, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne p2, v7, :cond_d4

    if-eqz p3, :cond_d4

    .line 412
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_d4

    .line 413
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 414
    .local v7, "caseKey":Ljava/lang/StringBuilder;
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 415
    const-string v8, "/case/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 424
    :try_start_cb
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8, v0}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V
    :try_end_d2
    .catch Ljava/util/MissingResourceException; {:try_start_cb .. :try_end_d2} :catch_d3

    .line 432
    goto :goto_d4

    .line 430
    :catch_d3
    move-exception v8

    .line 435
    .end local v7    # "caseKey":Ljava/lang/StringBuilder;
    :cond_d4
    :goto_d4
    :try_start_d4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v0}, Landroid/icu/impl/ICUResourceBundle;->getAllItemsWithFallback(Ljava/lang/String;Landroid/icu/impl/UResource$Sink;)V
    :try_end_db
    .catch Ljava/util/MissingResourceException; {:try_start_d4 .. :try_end_db} :catch_dd

    .line 438
    nop

    .line 439
    return-void

    .line 436
    :catch_dd
    move-exception v7

    .line 437
    .local v7, "e":Ljava/util/MissingResourceException;
    new-instance v8, Ljava/lang/IllegalArgumentException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "No data for unit "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", width "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v8
.end method

.method public static blacklist getUnitDisplayName(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;)Ljava/lang/String;
    .registers 5
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;

    .line 769
    sget v0, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v0, v0, [Ljava/lang/String;

    .line 770
    .local v0, "measureData":[Ljava/lang/String;
    const-string v1, ""

    invoke-static {p0, p1, p2, v1, v0}, Landroid/icu/impl/number/LongNameHandler;->getMeasureData(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 771
    sget v1, Landroid/icu/impl/number/LongNameHandler;->DNAM_INDEX:I

    aget-object v1, v0, v1

    return-object v1
.end method

.method static blacklist getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;
    .registers 5
    .param p0, "strings"    # [Ljava/lang/String;
    .param p1, "plural"    # Landroid/icu/impl/StandardPlural;

    .line 61
    invoke-virtual {p1}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v0

    aget-object v0, p0, v0

    .line 62
    .local v0, "result":Ljava/lang/String;
    if-nez v0, :cond_10

    .line 63
    sget-object v1, Landroid/icu/impl/StandardPlural;->OTHER:Landroid/icu/impl/StandardPlural;

    invoke-virtual {v1}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v1

    aget-object v0, p0, v1

    .line 65
    :cond_10
    if-eqz v0, :cond_13

    .line 69
    return-object v0

    .line 67
    :cond_13
    new-instance v1, Landroid/icu/util/ICUException;

    const-string v2, "Could not find data in \'other\' plural variant"

    invoke-direct {v1, v2}, Landroid/icu/util/ICUException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist maybeCalculateGender(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;[Ljava/lang/String;)V
    .registers 6
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "unit"    # Landroid/icu/util/MeasureUnit;
    .param p2, "outArray"    # [Ljava/lang/String;

    .line 742
    sget v0, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v0, p2, v0

    if-nez v0, :cond_1b

    .line 743
    sget-object v0, Landroid/icu/util/MeasureUnit;->METER:Landroid/icu/util/MeasureUnit;

    invoke-static {p0, v0}, Landroid/icu/impl/number/LongNameHandler;->getGenderForBuiltin(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;

    move-result-object v0

    .line 744
    .local v0, "meterGender":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 746
    return-void

    .line 749
    :cond_13
    sget v1, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    invoke-static {p0, p1}, Landroid/icu/impl/number/LongNameHandler;->calculateGenderForUnit(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v1

    .line 751
    .end local v0    # "meterGender":Ljava/lang/String;
    :cond_1b
    return-void
.end method

.method private blacklist multiSimpleFormatsToModifiers([Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V
    .registers 16
    .param p1, "leadFormats"    # [Ljava/lang/String;
    .param p2, "trailFormat"    # Ljava/lang/String;
    .param p3, "field"    # Landroid/icu/text/NumberFormat$Field;

    .line 1315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1316
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x1

    invoke-static {p2, v0, v1, v1}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v2

    .line 1317
    .local v2, "trailCompiled":Ljava/lang/String;
    sget-object v3, Landroid/icu/impl/StandardPlural;->VALUES:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/icu/impl/StandardPlural;

    .line 1318
    .local v4, "plural":Landroid/icu/impl/StandardPlural;
    invoke-static {p1, v4}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v5

    .line 1320
    .local v5, "leadFormat":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_29

    .line 1321
    move-object v6, p2

    .local v6, "compoundFormat":Ljava/lang/String;
    goto :goto_31

    .line 1323
    .end local v6    # "compoundFormat":Ljava/lang/String;
    :cond_29
    new-array v6, v1, [Ljava/lang/CharSequence;

    aput-object v5, v6, v7

    invoke-static {v2, v6}, Landroid/icu/impl/SimpleFormatterImpl;->formatCompiledPattern(Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 1325
    .restart local v6    # "compoundFormat":Ljava/lang/String;
    :goto_31
    nop

    .line 1326
    invoke-static {v6, v0, v7, v1}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v8

    .line 1327
    .local v8, "compoundCompiled":Ljava/lang/String;
    new-instance v9, Landroid/icu/impl/number/Modifier$Parameters;

    invoke-direct {v9}, Landroid/icu/impl/number/Modifier$Parameters;-><init>()V

    .line 1328
    .local v9, "parameters":Landroid/icu/impl/number/Modifier$Parameters;
    iput-object p0, v9, Landroid/icu/impl/number/Modifier$Parameters;->obj:Landroid/icu/impl/number/ModifierStore;

    .line 1329
    const/4 v10, 0x0

    iput-object v10, v9, Landroid/icu/impl/number/Modifier$Parameters;->signum:Landroid/icu/impl/number/Modifier$Signum;

    .line 1330
    iput-object v4, v9, Landroid/icu/impl/number/Modifier$Parameters;->plural:Landroid/icu/impl/StandardPlural;

    .line 1331
    iget-object v10, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    new-instance v11, Landroid/icu/impl/number/SimpleModifier;

    invoke-direct {v11, v8, p3, v7, v9}, Landroid/icu/impl/number/SimpleModifier;-><init>(Ljava/lang/String;Ljava/text/Format$Field;ZLandroid/icu/impl/number/Modifier$Parameters;)V

    invoke-interface {v10, v4, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1332
    .end local v4    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v5    # "leadFormat":Ljava/lang/String;
    .end local v6    # "compoundFormat":Ljava/lang/String;
    .end local v8    # "compoundCompiled":Ljava/lang/String;
    .end local v9    # "parameters":Landroid/icu/impl/number/Modifier$Parameters;
    goto :goto_10

    .line 1333
    :cond_4d
    return-void
.end method

.method private static blacklist processPatternTimes(Landroid/icu/impl/units/MeasureUnitImpl;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 45
    .param p0, "productUnit"    # Landroid/icu/impl/units/MeasureUnitImpl;
    .param p1, "loc"    # Landroid/icu/util/ULocale;
    .param p2, "width"    # Landroid/icu/number/NumberFormatter$UnitWidth;
    .param p3, "caseVariant"    # Ljava/lang/String;
    .param p4, "outArray"    # [Ljava/lang/String;

    .line 964
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    .line 965
    nop

    .line 967
    const-string v0, ""

    if-nez p0, :cond_18

    .line 968
    sget-object v1, Landroid/icu/impl/StandardPlural;->OTHER:Landroid/icu/impl/StandardPlural;

    invoke-virtual {v1}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v1

    aput-object v0, v9, v1

    .line 969
    sget v1, Landroid/icu/impl/number/LongNameHandler;->PER_INDEX:I

    aput-object v0, v9, v1

    .line 970
    return-void

    .line 972
    :cond_18
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getComplexity()Landroid/icu/util/MeasureUnit$Complexity;

    move-result-object v1

    sget-object v2, Landroid/icu/util/MeasureUnit$Complexity;->MIXED:Landroid/icu/util/MeasureUnit$Complexity;

    if-eq v1, v2, :cond_40f

    .line 977
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_29

    .line 980
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->serialize()V

    .line 982
    :cond_29
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_34

    .line 984
    return-void

    .line 987
    :cond_34
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/icu/util/MeasureUnit;->findBySubType(Ljava/lang/String;)Landroid/icu/util/MeasureUnit;

    move-result-object v1

    .line 988
    .local v1, "simpleUnit":Landroid/icu/util/MeasureUnit;
    if-eqz v1, :cond_47

    .line 996
    move-object/from16 v2, p3

    invoke-static {v7, v1, v8, v2, v9}, Landroid/icu/impl/number/LongNameHandler;->getMeasureData(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 997
    invoke-static {v7, v1, v9}, Landroid/icu/impl/number/LongNameHandler;->maybeCalculateGender(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;[Ljava/lang/String;)V

    .line 998
    return-void

    .line 1002
    :cond_47
    move-object/from16 v2, p3

    const-string v10, "times"

    invoke-static {v10, v7, v8}, Landroid/icu/impl/number/LongNameHandler;->getCompoundValue(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;)Ljava/lang/String;

    move-result-object v11

    .line 1003
    .local v11, "timesPattern":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object v12, v3

    .line 1004
    .local v12, "sb":Ljava/lang/StringBuilder;
    const/4 v13, 0x2

    invoke-static {v11, v12, v13, v13}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v14

    .line 1006
    .local v14, "timesPatternFormatter":Ljava/lang/String;
    sget v3, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v15, v3, [Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    .line 1007
    .local v15, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    const/4 v3, 0x0

    .line 1015
    .local v3, "globalJoinerChar":C
    invoke-static {}, Landroid/icu/impl/StandardPlural;->values()[Landroid/icu/impl/StandardPlural;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_65
    if-ge v6, v5, :cond_82

    aget-object v13, v4, v6

    .line 1016
    .local v13, "plural":Landroid/icu/impl/StandardPlural;
    invoke-virtual {v13}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v18

    .line 1018
    .local v18, "pluralIndex":I
    move-object/from16 v19, v1

    .end local v1    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .local v19, "simpleUnit":Landroid/icu/util/MeasureUnit;
    sget-object v1, Landroid/icu/impl/StandardPlural;->OTHER:Landroid/icu/impl/StandardPlural;

    if-ne v13, v1, :cond_77

    .line 1019
    aput-object v0, v9, v18

    const/4 v1, 0x0

    goto :goto_7a

    .line 1021
    :cond_77
    const/4 v1, 0x0

    aput-object v1, v9, v18

    .line 1023
    :goto_7a
    aput-object v1, v15, v18

    .line 1015
    .end local v13    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v18    # "pluralIndex":I
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, v19

    const/4 v13, 0x2

    goto :goto_65

    .line 1027
    .end local v19    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .restart local v1    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    :cond_82
    move-object/from16 v19, v1

    .end local v1    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .restart local v19    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    const/4 v0, 0x0

    .line 1028
    .local v0, "pluralCategory":Ljava/lang/String;
    new-instance v1, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;

    const-string v4, "plural"

    invoke-direct {v1, v7, v4, v10}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;-><init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v1

    .line 1029
    .local v13, "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    new-instance v1, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;

    const-string v4, "case"

    invoke-direct {v1, v7, v4, v10}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;-><init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v1

    .line 1030
    .local v6, "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    new-instance v1, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;

    const-string v5, "power"

    invoke-direct {v1, v7, v4, v5}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;-><init>(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v1

    .line 1033
    .local v4, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getSingleUnits()Ljava/util/ArrayList;

    move-result-object v1

    .line 1034
    .local v1, "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    const/16 v18, 0x0

    move/from16 v39, v18

    move-object/from16 v18, v11

    move/from16 v11, v39

    .end local p3    # "caseVariant":Ljava/lang/String;
    .local v2, "caseVariant":Ljava/lang/String;
    .local v11, "singleUnitIndex":I
    .local v18, "timesPattern":Ljava/lang/String;
    :goto_a9
    move/from16 p3, v3

    .end local v3    # "globalJoinerChar":C
    .local p3, "globalJoinerChar":C
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v11, v3, :cond_38f

    .line 1035
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/icu/impl/units/SingleUnitImpl;

    .line 1040
    .local v3, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v20

    move-object/from16 v21, v14

    .end local v14    # "timesPatternFormatter":Ljava/lang/String;
    .local v21, "timesPatternFormatter":Ljava/lang/String;
    const/4 v14, 0x1

    move-object/from16 v22, v1

    .end local v1    # "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .local v22, "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    add-int/lit8 v1, v20, -0x1

    if-ge v11, v1, :cond_dd

    .line 1042
    invoke-virtual {v13, v0}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1043
    .local v1, "singlePluralCategory":Ljava/lang/String;
    invoke-virtual {v6, v2}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 1044
    .local v20, "singleCaseVariant":Ljava/lang/String;
    invoke-virtual {v13, v0}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1045
    invoke-virtual {v6, v2}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v2, v20

    move-object/from16 v20, v0

    goto :goto_ed

    .line 1047
    .end local v1    # "singlePluralCategory":Ljava/lang/String;
    .end local v20    # "singleCaseVariant":Ljava/lang/String;
    :cond_dd
    invoke-virtual {v13, v0}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1048
    .restart local v1    # "singlePluralCategory":Ljava/lang/String;
    invoke-virtual {v6, v2}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v2, v20

    move-object/from16 v20, v0

    .line 1052
    .end local v0    # "pluralCategory":Ljava/lang/String;
    .end local v1    # "singlePluralCategory":Ljava/lang/String;
    .local v2, "singleCaseVariant":Ljava/lang/String;
    .local v20, "pluralCategory":Ljava/lang/String;
    .local v23, "singlePluralCategory":Ljava/lang/String;
    .local v24, "caseVariant":Ljava/lang/String;
    :goto_ed
    invoke-virtual {v3}, Landroid/icu/impl/units/SingleUnitImpl;->getSimpleUnitID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/icu/util/MeasureUnit;->findBySubType(Ljava/lang/String;)Landroid/icu/util/MeasureUnit;

    move-result-object v1

    .line 1053
    .end local v19    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .local v1, "simpleUnit":Landroid/icu/util/MeasureUnit;
    if-eqz v1, :cond_36d

    .line 1062
    invoke-static {v7, v1}, Landroid/icu/impl/number/LongNameHandler;->getGenderForBuiltin(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;)Ljava/lang/String;

    move-result-object v19

    .line 1065
    .local v19, "gender":Ljava/lang/String;
    nop

    .line 1066
    invoke-virtual {v3}, Landroid/icu/impl/units/SingleUnitImpl;->getDimensionality()I

    move-result v14

    .line 1067
    .local v14, "dimensionality":I
    sget v0, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    move-object/from16 v26, v13

    .end local v13    # "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v26, "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    new-array v13, v0, [Ljava/lang/String;

    .line 1068
    .local v13, "dimensionalityPrefixPatterns":[Ljava/lang/String;
    const/4 v0, 0x1

    if-eq v14, v0, :cond_176

    .line 1072
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v27, v1

    .end local v1    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .local v27, "simpleUnit":Landroid/icu/util/MeasureUnit;
    const-string v1, "compound/power"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .line 1073
    .local v1, "dimensionalityKey":Ljava/lang/StringBuilder;
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1075
    :try_start_116
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_11a
    .catch Ljava/util/MissingResourceException; {:try_start_116 .. :try_end_11a} :catch_147

    move-object/from16 v28, v1

    .end local v1    # "dimensionalityKey":Ljava/lang/StringBuilder;
    .local v28, "dimensionalityKey":Ljava/lang/StringBuilder;
    move-object v1, v0

    move-object/from16 v29, v2

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .local v29, "singleCaseVariant":Ljava/lang/String;
    move-object/from16 v2, p1

    move/from16 v31, p3

    move-object/from16 v30, v12

    move-object v12, v3

    .end local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .end local p3    # "globalJoinerChar":C
    .local v12, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .local v30, "sb":Ljava/lang/StringBuilder;
    .local v31, "globalJoinerChar":C
    move-object/from16 v3, p2

    move-object/from16 v32, v15

    move-object v15, v4

    .end local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v15, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v32, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    move-object/from16 v4, v19

    move-object v0, v5

    move-object/from16 v5, v29

    move-object/from16 v16, v6

    const/4 v9, 0x0

    .end local v6    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v16, "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    move-object v6, v13

    :try_start_134
    invoke-static/range {v1 .. v6}, Landroid/icu/impl/number/LongNameHandler;->getInflectedMeasureData(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_137
    .catch Ljava/util/MissingResourceException; {:try_start_134 .. :try_end_137} :catch_143

    .line 1088
    nop

    .line 1094
    move-object/from16 v1, v29

    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .local v1, "singleCaseVariant":Ljava/lang/String;
    invoke-virtual {v15, v1}, Landroid/icu/impl/number/LongNameHandler$DerivedComponents;->value0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1096
    .end local v1    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/icu/impl/units/SingleUnitImpl;->setDimensionality(I)V

    goto :goto_185

    .line 1077
    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    :catch_143
    move-exception v0

    move-object/from16 v1, v29

    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v1    # "singleCaseVariant":Ljava/lang/String;
    goto :goto_155

    .end local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v28    # "dimensionalityKey":Ljava/lang/StringBuilder;
    .end local v30    # "sb":Ljava/lang/StringBuilder;
    .end local v31    # "globalJoinerChar":C
    .end local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local v1, "dimensionalityKey":Ljava/lang/StringBuilder;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .restart local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v6    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v12, "sb":Ljava/lang/StringBuilder;
    .local v15, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .restart local p3    # "globalJoinerChar":C
    :catch_147
    move-exception v0

    move/from16 v31, p3

    move-object/from16 v28, v1

    move-object v1, v2

    move-object/from16 v16, v6

    move-object/from16 v30, v12

    move-object/from16 v32, v15

    move-object v12, v3

    move-object v15, v4

    .line 1082
    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .end local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .end local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v6    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local p3    # "globalJoinerChar":C
    .local v0, "e":Ljava/util/MissingResourceException;
    .local v1, "singleCaseVariant":Ljava/lang/String;
    .local v12, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .local v15, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v28    # "dimensionalityKey":Ljava/lang/StringBuilder;
    .restart local v30    # "sb":Ljava/lang/StringBuilder;
    .restart local v31    # "globalJoinerChar":C
    .restart local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    :goto_155
    const/4 v2, 0x3

    if-le v14, v2, :cond_175

    .line 1083
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "powerN not supported for N > 3: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1084
    invoke-virtual/range {p0 .. p0}, Landroid/icu/impl/units/MeasureUnitImpl;->getIdentifier()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1086
    :cond_175
    throw v0

    .line 1068
    .end local v0    # "e":Ljava/util/MissingResourceException;
    .end local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v27    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .end local v28    # "dimensionalityKey":Ljava/lang/StringBuilder;
    .end local v30    # "sb":Ljava/lang/StringBuilder;
    .end local v31    # "globalJoinerChar":C
    .end local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local v1, "simpleUnit":Landroid/icu/util/MeasureUnit;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .restart local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v6    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v12, "sb":Ljava/lang/StringBuilder;
    .local v15, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .restart local p3    # "globalJoinerChar":C
    :cond_176
    move/from16 v31, p3

    move-object/from16 v27, v1

    move-object v1, v2

    move-object v0, v5

    move-object/from16 v16, v6

    move-object/from16 v30, v12

    move-object/from16 v32, v15

    const/4 v9, 0x0

    move-object v12, v3

    move-object v15, v4

    .line 1100
    .end local v1    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .end local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .end local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v6    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local p3    # "globalJoinerChar":C
    .local v12, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .local v15, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v27    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .restart local v30    # "sb":Ljava/lang/StringBuilder;
    .restart local v31    # "globalJoinerChar":C
    .restart local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    :goto_185
    invoke-virtual {v12}, Landroid/icu/impl/units/SingleUnitImpl;->getPrefix()Landroid/icu/util/MeasureUnit$MeasurePrefix;

    move-result-object v1

    .line 1101
    .local v1, "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    const-string v3, ""

    .line 1102
    .local v3, "prefixPattern":Ljava/lang/String;
    sget-object v4, Landroid/icu/util/MeasureUnit$MeasurePrefix;->ONE:Landroid/icu/util/MeasureUnit$MeasurePrefix;

    if-eq v1, v4, :cond_1b4

    .line 1105
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1107
    .local v4, "prefixKey":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Landroid/icu/util/MeasureUnit$MeasurePrefix;->getBase()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1108
    const/16 v5, 0x70

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1109
    invoke-virtual {v1}, Landroid/icu/util/MeasureUnit$MeasurePrefix;->getPower()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1111
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7, v8}, Landroid/icu/impl/number/LongNameHandler;->getCompoundValue(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/number/NumberFormatter$UnitWidth;)Ljava/lang/String;

    move-result-object v3

    .line 1127
    sget-object v5, Landroid/icu/util/MeasureUnit$MeasurePrefix;->ONE:Landroid/icu/util/MeasureUnit$MeasurePrefix;

    invoke-virtual {v12, v5}, Landroid/icu/impl/units/SingleUnitImpl;->setPrefix(Landroid/icu/util/MeasureUnit$MeasurePrefix;)V

    .line 1132
    .end local v4    # "prefixKey":Ljava/lang/StringBuilder;
    :cond_1b4
    sget v4, Landroid/icu/impl/number/LongNameHandler;->ARRAY_LENGTH:I

    new-array v4, v4, [Ljava/lang/String;

    .line 1134
    .local v4, "singleUnitArray":[Ljava/lang/String;
    nop

    .line 1138
    invoke-virtual {v12}, Landroid/icu/impl/units/SingleUnitImpl;->build()Landroid/icu/util/MeasureUnit;

    move-result-object v5

    invoke-static {v7, v5, v8, v2, v4}, Landroid/icu/impl/number/LongNameHandler;->getMeasureData(Landroid/icu/util/ULocale;Landroid/icu/util/MeasureUnit;Landroid/icu/number/NumberFormatter$UnitWidth;Ljava/lang/String;[Ljava/lang/String;)V

    .line 1141
    sget v5, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v5, v4, v5

    if-eqz v5, :cond_241

    .line 1142
    nop

    .line 1144
    sget-object v5, Landroid/icu/util/MeasureUnit$MeasurePrefix;->ONE:Landroid/icu/util/MeasureUnit$MeasurePrefix;

    if-eq v1, v5, :cond_1d7

    .line 1145
    sget v5, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    .line 1146
    const-string v6, "prefix"

    const/4 v9, 0x0

    invoke-static {v7, v6, v4, v9}, Landroid/icu/impl/number/LongNameHandler;->getDerivedGender(Landroid/icu/util/ULocale;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    goto :goto_1d8

    .line 1144
    :cond_1d7
    const/4 v9, 0x0

    .line 1149
    :goto_1d8
    const/4 v5, 0x1

    if-eq v14, v5, :cond_1e3

    .line 1150
    sget v5, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    .line 1151
    invoke-static {v7, v0, v4, v9}, Landroid/icu/impl/number/LongNameHandler;->getDerivedGender(Landroid/icu/util/ULocale;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 1154
    :cond_1e3
    const-string v5, "gender"

    invoke-static {v7, v5, v10}, Landroid/icu/impl/number/LongNameHandler;->getDeriveCompoundRule(Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1155
    .local v5, "timesGenderRule":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v9, 0x1

    if-ne v6, v9, :cond_230

    .line 1156
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v25

    packed-switch v25, :pswitch_data_418

    move-object/from16 v29, v2

    move/from16 v28, v6

    move-object/from16 v2, p4

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    goto :goto_22f

    .line 1164
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    :pswitch_1ff
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->size()I

    move-result v25

    add-int/lit8 v6, v25, -0x1

    if-ne v11, v6, :cond_217

    .line 1165
    nop

    .line 1166
    sget v6, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    sget v9, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v9, v4, v9

    move-object/from16 v29, v2

    const/16 v28, 0x0

    move-object/from16 v2, p4

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    aput-object v9, v2, v6

    goto :goto_22f

    .line 1164
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    :cond_217
    move-object/from16 v29, v2

    const/16 v28, 0x0

    move-object/from16 v2, p4

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    goto :goto_22f

    .line 1158
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    :pswitch_21e
    move-object/from16 v29, v2

    move/from16 v28, v6

    move-object/from16 v2, p4

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    if-nez v11, :cond_22f

    .line 1159
    nop

    .line 1160
    sget v6, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    sget v9, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v9, v4, v9

    aput-object v9, v2, v6

    .line 1166
    :cond_22f
    :goto_22f
    goto :goto_247

    .line 1170
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    :cond_230
    move-object/from16 v29, v2

    const/16 v28, 0x0

    move-object/from16 v2, p4

    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    sget v6, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aget-object v6, v2, v6

    if-nez v6, :cond_247

    .line 1171
    sget v6, Landroid/icu/impl/number/LongNameHandler;->GENDER_INDEX:I

    aput-object v5, v2, v6

    goto :goto_247

    .line 1141
    .end local v5    # "timesGenderRule":Ljava/lang/String;
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    :cond_241
    move-object/from16 v29, v2

    move/from16 v28, v9

    move-object/from16 v2, p4

    .line 1177
    .end local v2    # "singleCaseVariant":Ljava/lang/String;
    .restart local v29    # "singleCaseVariant":Ljava/lang/String;
    :cond_247
    :goto_247
    invoke-static {}, Landroid/icu/impl/StandardPlural;->values()[Landroid/icu/impl/StandardPlural;

    move-result-object v5

    array-length v6, v5

    move/from16 v9, v28

    :goto_24e
    if-ge v9, v6, :cond_346

    aget-object v33, v5, v9

    .line 1178
    .local v33, "plural_":Landroid/icu/impl/StandardPlural;
    move-object/from16 p3, v33

    .line 1179
    .local p3, "plural":Landroid/icu/impl/StandardPlural;
    invoke-virtual/range {p3 .. p3}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v34

    .line 1182
    .local v34, "pluralIndex":I
    aget-object v35, v2, v34

    if-nez v35, :cond_280

    .line 1183
    aget-object v35, v4, v34

    if-nez v35, :cond_275

    .line 1186
    move-object/from16 v35, v0

    move-object/from16 v38, v3

    move-object/from16 p3, v4

    move-object/from16 v36, v5

    move/from16 v37, v6

    move-object/from16 v6, v21

    move-object/from16 v5, v30

    const/4 v3, 0x2

    const/16 v17, 0x1

    move-object/from16 v30, v1

    goto/16 :goto_328

    .line 1191
    :cond_275
    move-object/from16 v35, v0

    move-object/from16 v0, p3

    .end local p3    # "plural":Landroid/icu/impl/StandardPlural;
    .local v0, "plural":Landroid/icu/impl/StandardPlural;
    invoke-static {v2, v0}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v36

    aput-object v36, v2, v34

    goto :goto_284

    .line 1182
    .end local v0    # "plural":Landroid/icu/impl/StandardPlural;
    .restart local p3    # "plural":Landroid/icu/impl/StandardPlural;
    :cond_280
    move-object/from16 v35, v0

    move-object/from16 v0, p3

    .line 1195
    .end local p3    # "plural":Landroid/icu/impl/StandardPlural;
    .restart local v0    # "plural":Landroid/icu/impl/StandardPlural;
    :goto_284
    if-eqz v23, :cond_28a

    .line 1196
    invoke-static/range {v23 .. v23}, Landroid/icu/impl/StandardPlural;->fromString(Ljava/lang/CharSequence;)Landroid/icu/impl/StandardPlural;

    move-result-object v0

    .line 1201
    :cond_28a
    invoke-static {v4, v0}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v36

    move-object/from16 p3, v4

    .end local v4    # "singleUnitArray":[Ljava/lang/String;
    .local p3, "singleUnitArray":[Ljava/lang/String;
    invoke-static/range {v36 .. v36}, Landroid/icu/impl/number/LongNameHandler;->extractCorePattern(Ljava/lang/String;)Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;

    move-result-object v4

    .line 1204
    .local v4, "r":Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;
    move-object/from16 v36, v5

    iget-object v5, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    move/from16 v37, v6

    sget-object v6, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->MIDDLE:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    if-eq v5, v6, :cond_33c

    .line 1209
    aget-object v5, v32, v34

    if-nez v5, :cond_2ab

    .line 1210
    iget-object v5, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->placeholderPosition:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    aput-object v5, v32, v34

    .line 1211
    iget-char v5, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->joinerChar:C

    move/from16 v31, v5

    .end local v31    # "globalJoinerChar":C
    .local v5, "globalJoinerChar":C
    goto :goto_2ac

    .line 1214
    .end local v5    # "globalJoinerChar":C
    .restart local v31    # "globalJoinerChar":C
    :cond_2ab
    nop

    .line 1222
    :goto_2ac
    sget-object v5, Landroid/icu/util/MeasureUnit$MeasurePrefix;->ONE:Landroid/icu/util/MeasureUnit$MeasurePrefix;

    if-eq v1, v5, :cond_2d6

    .line 1223
    nop

    .line 1224
    move-object/from16 v5, v30

    const/4 v6, 0x1

    move-object/from16 v30, v1

    .end local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .local v5, "sb":Ljava/lang/StringBuilder;
    .local v30, "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    invoke-static {v3, v5, v6, v6}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v1

    .line 1233
    .local v1, "prefixCompiled":Ljava/lang/String;
    sget-object v6, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne v8, v6, :cond_2c6

    .line 1234
    iget-object v6, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    invoke-static {v7, v6}, Landroid/icu/lang/UCharacter;->toLowerCase(Landroid/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    .line 1236
    :cond_2c6
    move-object/from16 v38, v3

    const/4 v6, 0x1

    .end local v3    # "prefixPattern":Ljava/lang/String;
    .local v38, "prefixPattern":Ljava/lang/String;
    new-array v3, v6, [Ljava/lang/CharSequence;

    iget-object v6, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    aput-object v6, v3, v28

    invoke-static {v1, v3}, Landroid/icu/impl/SimpleFormatterImpl;->formatCompiledPattern(Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    goto :goto_2dc

    .line 1222
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v38    # "prefixPattern":Ljava/lang/String;
    .local v1, "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .restart local v3    # "prefixPattern":Ljava/lang/String;
    .local v30, "sb":Ljava/lang/StringBuilder;
    :cond_2d6
    move-object/from16 v38, v3

    move-object/from16 v5, v30

    move-object/from16 v30, v1

    .line 1240
    .end local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .end local v3    # "prefixPattern":Ljava/lang/String;
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .local v30, "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .restart local v38    # "prefixPattern":Ljava/lang/String;
    :goto_2dc
    const/4 v1, 0x1

    if-eq v14, v1, :cond_301

    .line 1241
    nop

    .line 1242
    invoke-static {v13, v0}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v3

    .line 1241
    invoke-static {v3, v5, v1, v1}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v3

    .line 1251
    .local v3, "dimensionalityCompiled":Ljava/lang/String;
    sget-object v1, Landroid/icu/number/NumberFormatter$UnitWidth;->FULL_NAME:Landroid/icu/number/NumberFormatter$UnitWidth;

    if-ne v8, v1, :cond_2f4

    .line 1252
    iget-object v1, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    invoke-static {v7, v1}, Landroid/icu/lang/UCharacter;->toLowerCase(Landroid/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    .line 1254
    :cond_2f4
    const/4 v1, 0x1

    new-array v6, v1, [Ljava/lang/CharSequence;

    iget-object v1, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    aput-object v1, v6, v28

    .line 1255
    invoke-static {v3, v6}, Landroid/icu/impl/SimpleFormatterImpl;->formatCompiledPattern(Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    .line 1258
    .end local v3    # "dimensionalityCompiled":Ljava/lang/String;
    :cond_301
    aget-object v1, v2, v34

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_313

    .line 1260
    iget-object v1, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    aput-object v1, v2, v34

    move-object/from16 v6, v21

    const/4 v3, 0x2

    const/16 v17, 0x1

    goto :goto_328

    .line 1263
    :cond_313
    const/4 v3, 0x2

    new-array v1, v3, [Ljava/lang/CharSequence;

    aget-object v6, v2, v34

    aput-object v6, v1, v28

    iget-object v6, v4, Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;->coreUnit:Ljava/lang/String;

    const/16 v17, 0x1

    aput-object v6, v1, v17

    move-object/from16 v6, v21

    .end local v21    # "timesPatternFormatter":Ljava/lang/String;
    .local v6, "timesPatternFormatter":Ljava/lang/String;
    invoke-static {v6, v1}, Landroid/icu/impl/SimpleFormatterImpl;->formatCompiledPattern(Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v34

    .line 1177
    .end local v0    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v4    # "r":Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;
    .end local v33    # "plural_":Landroid/icu/impl/StandardPlural;
    .end local v34    # "pluralIndex":I
    :goto_328
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v4, p3

    move-object/from16 v21, v6

    move-object/from16 v1, v30

    move-object/from16 v0, v35

    move/from16 v6, v37

    move-object/from16 v3, v38

    move-object/from16 v30, v5

    move-object/from16 v5, v36

    goto/16 :goto_24e

    .line 1205
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "timesPatternFormatter":Ljava/lang/String;
    .end local v38    # "prefixPattern":Ljava/lang/String;
    .restart local v0    # "plural":Landroid/icu/impl/StandardPlural;
    .restart local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .local v3, "prefixPattern":Ljava/lang/String;
    .restart local v4    # "r":Landroid/icu/impl/number/LongNameHandler$ExtractCorePatternResult;
    .restart local v21    # "timesPatternFormatter":Ljava/lang/String;
    .local v30, "sb":Ljava/lang/StringBuilder;
    .restart local v33    # "plural_":Landroid/icu/impl/StandardPlural;
    .restart local v34    # "pluralIndex":I
    :cond_33c
    move-object/from16 v5, v30

    move-object/from16 v30, v1

    .end local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .local v30, "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1

    .line 1177
    .end local v0    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v33    # "plural_":Landroid/icu/impl/StandardPlural;
    .end local v34    # "pluralIndex":I
    .end local p3    # "singleUnitArray":[Ljava/lang/String;
    .restart local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .local v4, "singleUnitArray":[Ljava/lang/String;
    .local v30, "sb":Ljava/lang/StringBuilder;
    :cond_346
    move-object/from16 v35, v0

    move-object/from16 v38, v3

    move-object/from16 p3, v4

    move-object/from16 v6, v21

    move-object/from16 v5, v30

    const/4 v3, 0x2

    move-object/from16 v30, v1

    .line 1034
    .end local v1    # "prefix":Landroid/icu/util/MeasureUnit$MeasurePrefix;
    .end local v3    # "prefixPattern":Ljava/lang/String;
    .end local v4    # "singleUnitArray":[Ljava/lang/String;
    .end local v12    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .end local v13    # "dimensionalityPrefixPatterns":[Ljava/lang/String;
    .end local v14    # "dimensionality":I
    .end local v19    # "gender":Ljava/lang/String;
    .end local v21    # "timesPatternFormatter":Ljava/lang/String;
    .end local v23    # "singlePluralCategory":Ljava/lang/String;
    .end local v29    # "singleCaseVariant":Ljava/lang/String;
    .end local v30    # "sb":Ljava/lang/StringBuilder;
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .restart local v6    # "timesPatternFormatter":Ljava/lang/String;
    add-int/lit8 v11, v11, 0x1

    move-object v9, v2

    move-object v12, v5

    move-object v14, v6

    move-object v4, v15

    move-object/from16 v6, v16

    move-object/from16 v0, v20

    move-object/from16 v1, v22

    move-object/from16 v2, v24

    move-object/from16 v13, v26

    move-object/from16 v19, v27

    move/from16 v3, v31

    move-object/from16 v15, v32

    move-object/from16 v5, v35

    goto/16 :goto_a9

    .line 1059
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v26    # "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v27    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .end local v31    # "globalJoinerChar":C
    .end local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local v1, "simpleUnit":Landroid/icu/util/MeasureUnit;
    .restart local v2    # "singleCaseVariant":Ljava/lang/String;
    .local v3, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .local v4, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v6, "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v12, "sb":Ljava/lang/StringBuilder;
    .local v13, "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v15, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .restart local v21    # "timesPatternFormatter":Ljava/lang/String;
    .restart local v23    # "singlePluralCategory":Ljava/lang/String;
    .local p3, "globalJoinerChar":C
    :cond_36d
    move-object v5, v12

    move-object/from16 v32, v15

    move-object v12, v3

    move-object v15, v4

    .end local v3    # "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .end local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .local v12, "singleUnit":Landroid/icu/impl/units/SingleUnitImpl;
    .local v15, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported sinlgeUnit: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1060
    invoke-virtual {v12}, Landroid/icu/impl/units/SingleUnitImpl;->getSimpleUnitID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1034
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v20    # "pluralCategory":Ljava/lang/String;
    .end local v21    # "timesPatternFormatter":Ljava/lang/String;
    .end local v22    # "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .end local v23    # "singlePluralCategory":Ljava/lang/String;
    .end local v24    # "caseVariant":Ljava/lang/String;
    .end local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local v0, "pluralCategory":Ljava/lang/String;
    .local v1, "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .local v2, "caseVariant":Ljava/lang/String;
    .restart local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .local v12, "sb":Ljava/lang/StringBuilder;
    .local v14, "timesPatternFormatter":Ljava/lang/String;
    .local v15, "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local v19, "simpleUnit":Landroid/icu/util/MeasureUnit;
    :cond_38f
    move/from16 v31, p3

    move-object/from16 v22, v1

    move-object/from16 v24, v2

    move-object/from16 v16, v6

    move-object v2, v9

    move-object v5, v12

    move-object/from16 v26, v13

    move-object v6, v14

    move-object/from16 v32, v15

    const/16 v28, 0x0

    move-object v15, v4

    .line 1268
    .end local v1    # "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .end local v2    # "caseVariant":Ljava/lang/String;
    .end local v4    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v11    # "singleUnitIndex":I
    .end local v12    # "sb":Ljava/lang/StringBuilder;
    .end local v13    # "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v14    # "timesPatternFormatter":Ljava/lang/String;
    .end local p3    # "globalJoinerChar":C
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .local v6, "timesPatternFormatter":Ljava/lang/String;
    .local v15, "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v22    # "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .restart local v24    # "caseVariant":Ljava/lang/String;
    .restart local v26    # "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .restart local v31    # "globalJoinerChar":C
    .restart local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    invoke-static {}, Landroid/icu/impl/StandardPlural;->values()[Landroid/icu/impl/StandardPlural;

    move-result-object v1

    array-length v3, v1

    move/from16 v4, v28

    :goto_3a8
    if-ge v4, v3, :cond_40e

    aget-object v9, v1, v4

    .line 1269
    .local v9, "plural":Landroid/icu/impl/StandardPlural;
    invoke-virtual {v9}, Landroid/icu/impl/StandardPlural;->ordinal()I

    move-result v10

    .line 1270
    .local v10, "pluralIndex":I
    aget-object v11, v32, v10

    sget-object v12, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->BEGINNING:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    const-string v13, "{0}"

    if-ne v11, v12, :cond_3d3

    .line 1271
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 1272
    .local v11, "tmp":Ljava/lang/StringBuilder;
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1273
    move/from16 v12, v31

    .end local v31    # "globalJoinerChar":C
    .local v12, "globalJoinerChar":C
    if-eqz v12, :cond_3c7

    .line 1274
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1276
    :cond_3c7
    aget-object v13, v2, v10

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1277
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v2, v10

    .end local v11    # "tmp":Ljava/lang/StringBuilder;
    goto :goto_408

    .line 1278
    .end local v12    # "globalJoinerChar":C
    .restart local v31    # "globalJoinerChar":C
    :cond_3d3
    move/from16 v12, v31

    .end local v31    # "globalJoinerChar":C
    .restart local v12    # "globalJoinerChar":C
    aget-object v11, v32, v10

    sget-object v14, Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;->END:Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;

    if-ne v11, v14, :cond_408

    .line 1279
    if-eqz v12, :cond_3f2

    .line 1280
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v14, v2, v10

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v2, v10

    .line 1282
    :cond_3f2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v14, v2, v10

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v2, v10

    goto :goto_409

    .line 1278
    :cond_408
    :goto_408
    nop

    .line 1268
    .end local v9    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v10    # "pluralIndex":I
    :goto_409
    add-int/lit8 v4, v4, 0x1

    move/from16 v31, v12

    goto :goto_3a8

    .line 1285
    .end local v12    # "globalJoinerChar":C
    .restart local v31    # "globalJoinerChar":C
    :cond_40e
    return-void

    .line 974
    .end local v0    # "pluralCategory":Ljava/lang/String;
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "timesPatternFormatter":Ljava/lang/String;
    .end local v15    # "derivedPowerCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v16    # "derivedTimesCases":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v18    # "timesPattern":Ljava/lang/String;
    .end local v19    # "simpleUnit":Landroid/icu/util/MeasureUnit;
    .end local v22    # "singleUnits":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/icu/impl/units/SingleUnitImpl;>;"
    .end local v24    # "caseVariant":Ljava/lang/String;
    .end local v26    # "derivedTimesPlurals":Landroid/icu/impl/number/LongNameHandler$DerivedComponents;
    .end local v31    # "globalJoinerChar":C
    .end local v32    # "globalPlaceholder":[Landroid/icu/impl/number/LongNameHandler$PlaceholderPosition;
    .local p3, "caseVariant":Ljava/lang/String;
    :cond_40f
    move-object v2, v9

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Mixed units not supported by LongNameHandler"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_418
    .packed-switch 0x30
        :pswitch_21e
        :pswitch_1ff
    .end packed-switch
.end method

.method private blacklist simpleFormatsToModifiers([Ljava/lang/String;Landroid/icu/text/NumberFormat$Field;)V
    .registers 12
    .param p1, "simpleFormats"    # [Ljava/lang/String;
    .param p2, "field"    # Landroid/icu/text/NumberFormat$Field;

    .line 1291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1292
    .local v0, "sb":Ljava/lang/StringBuilder;
    sget-object v1, Landroid/icu/impl/StandardPlural;->VALUES:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/StandardPlural;

    .line 1293
    .local v2, "plural":Landroid/icu/impl/StandardPlural;
    invoke-static {p1, v2}, Landroid/icu/impl/number/LongNameHandler;->getWithPlural([Ljava/lang/String;Landroid/icu/impl/StandardPlural;)Ljava/lang/String;

    move-result-object v3

    .line 1294
    .local v3, "simpleFormat":Ljava/lang/String;
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v3, v0, v5, v4}, Landroid/icu/impl/SimpleFormatterImpl;->compileToStringMinMaxArguments(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;II)Ljava/lang/String;

    move-result-object v4

    .line 1295
    .local v4, "compiled":Ljava/lang/String;
    new-instance v6, Landroid/icu/impl/number/Modifier$Parameters;

    invoke-direct {v6}, Landroid/icu/impl/number/Modifier$Parameters;-><init>()V

    .line 1296
    .local v6, "parameters":Landroid/icu/impl/number/Modifier$Parameters;
    iput-object p0, v6, Landroid/icu/impl/number/Modifier$Parameters;->obj:Landroid/icu/impl/number/ModifierStore;

    .line 1297
    const/4 v7, 0x0

    iput-object v7, v6, Landroid/icu/impl/number/Modifier$Parameters;->signum:Landroid/icu/impl/number/Modifier$Signum;

    .line 1298
    iput-object v2, v6, Landroid/icu/impl/number/Modifier$Parameters;->plural:Landroid/icu/impl/StandardPlural;

    .line 1299
    iget-object v7, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    new-instance v8, Landroid/icu/impl/number/SimpleModifier;

    invoke-direct {v8, v4, p2, v5, v6}, Landroid/icu/impl/number/SimpleModifier;-><init>(Ljava/lang/String;Ljava/text/Format$Field;ZLandroid/icu/impl/number/Modifier$Parameters;)V

    invoke-interface {v7, v2, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1300
    .end local v2    # "plural":Landroid/icu/impl/StandardPlural;
    .end local v3    # "simpleFormat":Ljava/lang/String;
    .end local v4    # "compiled":Ljava/lang/String;
    .end local v6    # "parameters":Landroid/icu/impl/number/Modifier$Parameters;
    goto :goto_b

    .line 1301
    :cond_38
    return-void
.end method


# virtual methods
.method public blacklist getModifier(Landroid/icu/impl/number/Modifier$Signum;Landroid/icu/impl/StandardPlural;)Landroid/icu/impl/number/Modifier;
    .registers 4
    .param p1, "signum"    # Landroid/icu/impl/number/Modifier$Signum;
    .param p2, "plural"    # Landroid/icu/impl/StandardPlural;

    .line 1362
    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/impl/number/Modifier;

    return-object v0
.end method

.method public blacklist processQuantity(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;
    .registers 5
    .param p1, "quantity"    # Landroid/icu/impl/number/DecimalQuantity;

    .line 1337
    iget-object v0, p0, Landroid/icu/impl/number/LongNameHandler;->parent:Landroid/icu/impl/number/MicroPropsGenerator;

    invoke-interface {v0, p1}, Landroid/icu/impl/number/MicroPropsGenerator;->processQuantity(Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/number/MicroProps;

    move-result-object v0

    .line 1338
    .local v0, "micros":Landroid/icu/impl/number/MicroProps;
    iget-object v1, v0, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    iget-object v2, p0, Landroid/icu/impl/number/LongNameHandler;->rules:Landroid/icu/text/PluralRules;

    invoke-static {v1, v2, p1}, Landroid/icu/impl/number/RoundingUtils;->getPluralSafe(Landroid/icu/number/Precision;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/StandardPlural;

    move-result-object v1

    .line 1339
    .local v1, "pluralForm":Landroid/icu/impl/StandardPlural;
    iget-object v2, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/impl/number/Modifier;

    iput-object v2, v0, Landroid/icu/impl/number/MicroProps;->modOuter:Landroid/icu/impl/number/Modifier;

    .line 1340
    iget-object v2, p0, Landroid/icu/impl/number/LongNameHandler;->gender:Ljava/lang/String;

    iput-object v2, v0, Landroid/icu/impl/number/MicroProps;->gender:Ljava/lang/String;

    .line 1341
    return-object v0
.end method

.method public blacklist processQuantityWithMicros(Landroid/icu/impl/number/DecimalQuantity;Landroid/icu/impl/number/MicroProps;)Landroid/icu/impl/number/MicroProps;
    .registers 5
    .param p1, "quantity"    # Landroid/icu/impl/number/DecimalQuantity;
    .param p2, "micros"    # Landroid/icu/impl/number/MicroProps;

    .line 1354
    iget-object v0, p2, Landroid/icu/impl/number/MicroProps;->rounder:Landroid/icu/number/Precision;

    iget-object v1, p0, Landroid/icu/impl/number/LongNameHandler;->rules:Landroid/icu/text/PluralRules;

    invoke-static {v0, v1, p1}, Landroid/icu/impl/number/RoundingUtils;->getPluralSafe(Landroid/icu/number/Precision;Landroid/icu/text/PluralRules;Landroid/icu/impl/number/DecimalQuantity;)Landroid/icu/impl/StandardPlural;

    move-result-object v0

    .line 1355
    .local v0, "pluralForm":Landroid/icu/impl/StandardPlural;
    iget-object v1, p0, Landroid/icu/impl/number/LongNameHandler;->modifiers:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/impl/number/Modifier;

    iput-object v1, p2, Landroid/icu/impl/number/MicroProps;->modOuter:Landroid/icu/impl/number/Modifier;

    .line 1356
    return-object p2
.end method
