.class Landroid/icu/message2/MFDataModelFormatter;
.super Ljava/lang/Object;
.source "MFDataModelFormatter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;,
        Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;,
        Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_REGISTY:Landroid/icu/message2/MFFunctionRegistry;


# instance fields
.field private final blacklist customFunctions:Landroid/icu/message2/MFFunctionRegistry;

.field private final blacklist dm:Landroid/icu/message2/MFDataModel$Message;

.field private final blacklist locale:Ljava/util/Locale;

.field private final blacklist standardFunctions:Landroid/icu/message2/MFFunctionRegistry;


# direct methods
.method public static synthetic blacklist $r8$lambda$1lPSelMsC2Kt6GH9W2XeW7KziyY(Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;)I
    .registers 2

    invoke-static {p0, p1}, Landroid/icu/message2/MFDataModelFormatter;->sortVariants(Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 48
    invoke-static {}, Landroid/icu/message2/MFFunctionRegistry;->builder()Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/message2/MFFunctionRegistry$Builder;->build()Landroid/icu/message2/MFFunctionRegistry;

    move-result-object v0

    sput-object v0, Landroid/icu/message2/MFDataModelFormatter;->EMPTY_REGISTY:Landroid/icu/message2/MFFunctionRegistry;

    return-void
.end method

.method constructor blacklist <init>(Landroid/icu/message2/MFDataModel$Message;Ljava/util/Locale;Landroid/icu/message2/MFFunctionRegistry;)V
    .registers 9
    .param p1, "dm"    # Landroid/icu/message2/MFDataModel$Message;
    .param p2, "locale"    # Ljava/util/Locale;
    .param p3, "customFunctionRegistry"    # Landroid/icu/message2/MFFunctionRegistry;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p2, p0, Landroid/icu/message2/MFDataModelFormatter;->locale:Ljava/util/Locale;

    .line 53
    iput-object p1, p0, Landroid/icu/message2/MFDataModelFormatter;->dm:Landroid/icu/message2/MFDataModel$Message;

    .line 54
    nop

    .line 55
    if-nez p3, :cond_d

    sget-object v0, Landroid/icu/message2/MFDataModelFormatter;->EMPTY_REGISTY:Landroid/icu/message2/MFFunctionRegistry;

    goto :goto_e

    :cond_d
    move-object v0, p3

    :goto_e
    iput-object v0, p0, Landroid/icu/message2/MFDataModelFormatter;->customFunctions:Landroid/icu/message2/MFFunctionRegistry;

    .line 57
    nop

    .line 58
    invoke-static {}, Landroid/icu/message2/MFFunctionRegistry;->builder()Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/DateTimeFormatterFactory;

    const-string v2, "datetime"

    invoke-direct {v1, v2}, Landroid/icu/message2/DateTimeFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0, v2, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/DateTimeFormatterFactory;

    const-string v3, "date"

    invoke-direct {v1, v3}, Landroid/icu/message2/DateTimeFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0, v3, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/DateTimeFormatterFactory;

    const-string v3, "time"

    invoke-direct {v1, v3}, Landroid/icu/message2/DateTimeFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 62
    invoke-virtual {v0, v3, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/util/Date;

    .line 63
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Landroid/icu/util/Calendar;

    .line 64
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/util/Calendar;

    .line 65
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/NumberFormatterFactory;

    const-string v2, "number"

    invoke-direct {v1, v2}, Landroid/icu/message2/NumberFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0, v2, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/NumberFormatterFactory;

    const-string v3, "integer"

    invoke-direct {v1, v3}, Landroid/icu/message2/NumberFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0, v3, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/lang/Integer;

    .line 70
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/lang/Double;

    .line 71
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/lang/Number;

    .line 72
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Landroid/icu/util/CurrencyAmount;

    .line 73
    invoke-virtual {v0, v1, v2}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/IdentityFormatterFactory;

    invoke-direct {v1}, Landroid/icu/message2/IdentityFormatterFactory;-><init>()V

    .line 76
    const-string v4, "string"

    invoke-virtual {v0, v4, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setFormatter(Ljava/lang/String;Landroid/icu/message2/FormatterFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    .line 77
    invoke-virtual {v0, v1, v4}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    const-class v1, Ljava/lang/CharSequence;

    .line 78
    invoke-virtual {v0, v1, v4}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setDefaultFormatterNameForType(Ljava/lang/Class;Ljava/lang/String;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/NumberFormatterFactory;

    invoke-direct {v1, v2}, Landroid/icu/message2/NumberFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 81
    invoke-virtual {v0, v2, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setSelector(Ljava/lang/String;Landroid/icu/message2/SelectorFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/NumberFormatterFactory;

    invoke-direct {v1, v3}, Landroid/icu/message2/NumberFormatterFactory;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-virtual {v0, v3, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setSelector(Ljava/lang/String;Landroid/icu/message2/SelectorFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/TextSelectorFactory;

    invoke-direct {v1}, Landroid/icu/message2/TextSelectorFactory;-><init>()V

    .line 83
    invoke-virtual {v0, v4, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setSelector(Ljava/lang/String;Landroid/icu/message2/SelectorFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    new-instance v1, Landroid/icu/message2/TextSelectorFactory;

    invoke-direct {v1}, Landroid/icu/message2/TextSelectorFactory;-><init>()V

    .line 84
    const-string v2, "icu:gender"

    invoke-virtual {v0, v2, v1}, Landroid/icu/message2/MFFunctionRegistry$Builder;->setSelector(Ljava/lang/String;Landroid/icu/message2/SelectorFactory;)Landroid/icu/message2/MFFunctionRegistry$Builder;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Landroid/icu/message2/MFFunctionRegistry$Builder;->build()Landroid/icu/message2/MFFunctionRegistry;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/message2/MFDataModelFormatter;->standardFunctions:Landroid/icu/message2/MFFunctionRegistry;

    .line 86
    return-void
.end method

.method private static blacklist convertOptions(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/icu/message2/MFDataModel$Option;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 459
    .local p0, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/icu/message2/MFDataModel$Option;>;"
    .local p1, "localVars":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .local p2, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 460
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/message2/MFDataModel$Option;

    .line 461
    .local v2, "option":Landroid/icu/message2/MFDataModel$Option;
    iget-object v3, v2, Landroid/icu/message2/MFDataModel$Option;->name:Ljava/lang/String;

    iget-object v4, v2, Landroid/icu/message2/MFDataModel$Option;->value:Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;

    invoke-static {v4, p1, p2}, Landroid/icu/message2/MFDataModelFormatter;->resolveLiteralOrVariable(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    .end local v2    # "option":Landroid/icu/message2/MFDataModel$Option;
    goto :goto_d

    .line 463
    :cond_25
    return-object v0
.end method

.method private blacklist findBestMatchingPattern(Landroid/icu/message2/MFDataModel$SelectMessage;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/MFDataModel$Pattern;
    .registers 21
    .param p1, "sm"    # Landroid/icu/message2/MFDataModel$SelectMessage;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/message2/MFDataModel$SelectMessage;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/icu/message2/MFDataModel$Pattern;"
        }
    .end annotation

    .line 134
    .local p2, "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .local p3, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    .line 141
    .local v4, "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    iget-object v5, v1, Landroid/icu/message2/MFDataModel$SelectMessage;->selectors:Ljava/util/List;

    .line 143
    .local v5, "selectors":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Expression;>;"
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 145
    .local v6, "res":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;>;"
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_18
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/icu/message2/MFDataModel$Expression;

    .line 147
    .local v8, "sel":Landroid/icu/message2/MFDataModel$Expression;
    invoke-direct {v0, v8, v2, v3}, Landroid/icu/message2/MFDataModelFormatter;->formatExpression(Landroid/icu/message2/MFDataModel$Expression;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/FormattedPlaceholder;

    move-result-object v9

    .line 148
    .local v9, "fph":Landroid/icu/message2/FormattedPlaceholder;
    const/4 v10, 0x0

    .line 149
    .local v10, "functionName":Ljava/lang/String;
    const/4 v11, 0x0

    .line 150
    .local v11, "argument":Ljava/lang/Object;
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 151
    .local v12, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    instance-of v13, v13, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;

    if-eqz v13, :cond_47

    .line 152
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;

    .line 153
    .local v13, "re":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    iget-object v11, v13, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->argument:Ljava/lang/Object;

    .line 154
    iget-object v10, v13, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->functionName:Ljava/lang/String;

    .line 155
    iget-object v14, v13, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->options:Ljava/util/Map;

    invoke-interface {v12, v14}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 156
    .end local v13    # "re":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    goto :goto_86

    :cond_47
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    instance-of v13, v13, Landroid/icu/message2/MFDataModel$VariableExpression;

    if-eqz v13, :cond_68

    .line 157
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/icu/message2/MFDataModel$VariableExpression;

    .line 158
    .local v13, "ve":Landroid/icu/message2/MFDataModel$VariableExpression;
    iget-object v14, v13, Landroid/icu/message2/MFDataModel$VariableExpression;->arg:Landroid/icu/message2/MFDataModel$VariableRef;

    invoke-static {v14, v2, v3}, Landroid/icu/message2/MFDataModelFormatter;->resolveLiteralOrVariable(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v11

    .line 159
    iget-object v14, v13, Landroid/icu/message2/MFDataModel$VariableExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    instance-of v14, v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v14, :cond_85

    .line 160
    iget-object v14, v13, Landroid/icu/message2/MFDataModel$VariableExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    check-cast v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    iget-object v10, v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    goto :goto_85

    .line 162
    .end local v13    # "ve":Landroid/icu/message2/MFDataModel$VariableExpression;
    :cond_68
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    instance-of v13, v13, Landroid/icu/message2/MFDataModel$LiteralExpression;

    if-eqz v13, :cond_85

    .line 163
    invoke-virtual {v9}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/icu/message2/MFDataModel$LiteralExpression;

    .line 164
    .local v13, "le":Landroid/icu/message2/MFDataModel$LiteralExpression;
    iget-object v11, v13, Landroid/icu/message2/MFDataModel$LiteralExpression;->arg:Landroid/icu/message2/MFDataModel$Literal;

    .line 165
    iget-object v14, v13, Landroid/icu/message2/MFDataModel$LiteralExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    instance-of v14, v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v14, :cond_86

    .line 166
    iget-object v14, v13, Landroid/icu/message2/MFDataModel$LiteralExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    check-cast v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    iget-object v10, v14, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    goto :goto_86

    .line 162
    .end local v13    # "le":Landroid/icu/message2/MFDataModel$LiteralExpression;
    :cond_85
    :goto_85
    nop

    .line 169
    :cond_86
    :goto_86
    iget-object v13, v0, Landroid/icu/message2/MFDataModelFormatter;->standardFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v13, v10}, Landroid/icu/message2/MFFunctionRegistry;->getSelector(Ljava/lang/String;)Landroid/icu/message2/SelectorFactory;

    move-result-object v13

    .line 170
    .local v13, "funcFactory":Landroid/icu/message2/SelectorFactory;
    if-nez v13, :cond_94

    .line 171
    iget-object v14, v0, Landroid/icu/message2/MFDataModelFormatter;->customFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v14, v10}, Landroid/icu/message2/MFFunctionRegistry;->getSelector(Ljava/lang/String;)Landroid/icu/message2/SelectorFactory;

    move-result-object v13

    .line 174
    :cond_94
    if-eqz v13, :cond_a7

    .line 175
    iget-object v14, v0, Landroid/icu/message2/MFDataModelFormatter;->locale:Ljava/util/Locale;

    invoke-interface {v13, v14, v12}, Landroid/icu/message2/SelectorFactory;->createSelector(Ljava/util/Locale;Ljava/util/Map;)Landroid/icu/message2/Selector;

    move-result-object v14

    .line 176
    .local v14, "selectorFunction":Landroid/icu/message2/Selector;
    new-instance v15, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;

    invoke-direct {v15, v11, v12, v14}, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;-><init>(Ljava/lang/Object;Ljava/util/Map;Landroid/icu/message2/Selector;)V

    .line 178
    .local v15, "rs":Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;
    invoke-interface {v6, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    .end local v14    # "selectorFunction":Landroid/icu/message2/Selector;
    .end local v15    # "rs":Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;
    nop

    .line 182
    .end local v8    # "sel":Landroid/icu/message2/MFDataModel$Expression;
    .end local v9    # "fph":Landroid/icu/message2/FormattedPlaceholder;
    .end local v10    # "functionName":Ljava/lang/String;
    .end local v11    # "argument":Ljava/lang/Object;
    .end local v12    # "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v13    # "funcFactory":Landroid/icu/message2/SelectorFactory;
    goto/16 :goto_18

    .line 180
    .restart local v8    # "sel":Landroid/icu/message2/MFDataModel$Expression;
    .restart local v9    # "fph":Landroid/icu/message2/FormattedPlaceholder;
    .restart local v10    # "functionName":Ljava/lang/String;
    .restart local v11    # "argument":Ljava/lang/Object;
    .restart local v12    # "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v13    # "funcFactory":Landroid/icu/message2/SelectorFactory;
    :cond_a7
    new-instance v7, Ljava/lang/IllegalArgumentException;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Unknown selector type: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v7, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 187
    .end local v8    # "sel":Landroid/icu/message2/MFDataModel$Expression;
    .end local v9    # "fph":Landroid/icu/message2/FormattedPlaceholder;
    .end local v10    # "functionName":Ljava/lang/String;
    .end local v11    # "argument":Ljava/lang/Object;
    .end local v12    # "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v13    # "funcFactory":Landroid/icu/message2/SelectorFactory;
    :cond_c0
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_224

    .line 198
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 200
    .local v7, "pref":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_d0
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_133

    .line 202
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 204
    .local v9, "keys":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v10, v1, Landroid/icu/message2/MFDataModel$SelectMessage;->variants:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_e1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_123

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/icu/message2/MFDataModel$Variant;

    .line 206
    .local v11, "var":Landroid/icu/message2/MFDataModel$Variant;
    iget-object v12, v11, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 208
    .local v12, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    instance-of v13, v12, Landroid/icu/message2/MFDataModel$CatchallKey;

    if-eqz v13, :cond_ff

    .line 209
    const-string v13, "*"

    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_122

    .line 210
    :cond_ff
    instance-of v13, v12, Landroid/icu/message2/MFDataModel$Literal;

    if-eqz v13, :cond_10c

    .line 213
    move-object v13, v12

    check-cast v13, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v13, v13, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 215
    .local v13, "ks":Ljava/lang/String;
    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    .end local v13    # "ks":Ljava/lang/String;
    goto :goto_122

    .line 217
    :cond_10c
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Literal expected, but got "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 219
    .end local v11    # "var":Landroid/icu/message2/MFDataModel$Variant;
    .end local v12    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    :goto_122
    goto :goto_e1

    .line 221
    :cond_123
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;

    .line 223
    .local v10, "rv":Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;
    invoke-direct {v0, v10, v9}, Landroid/icu/message2/MFDataModelFormatter;->matchSelectorKeys(Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    .line 225
    .local v11, "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    .end local v9    # "keys":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "rv":Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;
    .end local v11    # "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    add-int/lit8 v8, v8, 0x1

    goto :goto_d0

    .line 233
    .end local v8    # "i":I
    :cond_133
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 235
    .local v8, "vars":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Variant;>;"
    iget-object v9, v1, Landroid/icu/message2/MFDataModel$SelectMessage;->variants:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_13e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v11, "Literal expected"

    if-eqz v10, :cond_191

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/icu/message2/MFDataModel$Variant;

    .line 237
    .local v10, "var":Landroid/icu/message2/MFDataModel$Variant;
    const/4 v12, 0x0

    .line 238
    .local v12, "found":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_14e
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_185

    .line 240
    iget-object v14, v10, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 242
    .local v14, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    instance-of v15, v14, Landroid/icu/message2/MFDataModel$CatchallKey;

    if-eqz v15, :cond_163

    .line 244
    add-int/lit8 v12, v12, 0x1

    .line 245
    goto :goto_180

    .line 248
    :cond_163
    instance-of v15, v14, Landroid/icu/message2/MFDataModel$Literal;

    if-nez v15, :cond_16a

    .line 249
    invoke-static {v11}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 252
    :cond_16a
    move-object v15, v14

    check-cast v15, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v15, v15, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 254
    .local v15, "ks":Ljava/lang/String;
    invoke-interface {v7, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    check-cast v0, Ljava/util/List;

    .line 256
    .local v0, "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_185

    .line 258
    add-int/lit8 v12, v12, 0x1

    .line 259
    nop

    .line 238
    .end local v0    # "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v14    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    .end local v15    # "ks":Ljava/lang/String;
    :goto_180
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    goto :goto_14e

    .line 266
    .end local v13    # "i":I
    :cond_185
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ne v12, v0, :cond_18e

    .line 268
    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 270
    .end local v10    # "var":Landroid/icu/message2/MFDataModel$Variant;
    .end local v12    # "found":I
    :cond_18e
    move-object/from16 v0, p0

    goto :goto_13e

    .line 276
    :cond_191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 278
    .local v0, "sortable":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;>;"
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_19a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1b0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/icu/message2/MFDataModel$Variant;

    .line 280
    .restart local v10    # "var":Landroid/icu/message2/MFDataModel$Variant;
    new-instance v12, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v10}, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;-><init>(ILandroid/icu/message2/MFDataModel$Variant;)V

    .line 282
    .local v12, "tuple":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    .end local v10    # "var":Landroid/icu/message2/MFDataModel$Variant;
    .end local v12    # "tuple":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    goto :goto_19a

    .line 285
    :cond_1b0
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    .line 287
    .local v9, "len":I
    add-int/lit8 v10, v9, -0x1

    .line 289
    .local v10, "i":I
    :goto_1b6
    if-ltz v10, :cond_20e

    .line 291
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 293
    .local v12, "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    .line 295
    .local v13, "minpref":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1c6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1fe

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;

    .line 297
    .local v15, "tuple":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    move/from16 v16, v13

    .line 299
    .local v16, "matchpref":I
    iget-object v1, v15, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->variant:Landroid/icu/message2/MFDataModel$Variant;

    iget-object v1, v1, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 301
    .local v1, "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$CatchallKey;

    if-nez v2, :cond_1f5

    .line 303
    instance-of v2, v1, Landroid/icu/message2/MFDataModel$Literal;

    if-nez v2, :cond_1e9

    .line 304
    invoke-static {v11}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 307
    :cond_1e9
    move-object v2, v1

    check-cast v2, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v2, v2, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 309
    .local v2, "ks":Ljava/lang/String;
    invoke-interface {v12, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v16

    move/from16 v2, v16

    goto :goto_1f7

    .line 301
    .end local v2    # "ks":Ljava/lang/String;
    :cond_1f5
    move/from16 v2, v16

    .line 312
    .end local v16    # "matchpref":I
    .local v2, "matchpref":I
    :goto_1f7
    iput v2, v15, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->integer:I

    .line 313
    .end local v1    # "key":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    .end local v2    # "matchpref":I
    .end local v15    # "tuple":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto :goto_1c6

    .line 315
    :cond_1fe
    new-instance v1, Landroid/icu/message2/MFDataModelFormatter$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/icu/message2/MFDataModelFormatter$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 317
    nop

    .end local v12    # "matches":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v13    # "minpref":I
    add-int/lit8 v10, v10, -0x1

    .line 318
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto :goto_1b6

    .line 320
    :cond_20e
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;

    .line 322
    .local v1, "var":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    iget-object v2, v1, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->variant:Landroid/icu/message2/MFDataModel$Variant;

    iget-object v2, v2, Landroid/icu/message2/MFDataModel$Variant;->value:Landroid/icu/message2/MFDataModel$Pattern;

    .line 325
    .end local v4    # "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    .local v2, "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    if-eqz v2, :cond_21c

    .line 331
    return-object v2

    .line 327
    :cond_21c
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v11, "The selection went wrong, cannot select any option."

    invoke-direct {v4, v11}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 188
    .end local v0    # "sortable":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;>;"
    .end local v1    # "var":Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    .end local v2    # "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    .end local v7    # "pref":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v8    # "vars":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Variant;>;"
    .end local v9    # "len":I
    .end local v10    # "i":I
    .restart local v4    # "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    :cond_224
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Something went wrong, not enough selector functions, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 190
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " vs. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist formatExpression(Landroid/icu/message2/MFDataModel$Expression;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/FormattedPlaceholder;
    .registers 16
    .param p1, "expression"    # Landroid/icu/message2/MFDataModel$Expression;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/message2/MFDataModel$Expression;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/icu/message2/FormattedPlaceholder;"
        }
    .end annotation

    .line 476
    .local p2, "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .local p3, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const/4 v0, 0x0

    .line 477
    .local v0, "annotation":Landroid/icu/message2/MFDataModel$Annotation;
    const/4 v1, 0x0

    .line 478
    .local v1, "functionName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 479
    .local v2, "toFormat":Ljava/lang/Object;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 480
    .local v3, "options":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v4, "{\ufffd}"

    .line 482
    .local v4, "fallbackString":Ljava/lang/String;
    instance-of v5, p1, Landroid/icu/message2/MFDataModel$VariableExpression;

    const-string v6, "}"

    if-eqz v5, :cond_56

    .line 483
    move-object v5, p1

    check-cast v5, Landroid/icu/message2/MFDataModel$VariableExpression;

    .line 484
    .local v5, "varPart":Landroid/icu/message2/MFDataModel$VariableExpression;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "{$"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v5, Landroid/icu/message2/MFDataModel$VariableExpression;->arg:Landroid/icu/message2/MFDataModel$VariableRef;

    iget-object v8, v8, Landroid/icu/message2/MFDataModel$VariableRef;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 485
    iget-object v0, v5, Landroid/icu/message2/MFDataModel$VariableExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    .line 486
    iget-object v6, v5, Landroid/icu/message2/MFDataModel$VariableExpression;->arg:Landroid/icu/message2/MFDataModel$VariableRef;

    invoke-static {v6, p2, p3}, Landroid/icu/message2/MFDataModelFormatter;->resolveLiteralOrVariable(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v6

    .line 487
    .local v6, "resolved":Ljava/lang/Object;
    instance-of v7, v6, Landroid/icu/message2/FormattedPlaceholder;

    if-eqz v7, :cond_54

    .line 488
    move-object v7, v6

    check-cast v7, Landroid/icu/message2/FormattedPlaceholder;

    invoke-virtual {v7}, Landroid/icu/message2/FormattedPlaceholder;->getInput()Ljava/lang/Object;

    move-result-object v7

    .line 489
    .local v7, "input":Ljava/lang/Object;
    instance-of v8, v7, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;

    if-eqz v8, :cond_52

    .line 490
    move-object v8, v7

    check-cast v8, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;

    .line 491
    .local v8, "re":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    iget-object v2, v8, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->argument:Ljava/lang/Object;

    .line 492
    iget-object v1, v8, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->functionName:Ljava/lang/String;

    .line 493
    iget-object v9, v8, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;->options:Ljava/util/Map;

    invoke-interface {v3, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 494
    .end local v8    # "re":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    goto :goto_53

    .line 495
    :cond_52
    move-object v2, v7

    .line 497
    .end local v7    # "input":Ljava/lang/Object;
    :goto_53
    goto :goto_55

    .line 498
    :cond_54
    move-object v2, v6

    .line 500
    .end local v5    # "varPart":Landroid/icu/message2/MFDataModel$VariableExpression;
    .end local v6    # "resolved":Ljava/lang/Object;
    :goto_55
    goto :goto_a8

    :cond_56
    instance-of v5, p1, Landroid/icu/message2/MFDataModel$FunctionExpression;

    if-eqz v5, :cond_7b

    .line 502
    move-object v5, p1

    check-cast v5, Landroid/icu/message2/MFDataModel$FunctionExpression;

    .line 503
    .local v5, "fe":Landroid/icu/message2/MFDataModel$FunctionExpression;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "{:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v5, Landroid/icu/message2/MFDataModel$FunctionExpression;->annotation:Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    iget-object v8, v8, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 504
    iget-object v0, v5, Landroid/icu/message2/MFDataModel$FunctionExpression;->annotation:Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    .line 505
    .end local v5    # "fe":Landroid/icu/message2/MFDataModel$FunctionExpression;
    goto :goto_a8

    :cond_7b
    instance-of v5, p1, Landroid/icu/message2/MFDataModel$LiteralExpression;

    if-eqz v5, :cond_12b

    .line 506
    move-object v5, p1

    check-cast v5, Landroid/icu/message2/MFDataModel$LiteralExpression;

    .line 507
    .local v5, "le":Landroid/icu/message2/MFDataModel$LiteralExpression;
    iget-object v0, v5, Landroid/icu/message2/MFDataModel$LiteralExpression;->annotation:Landroid/icu/message2/MFDataModel$Annotation;

    .line 508
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "{|"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Landroid/icu/message2/MFDataModel$LiteralExpression;->arg:Landroid/icu/message2/MFDataModel$Literal;

    iget-object v7, v7, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "|}"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 509
    iget-object v6, v5, Landroid/icu/message2/MFDataModel$LiteralExpression;->arg:Landroid/icu/message2/MFDataModel$Literal;

    invoke-static {v6, p2, p3}, Landroid/icu/message2/MFDataModelFormatter;->resolveLiteralOrVariable(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v2

    .line 510
    .end local v5    # "le":Landroid/icu/message2/MFDataModel$LiteralExpression;
    nop

    .line 520
    :goto_a8
    instance-of v5, v0, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    if-eqz v5, :cond_ed

    .line 521
    move-object v5, v0

    check-cast v5, Landroid/icu/message2/MFDataModel$FunctionAnnotation;

    .line 522
    .local v5, "fa":Landroid/icu/message2/MFDataModel$FunctionAnnotation;
    if-eqz v1, :cond_e1

    iget-object v6, v5, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e1

    .line 523
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "invalid function overrides, \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\' <> \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 526
    :cond_e1
    iget-object v1, v5, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->name:Ljava/lang/String;

    .line 527
    iget-object v6, v5, Landroid/icu/message2/MFDataModel$FunctionAnnotation;->options:Ljava/util/Map;

    invoke-static {v6, p2, p3}, Landroid/icu/message2/MFDataModelFormatter;->convertOptions(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    .line 528
    .local v6, "newOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v3, v6}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .end local v5    # "fa":Landroid/icu/message2/MFDataModel$FunctionAnnotation;
    .end local v6    # "newOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    goto :goto_fc

    .line 529
    :cond_ed
    instance-of v5, v0, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    if-eqz v5, :cond_fc

    .line 531
    new-instance v5, Landroid/icu/message2/FormattedPlaceholder;

    new-instance v6, Landroid/icu/message2/PlainStringFormattedValue;

    invoke-direct {v6, v4}, Landroid/icu/message2/PlainStringFormattedValue;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, p1, v6}, Landroid/icu/message2/FormattedPlaceholder;-><init>(Ljava/lang/Object;Landroid/icu/text/FormattedValue;)V

    return-object v5

    .line 529
    :cond_fc
    :goto_fc
    nop

    .line 534
    invoke-direct {p0, v2, v1}, Landroid/icu/message2/MFDataModelFormatter;->getFormattingFunctionFactoryByName(Ljava/lang/Object;Ljava/lang/String;)Landroid/icu/message2/FormatterFactory;

    move-result-object v5

    .line 535
    .local v5, "funcFactory":Landroid/icu/message2/FormatterFactory;
    if-nez v5, :cond_10e

    .line 536
    new-instance v6, Landroid/icu/message2/FormattedPlaceholder;

    new-instance v7, Landroid/icu/message2/PlainStringFormattedValue;

    invoke-direct {v7, v4}, Landroid/icu/message2/PlainStringFormattedValue;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, p1, v7}, Landroid/icu/message2/FormattedPlaceholder;-><init>(Ljava/lang/Object;Landroid/icu/text/FormattedValue;)V

    return-object v6

    .line 538
    :cond_10e
    iget-object v6, p0, Landroid/icu/message2/MFDataModelFormatter;->locale:Ljava/util/Locale;

    invoke-interface {v5, v6, v3}, Landroid/icu/message2/FormatterFactory;->createFormatter(Ljava/util/Locale;Ljava/util/Map;)Landroid/icu/message2/Formatter;

    move-result-object v6

    .line 539
    .local v6, "ff":Landroid/icu/message2/Formatter;
    invoke-interface {v6, v2, p3}, Landroid/icu/message2/Formatter;->formatToString(Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    .line 540
    .local v7, "res":Ljava/lang/String;
    if-nez v7, :cond_11b

    .line 541
    move-object v7, v4

    .line 544
    :cond_11b
    new-instance v8, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;

    invoke-direct {v8, v2, v1, v3}, Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/util/Map;)V

    .line 545
    .local v8, "resExpression":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    new-instance v9, Landroid/icu/message2/FormattedPlaceholder;

    new-instance v10, Landroid/icu/message2/PlainStringFormattedValue;

    invoke-direct {v10, v7}, Landroid/icu/message2/PlainStringFormattedValue;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v8, v10}, Landroid/icu/message2/FormattedPlaceholder;-><init>(Ljava/lang/Object;Landroid/icu/text/FormattedValue;)V

    return-object v9

    .line 510
    .end local v5    # "funcFactory":Landroid/icu/message2/FormatterFactory;
    .end local v6    # "ff":Landroid/icu/message2/Formatter;
    .end local v7    # "res":Ljava/lang/String;
    .end local v8    # "resExpression":Landroid/icu/message2/MFDataModelFormatter$ResolvedExpression;
    :cond_12b
    instance-of v5, p1, Landroid/icu/message2/MFDataModel$Markup;

    if-eqz v5, :cond_13c

    .line 512
    new-instance v5, Landroid/icu/message2/FormattedPlaceholder;

    new-instance v6, Landroid/icu/message2/PlainStringFormattedValue;

    const-string v7, ""

    invoke-direct {v6, v7}, Landroid/icu/message2/PlainStringFormattedValue;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, p1, v6}, Landroid/icu/message2/FormattedPlaceholder;-><init>(Ljava/lang/Object;Landroid/icu/text/FormattedValue;)V

    return-object v5

    .line 514
    :cond_13c
    move-object v5, p1

    check-cast v5, Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    .line 515
    .local v5, "ue":Landroid/icu/message2/MFDataModel$UnsupportedExpression;
    iget-object v7, v5, Landroid/icu/message2/MFDataModel$UnsupportedExpression;->annotation:Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;

    iget-object v7, v7, Landroid/icu/message2/MFDataModel$UnsupportedAnnotation;->source:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 516
    .local v7, "sigil":C
    new-instance v8, Landroid/icu/message2/FormattedPlaceholder;

    new-instance v9, Landroid/icu/message2/PlainStringFormattedValue;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "{"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v9, v6}, Landroid/icu/message2/PlainStringFormattedValue;-><init>(Ljava/lang/String;)V

    invoke-direct {v8, p1, v9}, Landroid/icu/message2/FormattedPlaceholder;-><init>(Ljava/lang/Object;Landroid/icu/text/FormattedValue;)V

    return-object v8
.end method

.method private static blacklist formattingError(Ljava/lang/String;)V
    .registers 2
    .param p0, "message"    # Ljava/lang/String;

    .line 400
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getFormattingFunctionFactoryByName(Ljava/lang/Object;Ljava/lang/String;)Landroid/icu/message2/FormatterFactory;
    .registers 7
    .param p1, "toFormat"    # Ljava/lang/Object;
    .param p2, "functionName"    # Ljava/lang/String;

    .line 406
    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 407
    :cond_8
    if-nez p1, :cond_c

    .line 409
    const/4 v0, 0x0

    return-object v0

    .line 411
    :cond_c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 412
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->standardFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v1, v0}, Landroid/icu/message2/MFFunctionRegistry;->getDefaultFormatterNameForType(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p2

    .line 413
    if-nez p2, :cond_1e

    .line 414
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->customFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v1, v0}, Landroid/icu/message2/MFFunctionRegistry;->getDefaultFormatterNameForType(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p2

    .line 416
    :cond_1e
    if-eqz p2, :cond_2f

    .line 423
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_20
    iget-object v0, p0, Landroid/icu/message2/MFDataModelFormatter;->standardFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v0, p2}, Landroid/icu/message2/MFFunctionRegistry;->getFormatter(Ljava/lang/String;)Landroid/icu/message2/FormatterFactory;

    move-result-object v0

    .line 424
    .local v0, "func":Landroid/icu/message2/FormatterFactory;
    if-nez v0, :cond_2e

    .line 425
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->customFunctions:Landroid/icu/message2/MFFunctionRegistry;

    invoke-virtual {v1, p2}, Landroid/icu/message2/MFFunctionRegistry;->getFormatter(Ljava/lang/String;)Landroid/icu/message2/FormatterFactory;

    move-result-object v0

    .line 427
    :cond_2e
    return-object v0

    .line 417
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Object to format without a function, and unknown type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 419
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private blacklist matchSelectorKeys(Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;Ljava/util/List;)Ljava/util/List;
    .registers 6
    .param p1, "rv"    # Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 383
    .local p2, "keys":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v0, p1, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;->selectorFunction:Landroid/icu/message2/Selector;

    iget-object v1, p1, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;->argument:Ljava/lang/Object;

    iget-object v2, p1, Landroid/icu/message2/MFDataModelFormatter$ResolvedSelector;->options:Ljava/util/Map;

    invoke-interface {v0, v1, p2, v2}, Landroid/icu/message2/Selector;->matches(Ljava/lang/Object;Ljava/util/List;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private blacklist resolveDeclarations(Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/icu/message2/MFDataModel$Declaration;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 563
    .local p1, "declarations":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$Declaration;>;"
    .local p2, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 566
    .local v0, "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    if-eqz p1, :cond_3f

    .line 567
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/message2/MFDataModel$Declaration;

    .line 568
    .local v2, "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    instance-of v3, v2, Landroid/icu/message2/MFDataModel$InputDeclaration;

    if-eqz v3, :cond_26

    .line 569
    move-object v3, v2

    check-cast v3, Landroid/icu/message2/MFDataModel$InputDeclaration;

    iget-object v3, v3, Landroid/icu/message2/MFDataModel$InputDeclaration;->name:Ljava/lang/String;

    .line 570
    .local v3, "name":Ljava/lang/String;
    move-object v4, v2

    check-cast v4, Landroid/icu/message2/MFDataModel$InputDeclaration;

    iget-object v4, v4, Landroid/icu/message2/MFDataModel$InputDeclaration;->value:Landroid/icu/message2/MFDataModel$VariableExpression;

    .local v4, "value":Landroid/icu/message2/MFDataModel$Expression;
    goto :goto_34

    .line 571
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "value":Landroid/icu/message2/MFDataModel$Expression;
    :cond_26
    instance-of v3, v2, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    if-eqz v3, :cond_b

    .line 572
    move-object v3, v2

    check-cast v3, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    iget-object v3, v3, Landroid/icu/message2/MFDataModel$LocalDeclaration;->name:Ljava/lang/String;

    .line 573
    .restart local v3    # "name":Ljava/lang/String;
    move-object v4, v2

    check-cast v4, Landroid/icu/message2/MFDataModel$LocalDeclaration;

    iget-object v4, v4, Landroid/icu/message2/MFDataModel$LocalDeclaration;->value:Landroid/icu/message2/MFDataModel$Expression;

    .line 582
    .restart local v4    # "value":Landroid/icu/message2/MFDataModel$Expression;
    :goto_34
    :try_start_34
    invoke-direct {p0, v4, v0, p2}, Landroid/icu/message2/MFDataModelFormatter;->formatExpression(Landroid/icu/message2/MFDataModel$Expression;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/FormattedPlaceholder;

    move-result-object v5

    .line 584
    .local v5, "fmt":Landroid/icu/message2/FormattedPlaceholder;
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_3b} :catch_3d

    .line 587
    nop

    .end local v5    # "fmt":Landroid/icu/message2/FormattedPlaceholder;
    goto :goto_3e

    .line 585
    :catch_3d
    move-exception v5

    .line 588
    .end local v2    # "declaration":Landroid/icu/message2/MFDataModel$Declaration;
    :goto_3e
    goto :goto_b

    .line 590
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "value":Landroid/icu/message2/MFDataModel$Expression;
    :cond_3f
    return-object v0
.end method

.method private static blacklist resolveLiteralOrVariable(Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
    .registers 5
    .param p0, "value"    # Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/icu/message2/MFDataModel$LiteralOrVariableRef;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 434
    .local p1, "localVars":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    .local p2, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    instance-of v0, p0, Landroid/icu/message2/MFDataModel$Literal;

    if-eqz v0, :cond_11

    .line 435
    move-object v0, p0

    check-cast v0, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v0, v0, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 436
    .local v0, "val":Ljava/lang/String;
    invoke-static {v0}, Landroid/icu/message2/OptUtils;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v1

    .line 437
    .local v1, "nr":Ljava/lang/Number;
    if-eqz v1, :cond_10

    .line 438
    return-object v1

    .line 440
    :cond_10
    return-object v0

    .line 441
    .end local v0    # "val":Ljava/lang/String;
    .end local v1    # "nr":Ljava/lang/Number;
    :cond_11
    instance-of v0, p0, Landroid/icu/message2/MFDataModel$VariableRef;

    if-eqz v0, :cond_2b

    .line 442
    move-object v0, p0

    check-cast v0, Landroid/icu/message2/MFDataModel$VariableRef;

    iget-object v0, v0, Landroid/icu/message2/MFDataModel$VariableRef;->name:Ljava/lang/String;

    .line 443
    .local v0, "varName":Ljava/lang/String;
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 444
    .local v1, "val":Ljava/lang/Object;
    if-nez v1, :cond_24

    .line 445
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 447
    :cond_24
    if-nez v1, :cond_2a

    .line 448
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 450
    :cond_2a
    return-object v1

    .line 452
    .end local v0    # "varName":Ljava/lang/String;
    .end local v1    # "val":Ljava/lang/Object;
    :cond_2b
    return-object p0
.end method

.method private static blacklist sortVariants(Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;)I
    .registers 11
    .param p0, "o1"    # Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;
    .param p1, "o2"    # Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;

    .line 349
    iget v0, p0, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->integer:I

    iget v1, p1, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->integer:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    .line 350
    .local v0, "result":I
    if-eqz v0, :cond_b

    .line 351
    return v0

    .line 353
    :cond_b
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->variant:Landroid/icu/message2/MFDataModel$Variant;

    iget-object v1, v1, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    .line 354
    .local v1, "v1":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;>;"
    iget-object v2, p0, Landroid/icu/message2/MFDataModelFormatter$IntVarTuple;->variant:Landroid/icu/message2/MFDataModel$Variant;

    iget-object v2, v2, Landroid/icu/message2/MFDataModel$Variant;->keys:Ljava/util/List;

    .line 355
    .local v2, "v2":Ljava/util/List;, "Ljava/util/List<Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_22

    .line 356
    const-string v3, "The number of keys is not equal."

    invoke-static {v3}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 358
    :cond_22
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_23
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_55

    .line 359
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 360
    .local v4, "k1":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;

    .line 361
    .local v5, "k2":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    instance-of v6, v4, Landroid/icu/message2/MFDataModel$Literal;

    const-string v7, "*"

    if-eqz v6, :cond_41

    move-object v6, v4

    check-cast v6, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v6, v6, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    goto :goto_42

    :cond_41
    move-object v6, v7

    .line 362
    .local v6, "s1":Ljava/lang/String;
    :goto_42
    instance-of v8, v5, Landroid/icu/message2/MFDataModel$Literal;

    if-eqz v8, :cond_4b

    move-object v7, v5

    check-cast v7, Landroid/icu/message2/MFDataModel$Literal;

    iget-object v7, v7, Landroid/icu/message2/MFDataModel$Literal;->value:Ljava/lang/String;

    .line 363
    .local v7, "s2":Ljava/lang/String;
    :cond_4b
    invoke-virtual {v6, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    .line 364
    .local v8, "cmp":I
    if-eqz v8, :cond_52

    .line 365
    return v8

    .line 358
    .end local v4    # "k1":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    .end local v5    # "k2":Landroid/icu/message2/MFDataModel$LiteralOrCatchallKey;
    .end local v6    # "s1":Ljava/lang/String;
    .end local v7    # "s2":Ljava/lang/String;
    .end local v8    # "cmp":I
    :cond_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 368
    .end local v3    # "i":I
    :cond_55
    const/4 v3, 0x0

    return v3
.end method


# virtual methods
.method blacklist format(Ljava/util/Map;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 89
    .local p1, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const/4 v0, 0x0

    .line 90
    .local v0, "patternToRender":Landroid/icu/message2/MFDataModel$Pattern;
    if-nez p1, :cond_9

    .line 91
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    move-object p1, v1

    .line 95
    :cond_9
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->dm:Landroid/icu/message2/MFDataModel$Message;

    instance-of v1, v1, Landroid/icu/message2/MFDataModel$PatternMessage;

    const-string v2, "ERROR!"

    if-eqz v1, :cond_1e

    .line 96
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->dm:Landroid/icu/message2/MFDataModel$Message;

    check-cast v1, Landroid/icu/message2/MFDataModel$PatternMessage;

    .line 97
    .local v1, "pm":Landroid/icu/message2/MFDataModel$PatternMessage;
    iget-object v3, v1, Landroid/icu/message2/MFDataModel$PatternMessage;->declarations:Ljava/util/List;

    invoke-direct {p0, v3, p1}, Landroid/icu/message2/MFDataModelFormatter;->resolveDeclarations(Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 98
    .local v3, "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v0, v1, Landroid/icu/message2/MFDataModel$PatternMessage;->pattern:Landroid/icu/message2/MFDataModel$Pattern;

    .line 99
    .end local v1    # "pm":Landroid/icu/message2/MFDataModel$PatternMessage;
    goto :goto_33

    .end local v3    # "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1e
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->dm:Landroid/icu/message2/MFDataModel$Message;

    instance-of v1, v1, Landroid/icu/message2/MFDataModel$SelectMessage;

    if-eqz v1, :cond_97

    .line 100
    iget-object v1, p0, Landroid/icu/message2/MFDataModelFormatter;->dm:Landroid/icu/message2/MFDataModel$Message;

    check-cast v1, Landroid/icu/message2/MFDataModel$SelectMessage;

    .line 101
    .local v1, "sm":Landroid/icu/message2/MFDataModel$SelectMessage;
    iget-object v3, v1, Landroid/icu/message2/MFDataModel$SelectMessage;->declarations:Ljava/util/List;

    invoke-direct {p0, v3, p1}, Landroid/icu/message2/MFDataModelFormatter;->resolveDeclarations(Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 102
    .restart local v3    # "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, v1, v3, p1}, Landroid/icu/message2/MFDataModelFormatter;->findBestMatchingPattern(Landroid/icu/message2/MFDataModel$SelectMessage;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/MFDataModel$Pattern;

    move-result-object v0

    .line 103
    .end local v1    # "sm":Landroid/icu/message2/MFDataModel$SelectMessage;
    nop

    .line 108
    :goto_33
    if-nez v0, :cond_36

    .line 109
    return-object v2

    .line 112
    :cond_36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 113
    .local v1, "result":Ljava/lang/StringBuilder;
    iget-object v2, v0, Landroid/icu/message2/MFDataModel$Pattern;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_41
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/icu/message2/MFDataModel$PatternPart;

    .line 114
    .local v4, "part":Landroid/icu/message2/MFDataModel$PatternPart;
    instance-of v5, v4, Landroid/icu/message2/MFDataModel$StringPart;

    if-eqz v5, :cond_5a

    .line 115
    move-object v5, v4

    check-cast v5, Landroid/icu/message2/MFDataModel$StringPart;

    .line 116
    .local v5, "strPart":Landroid/icu/message2/MFDataModel$StringPart;
    iget-object v6, v5, Landroid/icu/message2/MFDataModel$StringPart;->value:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .end local v5    # "strPart":Landroid/icu/message2/MFDataModel$StringPart;
    goto :goto_91

    :cond_5a
    instance-of v5, v4, Landroid/icu/message2/MFDataModel$Expression;

    if-eqz v5, :cond_71

    .line 118
    move-object v5, v4

    check-cast v5, Landroid/icu/message2/MFDataModel$Expression;

    .line 119
    invoke-direct {p0, v5, v3, p1}, Landroid/icu/message2/MFDataModelFormatter;->formatExpression(Landroid/icu/message2/MFDataModel$Expression;Ljava/util/Map;Ljava/util/Map;)Landroid/icu/message2/FormattedPlaceholder;

    move-result-object v5

    .line 120
    .local v5, "formattedExpression":Landroid/icu/message2/FormattedPlaceholder;
    invoke-virtual {v5}, Landroid/icu/message2/FormattedPlaceholder;->getFormattedValue()Landroid/icu/text/FormattedValue;

    move-result-object v6

    invoke-interface {v6}, Landroid/icu/text/FormattedValue;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .end local v5    # "formattedExpression":Landroid/icu/message2/FormattedPlaceholder;
    :goto_70
    goto :goto_91

    :cond_71
    instance-of v5, v4, Landroid/icu/message2/MFDataModel$Markup;

    if-eqz v5, :cond_76

    goto :goto_70

    .line 123
    :cond_76
    instance-of v5, v4, Landroid/icu/message2/MFDataModel$UnsupportedExpression;

    if-eqz v5, :cond_7b

    goto :goto_91

    .line 126
    :cond_7b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown part type: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 128
    .end local v4    # "part":Landroid/icu/message2/MFDataModel$PatternPart;
    :goto_91
    goto :goto_41

    .line 129
    :cond_92
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 104
    .end local v1    # "result":Ljava/lang/StringBuilder;
    .end local v3    # "variables":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_97
    const-string v1, ""

    invoke-static {v1}, Landroid/icu/message2/MFDataModelFormatter;->formattingError(Ljava/lang/String;)V

    .line 105
    return-object v2
.end method
