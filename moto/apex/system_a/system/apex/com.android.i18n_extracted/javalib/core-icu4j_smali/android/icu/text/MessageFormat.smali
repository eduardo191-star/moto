.class public Landroid/icu/text/MessageFormat;
.super Landroid/icu/text/UFormat;
.source "MessageFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/text/MessageFormat$PluralSelectorProvider;,
        Landroid/icu/text/MessageFormat$AppendableWrapper;,
        Landroid/icu/text/MessageFormat$AttributeAndPosition;,
        Landroid/icu/text/MessageFormat$PluralSelectorContext;,
        Landroid/icu/text/MessageFormat$Field;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o CURLY_BRACE_LEFT:C = '{'

.field private static final greylist-max-o CURLY_BRACE_RIGHT:C = '}'

.field private static final greylist-max-o DATE_MODIFIER_EMPTY:I = 0x0

.field private static final greylist-max-o DATE_MODIFIER_FULL:I = 0x4

.field private static final greylist-max-o DATE_MODIFIER_LONG:I = 0x3

.field private static final greylist-max-o DATE_MODIFIER_MEDIUM:I = 0x2

.field private static final greylist-max-o DATE_MODIFIER_SHORT:I = 0x1

.field private static final greylist-max-o MODIFIER_CURRENCY:I = 0x1

.field private static final greylist-max-o MODIFIER_EMPTY:I = 0x0

.field private static final greylist-max-o MODIFIER_INTEGER:I = 0x3

.field private static final greylist-max-o MODIFIER_PERCENT:I = 0x2

.field private static final greylist-max-o SINGLE_QUOTE:C = '\''

.field private static final greylist-max-o STATE_INITIAL:I = 0x0

.field private static final greylist-max-o STATE_IN_QUOTE:I = 0x2

.field private static final greylist-max-o STATE_MSG_ELEMENT:I = 0x3

.field private static final greylist-max-o STATE_SINGLE_QUOTE:I = 0x1

.field private static final greylist-max-o TYPE_DATE:I = 0x1

.field private static final greylist-max-o TYPE_DURATION:I = 0x5

.field private static final greylist-max-o TYPE_NUMBER:I = 0x0

.field private static final greylist-max-o TYPE_ORDINAL:I = 0x4

.field private static final greylist-max-o TYPE_SPELLOUT:I = 0x3

.field private static final greylist-max-o TYPE_TIME:I = 0x2

.field private static final greylist-max-o dateModifierList:[Ljava/lang/String;

.field private static final greylist-max-o modifierList:[Ljava/lang/String;

.field private static final greylist-max-o rootLocale:Ljava/util/Locale;

.field static final whitelist serialVersionUID:J = 0x6308eb804ceb42dcL

.field private static final greylist-max-o typeList:[Ljava/lang/String;


# instance fields
.field private transient greylist-max-o cachedFormatters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/text/Format;",
            ">;"
        }
    .end annotation
.end field

.field private transient greylist-max-o customFormatArgStarts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private transient greylist-max-o msgPattern:Landroid/icu/text/MessagePattern;

.field private transient greylist-max-o ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

.field private transient greylist-max-o pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

.field private transient greylist-max-o stockDateFormatter:Landroid/icu/text/DateFormat;

.field private transient greylist-max-o stockNumberFormatter:Landroid/icu/text/NumberFormat;

.field private transient greylist-max-o ulocale:Landroid/icu/util/ULocale;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetcachedFormatters(Landroid/icu/text/MessageFormat;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetulocale(Landroid/icu/text/MessageFormat;)Landroid/icu/util/ULocale;
    .registers 1

    iget-object p0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mfindFirstPluralNumberArg(Landroid/icu/text/MessageFormat;ILjava/lang/String;)I
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/icu/text/MessageFormat;->findFirstPluralNumberArg(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mfindOtherSubMessage(Landroid/icu/text/MessageFormat;I)I
    .registers 2

    invoke-direct {p0, p1}, Landroid/icu/text/MessageFormat;->findOtherSubMessage(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetStockNumberFormatter(Landroid/icu/text/MessageFormat;)Landroid/icu/text/NumberFormat;
    .registers 1

    invoke-direct {p0}, Landroid/icu/text/MessageFormat;->getStockNumberFormatter()Landroid/icu/text/NumberFormat;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 6

    .line 336
    nop

    .line 2120
    const-string v4, "ordinal"

    const-string v5, "duration"

    const-string v0, "number"

    const-string v1, "date"

    const-string v2, "time"

    const-string v3, "spellout"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/MessageFormat;->typeList:[Ljava/lang/String;

    .line 2130
    const-string v0, "percent"

    const-string v1, "integer"

    const-string v2, ""

    const-string v3, "currency"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/MessageFormat;->modifierList:[Ljava/lang/String;

    .line 2139
    const-string v0, "long"

    const-string v1, "full"

    const-string v3, "short"

    const-string v4, "medium"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    .line 2290
    new-instance v0, Ljava/util/Locale;

    invoke-direct {v0, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/icu/text/MessageFormat;->rootLocale:Ljava/util/Locale;

    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "pattern"    # Ljava/lang/String;

    .line 350
    invoke-direct {p0}, Landroid/icu/text/UFormat;-><init>()V

    .line 351
    sget-object v0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    invoke-static {v0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    .line 352
    invoke-virtual {p0, p1}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 353
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V
    .registers 3
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "locale"    # Landroid/icu/util/ULocale;

    .line 377
    invoke-direct {p0}, Landroid/icu/text/UFormat;-><init>()V

    .line 378
    iput-object p2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    .line 379
    invoke-virtual {p0, p1}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 380
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/util/Locale;)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "locale"    # Ljava/util/Locale;

    .line 365
    invoke-static {p2}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    .line 366
    return-void
.end method

.method private greylist-max-o argNameMatches(ILjava/lang/String;I)Z
    .registers 7
    .param p1, "partIndex"    # I
    .param p2, "argName"    # Ljava/lang/String;
    .param p3, "argNumber"    # I

    .line 538
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v0

    .line 539
    .local v0, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v0}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v1

    sget-object v2, Landroid/icu/text/MessagePattern$Part$Type;->ARG_NAME:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v1, v2, :cond_15

    .line 540
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1, v0, p2}, Landroid/icu/text/MessagePattern;->partSubstringMatches(Landroid/icu/text/MessagePattern$Part;Ljava/lang/String;)Z

    move-result v1

    goto :goto_1e

    .line 541
    :cond_15
    invoke-virtual {v0}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    if-ne v1, p3, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    .line 539
    :goto_1e
    return v1
.end method

.method public static whitelist test-api autoQuoteApostrophe(Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p0, "pattern"    # Ljava/lang/String;

    .line 2466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2467
    .local v0, "buf":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 2468
    .local v1, "state":I
    const/4 v3, 0x0

    .line 2469
    .local v3, "braceCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    .local v5, "j":I
    :goto_12
    const/16 v6, 0x27

    if-ge v4, v5, :cond_4f

    .line 2470
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 2471
    .local v7, "c":C
    packed-switch v1, :pswitch_data_5e

    goto :goto_49

    .line 2506
    :pswitch_1e
    packed-switch v7, :pswitch_data_6a

    :pswitch_21
    goto :goto_2b

    .line 2511
    :pswitch_22
    add-int/lit8 v3, v3, -0x1

    if-nez v3, :cond_2b

    .line 2512
    const/4 v1, 0x0

    goto :goto_2b

    .line 2508
    :pswitch_28
    add-int/lit8 v3, v3, 0x1

    .line 2509
    nop

    .line 2516
    :cond_2b
    :goto_2b
    goto :goto_49

    .line 2499
    :pswitch_2c
    packed-switch v7, :pswitch_data_74

    goto :goto_31

    .line 2501
    :pswitch_30
    const/4 v1, 0x0

    .line 2504
    :goto_31
    goto :goto_49

    .line 2484
    :pswitch_32
    sparse-switch v7, :sswitch_data_7a

    .line 2493
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2494
    const/4 v1, 0x0

    .line 2495
    goto :goto_49

    .line 2490
    :sswitch_3a
    const/4 v1, 0x2

    .line 2491
    goto :goto_49

    .line 2486
    :sswitch_3c
    const/4 v1, 0x0

    .line 2487
    goto :goto_49

    .line 2473
    :pswitch_3e
    sparse-switch v7, :sswitch_data_88

    goto :goto_48

    .line 2478
    :sswitch_42
    const/4 v1, 0x3

    .line 2479
    add-int/lit8 v3, v3, 0x1

    goto :goto_48

    .line 2475
    :sswitch_46
    const/4 v1, 0x1

    .line 2476
    nop

    .line 2482
    :goto_48
    nop

    .line 2522
    :goto_49
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2469
    .end local v7    # "c":C
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 2525
    .end local v4    # "i":I
    .end local v5    # "j":I
    :cond_4f
    const/4 v4, 0x1

    if-eq v1, v4, :cond_54

    if-ne v1, v2, :cond_57

    .line 2526
    :cond_54
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2528
    :cond_57
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuilder;)V

    return-object v2

    nop

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_3e
        :pswitch_32
        :pswitch_2c
        :pswitch_1e
    .end packed-switch

    :pswitch_data_6a
    .packed-switch 0x7b
        :pswitch_28
        :pswitch_21
        :pswitch_22
    .end packed-switch

    :pswitch_data_74
    .packed-switch 0x27
        :pswitch_30
    .end packed-switch

    :sswitch_data_7a
    .sparse-switch
        0x27 -> :sswitch_3c
        0x7b -> :sswitch_3a
        0x7d -> :sswitch_3a
    .end sparse-switch

    :sswitch_data_88
    .sparse-switch
        0x27 -> :sswitch_46
        0x7b -> :sswitch_42
    .end sparse-switch
.end method

.method private greylist-max-o cacheExplicitFormats()V
    .registers 10

    .line 2376
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_9

    .line 2377
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2379
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 2382
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->countParts()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    .line 2385
    .local v0, "limit":I
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_15
    if-ge v1, v0, :cond_64

    .line 2386
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v2, v1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    .line 2387
    .local v2, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v3

    sget-object v4, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v3, v4, :cond_26

    .line 2388
    goto :goto_61

    .line 2390
    :cond_26
    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getArgType()Landroid/icu/text/MessagePattern$ArgType;

    move-result-object v3

    .line 2391
    .local v3, "argType":Landroid/icu/text/MessagePattern$ArgType;
    sget-object v4, Landroid/icu/text/MessagePattern$ArgType;->SIMPLE:Landroid/icu/text/MessagePattern$ArgType;

    if-eq v3, v4, :cond_2f

    .line 2392
    goto :goto_61

    .line 2394
    :cond_2f
    move v4, v1

    .line 2395
    .local v4, "index":I
    add-int/lit8 v1, v1, 0x2

    .line 2396
    iget-object v5, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    iget-object v6, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v7, v1, 0x1

    .end local v1    # "i":I
    .local v7, "i":I
    invoke-virtual {v6, v1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/icu/text/MessagePattern;->getSubstring(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v1

    .line 2397
    .local v1, "explicitType":Ljava/lang/String;
    const-string v5, ""

    .line 2398
    .local v5, "style":Ljava/lang/String;
    iget-object v6, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v6, v7}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v6

    move-object v2, v6

    invoke-virtual {v6}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v6

    sget-object v8, Landroid/icu/text/MessagePattern$Part$Type;->ARG_STYLE:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v6, v8, :cond_59

    .line 2399
    iget-object v6, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v6, v2}, Landroid/icu/text/MessagePattern;->getSubstring(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v5

    .line 2400
    add-int/lit8 v7, v7, 0x1

    .line 2402
    :cond_59
    invoke-direct {p0, v1, v5}, Landroid/icu/text/MessageFormat;->createAppropriateFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/text/Format;

    move-result-object v6

    .line 2403
    .local v6, "formatter":Ljava/text/Format;
    invoke-direct {p0, v4, v6}, Landroid/icu/text/MessageFormat;->setArgStartFormat(ILjava/text/Format;)V

    move v1, v7

    .line 2385
    .end local v2    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v3    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v4    # "index":I
    .end local v5    # "style":Ljava/lang/String;
    .end local v6    # "formatter":Ljava/text/Format;
    .end local v7    # "i":I
    .local v1, "i":I
    :goto_61
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 2405
    .end local v1    # "i":I
    :cond_64
    return-void
.end method

.method private greylist-max-o createAppropriateFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/text/Format;
    .registers 10
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "style"    # Ljava/lang/String;

    .line 2162
    const/4 v0, 0x0

    .line 2163
    .local v0, "newFormat":Ljava/text/Format;
    sget-object v1, Landroid/icu/text/MessageFormat;->typeList:[Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 2164
    .local v1, "subformatType":I
    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    packed-switch v1, :pswitch_data_138

    .line 2285
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown format type \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2270
    :pswitch_2d
    new-instance v3, Landroid/icu/text/RuleBasedNumberFormat;

    iget-object v4, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v3, v4, v2}, Landroid/icu/text/RuleBasedNumberFormat;-><init>(Landroid/icu/util/ULocale;I)V

    move-object v2, v3

    .line 2272
    .local v2, "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2273
    .local v3, "ruleset":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_44

    .line 2275
    :try_start_3f
    invoke-virtual {v2, v3}, Landroid/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_43

    .line 2279
    goto :goto_44

    .line 2277
    :catch_43
    move-exception v4

    .line 2281
    :cond_44
    :goto_44
    move-object v0, v2

    .line 2283
    .end local v2    # "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    .end local v3    # "ruleset":Ljava/lang/String;
    goto/16 :goto_137

    .line 2254
    :pswitch_47
    new-instance v2, Landroid/icu/text/RuleBasedNumberFormat;

    iget-object v3, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v2, v3, v5}, Landroid/icu/text/RuleBasedNumberFormat;-><init>(Landroid/icu/util/ULocale;I)V

    .line 2256
    .restart local v2    # "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2257
    .restart local v3    # "ruleset":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_5d

    .line 2259
    :try_start_58
    invoke-virtual {v2, v3}, Landroid/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5b} :catch_5c

    .line 2263
    goto :goto_5d

    .line 2261
    :catch_5c
    move-exception v4

    .line 2265
    :cond_5d
    :goto_5d
    move-object v0, v2

    .line 2267
    .end local v2    # "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    .end local v3    # "ruleset":Ljava/lang/String;
    goto/16 :goto_137

    .line 2238
    :pswitch_60
    new-instance v2, Landroid/icu/text/RuleBasedNumberFormat;

    iget-object v4, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v2, v4, v3}, Landroid/icu/text/RuleBasedNumberFormat;-><init>(Landroid/icu/util/ULocale;I)V

    .line 2240
    .restart local v2    # "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2241
    .restart local v3    # "ruleset":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_76

    .line 2243
    :try_start_71
    invoke-virtual {v2, v3}, Landroid/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_74} :catch_75

    .line 2247
    goto :goto_76

    .line 2245
    :catch_75
    move-exception v4

    .line 2249
    :cond_76
    :goto_76
    move-object v0, v2

    .line 2251
    .end local v2    # "rbnf":Landroid/icu/text/RuleBasedNumberFormat;
    .end local v3    # "ruleset":Ljava/lang/String;
    goto/16 :goto_137

    .line 2215
    :pswitch_79
    sget-object v6, Landroid/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    invoke-static {p2, v6}, Landroid/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    packed-switch v6, :pswitch_data_148

    .line 2232
    invoke-virtual {p0, p2}, Landroid/icu/text/MessageFormat;->dateTimeFormatForPatternOrSkeleton(Ljava/lang/String;)Ljava/text/Format;

    move-result-object v0

    .line 2233
    goto/16 :goto_137

    .line 2229
    :pswitch_88
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v4, v2}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2230
    goto/16 :goto_137

    .line 2226
    :pswitch_90
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v3, v2}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2227
    goto/16 :goto_137

    .line 2223
    :pswitch_98
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v5, v2}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2224
    goto/16 :goto_137

    .line 2220
    :pswitch_a0
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2, v3}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2221
    goto/16 :goto_137

    .line 2217
    :pswitch_a8
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v5, v2}, Landroid/icu/text/DateFormat;->getTimeInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2218
    goto/16 :goto_137

    .line 2193
    :pswitch_b0
    sget-object v6, Landroid/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    invoke-static {p2, v6}, Landroid/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    packed-switch v6, :pswitch_data_156

    .line 2210
    invoke-virtual {p0, p2}, Landroid/icu/text/MessageFormat;->dateTimeFormatForPatternOrSkeleton(Ljava/lang/String;)Ljava/text/Format;

    move-result-object v0

    .line 2211
    goto/16 :goto_137

    .line 2207
    :pswitch_bf
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v4, v2}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2208
    goto/16 :goto_137

    .line 2204
    :pswitch_c7
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v3, v2}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2205
    goto :goto_137

    .line 2201
    :pswitch_ce
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v5, v2}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2202
    goto :goto_137

    .line 2198
    :pswitch_d5
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2, v3}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2199
    goto :goto_137

    .line 2195
    :pswitch_dc
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v5, v2}, Landroid/icu/text/DateFormat;->getDateInstance(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    .line 2196
    goto :goto_137

    .line 2166
    :pswitch_e3
    sget-object v2, Landroid/icu/text/MessageFormat;->modifierList:[Ljava/lang/String;

    invoke-static {p2, v2}, Landroid/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    packed-switch v2, :pswitch_data_164

    .line 2181
    invoke-static {p2, v4}, Landroid/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 2182
    .local v2, "i":I
    const-string v3, "::"

    invoke-virtual {p2, v2, v3, v4, v5}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v3

    if-eqz v3, :cond_129

    .line 2184
    add-int/lit8 v3, v2, 0x2

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/icu/number/NumberFormatter;->forSkeleton(Ljava/lang/String;)Landroid/icu/number/UnlocalizedNumberFormatter;

    move-result-object v3

    iget-object v4, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-virtual {v3, v4}, Landroid/icu/number/UnlocalizedNumberFormatter;->locale(Landroid/icu/util/ULocale;)Landroid/icu/number/LocalizedNumberFormatter;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/number/LocalizedNumberFormatter;->toFormat()Ljava/text/Format;

    move-result-object v0

    goto :goto_136

    .line 2177
    .end local v2    # "i":I
    :pswitch_10d
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/NumberFormat;->getIntegerInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v0

    .line 2178
    goto :goto_136

    .line 2174
    :pswitch_114
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/NumberFormat;->getPercentInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v0

    .line 2175
    goto :goto_136

    .line 2171
    :pswitch_11b
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/NumberFormat;->getCurrencyInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v0

    .line 2172
    goto :goto_136

    .line 2168
    :pswitch_122
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v2}, Landroid/icu/text/NumberFormat;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v0

    .line 2169
    goto :goto_136

    .line 2187
    .restart local v2    # "i":I
    :cond_129
    new-instance v3, Landroid/icu/text/DecimalFormat;

    new-instance v4, Landroid/icu/text/DecimalFormatSymbols;

    iget-object v5, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v4, v5}, Landroid/icu/text/DecimalFormatSymbols;-><init>(Landroid/icu/util/ULocale;)V

    invoke-direct {v3, p2, v4}, Landroid/icu/text/DecimalFormat;-><init>(Ljava/lang/String;Landroid/icu/text/DecimalFormatSymbols;)V

    move-object v0, v3

    .line 2191
    .end local v2    # "i":I
    :goto_136
    nop

    .line 2287
    :goto_137
    return-object v0

    :pswitch_data_138
    .packed-switch 0x0
        :pswitch_e3
        :pswitch_b0
        :pswitch_79
        :pswitch_60
        :pswitch_47
        :pswitch_2d
    .end packed-switch

    :pswitch_data_148
    .packed-switch 0x0
        :pswitch_a8
        :pswitch_a0
        :pswitch_98
        :pswitch_90
        :pswitch_88
    .end packed-switch

    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_dc
        :pswitch_d5
        :pswitch_ce
        :pswitch_c7
        :pswitch_bf
    .end packed-switch

    :pswitch_data_164
    .packed-switch 0x0
        :pswitch_122
        :pswitch_11b
        :pswitch_114
        :pswitch_10d
    .end packed-switch
.end method

.method private static greylist-max-o findChoiceSubMessage(Landroid/icu/text/MessagePattern;ID)I
    .registers 13
    .param p0, "pattern"    # Landroid/icu/text/MessagePattern;
    .param p1, "partIndex"    # I
    .param p2, "number"    # D

    .line 1835
    invoke-virtual {p0}, Landroid/icu/text/MessagePattern;->countParts()I

    move-result v0

    .line 1840
    .local v0, "count":I
    add-int/lit8 p1, p1, 0x2

    .line 1843
    :goto_6
    move v1, p1

    .line 1844
    .local v1, "msgStart":I
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result p1

    .line 1845
    add-int/lit8 p1, p1, 0x1

    if-lt p1, v0, :cond_10

    .line 1848
    goto :goto_42

    .line 1850
    :cond_10
    add-int/lit8 v2, p1, 0x1

    .end local p1    # "partIndex":I
    .local v2, "partIndex":I
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object p1

    .line 1851
    .local p1, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {p1}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v3

    .line 1852
    .local v3, "type":Landroid/icu/text/MessagePattern$Part$Type;
    sget-object v4, Landroid/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v3, v4, :cond_20

    .line 1855
    move p1, v2

    goto :goto_42

    .line 1858
    :cond_20
    nop

    .line 1859
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getNumericValue(Landroid/icu/text/MessagePattern$Part;)D

    move-result-wide v4

    .line 1861
    .local v4, "boundary":D
    add-int/lit8 v6, v2, 0x1

    .end local v2    # "partIndex":I
    .local v6, "partIndex":I
    invoke-virtual {p0, v2}, Landroid/icu/text/MessagePattern;->getPatternIndex(I)I

    move-result v2

    .line 1862
    .local v2, "selectorIndex":I
    invoke-virtual {p0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 1863
    .local v7, "boundaryChar":C
    const/16 v8, 0x3c

    if-ne v7, v8, :cond_3c

    cmpl-double v8, p2, v4

    if-gtz v8, :cond_43

    goto :goto_41

    :cond_3c
    cmpl-double v8, p2, v4

    if-gez v8, :cond_43

    .line 1868
    nop

    .line 1871
    .end local v2    # "selectorIndex":I
    .end local v3    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v4    # "boundary":D
    .end local v7    # "boundaryChar":C
    .end local p1    # "part":Landroid/icu/text/MessagePattern$Part;
    :goto_41
    move p1, v6

    .end local v6    # "partIndex":I
    .local p1, "partIndex":I
    :goto_42
    return v1

    .line 1870
    .end local p1    # "partIndex":I
    .restart local v6    # "partIndex":I
    :cond_43
    move p1, v6

    goto :goto_6
.end method

.method private greylist-max-o findFirstPluralNumberArg(ILjava/lang/String;)I
    .registers 9
    .param p1, "msgStart"    # I
    .param p2, "argName"    # Ljava/lang/String;

    .line 1977
    add-int/lit8 v0, p1, 0x1

    .line 1978
    .local v0, "i":I
    :goto_2
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1, v0}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1979
    .local v1, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v2

    .line 1980
    .local v2, "type":Landroid/icu/text/MessagePattern$Part$Type;
    sget-object v3, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v2, v3, :cond_12

    .line 1981
    const/4 v3, 0x0

    return v3

    .line 1983
    :cond_12
    sget-object v3, Landroid/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v2, v3, :cond_18

    .line 1984
    const/4 v3, -0x1

    return v3

    .line 1986
    :cond_18
    sget-object v3, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v2, v3, :cond_45

    .line 1987
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getArgType()Landroid/icu/text/MessagePattern$ArgType;

    move-result-object v3

    .line 1988
    .local v3, "argType":Landroid/icu/text/MessagePattern$ArgType;
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_3f

    sget-object v4, Landroid/icu/text/MessagePattern$ArgType;->NONE:Landroid/icu/text/MessagePattern$ArgType;

    if-eq v3, v4, :cond_2e

    sget-object v4, Landroid/icu/text/MessagePattern$ArgType;->SIMPLE:Landroid/icu/text/MessagePattern$ArgType;

    if-ne v3, v4, :cond_3f

    .line 1989
    :cond_2e
    iget-object v4, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v5}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1990
    iget-object v4, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v4, v1, p2}, Landroid/icu/text/MessagePattern;->partSubstringMatches(Landroid/icu/text/MessagePattern$Part;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 1991
    return v0

    .line 1994
    :cond_3f
    iget-object v4, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v4, v0}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v0

    .line 1977
    .end local v1    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v2    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v3    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    :cond_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private static final greylist-max-o findKeyword(Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "list"    # [Ljava/lang/String;

    .line 2293
    invoke-static {p0}, Landroid/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/icu/text/MessageFormat;->rootLocale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2294
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b
    array-length v1, p1

    if-ge v0, v1, :cond_1a

    .line 2295
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2296
    return v0

    .line 2294
    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 2298
    .end local v0    # "i":I
    :cond_1a
    const/4 v0, -0x1

    return v0
.end method

.method private greylist-max-o findOtherSubMessage(I)I
    .registers 7
    .param p1, "partIndex"    # I

    .line 1945
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->countParts()I

    move-result v0

    .line 1946
    .local v0, "count":I
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1947
    .local v1, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part$Type;->hasNumericValue()Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1948
    add-int/lit8 p1, p1, 0x1

    .line 1953
    :cond_18
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v3, p1, 0x1

    .end local p1    # "partIndex":I
    .local v3, "partIndex":I
    invoke-virtual {v2, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1954
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object p1

    .line 1955
    .local p1, "type":Landroid/icu/text/MessagePattern$Part$Type;
    sget-object v2, Landroid/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne p1, v2, :cond_29

    .line 1956
    goto :goto_4e

    .line 1958
    :cond_29
    nop

    .line 1960
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    const-string v4, "other"

    invoke-virtual {v2, v1, v4}, Landroid/icu/text/MessagePattern;->partSubstringMatches(Landroid/icu/text/MessagePattern$Part;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 1961
    return v3

    .line 1963
    :cond_35
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v2, v3}, Landroid/icu/text/MessagePattern;->getPartType(I)Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part$Type;->hasNumericValue()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 1964
    add-int/lit8 v3, v3, 0x1

    .line 1966
    :cond_43
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v2, v3}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result p1

    .line 1967
    .end local v3    # "partIndex":I
    .local p1, "partIndex":I
    add-int/lit8 p1, p1, 0x1

    if-lt p1, v0, :cond_18

    move v3, p1

    .line 1968
    .end local p1    # "partIndex":I
    .restart local v3    # "partIndex":I
    :goto_4e
    const/4 p1, 0x0

    return p1
.end method

.method public static whitelist test-api format(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .param p0, "pattern"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 992
    .local p1, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v0, Landroid/icu/text/MessageFormat;

    invoke-direct {v0, p0}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;)V

    .line 993
    .local v0, "temp":Landroid/icu/text/MessageFormat;
    invoke-virtual {v0, p1}, Landroid/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static varargs whitelist test-api format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4
    .param p0, "pattern"    # Ljava/lang/String;
    .param p1, "arguments"    # [Ljava/lang/Object;

    .line 975
    new-instance v0, Landroid/icu/text/MessageFormat;

    invoke-direct {v0, p0}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;)V

    .line 976
    .local v0, "temp":Landroid/icu/text/MessageFormat;
    invoke-virtual {v0, p1}, Landroid/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private greylist-max-o format(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .registers 46
    .param p1, "msgStart"    # I
    .param p2, "pluralNumber"    # Landroid/icu/text/MessageFormat$PluralSelectorContext;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p5, "dest"    # Landroid/icu/text/MessageFormat$AppendableWrapper;
    .param p6, "fp"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/icu/text/MessageFormat$PluralSelectorContext;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/icu/text/MessageFormat$AppendableWrapper;",
            "Ljava/text/FieldPosition;",
            ")V"
        }
    .end annotation

    .line 1569
    .local p4, "argsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v5, p3

    move-object/from16 v4, p4

    move-object/from16 v3, p5

    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v2

    .line 1570
    .local v2, "msgString":Ljava/lang/String;
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, v7}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v0

    .line 1571
    .local v0, "prevIndex":I
    add-int/lit8 v1, v7, 0x1

    move v9, v1

    move-object/from16 v1, p6

    .line 1572
    .end local p6    # "fp":Ljava/text/FieldPosition;
    .local v1, "fp":Ljava/text/FieldPosition;
    .local v9, "i":I
    :goto_21
    iget-object v10, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v10, v9}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v10

    .line 1573
    .local v10, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v15

    .line 1574
    .local v15, "type":Landroid/icu/text/MessagePattern$Part$Type;
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getIndex()I

    move-result v14

    .line 1575
    .local v14, "index":I
    invoke-virtual {v3, v2, v0, v14}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;II)V

    .line 1576
    sget-object v11, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v15, v11, :cond_37

    .line 1577
    return-void

    .line 1579
    :cond_37
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v16

    .line 1580
    .end local v0    # "prevIndex":I
    .local v16, "prevIndex":I
    sget-object v0, Landroid/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v15, v0, :cond_57

    .line 1581
    iget-boolean v0, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->forReplaceNumber:Z

    if-eqz v0, :cond_4d

    .line 1583
    iget-object v0, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->formatter:Ljava/text/Format;

    iget-object v11, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->number:Ljava/lang/Number;

    iget-object v12, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->numberString:Ljava/lang/String;

    invoke-virtual {v3, v0, v11, v12}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5c

    .line 1586
    :cond_4d
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/MessageFormat;->getStockNumberFormatter()Landroid/icu/text/NumberFormat;

    move-result-object v0

    iget-object v11, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->number:Ljava/lang/Number;

    invoke-virtual {v3, v0, v11}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    .line 1588
    goto :goto_5c

    .line 1590
    :cond_57
    sget-object v0, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v15, v0, :cond_63

    .line 1591
    nop

    .line 1571
    .end local v10    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v14    # "index":I
    .end local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :goto_5c
    move-object/from16 v36, v2

    move-object v14, v3

    move/from16 v0, v16

    goto/16 :goto_384

    .line 1593
    .restart local v10    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v14    # "index":I
    .restart local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :cond_63
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, v9}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v0

    .line 1594
    .local v0, "argLimit":I
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getArgType()Landroid/icu/text/MessagePattern$ArgType;

    move-result-object v13

    .line 1595
    .local v13, "argType":Landroid/icu/text/MessagePattern$ArgType;
    iget-object v11, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v11, v9}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v12

    .line 1597
    .end local v10    # "part":Landroid/icu/text/MessagePattern$Part;
    .local v12, "part":Landroid/icu/text/MessagePattern$Part;
    const/4 v10, 0x0

    .line 1598
    .local v10, "noArg":Z
    const/4 v11, 0x0

    .line 1599
    .local v11, "argId":Ljava/lang/Object;
    move/from16 p6, v0

    .end local v0    # "argLimit":I
    .local p6, "argLimit":I
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, v12}, Landroid/icu/text/MessagePattern;->getSubstring(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v0

    .line 1600
    .local v0, "argName":Ljava/lang/String;
    if-eqz v5, :cond_a3

    .line 1601
    move-object/from16 v17, v1

    .end local v1    # "fp":Ljava/text/FieldPosition;
    .local v17, "fp":Ljava/text/FieldPosition;
    invoke-virtual {v12}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    .line 1602
    .local v1, "argNumber":I
    invoke-static/range {p5 .. p5}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetattributes(Landroid/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v18

    if-eqz v18, :cond_91

    .line 1604
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 1606
    :cond_91
    if-ltz v1, :cond_9b

    move-object/from16 v18, v2

    .end local v2    # "msgString":Ljava/lang/String;
    .local v18, "msgString":Ljava/lang/String;
    array-length v2, v5

    if-ge v1, v2, :cond_9d

    .line 1607
    aget-object v2, v5, v1

    .local v2, "arg":Ljava/lang/Object;
    goto :goto_9f

    .line 1606
    .end local v18    # "msgString":Ljava/lang/String;
    .local v2, "msgString":Ljava/lang/String;
    :cond_9b
    move-object/from16 v18, v2

    .line 1609
    .end local v2    # "msgString":Ljava/lang/String;
    .restart local v18    # "msgString":Ljava/lang/String;
    :cond_9d
    const/4 v2, 0x0

    .line 1610
    .local v2, "arg":Ljava/lang/Object;
    const/4 v10, 0x1

    .line 1612
    .end local v1    # "argNumber":I
    :goto_9f
    move/from16 v24, v10

    move-object v1, v11

    goto :goto_c4

    .line 1613
    .end local v17    # "fp":Ljava/text/FieldPosition;
    .end local v18    # "msgString":Ljava/lang/String;
    .local v1, "fp":Ljava/text/FieldPosition;
    .local v2, "msgString":Ljava/lang/String;
    :cond_a3
    move-object/from16 v17, v1

    move-object/from16 v18, v2

    .end local v1    # "fp":Ljava/text/FieldPosition;
    .end local v2    # "msgString":Ljava/lang/String;
    .restart local v17    # "fp":Ljava/text/FieldPosition;
    .restart local v18    # "msgString":Ljava/lang/String;
    move-object v11, v0

    .line 1614
    if-eqz v4, :cond_bf

    .line 1615
    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1616
    .local v2, "arg":Ljava/lang/Object;
    if-nez v2, :cond_bb

    .line 1617
    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    move v10, v1

    move/from16 v24, v10

    move-object v1, v11

    goto :goto_c4

    .line 1616
    :cond_bb
    move/from16 v24, v10

    move-object v1, v11

    goto :goto_c4

    .line 1620
    .end local v2    # "arg":Ljava/lang/Object;
    :cond_bf
    const/4 v2, 0x0

    .line 1621
    .restart local v2    # "arg":Ljava/lang/Object;
    const/4 v10, 0x1

    move/from16 v24, v10

    move-object v1, v11

    .line 1624
    .end local v10    # "noArg":Z
    .end local v11    # "argId":Ljava/lang/Object;
    .local v1, "argId":Ljava/lang/Object;
    .local v24, "noArg":Z
    :goto_c4
    add-int/lit8 v11, v9, 0x1

    .line 1625
    .end local v9    # "i":I
    .local v11, "i":I
    invoke-static/range {p5 .. p5}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetlength(Landroid/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v10

    .line 1626
    .local v10, "prevDestLength":I
    const/4 v9, 0x0

    .line 1627
    .local v9, "formatter":Ljava/text/Format;
    if-eqz v24, :cond_df

    .line 1628
    move-object/from16 v19, v1

    .end local v1    # "argId":Ljava/lang/Object;
    .local v19, "argId":Ljava/lang/Object;
    const-string v1, "{"

    invoke-virtual {v3, v1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    .line 1629
    invoke-virtual {v3, v0}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    .line 1630
    const-string v1, "}"

    invoke-virtual {v3, v1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v0

    goto :goto_10c

    .line 1631
    .end local v19    # "argId":Ljava/lang/Object;
    .restart local v1    # "argId":Ljava/lang/Object;
    :cond_df
    move-object/from16 v19, v1

    .end local v1    # "argId":Ljava/lang/Object;
    .restart local v19    # "argId":Ljava/lang/Object;
    if-nez v2, :cond_eb

    .line 1632
    const-string v1, "null"

    invoke-virtual {v3, v1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v0

    goto :goto_10c

    .line 1633
    :cond_eb
    if-eqz v8, :cond_125

    iget v1, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->numberArgIndex:I

    move-object/from16 v20, v0

    .end local v0    # "argName":Ljava/lang/String;
    .local v20, "argName":Ljava/lang/String;
    add-int/lit8 v0, v11, -0x2

    if-ne v1, v0, :cond_127

    .line 1634
    iget-wide v0, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->offset:D

    const-wide/16 v21, 0x0

    cmpl-double v0, v0, v21

    if-nez v0, :cond_107

    .line 1636
    iget-object v0, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->formatter:Ljava/text/Format;

    iget-object v1, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->number:Ljava/lang/Number;

    iget-object v4, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->numberString:Ljava/lang/String;

    invoke-virtual {v3, v0, v1, v4}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_10c

    .line 1640
    :cond_107
    iget-object v0, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->formatter:Ljava/text/Format;

    invoke-virtual {v3, v0, v2}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    .line 1719
    .end local v20    # "argName":Ljava/lang/String;
    .restart local v0    # "argName":Ljava/lang/String;
    :goto_10c
    move-object v1, v9

    move/from16 v31, v10

    move v10, v11

    move-object/from16 v33, v12

    move-object v12, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    move-object/from16 v7, v17

    move-object/from16 v36, v18

    move-object/from16 v8, v19

    move-object/from16 v32, v20

    move/from16 v15, p6

    move-object v9, v2

    move-object v14, v3

    .end local v0    # "argName":Ljava/lang/String;
    .restart local v20    # "argName":Ljava/lang/String;
    goto/16 :goto_370

    .line 1633
    .end local v20    # "argName":Ljava/lang/String;
    .restart local v0    # "argName":Ljava/lang/String;
    :cond_125
    move-object/from16 v20, v0

    .line 1642
    .end local v0    # "argName":Ljava/lang/String;
    .restart local v20    # "argName":Ljava/lang/String;
    :cond_127
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_1df

    iget-object v0, v6, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    add-int/lit8 v1, v11, -0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/Format;

    move-object v1, v0

    .end local v9    # "formatter":Ljava/text/Format;
    .local v1, "formatter":Ljava/text/Format;
    if-eqz v0, :cond_1d2

    .line 1644
    instance-of v0, v1, Ljava/text/ChoiceFormat;

    if-nez v0, :cond_159

    instance-of v0, v1, Landroid/icu/text/PluralFormat;

    if-nez v0, :cond_159

    instance-of v0, v1, Landroid/icu/text/SelectFormat;

    if-eqz v0, :cond_149

    goto :goto_159

    .line 1666
    :cond_149
    invoke-virtual {v3, v1, v2}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    move/from16 v31, v10

    move/from16 v32, v11

    move-object/from16 v33, v12

    move-object v4, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    goto/16 :goto_1c1

    .line 1649
    :cond_159
    :goto_159
    invoke-virtual {v1, v2}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1650
    .local v0, "subMsgString":Ljava/lang/String;
    const/16 v4, 0x7b

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_19a

    .line 1651
    const/16 v4, 0x27

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_176

    iget-object v4, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v4}, Landroid/icu/text/MessagePattern;->jdkAposMode()Z

    move-result v4

    if-nez v4, :cond_176

    goto :goto_19a

    .line 1654
    :cond_176
    invoke-static/range {p5 .. p5}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetattributes(Landroid/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_18b

    .line 1655
    invoke-virtual {v3, v0}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    move/from16 v31, v10

    move/from16 v32, v11

    move-object/from16 v33, v12

    move-object v4, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    goto :goto_1c0

    .line 1663
    :cond_18b
    invoke-virtual {v3, v1, v2}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    move/from16 v31, v10

    move/from16 v32, v11

    move-object/from16 v33, v12

    move-object v4, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    goto :goto_1c0

    .line 1652
    :cond_19a
    :goto_19a
    new-instance v9, Landroid/icu/text/MessageFormat;

    iget-object v4, v6, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v9, v0, v4}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    .line 1653
    .local v9, "subMsgFormat":Landroid/icu/text/MessageFormat;
    const/4 v4, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 v31, v10

    .end local v10    # "prevDestLength":I
    .local v31, "prevDestLength":I
    move/from16 v10, v22

    move/from16 v32, v11

    .end local v11    # "i":I
    .local v32, "i":I
    move-object v11, v4

    move-object/from16 v33, v12

    .end local v12    # "part":Landroid/icu/text/MessagePattern$Part;
    .local v33, "part":Landroid/icu/text/MessagePattern$Part;
    move-object/from16 v12, p3

    move-object v4, v13

    .end local v13    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v4, "argType":Landroid/icu/text/MessagePattern$ArgType;
    move-object/from16 v13, p4

    move/from16 v34, v14

    .end local v14    # "index":I
    .local v34, "index":I
    move-object/from16 v14, p5

    move-object/from16 v35, v15

    .end local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .local v35, "type":Landroid/icu/text/MessagePattern$Part$Type;
    move-object/from16 v15, v21

    invoke-direct/range {v9 .. v15}, Landroid/icu/text/MessageFormat;->format(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1654
    .end local v9    # "subMsgFormat":Landroid/icu/text/MessageFormat;
    nop

    .line 1665
    .end local v0    # "subMsgString":Ljava/lang/String;
    :goto_1c0
    nop

    .line 1719
    :goto_1c1
    move/from16 v15, p6

    move-object v9, v2

    move-object v14, v3

    move-object v12, v4

    move-object/from16 v7, v17

    move-object/from16 v36, v18

    move-object/from16 v8, v19

    move/from16 v10, v32

    move-object/from16 v32, v20

    goto/16 :goto_370

    .line 1642
    .end local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v31    # "prevDestLength":I
    .end local v32    # "i":I
    .end local v33    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v34    # "index":I
    .end local v35    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .restart local v10    # "prevDestLength":I
    .restart local v11    # "i":I
    .restart local v12    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v13    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v14    # "index":I
    .restart local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :cond_1d2
    move/from16 v31, v10

    move/from16 v32, v11

    move-object/from16 v33, v12

    move-object v4, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    .end local v10    # "prevDestLength":I
    .end local v11    # "i":I
    .end local v12    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v13    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v14    # "index":I
    .end local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .restart local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v31    # "prevDestLength":I
    .restart local v32    # "i":I
    .restart local v33    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v34    # "index":I
    .restart local v35    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    move-object v9, v1

    goto :goto_1ea

    .end local v1    # "formatter":Ljava/text/Format;
    .end local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v31    # "prevDestLength":I
    .end local v32    # "i":I
    .end local v33    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v34    # "index":I
    .end local v35    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .local v9, "formatter":Ljava/text/Format;
    .restart local v10    # "prevDestLength":I
    .restart local v11    # "i":I
    .restart local v12    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v13    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v14    # "index":I
    .restart local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :cond_1df
    move/from16 v31, v10

    move/from16 v32, v11

    move-object/from16 v33, v12

    move-object v4, v13

    move/from16 v34, v14

    move-object/from16 v35, v15

    .line 1668
    .end local v10    # "prevDestLength":I
    .end local v11    # "i":I
    .end local v12    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v13    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v14    # "index":I
    .end local v15    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .restart local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v31    # "prevDestLength":I
    .restart local v32    # "i":I
    .restart local v33    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v34    # "index":I
    .restart local v35    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :goto_1ea
    sget-object v0, Landroid/icu/text/MessagePattern$ArgType;->NONE:Landroid/icu/text/MessagePattern$ArgType;

    if-eq v4, v0, :cond_33e

    iget-object v0, v6, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_213

    iget-object v0, v6, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    move/from16 v10, v32

    .end local v32    # "i":I
    .local v10, "i":I
    add-int/lit8 v11, v10, -0x2

    .line 1670
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_215

    move/from16 v15, p6

    move-object v14, v3

    move-object v12, v4

    move-object/from16 p6, v9

    move-object/from16 v7, v17

    move-object/from16 v36, v18

    move-object/from16 v8, v19

    move-object/from16 v32, v20

    move-object v9, v2

    goto/16 :goto_34f

    .line 1668
    .end local v10    # "i":I
    .restart local v32    # "i":I
    :cond_213
    move/from16 v10, v32

    .line 1682
    .end local v32    # "i":I
    .restart local v10    # "i":I
    :cond_215
    sget-object v0, Landroid/icu/text/MessagePattern$ArgType;->CHOICE:Landroid/icu/text/MessagePattern$ArgType;

    const-string v1, "\' is not a Number"

    const-string v11, "\'"

    if-ne v4, v0, :cond_270

    .line 1683
    instance-of v0, v2, Ljava/lang/Number;

    if-eqz v0, :cond_250

    .line 1686
    move-object v0, v2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    .line 1687
    .local v11, "number":D
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-static {v0, v10, v11, v12}, Landroid/icu/text/MessageFormat;->findChoiceSubMessage(Landroid/icu/text/MessagePattern;ID)I

    move-result v13

    .line 1688
    .local v13, "subMsgStart":I
    const/4 v14, 0x0

    move/from16 v15, p6

    move-object/from16 v32, v20

    .end local v20    # "argName":Ljava/lang/String;
    .end local p6    # "argLimit":I
    .local v15, "argLimit":I
    .local v32, "argName":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v7, v17

    move-object/from16 v8, v19

    .end local v17    # "fp":Ljava/text/FieldPosition;
    .end local v19    # "argId":Ljava/lang/Object;
    .local v7, "fp":Ljava/text/FieldPosition;
    .local v8, "argId":Ljava/lang/Object;
    move v1, v13

    move-object/from16 p6, v9

    move-object/from16 v36, v18

    move-object v9, v2

    .end local v2    # "arg":Ljava/lang/Object;
    .end local v18    # "msgString":Ljava/lang/String;
    .local v9, "arg":Ljava/lang/Object;
    .local v36, "msgString":Ljava/lang/String;
    .local p6, "formatter":Ljava/text/Format;
    move-object v2, v14

    move-object v14, v3

    move-object/from16 v3, p3

    move-object/from16 v37, v4

    .end local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v37, "argType":Landroid/icu/text/MessagePattern$ArgType;
    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/MessageFormat;->formatComplexSubMessage(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;)V

    .line 1689
    .end local v11    # "number":D
    .end local v13    # "subMsgStart":I
    move-object/from16 v12, v37

    goto/16 :goto_36e

    .line 1684
    .end local v7    # "fp":Ljava/text/FieldPosition;
    .end local v8    # "argId":Ljava/lang/Object;
    .end local v15    # "argLimit":I
    .end local v32    # "argName":Ljava/lang/String;
    .end local v36    # "msgString":Ljava/lang/String;
    .end local v37    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v2    # "arg":Ljava/lang/Object;
    .restart local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v9, "formatter":Ljava/text/Format;
    .restart local v17    # "fp":Ljava/text/FieldPosition;
    .restart local v18    # "msgString":Ljava/lang/String;
    .restart local v19    # "argId":Ljava/lang/Object;
    .restart local v20    # "argName":Ljava/lang/String;
    .local p6, "argLimit":I
    :cond_250
    move/from16 v15, p6

    move-object/from16 p6, v9

    move-object v9, v2

    .end local v2    # "arg":Ljava/lang/Object;
    .local v9, "arg":Ljava/lang/Object;
    .restart local v15    # "argLimit":I
    .local p6, "formatter":Ljava/text/Format;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1689
    .end local v15    # "argLimit":I
    .restart local v2    # "arg":Ljava/lang/Object;
    .local v9, "formatter":Ljava/text/Format;
    .local p6, "argLimit":I
    :cond_270
    move/from16 v15, p6

    move-object v14, v3

    move-object/from16 v37, v4

    move-object/from16 p6, v9

    move-object/from16 v7, v17

    move-object/from16 v36, v18

    move-object/from16 v8, v19

    move-object/from16 v32, v20

    move-object v9, v2

    .end local v2    # "arg":Ljava/lang/Object;
    .end local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v17    # "fp":Ljava/text/FieldPosition;
    .end local v18    # "msgString":Ljava/lang/String;
    .end local v19    # "argId":Ljava/lang/Object;
    .end local v20    # "argName":Ljava/lang/String;
    .restart local v7    # "fp":Ljava/text/FieldPosition;
    .restart local v8    # "argId":Ljava/lang/Object;
    .local v9, "arg":Ljava/lang/Object;
    .restart local v15    # "argLimit":I
    .restart local v32    # "argName":Ljava/lang/String;
    .restart local v36    # "msgString":Ljava/lang/String;
    .restart local v37    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local p6, "formatter":Ljava/text/Format;
    invoke-virtual/range {v37 .. v37}, Landroid/icu/text/MessagePattern$ArgType;->hasPluralStyle()Z

    move-result v0

    if-eqz v0, :cond_307

    .line 1690
    instance-of v0, v9, Ljava/lang/Number;

    if-eqz v0, :cond_2ec

    .line 1694
    sget-object v0, Landroid/icu/text/MessagePattern$ArgType;->PLURAL:Landroid/icu/text/MessagePattern$ArgType;

    move-object/from16 v12, v37

    .end local v37    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v12, "argType":Landroid/icu/text/MessagePattern$ArgType;
    if-ne v12, v0, :cond_2a1

    .line 1695
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    if-nez v0, :cond_29d

    .line 1696
    new-instance v0, Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    sget-object v1, Landroid/icu/text/PluralRules$PluralType;->CARDINAL:Landroid/icu/text/PluralRules$PluralType;

    invoke-direct {v0, v6, v1}, Landroid/icu/text/MessageFormat$PluralSelectorProvider;-><init>(Landroid/icu/text/MessageFormat;Landroid/icu/text/PluralRules$PluralType;)V

    iput-object v0, v6, Landroid/icu/text/MessageFormat;->pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 1698
    :cond_29d
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    move-object v11, v0

    .local v0, "selector":Landroid/icu/text/MessageFormat$PluralSelectorProvider;
    goto :goto_2b1

    .line 1700
    .end local v0    # "selector":Landroid/icu/text/MessageFormat$PluralSelectorProvider;
    :cond_2a1
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    if-nez v0, :cond_2ae

    .line 1701
    new-instance v0, Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    sget-object v1, Landroid/icu/text/PluralRules$PluralType;->ORDINAL:Landroid/icu/text/PluralRules$PluralType;

    invoke-direct {v0, v6, v1}, Landroid/icu/text/MessageFormat$PluralSelectorProvider;-><init>(Landroid/icu/text/MessageFormat;Landroid/icu/text/PluralRules$PluralType;)V

    iput-object v0, v6, Landroid/icu/text/MessageFormat;->ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 1703
    :cond_2ae
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    move-object v11, v0

    .line 1705
    .local v11, "selector":Landroid/icu/text/MessageFormat$PluralSelectorProvider;
    :goto_2b1
    move-object v13, v9

    check-cast v13, Ljava/lang/Number;

    .line 1706
    .local v13, "number":Ljava/lang/Number;
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, v10}, Landroid/icu/text/MessagePattern;->getPluralOffset(I)D

    move-result-wide v37

    .line 1707
    .local v37, "offset":D
    new-instance v28, Landroid/icu/text/MessageFormat$PluralSelectorContext;

    const/16 v23, 0x0

    move-object/from16 v17, v28

    move/from16 v18, v10

    move-object/from16 v19, v32

    move-object/from16 v20, v13

    move-wide/from16 v21, v37

    invoke-direct/range {v17 .. v23}, Landroid/icu/text/MessageFormat$PluralSelectorContext;-><init>(ILjava/lang/String;Ljava/lang/Number;DLandroid/icu/text/MessageFormat$PluralSelectorContext-IA;)V

    .line 1709
    .local v28, "context":Landroid/icu/text/MessageFormat$PluralSelectorContext;
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 1710
    invoke-virtual {v13}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v29

    .line 1709
    move-object/from16 v25, v0

    move/from16 v26, v10

    move-object/from16 v27, v11

    invoke-static/range {v25 .. v30}, Landroid/icu/text/PluralFormat;->findSubMessage(Landroid/icu/text/MessagePattern;ILandroid/icu/text/PluralFormat$PluralSelector;Ljava/lang/Object;D)I

    move-result v17

    .line 1711
    .local v17, "subMsgStart":I
    move-object/from16 v0, p0

    move/from16 v1, v17

    move-object/from16 v2, v28

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/MessageFormat;->formatComplexSubMessage(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;)V

    .line 1712
    .end local v11    # "selector":Landroid/icu/text/MessageFormat$PluralSelectorProvider;
    .end local v13    # "number":Ljava/lang/Number;
    .end local v17    # "subMsgStart":I
    .end local v28    # "context":Landroid/icu/text/MessageFormat$PluralSelectorContext;
    .end local v37    # "offset":D
    goto/16 :goto_36e

    .line 1691
    .end local v12    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v37, "argType":Landroid/icu/text/MessagePattern$ArgType;
    :cond_2ec
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1712
    :cond_307
    move-object/from16 v12, v37

    .end local v37    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v12    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    sget-object v0, Landroid/icu/text/MessagePattern$ArgType;->SELECT:Landroid/icu/text/MessagePattern$ArgType;

    if-ne v12, v0, :cond_325

    .line 1713
    iget-object v0, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v10, v1}, Landroid/icu/text/SelectFormat;->findSubMessage(Landroid/icu/text/MessagePattern;ILjava/lang/String;)I

    move-result v11

    .line 1714
    .local v11, "subMsgStart":I
    const/4 v2, 0x0

    move-object/from16 v0, p0

    move v1, v11

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/MessageFormat;->formatComplexSubMessage(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;)V

    .line 1715
    .end local v11    # "subMsgStart":I
    goto :goto_36e

    .line 1717
    :cond_325
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unexpected argType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1668
    .end local v7    # "fp":Ljava/text/FieldPosition;
    .end local v8    # "argId":Ljava/lang/Object;
    .end local v10    # "i":I
    .end local v12    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v15    # "argLimit":I
    .end local v36    # "msgString":Ljava/lang/String;
    .restart local v2    # "arg":Ljava/lang/Object;
    .restart local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .local v9, "formatter":Ljava/text/Format;
    .local v17, "fp":Ljava/text/FieldPosition;
    .restart local v18    # "msgString":Ljava/lang/String;
    .restart local v19    # "argId":Ljava/lang/Object;
    .restart local v20    # "argName":Ljava/lang/String;
    .local v32, "i":I
    .local p6, "argLimit":I
    :cond_33e
    move/from16 v15, p6

    move-object v14, v3

    move-object v12, v4

    move-object/from16 p6, v9

    move-object/from16 v7, v17

    move-object/from16 v36, v18

    move-object/from16 v8, v19

    move/from16 v10, v32

    move-object v9, v2

    move-object/from16 v32, v20

    .line 1673
    .end local v2    # "arg":Ljava/lang/Object;
    .end local v4    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v17    # "fp":Ljava/text/FieldPosition;
    .end local v18    # "msgString":Ljava/lang/String;
    .end local v19    # "argId":Ljava/lang/Object;
    .end local v20    # "argName":Ljava/lang/String;
    .restart local v7    # "fp":Ljava/text/FieldPosition;
    .restart local v8    # "argId":Ljava/lang/Object;
    .local v9, "arg":Ljava/lang/Object;
    .restart local v10    # "i":I
    .restart local v12    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .restart local v15    # "argLimit":I
    .local v32, "argName":Ljava/lang/String;
    .restart local v36    # "msgString":Ljava/lang/String;
    .local p6, "formatter":Ljava/text/Format;
    :goto_34f
    instance-of v0, v9, Ljava/lang/Number;

    if-eqz v0, :cond_35b

    .line 1675
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/MessageFormat;->getStockNumberFormatter()Landroid/icu/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v14, v0, v9}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_36e

    .line 1676
    :cond_35b
    instance-of v0, v9, Ljava/util/Date;

    if-eqz v0, :cond_367

    .line 1678
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/MessageFormat;->getStockDateFormatter()Landroid/icu/text/DateFormat;

    move-result-object v0

    invoke-virtual {v14, v0, v9}, Landroid/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_36e

    .line 1680
    :cond_367
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    .line 1719
    :goto_36e
    move-object/from16 v1, p6

    .end local p6    # "formatter":Ljava/text/Format;
    .restart local v1    # "formatter":Ljava/text/Format;
    :goto_370
    move/from16 v0, v31

    .end local v31    # "prevDestLength":I
    .local v0, "prevDestLength":I
    invoke-direct {v6, v14, v0, v7, v8}, Landroid/icu/text/MessageFormat;->updateMetaData(Landroid/icu/text/MessageFormat$AppendableWrapper;ILjava/text/FieldPosition;Ljava/lang/Object;)Ljava/text/FieldPosition;

    move-result-object v2

    .line 1720
    .end local v7    # "fp":Ljava/text/FieldPosition;
    .local v2, "fp":Ljava/text/FieldPosition;
    iget-object v3, v6, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v3, v15}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v3

    .line 1721
    .end local v16    # "prevIndex":I
    .local v3, "prevIndex":I
    move v4, v15

    move-object v1, v2

    move v0, v3

    move v9, v4

    .line 1571
    .end local v2    # "fp":Ljava/text/FieldPosition;
    .end local v3    # "prevIndex":I
    .end local v8    # "argId":Ljava/lang/Object;
    .end local v10    # "i":I
    .end local v12    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v15    # "argLimit":I
    .end local v24    # "noArg":Z
    .end local v32    # "argName":Ljava/lang/String;
    .end local v33    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v34    # "index":I
    .end local v35    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .local v0, "prevIndex":I
    .local v1, "fp":Ljava/text/FieldPosition;
    .local v9, "i":I
    :goto_384
    add-int/lit8 v9, v9, 0x1

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v5, p3

    move-object/from16 v4, p4

    move-object v3, v14

    move-object/from16 v2, v36

    goto/16 :goto_21
.end method

.method private greylist-max-o format(Ljava/lang/Object;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .registers 6
    .param p1, "arguments"    # Ljava/lang/Object;
    .param p2, "result"    # Landroid/icu/text/MessageFormat$AppendableWrapper;
    .param p3, "fp"    # Ljava/text/FieldPosition;

    .line 2086
    const/4 v0, 0x0

    if-eqz p1, :cond_f

    instance-of v1, p1, Ljava/util/Map;

    if-eqz v1, :cond_8

    goto :goto_f

    .line 2089
    :cond_8
    move-object v1, p1

    check-cast v1, [Ljava/lang/Object;

    invoke-direct {p0, v1, v0, p2, p3}, Landroid/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    goto :goto_15

    .line 2087
    :cond_f
    :goto_f
    move-object v1, p1

    check-cast v1, Ljava/util/Map;

    invoke-direct {p0, v0, v1, p2, p3}, Landroid/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 2091
    :goto_15
    return-void
.end method

.method private greylist-max-o format([Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .registers 14
    .param p1, "arguments"    # [Ljava/lang/Object;
    .param p3, "dest"    # Landroid/icu/text/MessageFormat$AppendableWrapper;
    .param p4, "fp"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/icu/text/MessageFormat$AppendableWrapper;",
            "Ljava/text/FieldPosition;",
            ")V"
        }
    .end annotation

    .line 2102
    .local p2, "argsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    if-eqz p1, :cond_13

    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_13

    .line 2103
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2107
    :cond_13
    :goto_13
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Landroid/icu/text/MessageFormat;->format(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 2108
    return-void
.end method

.method private greylist-max-o formatComplexSubMessage(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;)V
    .registers 24
    .param p1, "msgStart"    # I
    .param p2, "pluralNumber"    # Landroid/icu/text/MessageFormat$PluralSelectorContext;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p5, "dest"    # Landroid/icu/text/MessageFormat$AppendableWrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/icu/text/MessageFormat$PluralSelectorContext;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/icu/text/MessageFormat$AppendableWrapper;",
            ")V"
        }
    .end annotation

    .line 1729
    .local p4, "argsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    iget-object v0, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->jdkAposMode()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 1730
    const/4 v6, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Landroid/icu/text/MessageFormat;->format(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1731
    return-void

    .line 1738
    :cond_1d
    iget-object v0, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    .line 1740
    .local v0, "msgString":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1741
    .local v1, "sb":Ljava/lang/StringBuilder;
    iget-object v2, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1742
    .local v2, "prevIndex":I
    move/from16 v4, p1

    .line 1743
    .local v4, "i":I
    :goto_32
    iget-object v5, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5, v4}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v5

    .line 1744
    .local v5, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v5}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v6

    .line 1745
    .local v6, "type":Landroid/icu/text/MessagePattern$Part$Type;
    invoke-virtual {v5}, Landroid/icu/text/MessagePattern$Part;->getIndex()I

    move-result v9

    .line 1746
    .local v9, "index":I
    sget-object v10, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v6, v10, :cond_83

    .line 1747
    if-nez v1, :cond_4d

    .line 1748
    invoke-virtual {v0, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .local v10, "subMsgString":Ljava/lang/String;
    goto :goto_56

    .line 1750
    .end local v10    # "subMsgString":Ljava/lang/String;
    :cond_4d
    invoke-virtual {v1, v0, v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1752
    .restart local v10    # "subMsgString":Ljava/lang/String;
    nop

    .line 1779
    .end local v4    # "i":I
    .end local v5    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v6    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v9    # "index":I
    :goto_56
    const/16 v4, 0x7b

    invoke-virtual {v10, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_7d

    .line 1780
    new-instance v4, Landroid/icu/text/MessageFormat;

    const-string v5, ""

    iget-object v6, v7, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v4, v5, v6}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    .line 1781
    .local v4, "subMsgFormat":Landroid/icu/text/MessageFormat;
    sget-object v5, Landroid/icu/text/MessagePattern$ApostropheMode;->DOUBLE_REQUIRED:Landroid/icu/text/MessagePattern$ApostropheMode;

    invoke-virtual {v4, v10, v5}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;Landroid/icu/text/MessagePattern$ApostropheMode;)V

    .line 1782
    const/4 v13, 0x0

    const/16 v17, 0x0

    const/4 v12, 0x0

    move-object v11, v4

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v16, p5

    invoke-direct/range {v11 .. v17}, Landroid/icu/text/MessageFormat;->format(ILandroid/icu/text/MessageFormat$PluralSelectorContext;[Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1783
    .end local v4    # "subMsgFormat":Landroid/icu/text/MessageFormat;
    move-object/from16 v11, p5

    goto :goto_82

    .line 1784
    :cond_7d
    move-object/from16 v11, p5

    invoke-virtual {v11, v10}, Landroid/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    .line 1786
    :goto_82
    return-void

    .line 1753
    .end local v10    # "subMsgString":Ljava/lang/String;
    .local v4, "i":I
    .restart local v5    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v6    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .restart local v9    # "index":I
    :cond_83
    move-object/from16 v11, p5

    sget-object v10, Landroid/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v6, v10, :cond_b3

    sget-object v10, Landroid/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v6, v10, :cond_8e

    goto :goto_b3

    .line 1767
    :cond_8e
    sget-object v10, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v6, v10, :cond_dd

    .line 1768
    if-nez v1, :cond_9a

    .line 1769
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v10

    .line 1771
    :cond_9a
    invoke-virtual {v1, v0, v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1772
    move v2, v9

    .line 1773
    iget-object v10, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v10, v4}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v4

    .line 1774
    iget-object v10, v7, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v10, v4}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v10

    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v9

    .line 1775
    invoke-static {v0, v2, v9, v1}, Landroid/icu/text/MessagePattern;->appendReducedApostrophes(Ljava/lang/String;IILjava/lang/StringBuilder;)V

    .line 1776
    move v2, v9

    goto :goto_dd

    .line 1754
    :cond_b3
    :goto_b3
    if-nez v1, :cond_bb

    .line 1755
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v10

    .line 1757
    :cond_bb
    invoke-virtual {v1, v0, v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1758
    sget-object v10, Landroid/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v6, v10, :cond_d9

    .line 1759
    iget-boolean v10, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->forReplaceNumber:Z

    if-eqz v10, :cond_cc

    .line 1761
    iget-object v10, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->numberString:Ljava/lang/String;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d9

    .line 1763
    :cond_cc
    invoke-direct/range {p0 .. p0}, Landroid/icu/text/MessageFormat;->getStockNumberFormatter()Landroid/icu/text/NumberFormat;

    move-result-object v10

    iget-object v12, v8, Landroid/icu/text/MessageFormat$PluralSelectorContext;->number:Ljava/lang/Number;

    invoke-virtual {v10, v12}, Landroid/icu/text/NumberFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1766
    :cond_d9
    :goto_d9
    invoke-virtual {v5}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1778
    .end local v5    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v6    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v9    # "index":I
    :cond_dd
    :goto_dd
    goto/16 :goto_32
.end method

.method private greylist-max-o getArgName(I)Ljava/lang/String;
    .registers 5
    .param p1, "partIndex"    # I

    .line 545
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v0

    .line 546
    .local v0, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v0}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v1

    sget-object v2, Landroid/icu/text/MessagePattern$Part$Type;->ARG_NAME:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v1, v2, :cond_15

    .line 547
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1, v0}, Landroid/icu/text/MessagePattern;->getSubstring(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 549
    :cond_15
    invoke-virtual {v0}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private greylist-max-o getLiteralStringUntilNextArgument(I)Ljava/lang/String;
    .registers 10
    .param p1, "from"    # I

    .line 1796
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1797
    .local v0, "b":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v1

    .line 1798
    .local v1, "msgString":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v2, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1799
    .local v2, "prevIndex":I
    add-int/lit8 v3, p1, 0x1

    .line 1800
    .local v3, "i":I
    :goto_17
    iget-object v4, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v4, v3}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v4

    .line 1801
    .local v4, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v4}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v5

    .line 1802
    .local v5, "type":Landroid/icu/text/MessagePattern$Part$Type;
    invoke-virtual {v4}, Landroid/icu/text/MessagePattern$Part;->getIndex()I

    move-result v6

    .line 1803
    .local v6, "index":I
    invoke-virtual {v0, v1, v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1804
    sget-object v7, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v5, v7, :cond_39

    sget-object v7, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v5, v7, :cond_31

    goto :goto_39

    .line 1807
    :cond_31
    nop

    .line 1809
    invoke-virtual {v4}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1799
    .end local v4    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v5    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v6    # "index":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 1805
    .restart local v4    # "part":Landroid/icu/text/MessagePattern$Part;
    .restart local v5    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .restart local v6    # "index":I
    :cond_39
    :goto_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7
.end method

.method private greylist-max-o getStockDateFormatter()Landroid/icu/text/DateFormat;
    .registers 3

    .line 1535
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    if-nez v0, :cond_d

    .line 1536
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    const/4 v1, 0x3

    invoke-static {v1, v1, v0}, Landroid/icu/text/DateFormat;->getDateTimeInstance(IILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    .line 1539
    :cond_d
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    return-object v0
.end method

.method private greylist-max-o getStockNumberFormatter()Landroid/icu/text/NumberFormat;
    .registers 2

    .line 1542
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    if-nez v0, :cond_c

    .line 1543
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v0}, Landroid/icu/text/NumberFormat;->getInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/NumberFormat;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    .line 1545
    :cond_c
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    return-object v0
.end method

.method private static greylist-max-o matchStringUntilLimitPart(Landroid/icu/text/MessagePattern;IILjava/lang/String;I)I
    .registers 12
    .param p0, "pattern"    # Landroid/icu/text/MessagePattern;
    .param p1, "partIndex"    # I
    .param p2, "limitPartIndex"    # I
    .param p3, "source"    # Ljava/lang/String;
    .param p4, "sourceOffset"    # I

    .line 1919
    const/4 v0, 0x0

    .line 1920
    .local v0, "matchingSourceLength":I
    invoke-virtual {p0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v1

    .line 1921
    .local v1, "msgString":Ljava/lang/String;
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1923
    .local v2, "prevIndex":I
    :goto_d
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v3

    .line 1924
    .local v3, "part":Landroid/icu/text/MessagePattern$Part;
    if-eq p1, p2, :cond_1d

    invoke-virtual {v3}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    sget-object v5, Landroid/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v4, v5, :cond_35

    .line 1925
    :cond_1d
    invoke-virtual {v3}, Landroid/icu/text/MessagePattern$Part;->getIndex()I

    move-result v4

    .line 1926
    .local v4, "index":I
    sub-int v5, v4, v2

    .line 1927
    .local v5, "length":I
    if-eqz v5, :cond_2d

    invoke-virtual {p3, p4, v1, v2, v5}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v6

    if-nez v6, :cond_2d

    .line 1928
    const/4 v6, -0x1

    return v6

    .line 1930
    :cond_2d
    add-int/2addr v0, v5

    .line 1931
    if-ne p1, p2, :cond_31

    .line 1932
    return v0

    .line 1934
    :cond_31
    invoke-virtual {v3}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1936
    .end local v3    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v4    # "index":I
    .end local v5    # "length":I
    :cond_35
    goto :goto_d
.end method

.method private greylist-max-o nextTopLevelArgStart(I)I
    .registers 4
    .param p1, "partIndex"    # I

    .line 523
    if-eqz p1, :cond_8

    .line 524
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result p1

    .line 527
    :cond_8
    :goto_8
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/icu/text/MessagePattern;->getPartType(I)Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    .line 528
    .local v0, "type":Landroid/icu/text/MessagePattern$Part$Type;
    sget-object v1, Landroid/icu/text/MessagePattern$Part$Type;->ARG_START:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_15

    .line 529
    return p1

    .line 531
    :cond_15
    sget-object v1, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_1b

    .line 532
    const/4 v1, -0x1

    return v1

    .line 534
    .end local v0    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    :cond_1b
    goto :goto_8
.end method

.method private greylist-max-o parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V
    .registers 32
    .param p1, "msgStart"    # I
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "pos"    # Ljava/text/ParsePosition;
    .param p4, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1207
    .local p5, "argsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    if-nez v2, :cond_d

    .line 1208
    return-void

    .line 1210
    :cond_d
    iget-object v5, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v5}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v5

    .line 1211
    .local v5, "msgString":Ljava/lang/String;
    iget-object v6, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v6, v1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v6

    invoke-virtual {v6}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v6

    .line 1212
    .local v6, "prevIndex":I
    invoke-virtual/range {p3 .. p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    .line 1213
    .local v7, "sourceOffset":I
    new-instance v8, Ljava/text/ParsePosition;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1215
    .local v8, "tempStatus":Ljava/text/ParsePosition;
    add-int/lit8 v9, v1, 0x1

    .line 1216
    .local v9, "i":I
    :goto_29
    iget-object v10, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v10, v9}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v10

    .line 1217
    .local v10, "part":Landroid/icu/text/MessagePattern$Part;
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v11

    .line 1218
    .local v11, "type":Landroid/icu/text/MessagePattern$Part$Type;
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getIndex()I

    move-result v12

    .line 1220
    .local v12, "index":I
    sub-int v13, v12, v6

    .line 1221
    .local v13, "len":I
    if-eqz v13, :cond_46

    invoke-virtual {v5, v6, v2, v7, v13}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v14

    if-eqz v14, :cond_42

    goto :goto_46

    .line 1225
    :cond_42
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1226
    return-void

    .line 1222
    :cond_46
    :goto_46
    add-int/2addr v7, v13

    .line 1223
    add-int/2addr v6, v13

    .line 1228
    sget-object v14, Landroid/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v11, v14, :cond_50

    .line 1230
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1231
    return-void

    .line 1233
    :cond_50
    sget-object v14, Landroid/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v11, v14, :cond_1cd

    sget-object v14, Landroid/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v11, v14, :cond_60

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v22, v8

    goto/16 :goto_1d3

    .line 1238
    :cond_60
    nop

    .line 1239
    iget-object v14, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v14, v9}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v14

    .line 1241
    .local v14, "argLimit":I
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getArgType()Landroid/icu/text/MessagePattern$ArgType;

    move-result-object v15

    .line 1242
    .local v15, "argType":Landroid/icu/text/MessagePattern$ArgType;
    iget-object v1, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v1, v9}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1244
    .end local v10    # "part":Landroid/icu/text/MessagePattern$Part;
    .local v1, "part":Landroid/icu/text/MessagePattern$Part;
    const/4 v10, 0x0

    .line 1245
    .local v10, "argId":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 1246
    .local v16, "argNumber":I
    const/16 v17, 0x0

    .line 1247
    .local v17, "key":Ljava/lang/String;
    if-eqz p4, :cond_89

    .line 1248
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v16

    .line 1249
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v5, v17

    goto :goto_ac

    .line 1251
    :cond_89
    move-object/from16 v18, v5

    .end local v5    # "msgString":Ljava/lang/String;
    .local v18, "msgString":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getType()Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v5

    move/from16 v19, v6

    .end local v6    # "prevIndex":I
    .local v19, "prevIndex":I
    sget-object v6, Landroid/icu/text/MessagePattern$Part$Type;->ARG_NAME:Landroid/icu/text/MessagePattern$Part$Type;

    if-ne v5, v6, :cond_9e

    .line 1252
    iget-object v5, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v5, v1}, Landroid/icu/text/MessagePattern;->getSubstring(Landroid/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v5

    .end local v17    # "key":Ljava/lang/String;
    .local v5, "key":Ljava/lang/String;
    goto :goto_a8

    .line 1254
    .end local v5    # "key":Ljava/lang/String;
    .restart local v17    # "key":Ljava/lang/String;
    :cond_9e
    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v5

    .line 1256
    :goto_a8
    move-object/from16 v10, v17

    move-object/from16 v5, v17

    .line 1259
    .end local v17    # "key":Ljava/lang/String;
    .restart local v5    # "key":Ljava/lang/String;
    :goto_ac
    add-int/lit8 v9, v9, 0x1

    .line 1260
    const/4 v6, 0x0

    .line 1261
    .local v6, "formatter":Ljava/text/Format;
    const/16 v17, 0x0

    .line 1262
    .local v17, "haveArgResult":Z
    const/16 v20, 0x0

    .line 1263
    .local v20, "argResult":Ljava/lang/Object;
    move-object/from16 v21, v1

    .end local v1    # "part":Landroid/icu/text/MessagePattern$Part;
    .local v21, "part":Landroid/icu/text/MessagePattern$Part;
    iget-object v1, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v1, :cond_ea

    iget-object v1, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    add-int/lit8 v22, v9, -0x2

    move-object/from16 v23, v6

    .end local v6    # "formatter":Ljava/text/Format;
    .local v23, "formatter":Ljava/text/Format;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/Format;

    move-object v6, v1

    .end local v23    # "formatter":Ljava/text/Format;
    .restart local v6    # "formatter":Ljava/text/Format;
    if-eqz v1, :cond_ec

    .line 1265
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1266
    invoke-virtual {v6, v2, v8}, Ljava/text/Format;->parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;

    move-result-object v1

    .line 1267
    .end local v20    # "argResult":Ljava/lang/Object;
    .local v1, "argResult":Ljava/lang/Object;
    move-object/from16 v20, v1

    .end local v1    # "argResult":Ljava/lang/Object;
    .restart local v20    # "argResult":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-ne v1, v7, :cond_df

    .line 1268
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1269
    return-void

    .line 1271
    :cond_df
    const/4 v1, 0x1

    .line 1272
    .end local v17    # "haveArgResult":Z
    .local v1, "haveArgResult":Z
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    move-object/from16 v22, v8

    move-object/from16 v2, v20

    goto/16 :goto_1b4

    .line 1263
    .end local v1    # "haveArgResult":Z
    .restart local v17    # "haveArgResult":Z
    :cond_ea
    move-object/from16 v23, v6

    .line 1273
    :cond_ec
    sget-object v1, Landroid/icu/text/MessagePattern$ArgType;->NONE:Landroid/icu/text/MessagePattern$ArgType;

    if-eq v15, v1, :cond_163

    iget-object v1, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v1, :cond_107

    iget-object v1, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    add-int/lit8 v22, v9, -0x2

    .line 1275
    move-object/from16 v23, v6

    .end local v6    # "formatter":Ljava/text/Format;
    .restart local v23    # "formatter":Ljava/text/Format;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_109

    move-object/from16 v22, v8

    goto :goto_167

    .line 1273
    .end local v23    # "formatter":Ljava/text/Format;
    .restart local v6    # "formatter":Ljava/text/Format;
    :cond_107
    move-object/from16 v23, v6

    .line 1298
    .end local v6    # "formatter":Ljava/text/Format;
    .restart local v23    # "formatter":Ljava/text/Format;
    :cond_109
    sget-object v1, Landroid/icu/text/MessagePattern$ArgType;->CHOICE:Landroid/icu/text/MessagePattern$ArgType;

    if-ne v15, v1, :cond_131

    .line 1299
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1300
    iget-object v1, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-static {v1, v9, v2, v8}, Landroid/icu/text/MessageFormat;->parseChoiceArgument(Landroid/icu/text/MessagePattern;ILjava/lang/String;Ljava/text/ParsePosition;)D

    move-result-wide v24

    .line 1301
    .local v24, "choiceResult":D
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-ne v1, v7, :cond_120

    .line 1302
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1303
    return-void

    .line 1305
    :cond_120
    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 1306
    .end local v20    # "argResult":Ljava/lang/Object;
    .local v1, "argResult":Ljava/lang/Object;
    const/4 v6, 0x1

    .line 1307
    .end local v17    # "haveArgResult":Z
    .local v6, "haveArgResult":Z
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    .line 1308
    .end local v24    # "choiceResult":D
    move-object v2, v1

    move v1, v6

    move-object/from16 v22, v8

    move-object/from16 v6, v23

    goto/16 :goto_1b4

    .end local v1    # "argResult":Ljava/lang/Object;
    .end local v6    # "haveArgResult":Z
    .restart local v17    # "haveArgResult":Z
    .restart local v20    # "argResult":Ljava/lang/Object;
    :cond_131
    invoke-virtual {v15}, Landroid/icu/text/MessagePattern$ArgType;->hasPluralStyle()Z

    move-result v1

    if-nez v1, :cond_159

    sget-object v1, Landroid/icu/text/MessagePattern$ArgType;->SELECT:Landroid/icu/text/MessagePattern$ArgType;

    if-ne v15, v1, :cond_13e

    move-object/from16 v22, v8

    goto :goto_15b

    .line 1314
    :cond_13e
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v8

    .end local v8    # "tempStatus":Ljava/text/ParsePosition;
    .local v22, "tempStatus":Ljava/text/ParsePosition;
    const-string v8, "unexpected argType "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1308
    .end local v22    # "tempStatus":Ljava/text/ParsePosition;
    .restart local v8    # "tempStatus":Ljava/text/ParsePosition;
    :cond_159
    move-object/from16 v22, v8

    .line 1310
    .end local v8    # "tempStatus":Ljava/text/ParsePosition;
    .restart local v22    # "tempStatus":Ljava/text/ParsePosition;
    :goto_15b
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v6, "Parsing of plural/select/selectordinal argument is not supported."

    invoke-direct {v1, v6}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1273
    .end local v22    # "tempStatus":Ljava/text/ParsePosition;
    .end local v23    # "formatter":Ljava/text/Format;
    .local v6, "formatter":Ljava/text/Format;
    .restart local v8    # "tempStatus":Ljava/text/ParsePosition;
    :cond_163
    move-object/from16 v23, v6

    move-object/from16 v22, v8

    .line 1280
    .end local v6    # "formatter":Ljava/text/Format;
    .end local v8    # "tempStatus":Ljava/text/ParsePosition;
    .restart local v22    # "tempStatus":Ljava/text/ParsePosition;
    .restart local v23    # "formatter":Ljava/text/Format;
    :goto_167
    invoke-direct {v0, v14}, Landroid/icu/text/MessageFormat;->getLiteralStringUntilNextArgument(I)Ljava/lang/String;

    move-result-object v1

    .line 1282
    .local v1, "stringAfterArgument":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_176

    .line 1283
    invoke-virtual {v2, v1, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    .local v6, "next":I
    goto :goto_17a

    .line 1285
    .end local v6    # "next":I
    :cond_176
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v6

    .line 1287
    .restart local v6    # "next":I
    :goto_17a
    if-gez v6, :cond_180

    .line 1288
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 1289
    return-void

    .line 1291
    :cond_180
    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 1292
    .local v8, "strValue":Ljava/lang/String;
    move-object/from16 v24, v1

    .end local v1    # "stringAfterArgument":Ljava/lang/String;
    .local v24, "stringAfterArgument":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ad

    .line 1293
    const/16 v17, 0x1

    .line 1294
    move-object/from16 v20, v8

    .line 1296
    :cond_1ad
    move v7, v6

    .line 1298
    .end local v6    # "next":I
    .end local v8    # "strValue":Ljava/lang/String;
    .end local v24    # "stringAfterArgument":Ljava/lang/String;
    move/from16 v1, v17

    move-object/from16 v2, v20

    move-object/from16 v6, v23

    .line 1316
    .end local v17    # "haveArgResult":Z
    .end local v20    # "argResult":Ljava/lang/Object;
    .end local v23    # "formatter":Ljava/text/Format;
    .local v1, "haveArgResult":Z
    .local v2, "argResult":Ljava/lang/Object;
    .local v6, "formatter":Ljava/text/Format;
    :goto_1b4
    if-eqz v1, :cond_1c0

    .line 1317
    if-eqz p4, :cond_1bb

    .line 1318
    aput-object v2, p4, v16

    goto :goto_1c0

    .line 1319
    :cond_1bb
    if-eqz v4, :cond_1c0

    .line 1320
    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1323
    :cond_1c0
    :goto_1c0
    iget-object v8, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v8, v14}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v8

    invoke-virtual {v8}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v8

    .line 1324
    .end local v19    # "prevIndex":I
    .local v8, "prevIndex":I
    move v9, v14

    move v6, v8

    goto :goto_1d8

    .line 1233
    .end local v1    # "haveArgResult":Z
    .end local v2    # "argResult":Ljava/lang/Object;
    .end local v14    # "argLimit":I
    .end local v15    # "argType":Landroid/icu/text/MessagePattern$ArgType;
    .end local v16    # "argNumber":I
    .end local v18    # "msgString":Ljava/lang/String;
    .end local v21    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v22    # "tempStatus":Ljava/text/ParsePosition;
    .local v5, "msgString":Ljava/lang/String;
    .local v6, "prevIndex":I
    .local v8, "tempStatus":Ljava/text/ParsePosition;
    .local v10, "part":Landroid/icu/text/MessagePattern$Part;
    :cond_1cd
    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v22, v8

    .line 1234
    .end local v5    # "msgString":Ljava/lang/String;
    .end local v6    # "prevIndex":I
    .end local v8    # "tempStatus":Ljava/text/ParsePosition;
    .restart local v18    # "msgString":Ljava/lang/String;
    .restart local v19    # "prevIndex":I
    .restart local v22    # "tempStatus":Ljava/text/ParsePosition;
    :goto_1d3
    invoke-virtual {v10}, Landroid/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    .line 1235
    .end local v19    # "prevIndex":I
    .local v1, "prevIndex":I
    move v6, v1

    .line 1215
    .end local v1    # "prevIndex":I
    .end local v10    # "part":Landroid/icu/text/MessagePattern$Part;
    .end local v11    # "type":Landroid/icu/text/MessagePattern$Part$Type;
    .end local v12    # "index":I
    .end local v13    # "len":I
    .restart local v6    # "prevIndex":I
    :goto_1d8
    add-int/lit8 v9, v9, 0x1

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, v18

    move-object/from16 v8, v22

    goto/16 :goto_29
.end method

.method private static greylist-max-o parseChoiceArgument(Landroid/icu/text/MessagePattern;ILjava/lang/String;Ljava/text/ParsePosition;)D
    .registers 14
    .param p0, "pattern"    # Landroid/icu/text/MessagePattern;
    .param p1, "partIndex"    # I
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "pos"    # Ljava/text/ParsePosition;

    .line 1879
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 1880
    .local v0, "start":I
    move v1, v0

    .line 1881
    .local v1, "furthest":I
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 1882
    .local v2, "bestNumber":D
    const-wide/16 v4, 0x0

    .line 1883
    .local v4, "tempNumber":D
    :goto_9
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getPartType(I)Landroid/icu/text/MessagePattern$Part$Type;

    move-result-object v6

    sget-object v7, Landroid/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Landroid/icu/text/MessagePattern$Part$Type;

    if-eq v6, v7, :cond_35

    .line 1884
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroid/icu/text/MessagePattern;->getNumericValue(Landroid/icu/text/MessagePattern$Part;)D

    move-result-wide v4

    .line 1885
    add-int/lit8 p1, p1, 0x2

    .line 1886
    invoke-virtual {p0, p1}, Landroid/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v6

    .line 1887
    .local v6, "msgLimit":I
    invoke-static {p0, p1, v6, p2, v0}, Landroid/icu/text/MessageFormat;->matchStringUntilLimitPart(Landroid/icu/text/MessagePattern;IILjava/lang/String;I)I

    move-result v7

    .line 1888
    .local v7, "len":I
    if-ltz v7, :cond_32

    .line 1889
    add-int v8, v0, v7

    .line 1890
    .local v8, "newIndex":I
    if-le v8, v1, :cond_32

    .line 1891
    move v1, v8

    .line 1892
    move-wide v2, v4

    .line 1893
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v1, v9, :cond_32

    .line 1894
    goto :goto_35

    .line 1898
    .end local v8    # "newIndex":I
    :cond_32
    add-int/lit8 p1, v6, 0x1

    .line 1899
    .end local v6    # "msgLimit":I
    .end local v7    # "len":I
    goto :goto_9

    .line 1900
    :cond_35
    :goto_35
    if-ne v1, v0, :cond_3b

    .line 1901
    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    goto :goto_3e

    .line 1903
    :cond_3b
    invoke-virtual {p3, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1905
    :goto_3e
    return-wide v2
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 8
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2350
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2352
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2353
    .local v0, "languageTag":Ljava/lang/String;
    invoke-static {v0}, Landroid/icu/util/ULocale;->forLanguageTag(Ljava/lang/String;)Landroid/icu/util/ULocale;

    move-result-object v1

    iput-object v1, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    .line 2354
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/MessagePattern$ApostropheMode;

    .line 2355
    .local v1, "aposMode":Landroid/icu/text/MessagePattern$ApostropheMode;
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-eqz v2, :cond_21

    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern;->getApostropheMode()Landroid/icu/text/MessagePattern$ApostropheMode;

    move-result-object v2

    if-eq v1, v2, :cond_28

    .line 2356
    :cond_21
    new-instance v2, Landroid/icu/text/MessagePattern;

    invoke-direct {v2, v1}, Landroid/icu/text/MessagePattern;-><init>(Landroid/icu/text/MessagePattern$ApostropheMode;)V

    iput-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 2358
    :cond_28
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2359
    .local v2, "msg":Ljava/lang/String;
    if-eqz v2, :cond_33

    .line 2360
    invoke-virtual {p0, v2}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 2363
    :cond_33
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v3

    .local v3, "numFormatters":I
    :goto_37
    if-lez v3, :cond_49

    .line 2364
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v4

    .line 2365
    .local v4, "formatIndex":I
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/text/Format;

    .line 2366
    .local v5, "formatter":Ljava/text/Format;
    invoke-virtual {p0, v4, v5}, Landroid/icu/text/MessageFormat;->setFormat(ILjava/text/Format;)V

    .line 2363
    .end local v4    # "formatIndex":I
    .end local v5    # "formatter":Ljava/text/Format;
    add-int/lit8 v3, v3, -0x1

    goto :goto_37

    .line 2369
    .end local v3    # "numFormatters":I
    :cond_49
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v3

    .local v3, "numPairs":I
    :goto_4d
    if-lez v3, :cond_58

    .line 2370
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    .line 2371
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    .line 2369
    add-int/lit8 v3, v3, -0x1

    goto :goto_4d

    .line 2373
    .end local v3    # "numPairs":I
    :cond_58
    return-void
.end method

.method private greylist-max-o resetPattern()V
    .registers 2

    .line 2111
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-eqz v0, :cond_9

    .line 2112
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->clear()V

    .line 2114
    :cond_9
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_12

    .line 2115
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2117
    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 2118
    return-void
.end method

.method private greylist-max-o setArgStartFormat(ILjava/text/Format;)V
    .registers 5
    .param p1, "argStart"    # I
    .param p2, "formatter"    # Ljava/text/Format;

    .line 2411
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v0, :cond_b

    .line 2412
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 2414
    :cond_b
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2415
    return-void
.end method

.method private greylist-max-o setCustomArgStartFormat(ILjava/text/Format;)V
    .registers 5
    .param p1, "argStart"    # I
    .param p2, "formatter"    # Ljava/text/Format;

    .line 2422
    invoke-direct {p0, p1, p2}, Landroid/icu/text/MessageFormat;->setArgStartFormat(ILjava/text/Format;)V

    .line 2423
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    if-nez v0, :cond_e

    .line 2424
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 2426
    :cond_e
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2427
    return-void
.end method

.method private greylist-max-o updateMetaData(Landroid/icu/text/MessageFormat$AppendableWrapper;ILjava/text/FieldPosition;Ljava/lang/Object;)Ljava/text/FieldPosition;
    .registers 8
    .param p1, "dest"    # Landroid/icu/text/MessageFormat$AppendableWrapper;
    .param p2, "prevLength"    # I
    .param p3, "fp"    # Ljava/text/FieldPosition;
    .param p4, "argId"    # Ljava/lang/Object;

    .line 1815
    invoke-static {p1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetattributes(Landroid/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-static {p1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetlength(Landroid/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v0

    if-ge p2, v0, :cond_1c

    .line 1816
    invoke-static {p1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetattributes(Landroid/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Landroid/icu/text/MessageFormat$AttributeAndPosition;

    invoke-static {p1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetlength(Landroid/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v2

    invoke-direct {v1, p4, p2, v2}, Landroid/icu/text/MessageFormat$AttributeAndPosition;-><init>(Ljava/lang/Object;II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1818
    :cond_1c
    if-eqz p3, :cond_36

    sget-object v0, Landroid/icu/text/MessageFormat$Field;->ARGUMENT:Landroid/icu/text/MessageFormat$Field;

    invoke-virtual {p3}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/icu/text/MessageFormat$Field;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1819
    invoke-virtual {p3, p2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1820
    invoke-static {p1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetlength(Landroid/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/text/FieldPosition;->setEndIndex(I)V

    .line 1821
    const/4 v0, 0x0

    return-object v0

    .line 1823
    :cond_36
    return-object p3
.end method

.method private whitelist writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 7
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2316
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 2319
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-virtual {v0}, Landroid/icu/util/ULocale;->toLanguageTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2321
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-nez v0, :cond_17

    .line 2322
    new-instance v0, Landroid/icu/text/MessagePattern;

    invoke-direct {v0}, Landroid/icu/text/MessagePattern;-><init>()V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 2324
    :cond_17
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getApostropheMode()Landroid/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2326
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2328
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_68

    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_68

    .line 2331
    :cond_37
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2332
    const/4 v0, 0x0

    .line 2333
    .local v0, "formatIndex":I
    const/4 v2, 0x0

    .local v2, "partIndex":I
    :goto_42
    invoke-direct {p0, v2}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v3

    move v2, v3

    if-ltz v3, :cond_6b

    .line 2334
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 2335
    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2336
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2338
    :cond_65
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 2329
    .end local v0    # "formatIndex":I
    .end local v2    # "partIndex":I
    :cond_68
    :goto_68
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2342
    :cond_6b
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2343
    return-void
.end method


# virtual methods
.method public whitelist test-api applyPattern(Ljava/lang/String;)V
    .registers 3
    .param p1, "pttrn"    # Ljava/lang/String;

    .line 446
    :try_start_0
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-nez v0, :cond_c

    .line 447
    new-instance v0, Landroid/icu/text/MessagePattern;

    invoke-direct {v0, p1}, Landroid/icu/text/MessagePattern;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    goto :goto_11

    .line 449
    :cond_c
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Landroid/icu/text/MessagePattern;->parse(Ljava/lang/String;)Landroid/icu/text/MessagePattern;

    .line 452
    :goto_11
    invoke-direct {p0}, Landroid/icu/text/MessageFormat;->cacheExplicitFormats()V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_14} :catch_16

    .line 456
    nop

    .line 457
    return-void

    .line 453
    :catch_16
    move-exception v0

    .line 454
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Landroid/icu/text/MessageFormat;->resetPattern()V

    .line 455
    throw v0
.end method

.method public whitelist test-api applyPattern(Ljava/lang/String;Landroid/icu/text/MessagePattern$ApostropheMode;)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "aposMode"    # Landroid/icu/text/MessagePattern$ApostropheMode;

    .line 474
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-nez v0, :cond_c

    .line 475
    new-instance v0, Landroid/icu/text/MessagePattern;

    invoke-direct {v0, p2}, Landroid/icu/text/MessagePattern;-><init>(Landroid/icu/text/MessagePattern$ApostropheMode;)V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    goto :goto_19

    .line 476
    :cond_c
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getApostropheMode()Landroid/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    if-eq p2, v0, :cond_19

    .line 477
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0, p2}, Landroid/icu/text/MessagePattern;->clearPatternAndSetApostropheMode(Landroid/icu/text/MessagePattern$ApostropheMode;)V

    .line 479
    :cond_19
    :goto_19
    invoke-virtual {p0, p1}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 480
    return-void
.end method

.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 8

    .line 1392
    invoke-super {p0}, Landroid/icu/text/UFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/icu/text/MessageFormat;

    .line 1394
    .local v0, "other":Landroid/icu/text/MessageFormat;
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    .line 1395
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, v0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 1396
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1397
    .local v3, "key":Ljava/lang/Integer;
    iget-object v4, v0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1398
    .end local v3    # "key":Ljava/lang/Integer;
    goto :goto_18

    :cond_2a
    goto :goto_2d

    .line 1400
    :cond_2b
    iput-object v2, v0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 1403
    :goto_2d
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v1, :cond_61

    .line 1404
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 1405
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1406
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/text/Format;>;>;"
    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_60

    .line 1407
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1408
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/text/Format;>;"
    iget-object v4, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/text/Format;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1409
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/text/Format;>;"
    goto :goto_42

    .line 1410
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/text/Format;>;>;"
    :cond_60
    goto :goto_63

    .line 1411
    :cond_61
    iput-object v2, v0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 1414
    :goto_63
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-nez v1, :cond_69

    move-object v1, v2

    goto :goto_71

    :cond_69
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v1}, Landroid/icu/text/MessagePattern;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/MessagePattern;

    :goto_71
    iput-object v1, v0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 1415
    nop

    .line 1416
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    if-nez v1, :cond_7a

    move-object v1, v2

    goto :goto_82

    :cond_7a
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    invoke-virtual {v1}, Landroid/icu/text/DateFormat;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/DateFormat;

    :goto_82
    iput-object v1, v0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    .line 1417
    nop

    .line 1418
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    if-nez v1, :cond_8b

    move-object v1, v2

    goto :goto_93

    :cond_8b
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    invoke-virtual {v1}, Landroid/icu/text/NumberFormat;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/NumberFormat;

    :goto_93
    iput-object v1, v0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    .line 1420
    iput-object v2, v0, Landroid/icu/text/MessageFormat;->pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 1421
    iput-object v2, v0, Landroid/icu/text/MessageFormat;->ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 1422
    return-object v0
.end method

.method blacklist dateTimeFormatForPatternOrSkeleton(Ljava/lang/String;)Ljava/text/Format;
    .registers 6
    .param p1, "style"    # Ljava/lang/String;

    .line 2151
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 2152
    .local v1, "i":I
    const-string v2, "::"

    const/4 v3, 0x2

    invoke-virtual {p1, v1, v2, v0, v3}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2153
    add-int/lit8 v0, v1, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v0, v2}, Landroid/icu/text/DateFormat;->getInstanceForSkeleton(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;

    move-result-object v0

    return-object v0

    .line 2155
    :cond_1b
    new-instance v0, Landroid/icu/text/SimpleDateFormat;

    iget-object v2, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-direct {v0, p1, v2}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    return-object v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1430
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 1431
    return v0

    .line 1432
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_40

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_40

    .line 1434
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/icu/text/MessageFormat;

    .line 1435
    .local v2, "other":Landroid/icu/text/MessageFormat;
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    iget-object v4, v2, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    iget-object v4, v2, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 1436
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    iget-object v4, v2, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 1437
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    iget-object v4, v2, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 1438
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    goto :goto_3f

    :cond_3e
    move v0, v1

    .line 1435
    :goto_3f
    return v0

    .line 1433
    .end local v2    # "other":Landroid/icu/text/MessageFormat;
    :cond_40
    :goto_40
    return v1
.end method

.method public final whitelist test-api format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 5
    .param p1, "arguments"    # Ljava/lang/Object;
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;

    .line 1034
    new-instance v0, Landroid/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Landroid/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    invoke-direct {p0, p1, v0, p3}, Landroid/icu/text/MessageFormat;->format(Ljava/lang/Object;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1035
    return-object p2
.end method

.method public final whitelist test-api format(Ljava/util/Map;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 6
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            ")",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 955
    .local p1, "arguments":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v0, Landroid/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Landroid/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0, p3}, Landroid/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 956
    return-object p2
.end method

.method public final whitelist test-api format([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 6
    .param p1, "arguments"    # [Ljava/lang/Object;
    .param p2, "result"    # Ljava/lang/StringBuffer;
    .param p3, "pos"    # Ljava/text/FieldPosition;

    .line 922
    new-instance v0, Landroid/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Landroid/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0, p3}, Landroid/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 923
    return-object p2
.end method

.method public whitelist test-api formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .registers 11
    .param p1, "arguments"    # Ljava/lang/Object;

    .line 1075
    if-eqz p1, :cond_49

    .line 1079
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1080
    .local v0, "result":Ljava/lang/StringBuilder;
    new-instance v1, Landroid/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v1, v0}, Landroid/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuilder;)V

    .line 1081
    .local v1, "wrapper":Landroid/icu/text/MessageFormat$AppendableWrapper;
    invoke-virtual {v1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->useAttributes()V

    .line 1082
    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2}, Landroid/icu/text/MessageFormat;->format(Ljava/lang/Object;Landroid/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1083
    new-instance v2, Ljava/text/AttributedString;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 1084
    .local v2, "as":Ljava/text/AttributedString;
    invoke-static {v1}, Landroid/icu/text/MessageFormat$AppendableWrapper;->-$$Nest$fgetattributes(Landroid/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_24
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/icu/text/MessageFormat$AttributeAndPosition;

    .line 1085
    .local v4, "a":Landroid/icu/text/MessageFormat$AttributeAndPosition;
    invoke-static {v4}, Landroid/icu/text/MessageFormat$AttributeAndPosition;->-$$Nest$fgetkey(Landroid/icu/text/MessageFormat$AttributeAndPosition;)Ljava/text/AttributedCharacterIterator$Attribute;

    move-result-object v5

    invoke-static {v4}, Landroid/icu/text/MessageFormat$AttributeAndPosition;->-$$Nest$fgetvalue(Landroid/icu/text/MessageFormat$AttributeAndPosition;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4}, Landroid/icu/text/MessageFormat$AttributeAndPosition;->-$$Nest$fgetstart(Landroid/icu/text/MessageFormat$AttributeAndPosition;)I

    move-result v7

    invoke-static {v4}, Landroid/icu/text/MessageFormat$AttributeAndPosition;->-$$Nest$fgetlimit(Landroid/icu/text/MessageFormat$AttributeAndPosition;)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;II)V

    .line 1086
    .end local v4    # "a":Landroid/icu/text/MessageFormat$AttributeAndPosition;
    goto :goto_24

    .line 1087
    :cond_44
    invoke-virtual {v2}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object v3

    return-object v3

    .line 1076
    .end local v0    # "result":Ljava/lang/StringBuilder;
    .end local v1    # "wrapper":Landroid/icu/text/MessageFormat$AppendableWrapper;
    .end local v2    # "as":Ljava/text/AttributedString;
    :cond_49
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "formatToCharacterIterator must be passed non-null object"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getApostropheMode()Landroid/icu/text/MessagePattern$ApostropheMode;
    .registers 2

    .line 487
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    if-nez v0, :cond_b

    .line 488
    new-instance v0, Landroid/icu/text/MessagePattern;

    invoke-direct {v0}, Landroid/icu/text/MessagePattern;-><init>()V

    iput-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    .line 490
    :cond_b
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getApostropheMode()Landroid/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getArgumentNames()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 821
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 822
    .local v0, "result":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :goto_6
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_17

    .line 823
    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v2}, Landroid/icu/text/MessageFormat;->getArgName(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 825
    .end local v1    # "partIndex":I
    :cond_17
    return-object v0
.end method

.method public whitelist test-api getFormatByArgumentName(Ljava/lang/String;)Ljava/text/Format;
    .registers 6
    .param p1, "argumentName"    # Ljava/lang/String;

    .line 835
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 836
    return-object v1

    .line 838
    :cond_6
    invoke-static {p1}, Landroid/icu/text/MessagePattern;->validateArgumentName(Ljava/lang/String;)I

    move-result v0

    .line 839
    .local v0, "argNumber":I
    const/4 v2, -0x1

    if-ge v0, v2, :cond_e

    .line 840
    return-object v1

    .line 842
    :cond_e
    const/4 v2, 0x0

    .local v2, "partIndex":I
    :cond_f
    invoke-direct {p0, v2}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v3

    move v2, v3

    if-ltz v3, :cond_2b

    .line 843
    add-int/lit8 v3, v2, 0x1

    invoke-direct {p0, v3, p1, v0}, Landroid/icu/text/MessageFormat;->argNameMatches(ILjava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 844
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/Format;

    return-object v1

    .line 847
    .end local v2    # "partIndex":I
    :cond_2b
    return-object v1
.end method

.method public whitelist test-api getFormats()[Ljava/text/Format;
    .registers 5

    .line 808
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 809
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/text/Format;>;"
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :goto_6
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_23

    .line 810
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v2, :cond_13

    const/4 v2, 0x0

    goto :goto_1f

    :cond_13
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/Format;

    :goto_1f
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 812
    .end local v1    # "partIndex":I
    :cond_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/text/Format;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/text/Format;

    return-object v1
.end method

.method public whitelist test-api getFormatsByArgumentIndex()[Ljava/text/Format;
    .registers 6

    .line 771
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_4f

    .line 776
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 777
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/text/Format;>;"
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :goto_e
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_42

    .line 778
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v2

    .line 779
    .local v2, "argNumber":I
    :goto_21
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    if-lt v2, v3, :cond_2c

    .line 780
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 782
    :cond_2c
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v3, :cond_31

    goto :goto_3e

    :cond_31
    iget-object v3, p0, Landroid/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/text/Format;

    :goto_3e
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 783
    .end local v2    # "argNumber":I
    goto :goto_e

    .line 784
    .end local v1    # "partIndex":I
    :cond_42
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/text/Format;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/text/Format;

    return-object v1

    .line 772
    .end local v0    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/text/Format;>;"
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getLocale()Ljava/util/Locale;
    .registers 2

    .line 423
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    invoke-virtual {v0}, Landroid/icu/util/ULocale;->toLocale()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getULocale()Landroid/icu/util/ULocale;
    .registers 2

    .line 432
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 1448
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public whitelist test-api parse(Ljava/lang/String;)[Ljava/lang/Object;
    .registers 7
    .param p1, "source"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1181
    new-instance v0, Ljava/text/ParsePosition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1182
    .local v0, "pos":Ljava/text/ParsePosition;
    invoke-virtual {p0, p1, v0}, Landroid/icu/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object v1

    .line 1183
    .local v1, "result":[Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-eqz v2, :cond_11

    .line 1187
    return-object v1

    .line 1184
    :cond_11
    new-instance v2, Ljava/text/ParseException;

    .line 1185
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v3

    const-string v4, "MessageFormat parse error!"

    invoke-direct {v2, v4, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public whitelist test-api parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;
    .registers 12
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;

    .line 1120
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_3b

    .line 1127
    const/4 v0, -0x1

    .line 1128
    .local v0, "maxArgId":I
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :goto_a
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_21

    .line 1129
    iget-object v2, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v2

    .line 1130
    .local v2, "argNumber":I
    if-le v2, v0, :cond_20

    .line 1131
    move v0, v2

    .line 1133
    .end local v2    # "argNumber":I
    :cond_20
    goto :goto_a

    .line 1134
    .end local v1    # "partIndex":I
    :cond_21
    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1136
    .local v1, "resultArray":[Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    .line 1137
    .local v8, "backupStartPos":I
    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, v1

    invoke-direct/range {v2 .. v7}, Landroid/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1138
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    if-ne v2, v8, :cond_3a

    .line 1139
    const/4 v2, 0x0

    return-object v2

    .line 1142
    :cond_3a
    return-object v1

    .line 1121
    .end local v0    # "maxArgId":I
    .end local v1    # "resultArray":[Ljava/lang/Object;
    .end local v8    # "backupStartPos":I
    :cond_3b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use named argument."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;
    .registers 4
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;

    .line 1380
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_d

    .line 1381
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1383
    :cond_d
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/MessageFormat;->parseToMap(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api parseToMap(Ljava/lang/String;)Ljava/util/Map;
    .registers 9
    .param p1, "source"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1342
    new-instance v3, Ljava/text/ParsePosition;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1343
    .local v3, "pos":Ljava/text/ParsePosition;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v6, v0

    .line 1344
    .local v6, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Landroid/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1345
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    if-eqz v0, :cond_1b

    .line 1349
    return-object v6

    .line 1346
    :cond_1b
    new-instance v0, Ljava/text/ParseException;

    .line 1347
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v1

    const-string v2, "MessageFormat parse error!"

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public whitelist test-api parseToMap(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map;
    .registers 11
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1158
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1159
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    .line 1160
    .local v7, "backupStartPos":I
    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Landroid/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1161
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-ne v1, v7, :cond_1a

    .line 1162
    const/4 v1, 0x0

    return-object v1

    .line 1164
    :cond_1a
    return-object v0
.end method

.method public whitelist test-api setFormat(ILjava/text/Format;)V
    .registers 6
    .param p1, "formatElementIndex"    # I
    .param p2, "newFormat"    # Ljava/text/Format;

    .line 736
    const/4 v0, 0x0

    .line 737
    .local v0, "formatNumber":I
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :goto_2
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_12

    .line 738
    if-ne v0, p1, :cond_f

    .line 739
    invoke-direct {p0, v1, p2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    .line 740
    return-void

    .line 742
    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 744
    .end local v1    # "partIndex":I
    :cond_12
    new-instance v1, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v1, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v1
.end method

.method public whitelist test-api setFormatByArgumentIndex(ILjava/text/Format;)V
    .registers 6
    .param p1, "argumentIndex"    # I
    .param p2, "newFormat"    # Ljava/text/Format;

    .line 676
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_23

    .line 681
    const/4 v0, 0x0

    .local v0, "partIndex":I
    :cond_9
    :goto_9
    invoke-direct {p0, v0}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    move v0, v1

    if-ltz v1, :cond_22

    .line 682
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    if-ne v1, p1, :cond_9

    .line 683
    invoke-direct {p0, v0, p2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_9

    .line 686
    .end local v0    # "partIndex":I
    :cond_22
    return-void

    .line 677
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setFormatByArgumentName(Ljava/lang/String;Ljava/text/Format;)V
    .registers 6
    .param p1, "argumentName"    # Ljava/lang/String;
    .param p2, "newFormat"    # Ljava/text/Format;

    .line 707
    invoke-static {p1}, Landroid/icu/text/MessagePattern;->validateArgumentName(Ljava/lang/String;)I

    move-result v0

    .line 708
    .local v0, "argNumber":I
    const/4 v1, -0x1

    if-ge v0, v1, :cond_8

    .line 709
    return-void

    .line 711
    :cond_8
    const/4 v1, 0x0

    .local v1, "partIndex":I
    :cond_9
    :goto_9
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_1c

    .line 712
    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v2, p1, v0}, Landroid/icu/text/MessageFormat;->argNameMatches(ILjava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 713
    invoke-direct {p0, v1, p2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_9

    .line 716
    .end local v1    # "partIndex":I
    :cond_1c
    return-void
.end method

.method public whitelist test-api setFormats([Ljava/text/Format;)V
    .registers 5
    .param p1, "newFormats"    # [Ljava/text/Format;

    .line 645
    const/4 v0, 0x0

    .line 646
    .local v0, "formatNumber":I
    const/4 v1, 0x0

    .line 647
    .local v1, "partIndex":I
    :goto_2
    array-length v2, p1

    if-ge v0, v2, :cond_14

    .line 648
    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    move v1, v2

    if-ltz v2, :cond_14

    .line 649
    aget-object v2, p1, v0

    invoke-direct {p0, v1, v2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    .line 650
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 652
    .end local v1    # "partIndex":I
    :cond_14
    return-void
.end method

.method public whitelist test-api setFormatsByArgumentIndex([Ljava/text/Format;)V
    .registers 5
    .param p1, "newFormats"    # [Ljava/text/Format;

    .line 580
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_26

    .line 585
    const/4 v0, 0x0

    .local v0, "partIndex":I
    :goto_9
    invoke-direct {p0, v0}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    move v0, v1

    if-ltz v1, :cond_25

    .line 586
    iget-object v1, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Landroid/icu/text/MessagePattern;->getPart(I)Landroid/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    .line 587
    .local v1, "argNumber":I
    array-length v2, p1

    if-ge v1, v2, :cond_24

    .line 588
    aget-object v2, p1, v1

    invoke-direct {p0, v0, v2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    .line 590
    .end local v1    # "argNumber":I
    :cond_24
    goto :goto_9

    .line 591
    .end local v0    # "partIndex":I
    :cond_25
    return-void

    .line 581
    :cond_26
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setFormatsByArgumentName(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/text/Format;",
            ">;)V"
        }
    .end annotation

    .line 614
    .local p1, "newFormats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/text/Format;>;"
    const/4 v0, 0x0

    .local v0, "partIndex":I
    :goto_1
    invoke-direct {p0, v0}, Landroid/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    move v0, v1

    if-ltz v1, :cond_1e

    .line 615
    add-int/lit8 v1, v0, 0x1

    invoke-direct {p0, v1}, Landroid/icu/text/MessageFormat;->getArgName(I)Ljava/lang/String;

    move-result-object v1

    .line 616
    .local v1, "key":Ljava/lang/String;
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 617
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/Format;

    invoke-direct {p0, v0, v2}, Landroid/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    .line 619
    .end local v1    # "key":Ljava/lang/String;
    :cond_1d
    goto :goto_1

    .line 620
    .end local v0    # "partIndex":I
    :cond_1e
    return-void
.end method

.method public whitelist test-api setLocale(Landroid/icu/util/ULocale;)V
    .registers 4
    .param p1, "locale"    # Landroid/icu/util/ULocale;

    .line 406
    invoke-virtual {p0}, Landroid/icu/text/MessageFormat;->toPattern()Ljava/lang/String;

    move-result-object v0

    .line 407
    .local v0, "existingPattern":Ljava/lang/String;
    iput-object p1, p0, Landroid/icu/text/MessageFormat;->ulocale:Landroid/icu/util/ULocale;

    .line 410
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/icu/text/MessageFormat;->stockDateFormatter:Landroid/icu/text/DateFormat;

    .line 411
    iput-object v1, p0, Landroid/icu/text/MessageFormat;->stockNumberFormatter:Landroid/icu/text/NumberFormat;

    .line 412
    iput-object v1, p0, Landroid/icu/text/MessageFormat;->pluralProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 413
    iput-object v1, p0, Landroid/icu/text/MessageFormat;->ordinalProvider:Landroid/icu/text/MessageFormat$PluralSelectorProvider;

    .line 414
    invoke-virtual {p0, v0}, Landroid/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 415
    return-void
.end method

.method public whitelist test-api setLocale(Ljava/util/Locale;)V
    .registers 3
    .param p1, "locale"    # Ljava/util/Locale;

    .line 391
    invoke-static {p1}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/MessageFormat;->setLocale(Landroid/icu/util/ULocale;)V

    .line 392
    return-void
.end method

.method public whitelist test-api toPattern()Ljava/lang/String;
    .registers 3

    .line 506
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    if-nez v0, :cond_16

    .line 511
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    const-string v1, ""

    if-nez v0, :cond_b

    .line 512
    return-object v1

    .line 514
    :cond_b
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    .line 515
    .local v0, "originalPattern":Ljava/lang/String;
    if-nez v0, :cond_14

    goto :goto_15

    :cond_14
    move-object v1, v0

    :goto_15
    return-object v1

    .line 507
    .end local v0    # "originalPattern":Ljava/lang/String;
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "toPattern() is not supported after custom Format objects have been set via setFormat() or similar APIs"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api usesNamedArguments()Z
    .registers 2

    .line 1003
    iget-object v0, p0, Landroid/icu/text/MessageFormat;->msgPattern:Landroid/icu/text/MessagePattern;

    invoke-virtual {v0}, Landroid/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    return v0
.end method
