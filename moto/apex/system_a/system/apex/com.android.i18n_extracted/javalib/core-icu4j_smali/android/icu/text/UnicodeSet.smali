.class public Landroid/icu/text/UnicodeSet;
.super Landroid/icu/text/UnicodeFilter;
.source "UnicodeSet.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/lang/Comparable;
.implements Landroid/icu/util/Freezable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/text/UnicodeSet$SpanCondition;,
        Landroid/icu/text/UnicodeSet$Filter;,
        Landroid/icu/text/UnicodeSet$GeneralCategoryMaskFilter;,
        Landroid/icu/text/UnicodeSet$ScriptExtensionsFilter;,
        Landroid/icu/text/UnicodeSet$IdentifierTypeFilter;,
        Landroid/icu/text/UnicodeSet$IntPropertyFilter;,
        Landroid/icu/text/UnicodeSet$XSymbolTable;,
        Landroid/icu/text/UnicodeSet$NumericValueFilter;,
        Landroid/icu/text/UnicodeSet$VersionFilter;,
        Landroid/icu/text/UnicodeSet$EntryRangeIterable;,
        Landroid/icu/text/UnicodeSet$UnicodeSetIterator2;,
        Landroid/icu/text/UnicodeSet$ComparisonStyle;,
        Landroid/icu/text/UnicodeSet$EntryRangeIterator;,
        Landroid/icu/text/UnicodeSet$EntryRange;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/icu/text/UnicodeFilter;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Comparable<",
        "Landroid/icu/text/UnicodeSet;",
        ">;",
        "Landroid/icu/util/Freezable<",
        "Landroid/icu/text/UnicodeSet;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field public static final whitelist test-api ADD_CASE_MAPPINGS:I = 0x4

.field public static final whitelist test-api ALL_CODE_POINTS:Landroid/icu/text/UnicodeSet;

.field private static final greylist-max-o ANY_ID:Ljava/lang/String; = "ANY"

.field private static final greylist-max-o ASCII_ID:Ljava/lang/String; = "ASCII"

.field private static final greylist-max-o ASSIGNED:Ljava/lang/String; = "Assigned"

.field public static final whitelist test-api CASE:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist test-api CASE_INSENSITIVE:I = 0x2

.field private static final blacklist CASE_MASK:I = 0x6

.field public static final whitelist test-api EMPTY:Landroid/icu/text/UnicodeSet;

.field private static final blacklist EMPTY_STRINGS:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o HIGH:I = 0x110000

.field public static final whitelist test-api IGNORE_SPACE:I = 0x1

.field private static final blacklist INITIAL_CAPACITY:I = 0x19

.field private static final greylist-max-o LAST0_START:I = 0x0

.field private static final greylist-max-o LAST1_RANGE:I = 0x1

.field private static final greylist-max-o LAST2_SET:I = 0x2

.field private static final greylist-max-o LOW:I = 0x0

.field private static final blacklist MAX_DEPTH:I = 0x64

.field private static final blacklist MAX_LENGTH:I = 0x110001

.field public static final whitelist test-api MAX_VALUE:I = 0x10ffff

.field public static final whitelist test-api MIN_VALUE:I = 0x0

.field private static final greylist-max-o MODE0_NONE:I = 0x0

.field private static final greylist-max-o MODE1_INBRACKET:I = 0x1

.field private static final greylist-max-o MODE2_OUTBRACKET:I = 0x2

.field private static final greylist-max-o NO_VERSION:Landroid/icu/util/VersionInfo;

.field private static final greylist-max-o SETMODE0_NONE:I = 0x0

.field private static final greylist-max-o SETMODE1_UNICODESET:I = 0x1

.field private static final greylist-max-o SETMODE2_PROPERTYPAT:I = 0x2

.field private static final greylist-max-o SETMODE3_PREPARSED:I = 0x3

.field public static final blacklist SIMPLE_CASE_INSENSITIVE:I = 0x6

.field private static greylist-max-o XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;


# instance fields
.field private volatile greylist-max-o bmpSet:Landroid/icu/impl/BMPSet;

.field private greylist-max-o buffer:[I

.field private greylist-max-o len:I

.field private greylist-max-o list:[I

.field private greylist-max-o pat:Ljava/lang/String;

.field private greylist-max-o rangeList:[I

.field private volatile greylist-max-o stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

.field blacklist strings:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetlen(Landroid/icu/text/UnicodeSet;)I
    .registers 1

    iget p0, p0, Landroid/icu/text/UnicodeSet;->len:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetlist(Landroid/icu/text/UnicodeSet;)[I
    .registers 1

    iget-object p0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetNO_VERSION()Landroid/icu/util/VersionInfo;
    .registers 1

    sget-object v0, Landroid/icu/text/UnicodeSet;->NO_VERSION:Landroid/icu/util/VersionInfo;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sm_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 296
    nop

    .line 297
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 298
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSortedSet(Ljava/util/SortedSet;)Ljava/util/SortedSet;

    move-result-object v0

    sput-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    .line 303
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0}, Landroid/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Landroid/icu/text/UnicodeSet;->EMPTY:Landroid/icu/text/UnicodeSet;

    .line 307
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const v1, 0x10ffff

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    sput-object v0, Landroid/icu/text/UnicodeSet;->ALL_CODE_POINTS:Landroid/icu/text/UnicodeSet;

    .line 309
    const/4 v0, 0x0

    sput-object v0, Landroid/icu/text/UnicodeSet;->XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;

    .line 3315
    invoke-static {v2, v2, v2, v2}, Landroid/icu/util/VersionInfo;->getInstance(IIII)Landroid/icu/util/VersionInfo;

    move-result-object v0

    sput-object v0, Landroid/icu/text/UnicodeSet;->NO_VERSION:Landroid/icu/util/VersionInfo;

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 4

    .line 367
    invoke-direct {p0}, Landroid/icu/text/UnicodeFilter;-><init>()V

    .line 340
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 351
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 368
    const/16 v0, 0x19

    new-array v0, v0, [I

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 369
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    const/high16 v2, 0x110000

    aput v2, v0, v1

    .line 370
    const/4 v0, 0x1

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 371
    return-void
.end method

.method public constructor whitelist test-api <init>(II)V
    .registers 3
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 388
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 389
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    .line 390
    return-void
.end method

.method public constructor whitelist test-api <init>(Landroid/icu/text/UnicodeSet;)V
    .registers 3
    .param p1, "other"    # Landroid/icu/text/UnicodeSet;

    .line 376
    invoke-direct {p0}, Landroid/icu/text/UnicodeFilter;-><init>()V

    .line 340
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 351
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 377
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 378
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;

    .line 431
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 432
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v0, v1}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    .line 433
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;I)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "options"    # I

    .line 460
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 461
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    .line 462
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;)V
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;

    .line 476
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 477
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    .line 478
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)V
    .registers 5
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;
    .param p4, "options"    # I

    .line 496
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 497
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    .line 498
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Z)V
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "ignoreWhitespace"    # Z

    .line 444
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 445
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    .line 446
    return-void
.end method

.method public varargs constructor whitelist test-api <init>([I)V
    .registers 8
    .param p1, "pairs"    # [I

    .line 400
    invoke-direct {p0}, Landroid/icu/text/UnicodeFilter;-><init>()V

    .line 340
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 351
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 401
    array-length v0, p1

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_4e

    .line 404
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 405
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    array-length v0, v0

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 406
    const/4 v0, -0x1

    .line 407
    .local v0, "last":I
    const/4 v1, 0x0

    .line 408
    .local v1, "i":I
    :goto_1d
    array-length v2, p1

    if-ge v1, v2, :cond_47

    .line 409
    aget v2, p1, v1

    .line 410
    .local v2, "start":I
    const-string v3, "Must be monotonically increasing."

    if-ge v0, v2, :cond_41

    .line 413
    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v1, 0x1

    .end local v1    # "i":I
    .local v5, "i":I
    aput v2, v4, v1

    .line 414
    aget v1, p1, v5

    add-int/lit8 v1, v1, 0x1

    .line 415
    .local v1, "limit":I
    if-ge v2, v1, :cond_3b

    .line 418
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .local v4, "i":I
    move v0, v1

    aput v1, v3, v5

    .line 419
    .end local v1    # "limit":I
    .end local v2    # "start":I
    move v1, v4

    goto :goto_1d

    .line 416
    .end local v4    # "i":I
    .restart local v1    # "limit":I
    .restart local v2    # "start":I
    .restart local v5    # "i":I
    :cond_3b
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 411
    .end local v5    # "i":I
    .local v1, "i":I
    :cond_41
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 420
    .end local v2    # "start":I
    :cond_47
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/high16 v3, 0x110000

    aput v3, v2, v1

    .line 421
    return-void

    .line 402
    .end local v0    # "last":I
    .end local v1    # "i":I
    :cond_4e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must have even number of integers"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist _appendToPat(Ljava/lang/Appendable;IIZ)Ljava/lang/Appendable;
    .registers 6
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "escapeUnprintable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Appendable;",
            ">(TT;IIZ)TT;"
        }
    .end annotation

    .line 683
    .local p0, "result":Ljava/lang/Appendable;, "TT;"
    invoke-static {p0, p1, p3}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 684
    if-eq p1, p2, :cond_1f

    .line 685
    add-int/lit8 v0, p1, 0x1

    if-ne v0, p2, :cond_e

    const v0, 0xdbff

    if-ne p1, v0, :cond_14

    .line 689
    :cond_e
    const/16 v0, 0x2d

    :try_start_10
    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_18

    .line 692
    nop

    .line 694
    :cond_14
    invoke-static {p0, p2, p3}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    goto :goto_1f

    .line 690
    :catch_18
    move-exception v0

    .line 691
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 696
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1f
    :goto_1f
    return-object p0
.end method

.method private static greylist-max-o _appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;
    .registers 5
    .param p1, "c"    # I
    .param p2, "escapeUnprintable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Appendable;",
            ">(TT;IZ)TT;"
        }
    .end annotation

    .line 648
    .local p0, "buf":Ljava/lang/Appendable;, "TT;"
    if-eqz p2, :cond_9

    :try_start_2
    invoke-static {p1}, Landroid/icu/impl/Utility;->isUnprintable(I)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_f

    :cond_9
    invoke-static {p1}, Landroid/icu/impl/Utility;->shouldAlwaysBeEscaped(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 651
    :goto_f
    invoke-static {p0, p1}, Landroid/icu/impl/Utility;->escape(Ljava/lang/Appendable;I)Ljava/lang/Appendable;

    move-result-object v0

    return-object v0

    .line 654
    :cond_14
    const/16 v0, 0x5c

    sparse-switch p1, :sswitch_data_32

    .line 669
    invoke-static {p1}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v1

    goto :goto_22

    .line 665
    :sswitch_1e
    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 666
    goto :goto_27

    .line 669
    :goto_22
    if-eqz v1, :cond_27

    .line 670
    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 674
    :cond_27
    :goto_27
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->appendCodePoint(Ljava/lang/Appendable;I)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2a} :catch_2b

    .line 675
    return-object p0

    .line 676
    :catch_2b
    move-exception v0

    .line 677
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :sswitch_data_32
    .sparse-switch
        0x24 -> :sswitch_1e
        0x26 -> :sswitch_1e
        0x2d -> :sswitch_1e
        0x3a -> :sswitch_1e
        0x5b -> :sswitch_1e
        0x5c -> :sswitch_1e
        0x5d -> :sswitch_1e
        0x5e -> :sswitch_1e
        0x7b -> :sswitch_1e
        0x7d -> :sswitch_1e
    .end sparse-switch
.end method

.method private static greylist-max-o _appendToPat(Ljava/lang/Appendable;Ljava/lang/String;Z)Ljava/lang/Appendable;
    .registers 6
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "escapeUnprintable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Appendable;",
            ">(TT;",
            "Ljava/lang/String;",
            "Z)TT;"
        }
    .end annotation

    .line 635
    .local p0, "buf":Ljava/lang/Appendable;, "TT;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_14

    .line 636
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    .line 637
    .local v1, "cp":I
    invoke-static {p0, v1, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 635
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_1

    .line 639
    .end local v0    # "i":I
    .end local v1    # "cp":I
    :cond_14
    return-object p0
.end method

.method private greylist-max-o _toPattern(Ljava/lang/Appendable;Z)Ljava/lang/Appendable;
    .registers 8
    .param p2, "escapeUnprintable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Appendable;",
            ">(TT;Z)TT;"
        }
    .end annotation

    .line 720
    .local p1, "result":Ljava/lang/Appendable;, "TT;"
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    if-nez v0, :cond_a

    .line 721
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroid/icu/text/UnicodeSet;->appendNewPattern(Ljava/lang/Appendable;ZZ)Ljava/lang/Appendable;

    move-result-object v0

    return-object v0

    .line 724
    :cond_a
    if-nez p2, :cond_14

    .line 729
    :try_start_c
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 730
    return-object p1

    .line 757
    :catch_12
    move-exception v0

    goto :goto_4c

    .line 732
    :cond_14
    const/4 v0, 0x0

    .line 733
    .local v0, "oddNumberOfBackslashes":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_16
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x5c

    if-ge v1, v2, :cond_46

    .line 734
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    .line 735
    .local v2, "c":I
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v1, v4

    .line 736
    invoke-static {v2}, Landroid/icu/impl/Utility;->isUnprintable(I)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 740
    invoke-static {p1, v2}, Landroid/icu/impl/Utility;->escape(Ljava/lang/Appendable;I)Ljava/lang/Appendable;

    .line 741
    const/4 v0, 0x0

    goto :goto_45

    .line 742
    :cond_36
    if-nez v0, :cond_3c

    if-ne v2, v3, :cond_3c

    .line 744
    const/4 v0, 0x1

    goto :goto_45

    .line 746
    :cond_3c
    if-eqz v0, :cond_41

    .line 747
    invoke-interface {p1, v3}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 749
    :cond_41
    invoke-static {p1, v2}, Landroid/icu/text/UnicodeSet;->appendCodePoint(Ljava/lang/Appendable;I)V

    .line 750
    const/4 v0, 0x0

    .line 752
    .end local v2    # "c":I
    :goto_45
    goto :goto_16

    .line 753
    .end local v1    # "i":I
    :cond_46
    if-eqz v0, :cond_4b

    .line 754
    invoke-interface {p1, v3}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_4b} :catch_12

    .line 756
    :cond_4b
    return-object p1

    .line 758
    .local v0, "e":Ljava/io/IOException;
    :goto_4c
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private greylist-max-o add([III)Landroid/icu/text/UnicodeSet;
    .registers 12
    .param p1, "other"    # [I
    .param p2, "otherLen"    # I
    .param p3, "polarity"    # I

    .line 3090
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 3091
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x0

    .local v1, "j":I
    const/4 v2, 0x0

    .line 3092
    .local v2, "k":I
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "i":I
    .local v4, "i":I
    aget v0, v3, v0

    .line 3093
    .local v0, "a":I
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "j":I
    .local v3, "j":I
    aget v1, p1, v1

    .line 3098
    .local v1, "b":I
    :goto_13
    const/high16 v5, 0x110000

    packed-switch p3, :pswitch_data_148

    goto/16 :goto_146

    .line 3138
    :pswitch_1a
    if-gt v1, v0, :cond_27

    .line 3139
    if-ne v0, v5, :cond_20

    goto/16 :goto_103

    .line 3140
    :cond_20
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    goto :goto_31

    .line 3142
    .end local v6    # "k":I
    .restart local v2    # "k":I
    :cond_27
    if-ne v1, v5, :cond_2b

    goto/16 :goto_103

    .line 3143
    :cond_2b
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v1, v5, v2

    .line 3145
    :goto_31
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3146
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3147
    move v3, v2

    move v4, v5

    move v2, v6

    goto/16 :goto_146

    .line 3160
    .end local v5    # "i":I
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    .restart local v4    # "i":I
    :pswitch_44
    if-ge v1, v0, :cond_56

    .line 3161
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v1, v5, v2

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v2

    move v2, v6

    goto/16 :goto_146

    .line 3162
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    :cond_56
    if-ge v0, v1, :cond_63

    .line 3163
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .local v6, "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v6

    goto/16 :goto_146

    .line 3165
    .end local v6    # "i":I
    .restart local v4    # "i":I
    :cond_63
    if-ne v0, v5, :cond_67

    goto/16 :goto_103

    .line 3166
    :cond_67
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .restart local v6    # "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3167
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v4

    move v4, v6

    goto/16 :goto_146

    .line 3149
    .end local v6    # "i":I
    .restart local v3    # "j":I
    .local v4, "i":I
    :pswitch_79
    if-ge v0, v1, :cond_8d

    .line 3150
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v5

    move v2, v6

    goto/16 :goto_146

    .line 3151
    .end local v5    # "i":I
    .end local v6    # "k":I
    .restart local v2    # "k":I
    .restart local v4    # "i":I
    :cond_8d
    if-ge v1, v0, :cond_98

    .line 3152
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "j":I
    .local v5, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v5

    goto/16 :goto_146

    .line 3154
    .end local v5    # "j":I
    .restart local v3    # "j":I
    :cond_98
    if-ne v0, v5, :cond_9c

    goto/16 :goto_103

    .line 3155
    :cond_9c
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .local v6, "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3156
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3158
    move v3, v4

    move v4, v6

    goto/16 :goto_146

    .line 3100
    .end local v6    # "i":I
    .restart local v3    # "j":I
    .local v4, "i":I
    :pswitch_ae
    if-ge v0, v1, :cond_da

    .line 3102
    if-lez v2, :cond_c9

    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, -0x1

    aget v5, v5, v6

    if-gt v0, v5, :cond_c9

    .line 3104
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v5, v5, v4

    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v2, v2, -0x1

    aget v6, v6, v2

    invoke-static {v5, v6}, Landroid/icu/text/UnicodeSet;->max(II)I

    move-result v0

    goto :goto_d4

    .line 3107
    :cond_c9
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    .line 3108
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v0, v2, v4

    move v2, v6

    .line 3110
    .end local v6    # "k":I
    .restart local v2    # "k":I
    :goto_d4
    add-int/lit8 v4, v4, 0x1

    .line 3111
    xor-int/lit8 p3, p3, 0x1

    goto/16 :goto_146

    .line 3112
    :cond_da
    if-ge v1, v0, :cond_101

    .line 3113
    if-lez v2, :cond_f3

    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, -0x1

    aget v5, v5, v6

    if-gt v1, v5, :cond_f3

    .line 3114
    aget v5, p1, v3

    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v2, v2, -0x1

    aget v6, v6, v2

    invoke-static {v5, v6}, Landroid/icu/text/UnicodeSet;->max(II)I

    move-result v1

    goto :goto_fc

    .line 3116
    :cond_f3
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v1, v5, v2

    .line 3117
    aget v1, p1, v3

    move v2, v6

    .line 3119
    .end local v6    # "k":I
    .restart local v2    # "k":I
    :goto_fc
    add-int/lit8 v3, v3, 0x1

    .line 3120
    xor-int/lit8 p3, p3, 0x2

    goto :goto_146

    .line 3122
    :cond_101
    if-ne v0, v5, :cond_117

    .line 3172
    :goto_103
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "k":I
    .local v7, "k":I
    aput v5, v6, v2

    .line 3173
    iput v7, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 3175
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3176
    .local v2, "temp":[I
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3177
    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    .line 3178
    const/4 v5, 0x0

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 3179
    return-object p0

    .line 3125
    .end local v7    # "k":I
    .local v2, "k":I
    :cond_117
    if-lez v2, :cond_130

    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, -0x1

    aget v5, v5, v6

    if-gt v0, v5, :cond_130

    .line 3126
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v5, v5, v4

    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v2, v2, -0x1

    aget v6, v6, v2

    invoke-static {v5, v6}, Landroid/icu/text/UnicodeSet;->max(II)I

    move-result v0

    goto :goto_13b

    .line 3129
    :cond_130
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v0, v5, v2

    .line 3130
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v0, v2, v4

    move v2, v6

    .line 3132
    .end local v6    # "k":I
    .restart local v2    # "k":I
    :goto_13b
    add-int/lit8 v4, v4, 0x1

    .line 3133
    xor-int/lit8 p3, p3, 0x1

    .line 3134
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "j":I
    .restart local v5    # "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3136
    move v3, v5

    .line 3169
    .end local v5    # "j":I
    .restart local v3    # "j":I
    :goto_146
    goto/16 :goto_13

    :pswitch_data_148
    .packed-switch 0x0
        :pswitch_ae
        :pswitch_79
        :pswitch_44
        :pswitch_1a
    .end packed-switch
.end method

.method public static greylist-max-o addAllTo(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U::",
            "Ljava/util/Collection<",
            "TT;>;>(",
            "Ljava/lang/Iterable<",
            "TT;>;TU;)TU;"
        }
    .end annotation

    .line 4760
    .local p0, "source":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    .local p1, "target":Ljava/util/Collection;, "TU;"
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 4761
    .local v1, "item":Ljava/lang/Object;, "TT;"
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 4762
    .end local v1    # "item":Ljava/lang/Object;, "TT;"
    goto :goto_4

    .line 4763
    :cond_12
    return-object p1
.end method

.method public static greylist-max-o addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;[TT;)[TT;"
        }
    .end annotation

    .line 4771
    .local p0, "source":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    .local p1, "target":[Ljava/lang/Object;, "[TT;"
    const/4 v0, 0x0

    .line 4772
    .local v0, "i":I
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 4773
    .local v2, "item":Ljava/lang/Object;, "TT;"
    add-int/lit8 v3, v0, 0x1

    .end local v0    # "i":I
    .local v3, "i":I
    aput-object v2, p1, v0

    .line 4774
    .end local v2    # "item":Ljava/lang/Object;, "TT;"
    move v0, v3

    goto :goto_5

    .line 4775
    .end local v3    # "i":I
    .restart local v0    # "i":I
    :cond_15
    return-object p1
.end method

.method private static final greylist-max-o addCaseMapping(Landroid/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V
    .registers 4
    .param p0, "set"    # Landroid/icu/text/UnicodeSet;
    .param p1, "result"    # I
    .param p2, "full"    # Ljava/lang/StringBuilder;

    .line 3883
    if-ltz p1, :cond_15

    .line 3884
    const/16 v0, 0x1f

    if-le p1, v0, :cond_a

    .line 3886
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    goto :goto_15

    .line 3889
    :cond_a
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 3890
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 3895
    :cond_15
    :goto_15
    return-void
.end method

.method private blacklist addString(Ljava/lang/CharSequence;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1398
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    sget-object v1, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    if-ne v0, v1, :cond_d

    .line 1399
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 1401
    :cond_d
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    .line 1402
    return-void
.end method

.method private final greylist-max-o add_unchecked(I)Landroid/icu/text/UnicodeSet;
    .registers 8
    .param p1, "c"    # I

    .line 1287
    if-ltz p1, :cond_b1

    const v0, 0x10ffff

    if-gt p1, v0, :cond_b1

    .line 1294
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result v1

    .line 1297
    .local v1, "i":I
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_10

    return-object p0

    .line 1314
    :cond_10
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v1

    add-int/lit8 v2, v2, -0x1

    if-ne p1, v2, :cond_52

    .line 1316
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aput p1, v2, v1

    .line 1318
    if-ne p1, v0, :cond_31

    .line 1319
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1320
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/high16 v3, 0x110000

    aput v3, v0, v2

    .line 1322
    :cond_31
    if-lez v1, :cond_ad

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, -0x1

    aget v0, v0, v2

    if-ne p1, v0, :cond_ad

    .line 1328
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, 0x1

    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v1, -0x1

    iget v5, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v5, v1

    add-int/lit8 v5, v5, -0x1

    invoke-static {v0, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1329
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    goto :goto_ad

    .line 1333
    :cond_52
    if-lez v1, :cond_67

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, -0x1

    aget v0, v0, v2

    if-ne p1, v0, :cond_67

    .line 1335
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, -0x1

    aget v3, v0, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v0, v2

    goto :goto_ad

    .line 1355
    :cond_67
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    array-length v2, v2

    if-le v0, v2, :cond_8f

    .line 1356
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->nextCapacity(I)I

    move-result v0

    new-array v0, v0, [I

    .line 1357
    .local v0, "temp":[I
    if-eqz v1, :cond_82

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1358
    :cond_82
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v1, 0x2

    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v4, v1

    invoke-static {v2, v1, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1359
    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 1360
    .end local v0    # "temp":[I
    goto :goto_9b

    .line 1361
    :cond_8f
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v1, 0x2

    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v4, v1

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1364
    :goto_9b
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aput p1, v0, v1

    .line 1365
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v2, v1, 0x1

    add-int/lit8 v3, p1, 0x1

    aput v3, v0, v2

    .line 1366
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 1369
    :cond_ad
    :goto_ad
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1370
    return-object p0

    .line 1288
    .end local v1    # "i":I
    :cond_b1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v2, p1

    const/4 v4, 0x6

    invoke-static {v2, v3, v4}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o add_unchecked(II)Landroid/icu/text/UnicodeSet;
    .registers 10
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1211
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_a3

    const v2, 0x10ffff

    if-gt p1, v2, :cond_a3

    .line 1214
    if-ltz p2, :cond_87

    if-gt p2, v2, :cond_87

    .line 1217
    if-ge p1, p2, :cond_7f

    .line 1218
    add-int/lit8 v0, p2, 0x1

    .line 1221
    .local v0, "limit":I
    iget v1, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    const/4 v3, 0x2

    if-eqz v1, :cond_76

    .line 1223
    iget v1, p0, Landroid/icu/text/UnicodeSet;->len:I

    if-ne v1, v2, :cond_1f

    const/4 v1, -0x2

    goto :goto_26

    :cond_1f
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v4, v3

    aget v1, v1, v4

    .line 1224
    .local v1, "lastLimit":I
    :goto_26
    if-gt v1, p1, :cond_76

    .line 1225
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1226
    const/high16 v4, 0x110000

    if-ne v1, p1, :cond_3e

    .line 1228
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v6, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v6, v3

    aput v0, v5, v6

    .line 1229
    if-ne v0, v4, :cond_72

    .line 1230
    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v3, v2

    iput v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    goto :goto_72

    .line 1233
    :cond_3e
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v6, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v6, v2

    aput p1, v5, v6

    .line 1234
    if-ge v0, v4, :cond_62

    .line 1235
    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v2, v3

    invoke-direct {p0, v2}, Landroid/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1236
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Landroid/icu/text/UnicodeSet;->len:I

    aput v0, v2, v3

    .line 1237
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Landroid/icu/text/UnicodeSet;->len:I

    aput v4, v2, v3

    goto :goto_72

    .line 1239
    :cond_62
    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v3, v2

    invoke-direct {p0, v3}, Landroid/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1240
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Landroid/icu/text/UnicodeSet;->len:I

    aput v4, v2, v3

    .line 1243
    :cond_72
    :goto_72
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1244
    return-object p0

    .line 1249
    .end local v1    # "lastLimit":I
    :cond_76
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->range(II)[I

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v3, v2}, Landroid/icu/text/UnicodeSet;->add([III)Landroid/icu/text/UnicodeSet;

    .end local v0    # "limit":I
    goto :goto_85

    .line 1250
    :cond_7f
    if-ne p1, p2, :cond_85

    .line 1251
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    goto :goto_86

    .line 1250
    :cond_85
    :goto_85
    nop

    .line 1253
    :goto_86
    return-object p0

    .line 1215
    :cond_87
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1212
    :cond_a3
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static greylist-max-o append(Ljava/lang/Appendable;Ljava/lang/CharSequence;)V
    .registers 4
    .param p0, "app"    # Ljava/lang/Appendable;
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 623
    :try_start_0
    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_5

    .line 626
    nop

    .line 627
    return-void

    .line 624
    :catch_5
    move-exception v0

    .line 625
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static greylist-max-o appendCodePoint(Ljava/lang/Appendable;I)V
    .registers 4
    .param p0, "app"    # Ljava/lang/Appendable;
    .param p1, "c"    # I

    .line 605
    nop

    .line 607
    const v0, 0xffff

    if-gt p1, v0, :cond_b

    .line 608
    int-to-char v0, p1

    :try_start_7
    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    goto :goto_1a

    .line 610
    :cond_b
    invoke-static {p1}, Landroid/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v0

    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    move-result-object v0

    invoke-static {p1}, Landroid/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v1

    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1a} :catch_1c

    .line 614
    :goto_1a
    nop

    .line 615
    return-void

    .line 612
    :catch_1c
    move-exception v0

    .line 613
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private greylist-max-o appendNewPattern(Ljava/lang/Appendable;ZZ)Ljava/lang/Appendable;
    .registers 14
    .param p2, "escapeUnprintable"    # Z
    .param p3, "includeStrings"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Appendable;",
            ">(TT;ZZ)TT;"
        }
    .end annotation

    .line 793
    .local p1, "result":Ljava/lang/Appendable;, "TT;"
    const/16 v0, 0x5b

    :try_start_2
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 795
    const/4 v0, 0x0

    .line 796
    .local v0, "i":I
    iget v1, p0, Landroid/icu/text/UnicodeSet;->len:I

    and-int/lit8 v1, v1, -0x2

    .line 809
    .local v1, "limit":I
    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v3, 0x4

    if-lt v2, v3, :cond_28

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    if-nez v2, :cond_28

    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    if-ne v1, v2, :cond_28

    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v2

    if-nez v2, :cond_28

    .line 811
    const/16 v2, 0x5e

    invoke-interface {p1, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 814
    const/4 v0, 0x1

    .line 815
    add-int/lit8 v1, v1, -0x1

    .line 819
    :cond_28
    :goto_28
    if-ge v0, v1, :cond_83

    .line 820
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v0

    .line 821
    .local v2, "start":I
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    add-int/lit8 v3, v3, -0x1

    .line 822
    .local v3, "end":I
    const v4, 0xd800

    if-gt v4, v3, :cond_7d

    const v4, 0xdbff

    if-le v3, v4, :cond_41

    goto :goto_7d

    .line 829
    :cond_41
    move v5, v0

    .line 830
    .local v5, "firstLead":I
    :goto_42
    add-int/lit8 v0, v0, 0x2

    if-ge v0, v1, :cond_4d

    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v6, v6, v0

    if-gt v6, v4, :cond_4d

    goto :goto_42

    .line 831
    :cond_4d
    move v4, v0

    .line 833
    .local v4, "firstAfterLead":I
    :goto_4e
    if-ge v0, v1, :cond_68

    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v6, v6, v0

    move v2, v6

    const v7, 0xdfff

    if-gt v6, v7, :cond_68

    .line 834
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v7, v0, 0x1

    aget v6, v6, v7

    add-int/lit8 v6, v6, -0x1

    invoke-static {p1, v2, v6, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IIZ)Ljava/lang/Appendable;

    .line 835
    add-int/lit8 v0, v0, 0x2

    goto :goto_4e

    .line 838
    :cond_68
    move v6, v5

    .local v6, "j":I
    :goto_69
    if-ge v6, v4, :cond_82

    .line 839
    iget-object v7, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v7, v7, v6

    iget-object v8, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v9, v6, 0x1

    aget v8, v8, v9

    add-int/lit8 v8, v8, -0x1

    invoke-static {p1, v7, v8, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IIZ)Ljava/lang/Appendable;

    .line 838
    add-int/lit8 v6, v6, 0x2

    goto :goto_69

    .line 823
    .end local v4    # "firstAfterLead":I
    .end local v5    # "firstLead":I
    .end local v6    # "j":I
    :cond_7d
    :goto_7d
    invoke-static {p1, v2, v3, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IIZ)Ljava/lang/Appendable;

    .line 824
    add-int/lit8 v0, v0, 0x2

    .line 842
    .end local v2    # "start":I
    .end local v3    # "end":I
    :cond_82
    goto :goto_28

    .line 844
    :cond_83
    if-eqz p3, :cond_ac

    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v2

    if-eqz v2, :cond_ac

    .line 845
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_91
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ac

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 846
    .local v3, "s":Ljava/lang/String;
    const/16 v4, 0x7b

    invoke-interface {p1, v4}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 847
    invoke-static {p1, v3, p2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;Ljava/lang/String;Z)Ljava/lang/Appendable;

    .line 848
    const/16 v4, 0x7d

    invoke-interface {p1, v4}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 849
    nop

    .end local v3    # "s":Ljava/lang/String;
    goto :goto_91

    .line 851
    :cond_ac
    const/16 v2, 0x5d

    invoke-interface {p1, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_b1} :catch_b2

    .line 852
    return-object p1

    .line 853
    .end local v0    # "i":I
    .end local v1    # "limit":I
    :catch_b2
    move-exception v0

    .line 854
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V
    .registers 10
    .param p1, "filter"    # Landroid/icu/text/UnicodeSet$Filter;
    .param p2, "inclusions"    # Landroid/icu/text/UnicodeSet;

    .line 3344
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 3346
    const/4 v0, -0x1

    .line 3347
    .local v0, "startHasProperty":I
    invoke-virtual {p2}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v1

    .line 3349
    .local v1, "limitRange":I
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_9
    if-ge v2, v1, :cond_2e

    .line 3351
    invoke-virtual {p2, v2}, Landroid/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v3

    .line 3352
    .local v3, "start":I
    invoke-virtual {p2, v2}, Landroid/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v4

    .line 3355
    .local v4, "end":I
    move v5, v3

    .local v5, "ch":I
    :goto_14
    if-gt v5, v4, :cond_2b

    .line 3358
    invoke-interface {p1, v5}, Landroid/icu/text/UnicodeSet$Filter;->contains(I)Z

    move-result v6

    if-eqz v6, :cond_20

    .line 3359
    if-gez v0, :cond_28

    .line 3360
    move v0, v5

    goto :goto_28

    .line 3362
    :cond_20
    if-ltz v0, :cond_28

    .line 3363
    add-int/lit8 v6, v5, -0x1

    invoke-direct {p0, v0, v6}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 3364
    const/4 v0, -0x1

    .line 3355
    :cond_28
    :goto_28
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 3349
    .end local v3    # "start":I
    .end local v4    # "end":I
    .end local v5    # "ch":I
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 3368
    .end local v2    # "j":I
    :cond_2e
    if-ltz v0, :cond_36

    .line 3369
    const v2, 0x10ffff

    invoke-direct {p0, v0, v2}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 3371
    :cond_36
    return-void
.end method

.method private blacklist applyPattern(Landroid/icu/impl/RuleCharacterIterator;Landroid/icu/text/SymbolTable;Ljava/lang/Appendable;II)V
    .registers 33
    .param p1, "chars"    # Landroid/icu/impl/RuleCharacterIterator;
    .param p2, "symbols"    # Landroid/icu/text/SymbolTable;
    .param p3, "rebuiltPat"    # Ljava/lang/Appendable;
    .param p4, "options"    # I
    .param p5, "depth"    # I

    .line 2529
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    const/16 v0, 0x64

    if-le v12, v0, :cond_15

    .line 2530
    const-string v0, "Pattern nested too deeply"

    invoke-static {v8, v0}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2537
    :cond_15
    const/4 v0, 0x3

    .line 2539
    .local v0, "opts":I
    and-int/lit8 v2, v11, 0x1

    if-eqz v2, :cond_1e

    .line 2540
    or-int/lit8 v0, v0, 0x4

    move v13, v0

    goto :goto_1f

    .line 2539
    :cond_1e
    move v13, v0

    .line 2543
    .end local v0    # "opts":I
    .local v13, "opts":I
    :goto_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v14, v0

    .local v14, "patBuf":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .line 2544
    .local v0, "buf":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 2545
    .local v2, "usePat":Z
    const/4 v3, 0x0

    .line 2546
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    const/4 v4, 0x0

    .line 2550
    .local v4, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    const/4 v5, 0x0

    .local v5, "lastItem":I
    const/4 v6, 0x0

    .local v6, "lastChar":I
    const/4 v7, 0x0

    .line 2551
    .local v7, "mode":I
    const/4 v15, 0x0

    .line 2553
    .local v15, "op":C
    const/16 v16, 0x0

    .line 2555
    .local v16, "invert":Z
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 2556
    const/16 v17, 0x0

    move-object/from16 v10, v17

    move/from16 v17, v16

    move/from16 v16, v2

    move v2, v7

    move v7, v6

    move v6, v15

    move-object v15, v0

    .line 2558
    .end local v0    # "buf":Ljava/lang/StringBuilder;
    .local v2, "mode":I
    .local v6, "op":C
    .local v7, "lastChar":I
    .local v10, "lastString":Ljava/lang/String;
    .local v15, "buf":Ljava/lang/StringBuilder;
    .local v16, "usePat":Z
    .local v17, "invert":Z
    :goto_3e
    const/4 v11, 0x2

    move-object/from16 v18, v10

    .end local v10    # "lastString":Ljava/lang/String;
    .local v18, "lastString":Ljava/lang/String;
    if-eq v2, v11, :cond_3c7

    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->atEnd()Z

    move-result v0

    if-nez v0, :cond_3c7

    .line 2570
    const/4 v0, 0x0

    .line 2571
    .local v0, "c":I
    const/16 v19, 0x0

    .line 2572
    .local v19, "literal":Z
    const/16 v20, 0x0

    .line 2577
    .local v20, "nested":Landroid/icu/text/UnicodeSet;
    const/16 v21, 0x0

    .line 2578
    .local v21, "setMode":I
    invoke-static {v8, v13}, Landroid/icu/text/UnicodeSet;->resemblesPropertyPattern(Landroid/icu/impl/RuleCharacterIterator;I)Z

    move-result v22

    if-eqz v22, :cond_5c

    .line 2579
    const/16 v21, 0x2

    move v10, v2

    move-object v11, v4

    goto/16 :goto_df

    .line 2592
    :cond_5c
    invoke-virtual {v8, v4}, Landroid/icu/impl/RuleCharacterIterator;->getPos(Landroid/icu/impl/RuleCharacterIterator$Position;)Landroid/icu/impl/RuleCharacterIterator$Position;

    move-result-object v4

    .line 2593
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v10

    .line 2594
    .end local v0    # "c":I
    .local v10, "c":I
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v19

    .line 2596
    const/16 v0, 0x5b

    if-ne v10, v0, :cond_be

    if-nez v19, :cond_be

    .line 2597
    const/4 v11, 0x1

    if-ne v2, v11, :cond_7b

    .line 2598
    invoke-virtual {v8, v4}, Landroid/icu/impl/RuleCharacterIterator;->setPos(Landroid/icu/impl/RuleCharacterIterator$Position;)V

    .line 2599
    const/16 v21, 0x1

    move-object v11, v4

    move v0, v10

    move v10, v2

    goto/16 :goto_df

    .line 2602
    :cond_7b
    const/4 v2, 0x1

    .line 2603
    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2604
    invoke-virtual {v8, v4}, Landroid/icu/impl/RuleCharacterIterator;->getPos(Landroid/icu/impl/RuleCharacterIterator$Position;)Landroid/icu/impl/RuleCharacterIterator$Position;

    move-result-object v0

    .line 2605
    .end local v4    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .local v0, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v4

    .line 2606
    .end local v10    # "c":I
    .local v4, "c":I
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v10

    .line 2607
    .end local v19    # "literal":Z
    .local v10, "literal":Z
    const/16 v11, 0x5e

    if-ne v4, v11, :cond_a8

    if-nez v10, :cond_a8

    .line 2608
    const/16 v17, 0x1

    .line 2609
    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2610
    invoke-virtual {v8, v0}, Landroid/icu/impl/RuleCharacterIterator;->getPos(Landroid/icu/impl/RuleCharacterIterator$Position;)Landroid/icu/impl/RuleCharacterIterator$Position;

    move-result-object v0

    .line 2611
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v4

    .line 2612
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v10

    move/from16 v26, v4

    move-object v4, v0

    move/from16 v0, v26

    goto :goto_ad

    .line 2616
    :cond_a8
    move/from16 v26, v4

    move-object v4, v0

    move/from16 v0, v26

    .local v0, "c":I
    .local v4, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    :goto_ad
    const/16 v11, 0x2d

    if-ne v0, v11, :cond_b6

    .line 2617
    const/16 v19, 0x1

    move v10, v2

    move-object v11, v4

    .end local v10    # "literal":Z
    .restart local v19    # "literal":Z
    goto :goto_df

    .line 2620
    .end local v19    # "literal":Z
    .restart local v10    # "literal":Z
    :cond_b6
    invoke-virtual {v8, v4}, Landroid/icu/impl/RuleCharacterIterator;->setPos(Landroid/icu/impl/RuleCharacterIterator$Position;)V

    .line 2621
    move/from16 v11, p4

    move-object/from16 v10, v18

    goto :goto_3e

    .line 2624
    .end local v0    # "c":I
    .local v10, "c":I
    .restart local v19    # "literal":Z
    :cond_be
    if-eqz v9, :cond_dc

    .line 2625
    invoke-interface {v9, v10}, Landroid/icu/text/SymbolTable;->lookupMatcher(I)Landroid/icu/text/UnicodeMatcher;

    move-result-object v11

    .line 2626
    .local v11, "m":Landroid/icu/text/UnicodeMatcher;
    if-eqz v11, :cond_dc

    .line 2628
    :try_start_c6
    move-object v0, v11

    check-cast v0, Landroid/icu/text/UnicodeSet;
    :try_end_c9
    .catch Ljava/lang/ClassCastException; {:try_start_c6 .. :try_end_c9} :catch_d1

    move-object/from16 v20, v0

    .line 2629
    const/16 v21, 0x3

    .line 2632
    move-object v11, v4

    move v0, v10

    move v10, v2

    goto :goto_df

    .line 2630
    :catch_d1
    move-exception v0

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    .line 2631
    .local v0, "e":Ljava/lang/ClassCastException;
    nop

    .end local v0    # "e":Ljava/lang/ClassCastException;
    .local v24, "e":Ljava/lang/ClassCastException;
    const-string v0, "Syntax error"

    invoke-static {v8, v0}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2642
    .end local v11    # "m":Landroid/icu/text/UnicodeMatcher;
    .end local v24    # "e":Ljava/lang/ClassCastException;
    :cond_dc
    move-object v11, v4

    move v0, v10

    move v10, v2

    .end local v2    # "mode":I
    .end local v4    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .local v0, "c":I
    .local v10, "mode":I
    .local v11, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    :goto_df
    const/16 v2, 0x26

    if-eqz v21, :cond_17a

    .line 2643
    const/4 v4, 0x1

    if-ne v5, v4, :cond_f9

    .line 2644
    if-eqz v6, :cond_ed

    .line 2645
    const-string v4, "Char expected after operator"

    invoke-static {v8, v4}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2647
    :cond_ed
    invoke-direct {v1, v7, v7}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2648
    const/4 v4, 0x0

    invoke-static {v14, v7, v4}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2649
    const/4 v5, 0x0

    .line 2650
    const/4 v6, 0x0

    move/from16 v24, v5

    goto :goto_fb

    .line 2643
    :cond_f9
    move/from16 v24, v5

    .line 2653
    .end local v5    # "lastItem":I
    .local v24, "lastItem":I
    :goto_fb
    const/16 v4, 0x2d

    if-eq v6, v4, :cond_101

    if-ne v6, v2, :cond_104

    .line 2654
    :cond_101
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2657
    :cond_104
    if-nez v20, :cond_113

    .line 2658
    if-nez v3, :cond_10e

    new-instance v2, Landroid/icu/text/UnicodeSet;

    invoke-direct {v2}, Landroid/icu/text/UnicodeSet;-><init>()V

    move-object v3, v2

    .line 2659
    :cond_10e
    move-object/from16 v20, v3

    move-object/from16 v5, v20

    goto :goto_117

    .line 2657
    :cond_113
    move-object/from16 v5, v20

    move-object/from16 v20, v3

    .line 2661
    .end local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v5, "nested":Landroid/icu/text/UnicodeSet;
    .local v20, "scratch":Landroid/icu/text/UnicodeSet;
    :goto_117
    packed-switch v21, :pswitch_data_402

    move-object v12, v5

    move/from16 v25, v6

    move v9, v7

    .end local v5    # "nested":Landroid/icu/text/UnicodeSet;
    .end local v6    # "op":C
    .end local v7    # "lastChar":I
    .local v9, "lastChar":I
    .local v12, "nested":Landroid/icu/text/UnicodeSet;
    .local v25, "op":C
    goto :goto_147

    .line 2670
    .end local v9    # "lastChar":I
    .end local v12    # "nested":Landroid/icu/text/UnicodeSet;
    .end local v25    # "op":C
    .restart local v5    # "nested":Landroid/icu/text/UnicodeSet;
    .restart local v6    # "op":C
    .restart local v7    # "lastChar":I
    :pswitch_11f
    const/4 v2, 0x0

    invoke-direct {v5, v14, v2}, Landroid/icu/text/UnicodeSet;->_toPattern(Ljava/lang/Appendable;Z)Ljava/lang/Appendable;

    move-object v12, v5

    move/from16 v25, v6

    move v9, v7

    goto :goto_147

    .line 2666
    :pswitch_128
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->skipIgnored(I)V

    .line 2667
    invoke-direct {v5, v8, v14, v9}, Landroid/icu/text/UnicodeSet;->applyPropertyPattern(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/Appendable;Landroid/icu/text/SymbolTable;)V

    .line 2668
    move-object v12, v5

    move/from16 v25, v6

    move v9, v7

    goto :goto_147

    .line 2663
    :pswitch_133
    add-int/lit8 v23, v12, 0x1

    move-object v2, v5

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v12, v5

    .end local v5    # "nested":Landroid/icu/text/UnicodeSet;
    .restart local v12    # "nested":Landroid/icu/text/UnicodeSet;
    move-object v5, v14

    move/from16 v25, v6

    .end local v6    # "op":C
    .restart local v25    # "op":C
    move/from16 v6, p4

    move v9, v7

    .end local v7    # "lastChar":I
    .restart local v9    # "lastChar":I
    move/from16 v7, v23

    invoke-direct/range {v2 .. v7}, Landroid/icu/text/UnicodeSet;->applyPattern(Landroid/icu/impl/RuleCharacterIterator;Landroid/icu/text/SymbolTable;Ljava/lang/Appendable;II)V

    .line 2664
    nop

    .line 2674
    :goto_147
    const/16 v16, 0x1

    .line 2676
    if-nez v10, :cond_15a

    .line 2678
    invoke-virtual {v1, v12}, Landroid/icu/text/UnicodeSet;->set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 2679
    const/4 v2, 0x2

    .line 2680
    .end local v10    # "mode":I
    .restart local v2    # "mode":I
    move-object v4, v11

    move-object/from16 v3, v18

    move-object/from16 v18, v20

    move/from16 v5, v24

    move/from16 v6, v25

    goto/16 :goto_3ce

    .line 2683
    .end local v2    # "mode":I
    .restart local v10    # "mode":I
    :cond_15a
    sparse-switch v25, :sswitch_data_40c

    goto :goto_169

    .line 2685
    :sswitch_15e
    invoke-virtual {v1, v12}, Landroid/icu/text/UnicodeSet;->removeAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 2686
    goto :goto_169

    .line 2688
    :sswitch_162
    invoke-virtual {v1, v12}, Landroid/icu/text/UnicodeSet;->retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 2689
    goto :goto_169

    .line 2691
    :sswitch_166
    invoke-virtual {v1, v12}, Landroid/icu/text/UnicodeSet;->addAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 2695
    :goto_169
    const/4 v6, 0x0

    .line 2696
    .end local v25    # "op":C
    .restart local v6    # "op":C
    const/4 v5, 0x2

    .line 2698
    .end local v24    # "lastItem":I
    .local v5, "lastItem":I
    move/from16 v12, p5

    move v7, v9

    move v2, v10

    move-object v4, v11

    move-object/from16 v10, v18

    move-object/from16 v3, v20

    move-object/from16 v9, p2

    move/from16 v11, p4

    goto/16 :goto_3e

    .line 2701
    .end local v9    # "lastChar":I
    .end local v12    # "nested":Landroid/icu/text/UnicodeSet;
    .restart local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v7    # "lastChar":I
    .local v20, "nested":Landroid/icu/text/UnicodeSet;
    :cond_17a
    move v9, v7

    .end local v7    # "lastChar":I
    .restart local v9    # "lastChar":I
    if-nez v10, :cond_182

    .line 2702
    const-string v4, "Missing \'[\'"

    invoke-static {v8, v4}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2709
    :cond_182
    if-nez v19, :cond_369

    .line 2710
    const/16 v4, 0x5d

    sparse-switch v0, :sswitch_data_41a

    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    goto/16 :goto_36f

    .line 2759
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_191
    if-eqz v6, :cond_19c

    const/16 v2, 0x2d

    if-eq v6, v2, :cond_19c

    .line 2760
    const-string v2, "Missing operand after operator"

    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2762
    :cond_19c
    const/4 v2, 0x1

    if-ne v5, v2, :cond_1a6

    .line 2763
    invoke-direct {v1, v9, v9}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2764
    const/4 v2, 0x0

    invoke-static {v14, v9, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2766
    :cond_1a6
    const/4 v5, 0x0

    .line 2767
    if-nez v15, :cond_1b0

    .line 2768
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object v15, v2

    .end local v15    # "buf":Ljava/lang/StringBuilder;
    .local v2, "buf":Ljava/lang/StringBuilder;
    goto :goto_1b4

    .line 2770
    .end local v2    # "buf":Ljava/lang/StringBuilder;
    .restart local v15    # "buf":Ljava/lang/StringBuilder;
    :cond_1b0
    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2772
    :goto_1b4
    const/4 v2, 0x0

    .line 2773
    .local v2, "ok":Z
    :goto_1b5
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->atEnd()Z

    move-result v4

    const/16 v7, 0x7d

    if-nez v4, :cond_1d1

    .line 2774
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v0

    .line 2775
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v19

    .line 2776
    if-ne v0, v7, :cond_1cd

    if-nez v19, :cond_1cd

    .line 2777
    const/4 v2, 0x1

    .line 2778
    move v4, v2

    move v2, v0

    goto :goto_1d3

    .line 2780
    :cond_1cd
    invoke-static {v15, v0}, Landroid/icu/text/UnicodeSet;->appendCodePoint(Ljava/lang/Appendable;I)V

    goto :goto_1b5

    .line 2773
    :cond_1d1
    move v4, v2

    move v2, v0

    .line 2782
    .end local v0    # "c":I
    .local v2, "c":I
    .local v4, "ok":Z
    :goto_1d3
    if-nez v4, :cond_1da

    .line 2783
    const-string v0, "Invalid multicharacter string"

    invoke-static {v8, v0}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2788
    :cond_1da
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 2789
    .local v12, "curString":Ljava/lang/String;
    const/16 v7, 0x2d

    if-ne v6, v7, :cond_230

    .line 2790
    if-nez v18, :cond_1e7

    const-string v0, ""

    goto :goto_1e9

    :cond_1e7
    move-object/from16 v0, v18

    :goto_1e9
    invoke-static {v0}, Landroid/icu/lang/CharSequences;->getSingleCodePoint(Ljava/lang/CharSequence;)I

    move-result v7

    .line 2791
    .local v7, "lastSingle":I
    move/from16 v23, v2

    .end local v2    # "c":I
    .local v23, "c":I
    invoke-static {v12}, Landroid/icu/lang/CharSequences;->getSingleCodePoint(Ljava/lang/CharSequence;)I

    move-result v2

    .line 2792
    .local v2, "curSingle":I
    const v0, 0x7fffffff

    if-eq v7, v0, :cond_204

    if-eq v2, v0, :cond_204

    .line 2793
    invoke-virtual {v1, v7, v2}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    move/from16 v24, v2

    move-object/from16 v2, v18

    move-object/from16 v18, v3

    goto :goto_22c

    .line 2795
    :cond_204
    iget-object v0, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    move/from16 v24, v2

    .end local v2    # "curSingle":I
    .local v24, "curSingle":I
    sget-object v2, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    if-ne v0, v2, :cond_213

    .line 2796
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 2799
    :cond_213
    :try_start_213
    iget-object v0, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;
    :try_end_215
    .catch Ljava/lang/Exception; {:try_start_213 .. :try_end_215} :catch_220

    move-object/from16 v2, v18

    move-object/from16 v18, v3

    const/4 v3, 0x1

    .end local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v2, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    :try_start_21a
    invoke-static {v2, v12, v3, v0}, Landroid/icu/impl/StringRange;->expand(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Collection;)Ljava/util/Collection;
    :try_end_21d
    .catch Ljava/lang/Exception; {:try_start_21a .. :try_end_21d} :catch_21e

    .line 2802
    goto :goto_22c

    .line 2800
    :catch_21e
    move-exception v0

    goto :goto_225

    .end local v2    # "lastString":Ljava/lang/String;
    .restart local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :catch_220
    move-exception v0

    move-object/from16 v2, v18

    move-object/from16 v18, v3

    .line 2801
    .end local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v2    # "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    :goto_225
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2804
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_22c
    const/4 v0, 0x0

    .line 2805
    .end local v2    # "lastString":Ljava/lang/String;
    .local v0, "lastString":Ljava/lang/String;
    const/4 v2, 0x0

    .line 2806
    .end local v6    # "op":C
    .end local v7    # "lastSingle":I
    .end local v24    # "curSingle":I
    .local v2, "op":C
    move v6, v2

    goto :goto_23a

    .line 2807
    .end local v0    # "lastString":Ljava/lang/String;
    .end local v23    # "c":I
    .local v2, "c":I
    .restart local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v6    # "op":C
    .local v18, "lastString":Ljava/lang/String;
    :cond_230
    move/from16 v23, v2

    move-object/from16 v2, v18

    move-object/from16 v18, v3

    .end local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v2, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v23    # "c":I
    invoke-virtual {v1, v12}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 2808
    move-object v0, v12

    .line 2810
    .end local v2    # "lastString":Ljava/lang/String;
    .restart local v0    # "lastString":Ljava/lang/String;
    :goto_23a
    const/16 v2, 0x7b

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2811
    const/4 v2, 0x0

    invoke-static {v14, v12, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;Ljava/lang/String;Z)Ljava/lang/Appendable;

    .line 2812
    const/16 v2, 0x7d

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2813
    move/from16 v12, p5

    move v7, v9

    move v2, v10

    move-object v4, v11

    move-object/from16 v3, v18

    move-object/from16 v9, p2

    move/from16 v11, p4

    move-object v10, v0

    goto/16 :goto_3e

    .line 2756
    .end local v4    # "ok":Z
    .end local v12    # "curString":Ljava/lang/String;
    .end local v23    # "c":I
    .local v0, "c":I
    .restart local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_256
    move-object/from16 v2, v18

    move-object/from16 v18, v3

    .end local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v2    # "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    const-string v3, "\'^\' not after \'[\'"

    invoke-static {v8, v3}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2757
    move-object v3, v2

    goto/16 :goto_36f

    .line 2712
    .end local v2    # "lastString":Ljava/lang/String;
    .restart local v3    # "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_262
    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    const/4 v7, 0x1

    if-ne v5, v7, :cond_272

    .line 2713
    invoke-direct {v1, v9, v9}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2714
    const/4 v7, 0x0

    invoke-static {v14, v9, v7}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2717
    :cond_272
    const/16 v7, 0x2d

    if-ne v6, v7, :cond_27d

    .line 2718
    invoke-direct {v1, v6, v6}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2719
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_284

    .line 2720
    :cond_27d
    if-ne v6, v2, :cond_284

    .line 2721
    const-string v2, "Trailing \'&\'"

    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2723
    :cond_284
    :goto_284
    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2724
    const/4 v2, 0x2

    .line 2725
    .end local v10    # "mode":I
    .local v2, "mode":I
    move/from16 v12, p5

    move-object v10, v3

    move v7, v9

    move-object v4, v11

    move-object/from16 v3, v18

    move-object/from16 v9, p2

    move/from16 v11, p4

    goto/16 :goto_3e

    .line 2727
    .end local v2    # "mode":I
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v10    # "mode":I
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_295
    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    if-nez v6, :cond_2e4

    .line 2728
    if-eqz v5, :cond_2ae

    .line 2729
    int-to-char v6, v0

    .line 2730
    move/from16 v12, p5

    move v7, v9

    move v2, v10

    move-object v4, v11

    move-object/from16 v9, p2

    move/from16 v11, p4

    move-object v10, v3

    move-object/from16 v3, v18

    goto/16 :goto_3e

    .line 2731
    :cond_2ae
    if-eqz v3, :cond_2bf

    .line 2732
    int-to-char v6, v0

    .line 2733
    move/from16 v12, p5

    move v7, v9

    move v2, v10

    move-object v4, v11

    move-object/from16 v9, p2

    move/from16 v11, p4

    move-object v10, v3

    move-object/from16 v3, v18

    goto/16 :goto_3e

    .line 2736
    :cond_2bf
    invoke-direct {v1, v0, v0}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2737
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v0

    .line 2738
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v2

    .line 2739
    .end local v19    # "literal":Z
    .local v2, "literal":Z
    if-ne v0, v4, :cond_2e2

    if-nez v2, :cond_2e2

    .line 2740
    const-string v4, "-]"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2741
    const/4 v4, 0x2

    .line 2742
    .end local v10    # "mode":I
    .local v4, "mode":I
    move/from16 v12, p5

    move-object v10, v3

    move v2, v4

    move v7, v9

    move-object v4, v11

    move-object/from16 v3, v18

    move-object/from16 v9, p2

    move/from16 v11, p4

    goto/16 :goto_3e

    .line 2746
    .end local v4    # "mode":I
    .restart local v10    # "mode":I
    :cond_2e2
    move/from16 v19, v2

    .end local v2    # "literal":Z
    .restart local v19    # "literal":Z
    :cond_2e4
    const-string v2, "\'-\' not after char, string, or set"

    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2747
    move-object v4, v11

    goto/16 :goto_370

    .line 2749
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_2ec
    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    const/4 v2, 0x2

    if-ne v5, v2, :cond_306

    if-nez v6, :cond_306

    .line 2750
    int-to-char v6, v0

    .line 2751
    move/from16 v12, p5

    move v7, v9

    move v2, v10

    move-object v4, v11

    move-object/from16 v9, p2

    move/from16 v11, p4

    move-object v10, v3

    move-object/from16 v3, v18

    goto/16 :goto_3e

    .line 2753
    :cond_306
    const-string v2, "\'&\' not after set"

    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2754
    goto/16 :goto_36f

    .line 2821
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :sswitch_30d
    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v8, v11}, Landroid/icu/impl/RuleCharacterIterator;->getPos(Landroid/icu/impl/RuleCharacterIterator$Position;)Landroid/icu/impl/RuleCharacterIterator$Position;

    move-result-object v2

    .line 2822
    .end local v11    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .local v2, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v0

    .line 2823
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/RuleCharacterIterator;->isEscaped()Z

    move-result v19

    .line 2824
    if-ne v0, v4, :cond_325

    if-nez v19, :cond_325

    const/4 v7, 0x1

    goto :goto_326

    :cond_325
    const/4 v7, 0x0

    .line 2825
    .local v7, "anchor":Z
    :goto_326
    if-nez p2, :cond_331

    if-nez v7, :cond_331

    .line 2826
    const/16 v0, 0x24

    .line 2827
    invoke-virtual {v8, v2}, Landroid/icu/impl/RuleCharacterIterator;->setPos(Landroid/icu/impl/RuleCharacterIterator$Position;)V

    .line 2828
    move-object v4, v2

    goto :goto_370

    .line 2830
    :cond_331
    if-eqz v7, :cond_362

    if-nez v6, :cond_362

    .line 2831
    const/4 v11, 0x1

    if-ne v5, v11, :cond_33f

    .line 2832
    invoke-direct {v1, v9, v9}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2833
    const/4 v11, 0x0

    invoke-static {v14, v9, v11}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2835
    :cond_33f
    const v11, 0xffff

    invoke-direct {v1, v11}, Landroid/icu/text/UnicodeSet;->add_unchecked(I)Landroid/icu/text/UnicodeSet;

    .line 2836
    const/16 v16, 0x1

    .line 2837
    const/16 v11, 0x24

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2838
    const/4 v4, 0x2

    .line 2839
    .end local v10    # "mode":I
    .restart local v4    # "mode":I
    move/from16 v11, p4

    move/from16 v12, p5

    move-object v10, v3

    move v7, v9

    move-object/from16 v3, v18

    move-object/from16 v9, p2

    move/from16 v26, v4

    move-object v4, v2

    move/from16 v2, v26

    goto/16 :goto_3e

    .line 2841
    .end local v4    # "mode":I
    .restart local v10    # "mode":I
    :cond_362
    const-string v4, "Unquoted \'$\'"

    invoke-static {v8, v4}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2842
    move-object v4, v2

    goto :goto_370

    .line 2709
    .end local v2    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .end local v7    # "anchor":Z
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .restart local v11    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .local v18, "lastString":Ljava/lang/String;
    :cond_369
    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .line 2852
    .local v3, "lastString":Ljava/lang/String;
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    :goto_36f
    move-object v4, v11

    .end local v11    # "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    .local v4, "backup":Landroid/icu/impl/RuleCharacterIterator$Position;
    :goto_370
    const-string v2, "Invalid range"

    packed-switch v5, :pswitch_data_434

    move v7, v9

    goto :goto_3bb

    .line 2884
    :pswitch_377
    if-eqz v6, :cond_37e

    .line 2885
    const-string v2, "Set expected after operator"

    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2887
    :cond_37e
    move v2, v0

    .line 2888
    .end local v9    # "lastChar":I
    .local v2, "lastChar":I
    const/4 v5, 0x1

    move v7, v2

    goto :goto_3bb

    .line 2862
    .end local v2    # "lastChar":I
    .restart local v9    # "lastChar":I
    :pswitch_382
    const/16 v7, 0x2d

    if-ne v6, v7, :cond_3a3

    .line 2863
    if-eqz v3, :cond_38b

    .line 2864
    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2866
    :cond_38b
    if-lt v9, v0, :cond_390

    .line 2869
    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2871
    :cond_390
    invoke-direct {v1, v9, v0}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2872
    const/4 v2, 0x0

    invoke-static {v14, v9, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2873
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2874
    invoke-static {v14, v0, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2875
    const/4 v2, 0x0

    .line 2876
    .end local v5    # "lastItem":I
    .local v2, "lastItem":I
    const/4 v5, 0x0

    move v6, v5

    move v7, v9

    move v5, v2

    .end local v6    # "op":C
    .local v5, "op":C
    goto :goto_3bb

    .line 2878
    .end local v2    # "lastItem":I
    .local v5, "lastItem":I
    .restart local v6    # "op":C
    :cond_3a3
    const/4 v2, 0x0

    invoke-direct {v1, v9, v9}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 2879
    invoke-static {v14, v9, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;IZ)Ljava/lang/Appendable;

    .line 2880
    move v2, v0

    .line 2882
    .end local v9    # "lastChar":I
    .local v2, "lastChar":I
    move v7, v2

    goto :goto_3bb

    .line 2854
    .end local v2    # "lastChar":I
    .restart local v9    # "lastChar":I
    :pswitch_3ad
    const/16 v7, 0x2d

    if-ne v6, v7, :cond_3b6

    if-eqz v3, :cond_3b6

    .line 2855
    invoke-static {v8, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2857
    :cond_3b6
    const/4 v2, 0x1

    .line 2858
    .end local v5    # "lastItem":I
    .local v2, "lastItem":I
    move v5, v0

    .line 2859
    .end local v9    # "lastChar":I
    .local v5, "lastChar":I
    const/4 v3, 0x0

    .line 2860
    move v7, v5

    move v5, v2

    .line 2891
    .end local v0    # "c":I
    .end local v2    # "lastItem":I
    .end local v19    # "literal":Z
    .end local v20    # "nested":Landroid/icu/text/UnicodeSet;
    .end local v21    # "setMode":I
    .local v5, "lastItem":I
    .local v7, "lastChar":I
    :goto_3bb
    move-object/from16 v9, p2

    move/from16 v11, p4

    move/from16 v12, p5

    move v2, v10

    move-object v10, v3

    move-object/from16 v3, v18

    goto/16 :goto_3e

    .line 2558
    .end local v10    # "mode":I
    .local v2, "mode":I
    .local v3, "scratch":Landroid/icu/text/UnicodeSet;
    .local v18, "lastString":Ljava/lang/String;
    :cond_3c7
    move v9, v7

    move-object/from16 v26, v18

    move-object/from16 v18, v3

    move-object/from16 v3, v26

    .line 2893
    .end local v7    # "lastChar":I
    .local v3, "lastString":Ljava/lang/String;
    .restart local v9    # "lastChar":I
    .local v18, "scratch":Landroid/icu/text/UnicodeSet;
    :goto_3ce
    const/4 v7, 0x2

    if-eq v2, v7, :cond_3d6

    .line 2894
    const-string v0, "Missing \']\'"

    invoke-static {v8, v0}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2897
    :cond_3d6
    invoke-virtual {v8, v13}, Landroid/icu/impl/RuleCharacterIterator;->skipIgnored(I)V

    .line 2905
    move/from16 v7, p4

    and-int/lit8 v0, v7, 0x6

    if-eqz v0, :cond_3e2

    .line 2906
    invoke-virtual {v1, v7}, Landroid/icu/text/UnicodeSet;->closeOver(I)Landroid/icu/text/UnicodeSet;

    .line 2908
    :cond_3e2
    if-eqz v17, :cond_3eb

    .line 2909
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/UnicodeSet;->complement()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->removeAllStrings()Landroid/icu/text/UnicodeSet;

    .line 2914
    :cond_3eb
    if-eqz v16, :cond_3f8

    .line 2915
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v10, v3

    move-object/from16 v3, p3

    .end local v3    # "lastString":Ljava/lang/String;
    .local v10, "lastString":Ljava/lang/String;
    invoke-static {v3, v0}, Landroid/icu/text/UnicodeSet;->append(Ljava/lang/Appendable;Ljava/lang/CharSequence;)V

    goto :goto_400

    .line 2917
    .end local v10    # "lastString":Ljava/lang/String;
    .restart local v3    # "lastString":Ljava/lang/String;
    :cond_3f8
    move-object v10, v3

    move-object/from16 v3, p3

    .end local v3    # "lastString":Ljava/lang/String;
    .restart local v10    # "lastString":Ljava/lang/String;
    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct {v1, v3, v12, v11}, Landroid/icu/text/UnicodeSet;->appendNewPattern(Ljava/lang/Appendable;ZZ)Ljava/lang/Appendable;

    .line 2919
    :goto_400
    return-void

    nop

    :pswitch_data_402
    .packed-switch 0x1
        :pswitch_133
        :pswitch_128
        :pswitch_11f
    .end packed-switch

    :sswitch_data_40c
    .sparse-switch
        0x0 -> :sswitch_166
        0x26 -> :sswitch_162
        0x2d -> :sswitch_15e
    .end sparse-switch

    :sswitch_data_41a
    .sparse-switch
        0x24 -> :sswitch_30d
        0x26 -> :sswitch_2ec
        0x2d -> :sswitch_295
        0x5d -> :sswitch_262
        0x5e -> :sswitch_256
        0x7b -> :sswitch_191
    .end sparse-switch

    :pswitch_data_434
    .packed-switch 0x0
        :pswitch_3ad
        :pswitch_382
        :pswitch_377
    .end packed-switch
.end method

.method private greylist-max-o applyPropertyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;
    .registers 20
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "ppos"    # Ljava/text/ParsePosition;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;

    .line 3688
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p2 .. p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v8

    .line 3693
    .local v8, "pos":I
    add-int/lit8 v1, v8, 0x5

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v9, 0x0

    if-le v1, v2, :cond_12

    .line 3694
    return-object v9

    .line 3697
    :cond_12
    const/4 v10, 0x0

    .line 3698
    .local v10, "posix":Z
    const/4 v11, 0x0

    .line 3699
    .local v11, "isName":Z
    const/4 v12, 0x0

    .line 3702
    .local v12, "invert":Z
    const-string v1, "[:"

    const/4 v13, 0x0

    const/4 v14, 0x2

    invoke-virtual {v7, v8, v1, v13, v14}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v1

    const/4 v15, 0x1

    if-eqz v1, :cond_39

    .line 3703
    const/4 v10, 0x1

    .line 3704
    add-int/lit8 v1, v8, 0x2

    invoke-static {v7, v1}, Landroid/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 3705
    .end local v8    # "pos":I
    .local v1, "pos":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_82

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5e

    if-ne v2, v3, :cond_82

    .line 3706
    add-int/lit8 v1, v1, 0x1

    .line 3707
    const/4 v12, 0x1

    goto :goto_82

    .line 3709
    .end local v1    # "pos":I
    .restart local v8    # "pos":I
    :cond_39
    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v2, 0x1

    const-string v4, "\\p"

    move-object/from16 v1, p1

    move v3, v8

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_51

    .line 3710
    const-string v1, "\\N"

    invoke-virtual {v7, v8, v1, v13, v14}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_50

    goto :goto_51

    .line 3721
    :cond_50
    return-object v9

    .line 3711
    :cond_51
    :goto_51
    add-int/lit8 v1, v8, 0x1

    invoke-virtual {v7, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 3712
    .local v1, "c":C
    const/16 v2, 0x50

    if-ne v1, v2, :cond_5d

    move v2, v15

    goto :goto_5e

    :cond_5d
    move v2, v13

    :goto_5e
    move v12, v2

    .line 3713
    const/16 v2, 0x4e

    if-ne v1, v2, :cond_64

    move v13, v15

    :cond_64
    move v11, v13

    .line 3714
    add-int/lit8 v2, v8, 0x2

    invoke-static {v7, v2}, Landroid/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 3715
    .end local v8    # "pos":I
    .local v2, "pos":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v2, v3, :cond_cb

    add-int/lit8 v3, v2, 0x1

    .end local v2    # "pos":I
    .local v3, "pos":I
    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x7b

    if-eq v2, v4, :cond_81

    move-object/from16 v8, p2

    move-object/from16 v6, p3

    move v2, v3

    goto :goto_cf

    .line 3719
    .end local v1    # "c":C
    :cond_81
    move v1, v3

    .line 3725
    .end local v3    # "pos":I
    .local v1, "pos":I
    :cond_82
    :goto_82
    if-eqz v10, :cond_87

    const-string v2, ":]"

    goto :goto_89

    :cond_87
    const-string v2, "}"

    :goto_89
    invoke-virtual {v7, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 3726
    .local v2, "close":I
    if-gez v2, :cond_90

    .line 3728
    return-object v9

    .line 3734
    :cond_90
    const/16 v3, 0x3d

    invoke-virtual {v7, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 3736
    .local v3, "equals":I
    if-ltz v3, :cond_a7

    if-ge v3, v2, :cond_a7

    if-nez v11, :cond_a7

    .line 3738
    invoke-virtual {v7, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 3739
    .local v4, "propName":Ljava/lang/String;
    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v7, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .local v5, "valueName":Ljava/lang/String;
    goto :goto_b2

    .line 3744
    .end local v4    # "propName":Ljava/lang/String;
    .end local v5    # "valueName":Ljava/lang/String;
    :cond_a7
    invoke-virtual {v7, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 3745
    .restart local v4    # "propName":Ljava/lang/String;
    const-string v5, ""

    .line 3748
    .restart local v5    # "valueName":Ljava/lang/String;
    if-eqz v11, :cond_b2

    .line 3754
    move-object v5, v4

    .line 3755
    const-string v4, "na"

    .line 3759
    :cond_b2
    :goto_b2
    move-object/from16 v6, p3

    invoke-virtual {v0, v4, v5, v6}, Landroid/icu/text/UnicodeSet;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;

    .line 3761
    if-eqz v12, :cond_c0

    .line 3762
    invoke-virtual/range {p0 .. p0}, Landroid/icu/text/UnicodeSet;->complement()Landroid/icu/text/UnicodeSet;

    move-result-object v8

    invoke-virtual {v8}, Landroid/icu/text/UnicodeSet;->removeAllStrings()Landroid/icu/text/UnicodeSet;

    .line 3766
    :cond_c0
    if-eqz v10, :cond_c3

    goto :goto_c4

    :cond_c3
    move v14, v15

    :goto_c4
    add-int/2addr v14, v2

    move-object/from16 v8, p2

    invoke-virtual {v8, v14}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 3768
    return-object v0

    .line 3715
    .end local v3    # "equals":I
    .end local v4    # "propName":Ljava/lang/String;
    .end local v5    # "valueName":Ljava/lang/String;
    .local v1, "c":C
    .local v2, "pos":I
    :cond_cb
    move-object/from16 v8, p2

    move-object/from16 v6, p3

    .line 3717
    :goto_cf
    return-object v9
.end method

.method private greylist-max-o applyPropertyPattern(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/Appendable;Landroid/icu/text/SymbolTable;)V
    .registers 9
    .param p1, "chars"    # Landroid/icu/impl/RuleCharacterIterator;
    .param p2, "rebuiltPat"    # Ljava/lang/Appendable;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;

    .line 3783
    invoke-virtual {p1}, Landroid/icu/impl/RuleCharacterIterator;->getCurrentBuffer()Ljava/lang/String;

    move-result-object v0

    .line 3784
    .local v0, "patStr":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/icu/impl/RuleCharacterIterator;->getCurrentBufferPos()I

    move-result v1

    .line 3785
    .local v1, "start":I
    new-instance v2, Ljava/text/ParsePosition;

    invoke-direct {v2, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 3786
    .local v2, "pos":Ljava/text/ParsePosition;
    invoke-direct {p0, v0, v2, p3}, Landroid/icu/text/UnicodeSet;->applyPropertyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;

    .line 3787
    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    sub-int/2addr v3, v1

    .line 3788
    .local v3, "length":I
    if-nez v3, :cond_1c

    .line 3789
    const-string v4, "Invalid property pattern"

    invoke-static {p1, v4}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 3791
    :cond_1c
    invoke-virtual {p1, v3}, Landroid/icu/impl/RuleCharacterIterator;->jumpahead(I)V

    .line 3792
    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Landroid/icu/text/UnicodeSet;->append(Ljava/lang/Appendable;Ljava/lang/CharSequence;)V

    .line 3793
    return-void
.end method

.method private greylist-max-o checkFrozen()V
    .registers 3

    .line 4357
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_7

    .line 4360
    return-void

    .line 4358
    :cond_7
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to modify frozen object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist closeOverAddCaseMappings()V
    .registers 14

    .line 4038
    sget-object v0, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    .line 4040
    .local v0, "csp":Landroid/icu/impl/UCaseProps;
    new-instance v1, Landroid/icu/text/UnicodeSet;

    invoke-direct {v1, p0}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    .line 4042
    .local v1, "foldSet":Landroid/icu/text/UnicodeSet;
    invoke-virtual {p0, p0}, Landroid/icu/text/UnicodeSet;->maybeOnlyCaseSensitive(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v2

    .line 4045
    .local v2, "codePoints":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v2}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v3

    .line 4047
    .local v3, "n":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 4049
    .local v4, "full":Ljava/lang/StringBuilder;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_15
    const/4 v6, 0x0

    if-ge v5, v3, :cond_47

    .line 4050
    invoke-virtual {v2, v5}, Landroid/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v7

    .line 4051
    .local v7, "start":I
    invoke-virtual {v2, v5}, Landroid/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v8

    .line 4055
    .local v8, "end":I
    move v9, v7

    .local v9, "cp":I
    :goto_21
    if-gt v9, v8, :cond_44

    .line 4056
    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-virtual {v0, v9, v10, v4, v11}, Landroid/icu/impl/UCaseProps;->toFullLower(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v12

    .line 4057
    .local v12, "result":I
    invoke-static {v1, v12, v4}, Landroid/icu/text/UnicodeSet;->addCaseMapping(Landroid/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    .line 4059
    invoke-virtual {v0, v9, v10, v4, v11}, Landroid/icu/impl/UCaseProps;->toFullTitle(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v12

    .line 4060
    invoke-static {v1, v12, v4}, Landroid/icu/text/UnicodeSet;->addCaseMapping(Landroid/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    .line 4062
    invoke-virtual {v0, v9, v10, v4, v11}, Landroid/icu/impl/UCaseProps;->toFullUpper(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v10

    .line 4063
    .end local v12    # "result":I
    .local v10, "result":I
    invoke-static {v1, v10, v4}, Landroid/icu/text/UnicodeSet;->addCaseMapping(Landroid/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    .line 4065
    invoke-virtual {v0, v9, v4, v6}, Landroid/icu/impl/UCaseProps;->toFullFolding(ILjava/lang/Appendable;I)I

    move-result v10

    .line 4066
    invoke-static {v1, v10, v4}, Landroid/icu/text/UnicodeSet;->addCaseMapping(Landroid/icu/text/UnicodeSet;ILjava/lang/StringBuilder;)V

    .line 4055
    add-int/lit8 v9, v9, 0x1

    goto :goto_21

    .line 4049
    .end local v7    # "start":I
    .end local v8    # "end":I
    .end local v9    # "cp":I
    .end local v10    # "result":I
    :cond_44
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    .line 4069
    .end local v5    # "i":I
    :cond_47
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v5

    if-eqz v5, :cond_82

    .line 4070
    sget-object v5, Landroid/icu/util/ULocale;->ROOT:Landroid/icu/util/ULocale;

    .line 4071
    .local v5, "root":Landroid/icu/util/ULocale;
    invoke-static {v5}, Landroid/icu/text/BreakIterator;->getWordInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;

    move-result-object v7

    .line 4072
    .local v7, "bi":Landroid/icu/text/BreakIterator;
    iget-object v8, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v8}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_59
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_82

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 4074
    .local v9, "str":Ljava/lang/String;
    invoke-static {v5, v9}, Landroid/icu/lang/UCharacter;->toLowerCase(Landroid/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4075
    invoke-static {v5, v9, v7}, Landroid/icu/lang/UCharacter;->toTitleCase(Landroid/icu/util/ULocale;Ljava/lang/String;Landroid/icu/text/BreakIterator;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4076
    invoke-static {v5, v9}, Landroid/icu/lang/UCharacter;->toUpperCase(Landroid/icu/util/ULocale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4077
    invoke-static {v9, v6}, Landroid/icu/lang/UCharacter;->foldCase(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4078
    .end local v9    # "str":Ljava/lang/String;
    goto :goto_59

    .line 4080
    .end local v5    # "root":Landroid/icu/util/ULocale;
    .end local v7    # "bi":Landroid/icu/text/BreakIterator;
    :cond_82
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 4081
    return-void
.end method

.method private blacklist closeOverCaseInsensitive(Z)V
    .registers 11
    .param p1, "simple"    # Z

    .line 3989
    sget-object v0, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    .line 3991
    .local v0, "csp":Landroid/icu/impl/UCaseProps;
    new-instance v1, Landroid/icu/text/UnicodeSet;

    invoke-direct {v1, p0}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    .line 3997
    .local v1, "foldSet":Landroid/icu/text/UnicodeSet;
    if-nez p1, :cond_14

    invoke-virtual {v1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 3998
    iget-object v2, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2}, Ljava/util/SortedSet;->clear()V

    .line 4001
    :cond_14
    invoke-virtual {p0, p0}, Landroid/icu/text/UnicodeSet;->maybeOnlyCaseSensitive(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v2

    .line 4004
    .local v2, "codePoints":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v2}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v3

    .line 4005
    .local v3, "n":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1d
    if-ge v4, v3, :cond_3f

    .line 4006
    invoke-virtual {v2, v4}, Landroid/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v5

    .line 4007
    .local v5, "start":I
    invoke-virtual {v2, v4}, Landroid/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v6

    .line 4009
    .local v6, "end":I
    if-eqz p1, :cond_33

    .line 4010
    move v7, v5

    .local v7, "cp":I
    :goto_2a
    if-gt v7, v6, :cond_32

    .line 4011
    invoke-virtual {v0, v7, v1}, Landroid/icu/impl/UCaseProps;->addSimpleCaseClosure(ILandroid/icu/text/UnicodeSet;)V

    .line 4010
    add-int/lit8 v7, v7, 0x1

    goto :goto_2a

    .end local v7    # "cp":I
    :cond_32
    goto :goto_3c

    .line 4014
    :cond_33
    move v7, v5

    .restart local v7    # "cp":I
    :goto_34
    if-gt v7, v6, :cond_3c

    .line 4015
    invoke-virtual {v0, v7, v1}, Landroid/icu/impl/UCaseProps;->addCaseClosure(ILandroid/icu/text/UnicodeSet;)V

    .line 4014
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 4005
    .end local v5    # "start":I
    .end local v6    # "end":I
    .end local v7    # "cp":I
    :cond_3c
    :goto_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 4019
    .end local v4    # "i":I
    :cond_3f
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v4

    if-eqz v4, :cond_7f

    .line 4020
    if-eqz p1, :cond_4d

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_4e

    :cond_4d
    const/4 v4, 0x0

    .line 4021
    .local v4, "sb":Ljava/lang/StringBuilder;
    :goto_4e
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v5}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_54
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 4022
    .local v6, "s":Ljava/lang/String;
    if-eqz p1, :cond_70

    .line 4023
    invoke-static {v6, v4}, Landroid/icu/text/UnicodeSet;->scfString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;)Z

    move-result v7

    if-eqz v7, :cond_7e

    .line 4024
    invoke-virtual {v1, v6}, Landroid/icu/text/UnicodeSet;->remove(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    goto :goto_7e

    .line 4027
    :cond_70
    const/4 v7, 0x0

    invoke-static {v6, v7}, Landroid/icu/lang/UCharacter;->foldCase(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 4028
    .local v7, "str":Ljava/lang/String;
    invoke-virtual {v0, v7, v1}, Landroid/icu/impl/UCaseProps;->addStringCaseClosure(Ljava/lang/String;Landroid/icu/text/UnicodeSet;)Z

    move-result v8

    if-nez v8, :cond_7e

    .line 4029
    invoke-virtual {v1, v7}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4032
    .end local v6    # "s":Ljava/lang/String;
    .end local v7    # "str":Ljava/lang/String;
    :cond_7e
    :goto_7e
    goto :goto_54

    .line 4034
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    :cond_7f
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 4035
    return-void
.end method

.method public static greylist-max-o compare(ILjava/lang/CharSequence;)I
    .registers 3
    .param p0, "codePoint"    # I
    .param p1, "string"    # Ljava/lang/CharSequence;

    .line 4697
    invoke-static {p1, p0}, Landroid/icu/lang/CharSequences;->compare(Ljava/lang/CharSequence;I)I

    move-result v0

    neg-int v0, v0

    return v0
.end method

.method public static greylist-max-o compare(Ljava/lang/CharSequence;I)I
    .registers 3
    .param p0, "string"    # Ljava/lang/CharSequence;
    .param p1, "codePoint"    # I

    .line 4686
    invoke-static {p0, p1}, Landroid/icu/lang/CharSequences;->compare(Ljava/lang/CharSequence;I)I

    move-result v0

    return v0
.end method

.method public static greylist-max-o compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/lang/Iterable<",
            "TT;>;)I"
        }
    .end annotation

    .line 4710
    .local p0, "collection1":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    .local p1, "collection2":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/icu/text/UnicodeSet;->compare(Ljava/util/Iterator;Ljava/util/Iterator;)I

    move-result v0

    return v0
.end method

.method public static greylist-max-o compare(Ljava/util/Collection;Ljava/util/Collection;Landroid/icu/text/UnicodeSet$ComparisonStyle;)I
    .registers 8
    .param p2, "style"    # Landroid/icu/text/UnicodeSet$ComparisonStyle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/Collection<",
            "TT;>;",
            "Landroid/icu/text/UnicodeSet$ComparisonStyle;",
            ")I"
        }
    .end annotation

    .line 4746
    .local p0, "collection1":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    .local p1, "collection2":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    sget-object v0, Landroid/icu/text/UnicodeSet$ComparisonStyle;->LEXICOGRAPHIC:Landroid/icu/text/UnicodeSet$ComparisonStyle;

    if-eq p2, v0, :cond_1f

    .line 4747
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    sub-int/2addr v0, v1

    .line 4748
    .local v0, "diff":I
    if-eqz v0, :cond_1f

    .line 4749
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_15

    move v3, v2

    goto :goto_16

    :cond_15
    move v3, v1

    :goto_16
    sget-object v4, Landroid/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Landroid/icu/text/UnicodeSet$ComparisonStyle;

    if-ne p2, v4, :cond_1b

    move v1, v2

    :cond_1b
    if-ne v3, v1, :cond_1e

    const/4 v2, -0x1

    :cond_1e
    return v2

    .line 4752
    .end local v0    # "diff":I
    :cond_1f
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result v0

    return v0
.end method

.method public static greylist-max-o compare(Ljava/util/Iterator;Ljava/util/Iterator;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/util/Iterator<",
            "TT;>;",
            "Ljava/util/Iterator<",
            "TT;>;)I"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4726
    .local p0, "first":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    .local p1, "other":Ljava/util/Iterator;, "Ljava/util/Iterator<TT;>;"
    nop

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_11

    .line 4727
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, -0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0

    .line 4728
    :cond_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_19

    .line 4729
    const/4 v0, 0x1

    return v0

    .line 4731
    :cond_19
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    .line 4732
    .local v0, "item1":Ljava/lang/Comparable;, "TT;"
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    .line 4733
    .local v1, "item2":Ljava/lang/Comparable;, "TT;"
    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v2

    .line 4734
    .local v2, "result":I
    if-eqz v2, :cond_2c

    .line 4735
    return v2

    .line 4737
    .end local v0    # "item1":Ljava/lang/Comparable;, "TT;"
    .end local v1    # "item2":Ljava/lang/Comparable;, "TT;"
    .end local v2    # "result":I
    :cond_2c
    goto :goto_1
.end method

.method private greylist-max-o containsAll(Ljava/lang/String;I)Z
    .registers 8
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "i"    # I

    .line 2042
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt p2, v0, :cond_8

    .line 2043
    return v1

    .line 2045
    :cond_8
    invoke-static {p1, p2}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v0

    .line 2046
    .local v0, "cp":I
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-static {v0}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v2, p2

    invoke-direct {p0, p1, v2}, Landroid/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 2047
    return v1

    .line 2049
    :cond_1e
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2050
    .local v3, "setStr":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_48

    .line 2051
    invoke-virtual {p1, v3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, p2

    invoke-direct {p0, p1, v4}, Landroid/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_48

    .line 2052
    return v1

    .line 2054
    .end local v3    # "setStr":Ljava/lang/String;
    :cond_48
    goto :goto_24

    .line 2055
    :cond_49
    const/4 v1, 0x0

    return v1
.end method

.method private greylist-max-o ensureBufferCapacity(I)V
    .registers 4
    .param p1, "newLen"    # I

    .line 3009
    const v0, 0x110001

    if-le p1, v0, :cond_8

    .line 3010
    const p1, 0x110001

    .line 3012
    :cond_8
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    array-length v0, v0

    if-gt p1, v0, :cond_12

    return-void

    .line 3013
    :cond_12
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->nextCapacity(I)I

    move-result v0

    .line 3014
    .local v0, "newCapacity":I
    new-array v1, v0, [I

    iput-object v1, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    .line 3017
    return-void
.end method

.method private greylist-max-o ensureCapacity(I)V
    .registers 7
    .param p1, "newLen"    # I

    .line 2997
    const v0, 0x110001

    if-le p1, v0, :cond_8

    .line 2998
    const p1, 0x110001

    .line 3000
    :cond_8
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    array-length v0, v0

    if-gt p1, v0, :cond_e

    return-void

    .line 3001
    :cond_e
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->nextCapacity(I)I

    move-result v0

    .line 3002
    .local v0, "newCapacity":I
    new-array v1, v0, [I

    .line 3004
    .local v1, "temp":[I
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3005
    iput-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3006
    return-void
.end method

.method private final greylist-max-o findCodePoint(I)I
    .registers 6
    .param p1, "c"    # I

    .line 1760
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-ge p1, v0, :cond_8

    return v1

    .line 1763
    :cond_8
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1b

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v2, v1

    aget v0, v0, v2

    if-lt p1, v0, :cond_1b

    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, -0x1

    return v0

    .line 1764
    :cond_1b
    const/4 v0, 0x0

    .line 1765
    .local v0, "lo":I
    iget v1, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v1, v1, -0x1

    .line 1769
    .local v1, "hi":I
    :goto_20
    add-int v2, v0, v1

    ushr-int/lit8 v2, v2, 0x1

    .line 1770
    .local v2, "i":I
    if-ne v2, v0, :cond_27

    return v1

    .line 1771
    :cond_27
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v3, v3, v2

    if-ge p1, v3, :cond_2f

    .line 1772
    move v1, v2

    goto :goto_30

    .line 1774
    :cond_2f
    move v0, v2

    .line 1776
    .end local v2    # "i":I
    :goto_30
    goto :goto_20
.end method

.method public static whitelist test-api from(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 2
    .param p0, "s"    # Ljava/lang/CharSequence;

    .line 1489
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0}, Landroid/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0, p0}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api fromAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 2
    .param p0, "s"    # Ljava/lang/CharSequence;

    .line 1499
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0}, Landroid/icu/text/UnicodeSet;-><init>()V

    invoke-virtual {v0, p0}, Landroid/icu/text/UnicodeSet;->addAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public static greylist-max-o getDefaultXSymbolTable()Landroid/icu/text/UnicodeSet$XSymbolTable;
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4988
    sget-object v0, Landroid/icu/text/UnicodeSet;->XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;

    return-object v0
.end method

.method private static greylist-max-o getSingleCP(Ljava/lang/CharSequence;)I
    .registers 4
    .param p0, "s"    # Ljava/lang/CharSequence;

    .line 1413
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_d

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    return v0

    .line 1414
    :cond_d
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1e

    .line 1415
    invoke-static {p0, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1416
    .local v0, "cp":I
    const v1, 0xffff

    if-le v0, v1, :cond_1e

    .line 1417
    return v0

    .line 1420
    .end local v0    # "cp":I
    :cond_1e
    const/4 v0, -0x1

    return v0
.end method

.method public static greylist-max-o getSingleCodePoint(Ljava/lang/CharSequence;)I
    .registers 2
    .param p0, "s"    # Ljava/lang/CharSequence;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4802
    invoke-static {p0}, Landroid/icu/lang/CharSequences;->getSingleCodePoint(Ljava/lang/CharSequence;)I

    move-result v0

    return v0
.end method

.method private static greylist-max-o matchRest(Landroid/icu/text/Replaceable;IILjava/lang/String;)I
    .registers 10
    .param p0, "text"    # Landroid/icu/text/Replaceable;
    .param p1, "start"    # I
    .param p2, "limit"    # I
    .param p3, "s"    # Ljava/lang/String;

    .line 1038
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    .line 1039
    .local v0, "slen":I
    const/4 v1, 0x0

    if-ge p1, p2, :cond_20

    .line 1040
    sub-int v2, p2, p1

    .line 1041
    .local v2, "maxLen":I
    if-le v2, v0, :cond_c

    move v2, v0

    .line 1042
    :cond_c
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_d
    if-ge v3, v2, :cond_1f

    .line 1043
    add-int v4, p1, v3

    invoke-interface {p0, v4}, Landroid/icu/text/Replaceable;->charAt(I)C

    move-result v4

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_1c

    return v1

    .line 1042
    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .end local v3    # "i":I
    :cond_1f
    goto :goto_3c

    .line 1046
    .end local v2    # "maxLen":I
    :cond_20
    sub-int v2, p1, p2

    .line 1047
    .restart local v2    # "maxLen":I
    if-le v2, v0, :cond_25

    move v2, v0

    .line 1048
    :cond_25
    add-int/lit8 v0, v0, -0x1

    .line 1049
    const/4 v3, 0x1

    .restart local v3    # "i":I
    :goto_28
    if-ge v3, v2, :cond_3c

    .line 1050
    sub-int v4, p1, v3

    invoke-interface {p0, v4}, Landroid/icu/text/Replaceable;->charAt(I)C

    move-result v4

    sub-int v5, v0, v3

    invoke-virtual {p3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_39

    return v1

    .line 1049
    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    .line 1053
    .end local v3    # "i":I
    :cond_3c
    :goto_3c
    return v2
.end method

.method private static greylist-max-o matchesAt(Ljava/lang/CharSequence;ILjava/lang/CharSequence;)I
    .registers 10
    .param p0, "text"    # Ljava/lang/CharSequence;
    .param p1, "offsetInText"    # I
    .param p2, "substring"    # Ljava/lang/CharSequence;

    .line 1105
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1106
    .local v0, "len":I
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 1107
    .local v1, "textLength":I
    add-int v2, v1, p1

    const/4 v3, -0x1

    if-le v2, v0, :cond_e

    .line 1108
    return v3

    .line 1110
    :cond_e
    const/4 v2, 0x0

    .line 1111
    .local v2, "i":I
    move v4, p1

    .local v4, "j":I
    :goto_10
    if-ge v2, v0, :cond_22

    .line 1112
    invoke-interface {p2, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .line 1113
    .local v5, "pc":C
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 1114
    .local v6, "tc":C
    if-eq v5, v6, :cond_1d

    return v3

    .line 1111
    .end local v5    # "pc":C
    .end local v6    # "tc":C
    :cond_1d
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 1116
    .end local v4    # "j":I
    :cond_22
    return v2
.end method

.method private static final greylist-max-o max(II)I
    .registers 3
    .param p0, "a"    # I
    .param p1, "b"    # I

    .line 3254
    if-le p0, p1, :cond_4

    move v0, p0

    goto :goto_5

    :cond_4
    move v0, p1

    :goto_5
    return v0
.end method

.method private static greylist-max-o mungeCharName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "source"    # Ljava/lang/String;

    .line 3378
    invoke-static {p0}, Landroid/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3379
    const/4 v0, 0x0

    .line 3380
    .local v0, "buf":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3c

    .line 3381
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 3382
    .local v2, "ch":C
    invoke-static {v2}, Landroid/icu/impl/PatternProps;->isWhiteSpace(I)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 3383
    if-nez v0, :cond_23

    .line 3384
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v3, p0, v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_32

    .line 3385
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_32

    .line 3386
    goto :goto_39

    .line 3388
    :cond_32
    :goto_32
    const/16 v2, 0x20

    .line 3390
    :cond_34
    if-eqz v0, :cond_39

    .line 3391
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3380
    .end local v2    # "ch":C
    :cond_39
    :goto_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 3394
    .end local v1    # "i":I
    :cond_3c
    if-nez v0, :cond_40

    move-object v1, p0

    goto :goto_44

    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_44
    return-object v1
.end method

.method private blacklist nextCapacity(I)I
    .registers 4
    .param p1, "minCapacity"    # I

    .line 2983
    const/16 v0, 0x19

    if-ge p1, v0, :cond_7

    .line 2984
    add-int/lit8 v0, p1, 0x19

    return v0

    .line 2985
    :cond_7
    const/16 v0, 0x9c4

    if-gt p1, v0, :cond_e

    .line 2986
    mul-int/lit8 v0, p1, 0x5

    return v0

    .line 2988
    :cond_e
    mul-int/lit8 v0, p1, 0x2

    .line 2989
    .local v0, "newCapacity":I
    const v1, 0x110001

    if-le v0, v1, :cond_18

    .line 2990
    const v0, 0x110001

    .line 2992
    :cond_18
    return v0
.end method

.method private greylist-max-o range(II)[I
    .registers 6
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 3023
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    if-nez v0, :cond_f

    .line 3024
    add-int/lit8 v0, p2, 0x1

    const/high16 v1, 0x110000

    filled-new-array {p1, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    goto :goto_1b

    .line 3026
    :cond_f
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 3027
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    add-int/lit8 v1, p2, 0x1

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 3029
    :goto_1b
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    return-object v0
.end method

.method public static greylist-max-o resemblesPattern(Ljava/lang/String;I)Z
    .registers 4
    .param p0, "pattern"    # Ljava/lang/String;
    .param p1, "pos"    # I

    .line 594
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_10

    .line 595
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_16

    .line 596
    :cond_10
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->resemblesPropertyPattern(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 594
    :goto_19
    return v0
.end method

.method private static greylist-max-o resemblesPropertyPattern(Landroid/icu/impl/RuleCharacterIterator;I)Z
    .registers 9
    .param p0, "chars"    # Landroid/icu/impl/RuleCharacterIterator;
    .param p1, "iterOpts"    # I

    .line 3670
    const/4 v0, 0x0

    .line 3671
    .local v0, "result":Z
    and-int/lit8 p1, p1, -0x3

    .line 3672
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/icu/impl/RuleCharacterIterator;->getPos(Landroid/icu/impl/RuleCharacterIterator$Position;)Landroid/icu/impl/RuleCharacterIterator$Position;

    move-result-object v1

    .line 3673
    .local v1, "pos":Landroid/icu/impl/RuleCharacterIterator$Position;
    invoke-virtual {p0, p1}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v2

    .line 3674
    .local v2, "c":I
    const/16 v3, 0x5b

    if-eq v2, v3, :cond_14

    const/16 v4, 0x5c

    if-ne v2, v4, :cond_32

    .line 3675
    :cond_14
    and-int/lit8 v4, p1, -0x5

    invoke-virtual {p0, v4}, Landroid/icu/impl/RuleCharacterIterator;->next(I)I

    move-result v4

    .line 3676
    .local v4, "d":I
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v2, v3, :cond_24

    const/16 v3, 0x3a

    if-ne v4, v3, :cond_31

    move v5, v6

    goto :goto_31

    .line 3677
    :cond_24
    const/16 v3, 0x4e

    if-eq v4, v3, :cond_30

    const/16 v3, 0x70

    if-eq v4, v3, :cond_30

    const/16 v3, 0x50

    if-ne v4, v3, :cond_31

    :cond_30
    move v5, v6

    :cond_31
    :goto_31
    move v0, v5

    .line 3679
    .end local v4    # "d":I
    :cond_32
    invoke-virtual {p0, v1}, Landroid/icu/impl/RuleCharacterIterator;->setPos(Landroid/icu/impl/RuleCharacterIterator$Position;)V

    .line 3680
    return v0
.end method

.method private static greylist-max-o resemblesPropertyPattern(Ljava/lang/String;I)Z
    .registers 11
    .param p0, "pattern"    # Ljava/lang/String;
    .param p1, "pos"    # I

    .line 3650
    add-int/lit8 v0, p1, 0x5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_a

    .line 3651
    return v2

    .line 3655
    :cond_a
    const-string v0, "[:"

    const/4 v1, 0x2

    invoke-virtual {p0, p1, v0, v2, v1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_28

    .line 3656
    const/4 v4, 0x1

    const-string v6, "\\p"

    const/4 v7, 0x0

    const/4 v8, 0x2

    move-object v3, p0

    move v5, p1

    invoke-virtual/range {v3 .. v8}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_28

    .line 3657
    const-string v0, "\\N"

    invoke-virtual {p0, p1, v0, v2, v1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_28
    const/4 v2, 0x1

    .line 3655
    :cond_29
    return v2
.end method

.method private greylist-max-o retain([III)Landroid/icu/text/UnicodeSet;
    .registers 12
    .param p1, "other"    # [I
    .param p2, "otherLen"    # I
    .param p3, "polarity"    # I

    .line 3188
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 3189
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x0

    .local v1, "j":I
    const/4 v2, 0x0

    .line 3190
    .local v2, "k":I
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "i":I
    .local v4, "i":I
    aget v0, v3, v0

    .line 3191
    .local v0, "a":I
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "j":I
    .local v3, "j":I
    aget v1, p1, v1

    .line 3196
    .local v1, "b":I
    :goto_13
    const/high16 v5, 0x110000

    packed-switch p3, :pswitch_data_10a

    goto/16 :goto_107

    .line 3209
    :pswitch_1a
    if-ge v0, v1, :cond_2e

    .line 3210
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v5

    move v2, v6

    goto/16 :goto_107

    .line 3211
    .end local v5    # "i":I
    .end local v6    # "k":I
    .restart local v2    # "k":I
    .restart local v4    # "i":I
    :cond_2e
    if-ge v1, v0, :cond_40

    .line 3212
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v1, v5, v2

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v2

    move v2, v6

    goto/16 :goto_107

    .line 3214
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    :cond_40
    if-ne v0, v5, :cond_44

    goto/16 :goto_dc

    .line 3215
    :cond_44
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v0, v5, v2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3216
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3218
    move v3, v2

    move v4, v5

    move v2, v6

    goto/16 :goto_107

    .line 3231
    .end local v5    # "i":I
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    .restart local v4    # "i":I
    :pswitch_5d
    if-ge v1, v0, :cond_68

    .line 3232
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "j":I
    .local v5, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v5

    goto/16 :goto_107

    .line 3233
    .end local v5    # "j":I
    .restart local v3    # "j":I
    :cond_68
    if-ge v0, v1, :cond_7c

    .line 3234
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v0, v5, v2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v5

    move v2, v6

    goto/16 :goto_107

    .line 3236
    .end local v5    # "i":I
    .end local v6    # "k":I
    .restart local v2    # "k":I
    .restart local v4    # "i":I
    :cond_7c
    if-ne v0, v5, :cond_80

    goto/16 :goto_dc

    .line 3237
    :cond_80
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .local v6, "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3238
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v4

    move v4, v6

    goto/16 :goto_107

    .line 3220
    .end local v6    # "i":I
    .restart local v3    # "j":I
    .local v4, "i":I
    :pswitch_92
    if-ge v0, v1, :cond_9f

    .line 3221
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .restart local v6    # "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v6

    goto/16 :goto_107

    .line 3222
    .end local v6    # "i":I
    .restart local v4    # "i":I
    :cond_9f
    if-ge v1, v0, :cond_b0

    .line 3223
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v1, v5, v2

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v2

    move v2, v6

    goto :goto_107

    .line 3225
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    :cond_b0
    if-ne v0, v5, :cond_b3

    goto :goto_dc

    .line 3226
    :cond_b3
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .local v6, "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3227
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3229
    move v3, v4

    move v4, v6

    goto :goto_107

    .line 3198
    .end local v6    # "i":I
    .restart local v3    # "j":I
    .local v4, "i":I
    :pswitch_c4
    if-ge v0, v1, :cond_d0

    .line 3199
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .restart local v6    # "i":I
    aget v0, v5, v4

    xor-int/lit8 p3, p3, 0x1

    move v4, v6

    goto :goto_107

    .line 3200
    .end local v6    # "i":I
    .restart local v4    # "i":I
    :cond_d0
    if-ge v1, v0, :cond_da

    .line 3201
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "j":I
    .local v5, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    move v3, v5

    goto :goto_107

    .line 3203
    .end local v5    # "j":I
    .restart local v3    # "j":I
    :cond_da
    if-ne v0, v5, :cond_f0

    .line 3243
    :goto_dc
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "k":I
    .local v7, "k":I
    aput v5, v6, v2

    .line 3244
    iput v7, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 3246
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3247
    .local v2, "temp":[I
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3248
    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    .line 3249
    const/4 v5, 0x0

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 3250
    return-object p0

    .line 3204
    .end local v7    # "k":I
    .local v2, "k":I
    :cond_f0
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v0, v2, v4

    xor-int/lit8 p3, p3, 0x1

    .line 3205
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    xor-int/lit8 p3, p3, 0x2

    .line 3207
    move v3, v2

    move v4, v5

    move v2, v6

    .line 3240
    .end local v5    # "i":I
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    .restart local v4    # "i":I
    :goto_107
    goto/16 :goto_13

    nop

    :pswitch_data_10a
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_92
        :pswitch_5d
        :pswitch_1a
    .end packed-switch
.end method

.method private static final blacklist scfString(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;)Z
    .registers 8
    .param p0, "s"    # Ljava/lang/CharSequence;
    .param p1, "scf"    # Ljava/lang/StringBuilder;

    .line 3915
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 3917
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    const/4 v2, 0x0

    if-ge v1, v0, :cond_33

    .line 3918
    invoke-static {p0, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 3919
    .local v3, "c":I
    invoke-static {v3, v2}, Landroid/icu/lang/UCharacter;->foldCase(II)I

    move-result v4

    .line 3920
    .local v4, "scfChar":I
    if-eq v4, v3, :cond_2d

    .line 3922
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 3923
    invoke-virtual {p1, p0, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 3926
    :goto_18
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 3927
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v1, v5

    .line 3928
    if-ne v1, v0, :cond_24

    .line 3929
    const/4 v2, 0x1

    return v2

    .line 3931
    :cond_24
    invoke-static {p0, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 3932
    invoke-static {v3, v2}, Landroid/icu/lang/UCharacter;->foldCase(II)I

    move-result v4

    goto :goto_18

    .line 3935
    :cond_2d
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 3936
    .end local v3    # "c":I
    .end local v4    # "scfChar":I
    goto :goto_5

    .line 3937
    .end local v1    # "i":I
    :cond_33
    return v2
.end method

.method public static greylist-max-o setDefaultXSymbolTable(Landroid/icu/text/UnicodeSet$XSymbolTable;)V
    .registers 1
    .param p0, "xSymbolTable"    # Landroid/icu/text/UnicodeSet$XSymbolTable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5009
    invoke-static {}, Landroid/icu/impl/CharacterPropertiesImpl;->clear()V

    .line 5010
    sput-object p0, Landroid/icu/text/UnicodeSet;->XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;

    .line 5011
    return-void
.end method

.method private greylist-max-o spanCodePointsAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I
    .registers 11
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;
    .param p4, "outCount"    # Landroid/icu/util/OutputInt;

    .line 4267
    sget-object v0, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    if-eq p3, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 4270
    .local v0, "spanContained":Z
    :goto_7
    move v1, p2

    .line 4271
    .local v1, "next":I
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 4272
    .local v2, "length":I
    const/4 v3, 0x0

    .line 4274
    .local v3, "count":I
    :cond_d
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    .line 4275
    .local v4, "c":I
    invoke-virtual {p0, v4}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v5

    if-eq v0, v5, :cond_18

    .line 4276
    goto :goto_21

    .line 4278
    :cond_18
    add-int/lit8 v3, v3, 0x1

    .line 4279
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v1, v5

    .line 4280
    if-lt v1, v2, :cond_d

    .line 4281
    :goto_21
    if-eqz p4, :cond_25

    iput v3, p4, Landroid/icu/util/OutputInt;->value:I

    .line 4282
    :cond_25
    return v1
.end method

.method private static greylist-max-o syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V
    .registers 5
    .param p0, "chars"    # Landroid/icu/impl/RuleCharacterIterator;
    .param p1, "msg"    # Ljava/lang/String;

    .line 2922
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " at \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2923
    invoke-virtual {p0}, Landroid/icu/impl/RuleCharacterIterator;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/icu/impl/Utility;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static greylist-max-o toArray(Landroid/icu/text/UnicodeSet;)[Ljava/lang/String;
    .registers 2
    .param p0, "set"    # Landroid/icu/text/UnicodeSet;

    .line 2950
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private greylist-max-o xor([III)Landroid/icu/text/UnicodeSet;
    .registers 13
    .param p1, "other"    # [I
    .param p2, "otherLen"    # I
    .param p3, "polarity"    # I

    .line 3040
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, p2

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->ensureBufferCapacity(I)V

    .line 3041
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x0

    .local v1, "j":I
    const/4 v2, 0x0

    .line 3042
    .local v2, "k":I
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v0, 0x1

    .end local v0    # "i":I
    .local v4, "i":I
    aget v0, v3, v0

    .line 3047
    .local v0, "a":I
    const/4 v3, 0x1

    if-eq p3, v3, :cond_1b

    const/4 v3, 0x2

    if-ne p3, v3, :cond_16

    goto :goto_1b

    .line 3055
    :cond_16
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "j":I
    .local v3, "j":I
    aget v1, p1, v1

    .local v1, "b":I
    goto :goto_2b

    .line 3048
    .end local v3    # "j":I
    .local v1, "j":I
    :cond_1b
    :goto_1b
    const/4 v3, 0x0

    .line 3049
    .local v3, "b":I
    aget v5, p1, v1

    if-nez v5, :cond_28

    .line 3050
    add-int/lit8 v1, v1, 0x1

    .line 3051
    aget v3, p1, v1

    move v8, v3

    move v3, v1

    move v1, v8

    goto :goto_2b

    .line 3049
    :cond_28
    move v8, v3

    move v3, v1

    move v1, v8

    .line 3060
    .local v1, "b":I
    .local v3, "j":I
    :goto_2b
    if-ge v0, v1, :cond_3c

    .line 3061
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .local v6, "k":I
    aput v0, v5, v2

    .line 3062
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    aget v0, v2, v4

    move v4, v5

    move v2, v6

    goto :goto_2b

    .line 3063
    .end local v5    # "i":I
    .end local v6    # "k":I
    .restart local v2    # "k":I
    .restart local v4    # "i":I
    :cond_3c
    if-ge v1, v0, :cond_4b

    .line 3064
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v6, v2, 0x1

    .end local v2    # "k":I
    .restart local v6    # "k":I
    aput v1, v5, v2

    .line 3065
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "j":I
    .local v2, "j":I
    aget v1, p1, v3

    move v3, v2

    move v2, v6

    goto :goto_2b

    .line 3066
    .end local v6    # "k":I
    .local v2, "k":I
    .restart local v3    # "j":I
    :cond_4b
    const/high16 v5, 0x110000

    if-eq v0, v5, :cond_5c

    .line 3068
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v6, v4, 0x1

    .end local v4    # "i":I
    .local v6, "i":I
    aget v0, v5, v4

    .line 3069
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "j":I
    .local v4, "j":I
    aget v1, p1, v3

    move v3, v4

    move v4, v6

    goto :goto_2b

    .line 3071
    .end local v6    # "i":I
    .restart local v3    # "j":I
    .local v4, "i":I
    :cond_5c
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "k":I
    .local v7, "k":I
    aput v5, v6, v2

    .line 3072
    iput v7, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 3073
    nop

    .line 3077
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3078
    .local v2, "temp":[I
    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 3079
    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    .line 3080
    const/4 v5, 0x0

    iput-object v5, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 3081
    return-object p0
.end method


# virtual methods
.method public whitelist test-api _generatePattern(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;
    .registers 4
    .param p1, "result"    # Ljava/lang/StringBuffer;
    .param p2, "escapeUnprintable"    # Z

    .line 771
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/icu/text/UnicodeSet;->_generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api _generatePattern(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;
    .registers 5
    .param p1, "result"    # Ljava/lang/StringBuffer;
    .param p2, "escapeUnprintable"    # Z
    .param p3, "includeStrings"    # Z

    .line 785
    invoke-direct {p0, p1, p2, p3}, Landroid/icu/text/UnicodeSet;->appendNewPattern(Ljava/lang/Appendable;ZZ)Ljava/lang/Appendable;

    move-result-object v0

    check-cast v0, Ljava/lang/StringBuffer;

    return-object v0
.end method

.method public final whitelist test-api add(I)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "c"    # I

    .line 1281
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1282
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->add_unchecked(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api add(II)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1194
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1195
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1383
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1384
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1385
    .local v0, "cp":I
    if-gez v0, :cond_1c

    .line 1386
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1387
    .local v1, "str":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    .line 1388
    invoke-direct {p0, v1}, Landroid/icu/text/UnicodeSet;->addString(Ljava/lang/CharSequence;)V

    .line 1389
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1391
    .end local v1    # "str":Ljava/lang/String;
    :cond_1b
    goto :goto_1f

    .line 1392
    :cond_1c
    invoke-direct {p0, v0, v0}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 1394
    :goto_1f
    return-object p0
.end method

.method public whitelist test-api add(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Landroid/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 2960
    .local p1, "source":Ljava/lang/Iterable;, "Ljava/lang/Iterable<*>;"
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->addAll(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api addAll(II)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1205
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1206
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api addAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "c"    # Landroid/icu/text/UnicodeSet;

    .line 2233
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2234
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->add([III)Landroid/icu/text/UnicodeSet;

    .line 2235
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 2236
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    sget-object v1, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    if-ne v0, v1, :cond_21

    .line 2237
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/SortedSet;)V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    goto :goto_28

    .line 2239
    :cond_21
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0, v1}, Ljava/util/SortedSet;->addAll(Ljava/util/Collection;)Z

    .line 2242
    :cond_28
    :goto_28
    return-object p0
.end method

.method public final whitelist test-api addAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1430
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1432
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 1433
    invoke-static {p1, v0}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1434
    .local v1, "cp":I
    invoke-direct {p0, v1, v1}, Landroid/icu/text/UnicodeSet;->add_unchecked(II)Landroid/icu/text/UnicodeSet;

    .line 1432
    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_4

    .line 1436
    .end local v0    # "i":I
    .end local v1    # "cp":I
    :cond_17
    return-object p0
.end method

.method public whitelist test-api addAll(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Landroid/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 2970
    .local p1, "source":Ljava/lang/Iterable;, "Ljava/lang/Iterable<*>;"
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2971
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 2972
    .local v1, "o":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 2973
    .end local v1    # "o":Ljava/lang/Object;
    goto :goto_7

    .line 2974
    :cond_19
    return-object p0
.end method

.method public varargs whitelist test-api addAll([Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">([TT;)",
            "Landroid/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 4579
    .local p1, "collection":[Ljava/lang/CharSequence;, "[TT;"
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 4580
    array-length v0, p1

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_f

    aget-object v2, p1, v1

    .line 4581
    .local v2, "str":Ljava/lang/CharSequence;, "TT;"
    invoke-virtual {p0, v2}, Landroid/icu/text/UnicodeSet;->add(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4580
    .end local v2    # "str":Ljava/lang/CharSequence;, "TT;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 4583
    :cond_f
    return-object p0
.end method

.method public whitelist test-api addAllTo(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;>(TT;)TT;"
        }
    .end annotation

    .line 2932
    .local p1, "target":Ljava/util/Collection;, "TT;"
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o addAllTo([Ljava/lang/String;)[Ljava/lang/String;
    .registers 3
    .param p1, "target"    # [Ljava/lang/String;

    .line 2942
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->addAllTo(Ljava/lang/Iterable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public greylist-max-o addBridges(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 6
    .param p1, "dontCare"    # Landroid/icu/text/UnicodeSet;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4817
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0, p0}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->complement()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->removeAllStrings()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 4818
    .local v0, "notInInput":Landroid/icu/text/UnicodeSet;
    new-instance v1, Landroid/icu/text/UnicodeSetIterator;

    invoke-direct {v1, v0}, Landroid/icu/text/UnicodeSetIterator;-><init>(Landroid/icu/text/UnicodeSet;)V

    .local v1, "it":Landroid/icu/text/UnicodeSetIterator;
    :cond_12
    :goto_12
    invoke-virtual {v1}, Landroid/icu/text/UnicodeSetIterator;->nextRange()Z

    move-result v2

    if-eqz v2, :cond_35

    .line 4819
    iget v2, v1, Landroid/icu/text/UnicodeSetIterator;->codepoint:I

    if-eqz v2, :cond_12

    iget v2, v1, Landroid/icu/text/UnicodeSetIterator;->codepointEnd:I

    const v3, 0x10ffff

    if-eq v2, v3, :cond_12

    iget v2, v1, Landroid/icu/text/UnicodeSetIterator;->codepoint:I

    iget v3, v1, Landroid/icu/text/UnicodeSetIterator;->codepointEnd:I

    .line 4820
    invoke-virtual {p1, v2, v3}, Landroid/icu/text/UnicodeSet;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 4821
    iget v2, v1, Landroid/icu/text/UnicodeSetIterator;->codepoint:I

    iget v3, v1, Landroid/icu/text/UnicodeSetIterator;->codepointEnd:I

    invoke-virtual {p0, v2, v3}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    goto :goto_12

    .line 4824
    .end local v1    # "it":Landroid/icu/text/UnicodeSetIterator;
    :cond_35
    return-object p0
.end method

.method public whitelist test-api addMatchSetTo(Landroid/icu/text/UnicodeSet;)V
    .registers 2
    .param p1, "toUnionTo"    # Landroid/icu/text/UnicodeSet;

    .line 1127
    invoke-virtual {p1, p0}, Landroid/icu/text/UnicodeSet;->addAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 1128
    return-void
.end method

.method public whitelist test-api applyIntPropertyValue(II)Landroid/icu/text/UnicodeSet;
    .registers 6
    .param p1, "prop"    # I
    .param p2, "value"    # I

    .line 3424
    const/16 v0, 0x2000

    if-ne p1, v0, :cond_11

    .line 3425
    invoke-static {p1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 3426
    .local v0, "inclusions":Landroid/icu/text/UnicodeSet;
    new-instance v1, Landroid/icu/text/UnicodeSet$GeneralCategoryMaskFilter;

    invoke-direct {v1, p2}, Landroid/icu/text/UnicodeSet$GeneralCategoryMaskFilter;-><init>(I)V

    invoke-direct {p0, v1, v0}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3427
    .end local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    goto :goto_69

    :cond_11
    const/16 v0, 0x7000

    if-ne p1, v0, :cond_22

    .line 3428
    invoke-static {p1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 3429
    .restart local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    new-instance v1, Landroid/icu/text/UnicodeSet$ScriptExtensionsFilter;

    invoke-direct {v1, p2}, Landroid/icu/text/UnicodeSet$ScriptExtensionsFilter;-><init>(I)V

    invoke-direct {p0, v1, v0}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3430
    .end local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    goto :goto_69

    :cond_22
    const/16 v0, 0x7001

    if-ne p1, v0, :cond_33

    .line 3431
    invoke-static {p1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 3432
    .restart local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    new-instance v1, Landroid/icu/text/UnicodeSet$IdentifierTypeFilter;

    invoke-direct {v1, p2}, Landroid/icu/text/UnicodeSet$IdentifierTypeFilter;-><init>(I)V

    invoke-direct {p0, v1, v0}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3433
    .end local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    goto :goto_69

    :cond_33
    if-ltz p1, :cond_54

    const/16 v0, 0x4b

    if-ge p1, v0, :cond_54

    .line 3434
    if-eqz p2, :cond_43

    const/4 v0, 0x1

    if-ne p2, v0, :cond_3f

    goto :goto_43

    .line 3440
    :cond_3f
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    goto :goto_69

    .line 3435
    :cond_43
    :goto_43
    invoke-static {p1}, Landroid/icu/lang/CharacterProperties;->getBinaryPropertySet(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 3436
    if-nez p2, :cond_69

    .line 3437
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->complement()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->removeAllStrings()Landroid/icu/text/UnicodeSet;

    goto :goto_69

    .line 3442
    :cond_54
    const/16 v0, 0x1000

    if-gt v0, p1, :cond_6a

    const/16 v0, 0x101a

    if-ge p1, v0, :cond_6a

    .line 3443
    invoke-static {p1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 3444
    .restart local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    new-instance v1, Landroid/icu/text/UnicodeSet$IntPropertyFilter;

    invoke-direct {v1, p1, p2}, Landroid/icu/text/UnicodeSet$IntPropertyFilter;-><init>(II)V

    invoke-direct {p0, v1, v0}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3445
    .end local v0    # "inclusions":Landroid/icu/text/UnicodeSet;
    nop

    .line 3448
    :cond_69
    :goto_69
    return-object p0

    .line 3446
    :cond_6a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported property "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api applyPattern(Ljava/lang/String;)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;

    .line 553
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 554
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v0, v1}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api applyPattern(Ljava/lang/String;I)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "options"    # I

    .line 584
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 585
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;
    .registers 13
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "pos"    # Ljava/text/ParsePosition;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;
    .param p4, "options"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2465
    const/4 v0, 0x0

    if-nez p2, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    .line 2466
    .local v1, "parsePositionWasNull":Z
    :goto_6
    if-eqz v1, :cond_e

    .line 2467
    new-instance v2, Ljava/text/ParsePosition;

    invoke-direct {v2, v0}, Ljava/text/ParsePosition;-><init>(I)V

    move-object p2, v2

    .line 2470
    :cond_e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 2471
    .local v5, "rebuiltPat":Ljava/lang/StringBuilder;
    new-instance v0, Landroid/icu/impl/RuleCharacterIterator;

    invoke-direct {v0, p1, p3, p2}, Landroid/icu/impl/RuleCharacterIterator;-><init>(Ljava/lang/String;Landroid/icu/text/SymbolTable;Ljava/text/ParsePosition;)V

    .line 2473
    .local v0, "chars":Landroid/icu/impl/RuleCharacterIterator;
    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v0

    move-object v4, p3

    move v6, p4

    invoke-direct/range {v2 .. v7}, Landroid/icu/text/UnicodeSet;->applyPattern(Landroid/icu/impl/RuleCharacterIterator;Landroid/icu/text/SymbolTable;Ljava/lang/Appendable;II)V

    .line 2474
    invoke-virtual {v0}, Landroid/icu/impl/RuleCharacterIterator;->inVariable()Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 2475
    const-string v2, "Extra chars in variable value"

    invoke-static {v0, v2}, Landroid/icu/text/UnicodeSet;->syntaxError(Landroid/icu/impl/RuleCharacterIterator;Ljava/lang/String;)V

    .line 2477
    :cond_2b
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 2478
    if-eqz v1, :cond_69

    .line 2479
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    .line 2482
    .local v2, "i":I
    and-int/lit8 v3, p4, 0x1

    if-eqz v3, :cond_3f

    .line 2483
    invoke-static {p1, v2}, Landroid/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 2486
    :cond_3f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_46

    goto :goto_69

    .line 2487
    :cond_46
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Parse of \""

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\" failed at "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2491
    .end local v2    # "i":I
    :cond_69
    :goto_69
    return-object p0
.end method

.method public whitelist test-api applyPattern(Ljava/lang/String;Z)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "pattern"    # Ljava/lang/String;
    .param p2, "ignoreWhitespace"    # Z

    .line 567
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 568
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Landroid/icu/text/UnicodeSet;->applyPattern(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "propertyAlias"    # Ljava/lang/String;
    .param p2, "valueAlias"    # Ljava/lang/String;

    .line 3479
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/icu/text/UnicodeSet;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;
    .registers 11
    .param p1, "propertyAlias"    # Ljava/lang/String;
    .param p2, "valueAlias"    # Ljava/lang/String;
    .param p3, "symbols"    # Landroid/icu/text/SymbolTable;

    .line 3494
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 3497
    const/4 v0, 0x0

    .line 3499
    .local v0, "invert":Z
    if-eqz p3, :cond_14

    instance-of v1, p3, Landroid/icu/text/UnicodeSet$XSymbolTable;

    if-eqz v1, :cond_14

    move-object v1, p3

    check-cast v1, Landroid/icu/text/UnicodeSet$XSymbolTable;

    .line 3501
    invoke-virtual {v1, p1, p2, p0}, Landroid/icu/text/UnicodeSet$XSymbolTable;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/UnicodeSet;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 3502
    return-object p0

    .line 3505
    :cond_14
    sget-object v1, Landroid/icu/text/UnicodeSet;->XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;

    if-eqz v1, :cond_21

    .line 3506
    sget-object v1, Landroid/icu/text/UnicodeSet;->XSYMBOL_TABLE:Landroid/icu/text/UnicodeSet$XSymbolTable;

    invoke-virtual {v1, p1, p2, p0}, Landroid/icu/text/UnicodeSet$XSymbolTable;->applyPropertyAlias(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/UnicodeSet;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 3507
    return-object p0

    .line 3511
    :cond_21
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x4b

    const/4 v3, -0x1

    if-lez v1, :cond_d3

    .line 3512
    invoke-static {p1}, Landroid/icu/lang/UCharacter;->getPropertyEnum(Ljava/lang/CharSequence;)I

    move-result v1

    .line 3515
    .local v1, "p":I
    const/16 v4, 0x1005

    if-ne v1, v4, :cond_34

    .line 3516
    const/16 v1, 0x2000

    .line 3519
    :cond_34
    if-ltz v1, :cond_38

    if-lt v1, v2, :cond_48

    :cond_38
    const/16 v2, 0x1000

    if-lt v1, v2, :cond_40

    const/16 v2, 0x101a

    if-lt v1, v2, :cond_48

    :cond_40
    const/16 v2, 0x2000

    if-lt v1, v2, :cond_6f

    const/16 v2, 0x2001

    if-ge v1, v2, :cond_6f

    .line 3523
    :cond_48
    :try_start_48
    invoke-static {v1, p2}, Landroid/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v2
    :try_end_4c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_48 .. :try_end_4c} :catch_4e

    .line 3535
    .local v2, "v":I
    goto/16 :goto_152

    .line 3524
    .end local v2    # "v":I
    :catch_4e
    move-exception v2

    .line 3526
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    const/16 v3, 0x1002

    if-eq v1, v3, :cond_5d

    const/16 v3, 0x1010

    if-eq v1, v3, :cond_5d

    const/16 v3, 0x1011

    if-ne v1, v3, :cond_5c

    goto :goto_5d

    .line 3533
    :cond_5c
    throw v2

    .line 3529
    :cond_5d
    :goto_5d
    invoke-static {p2}, Landroid/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 3531
    .local v3, "v":I
    if-ltz v3, :cond_6e

    const/16 v4, 0xff

    if-gt v3, v4, :cond_6e

    .line 3535
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    move v2, v3

    goto/16 :goto_152

    .line 3531
    .restart local v2    # "e":Ljava/lang/IllegalArgumentException;
    :cond_6e
    throw v2

    .line 3539
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    .end local v3    # "v":I
    :cond_6f
    sparse-switch v1, :sswitch_data_160

    .line 3585
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unsupported property"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3579
    :sswitch_7a
    invoke-static {v1, p2}, Landroid/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v2

    .line 3581
    .local v2, "v":I
    goto/16 :goto_152

    .line 3575
    .end local v2    # "v":I
    :sswitch_80
    const/16 v2, 0x100a

    invoke-static {v2, p2}, Landroid/icu/lang/UCharacter;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v2

    .line 3577
    .restart local v2    # "v":I
    goto/16 :goto_152

    .line 3563
    .end local v2    # "v":I
    :sswitch_88
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unicode_1_Name (na1) not supported"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3552
    :sswitch_90
    invoke-static {p2}, Landroid/icu/text/UnicodeSet;->mungeCharName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3553
    .local v2, "buf":Ljava/lang/String;
    invoke-static {v2}, Landroid/icu/lang/UCharacter;->getCharFromExtendedName(Ljava/lang/String;)I

    move-result v4

    .line 3554
    .local v4, "ch":I
    if-eq v4, v3, :cond_a1

    .line 3557
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 3558
    invoke-direct {p0, v4}, Landroid/icu/text/UnicodeSet;->add_unchecked(I)Landroid/icu/text/UnicodeSet;

    .line 3559
    return-object p0

    .line 3555
    :cond_a1
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v5, "Invalid character name"

    invoke-direct {v3, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 3569
    .end local v2    # "buf":Ljava/lang/String;
    .end local v4    # "ch":I
    :sswitch_a9
    invoke-static {p2}, Landroid/icu/text/UnicodeSet;->mungeCharName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/icu/util/VersionInfo;->getInstance(Ljava/lang/String;)Landroid/icu/util/VersionInfo;

    move-result-object v2

    .line 3570
    .local v2, "version":Landroid/icu/util/VersionInfo;
    new-instance v3, Landroid/icu/text/UnicodeSet$VersionFilter;

    invoke-direct {v3, v2}, Landroid/icu/text/UnicodeSet$VersionFilter;-><init>(Landroid/icu/util/VersionInfo;)V

    .line 3571
    invoke-static {v1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v4

    .line 3570
    invoke-direct {p0, v3, v4}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3572
    return-object p0

    .line 3542
    .end local v2    # "version":Landroid/icu/util/VersionInfo;
    :sswitch_be
    invoke-static {p2}, Landroid/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 3543
    .local v2, "value":D
    new-instance v4, Landroid/icu/text/UnicodeSet$NumericValueFilter;

    invoke-direct {v4, v2, v3}, Landroid/icu/text/UnicodeSet$NumericValueFilter;-><init>(D)V

    .line 3544
    invoke-static {v1}, Landroid/icu/impl/CharacterPropertiesImpl;->getInclusionsForProperty(I)Landroid/icu/text/UnicodeSet;

    move-result-object v5

    .line 3543
    invoke-direct {p0, v4, v5}, Landroid/icu/text/UnicodeSet;->applyFilter(Landroid/icu/text/UnicodeSet$Filter;Landroid/icu/text/UnicodeSet;)V

    .line 3545
    return-object p0

    .line 3594
    .end local v1    # "p":I
    .end local v2    # "value":D
    :cond_d3
    sget-object v1, Landroid/icu/impl/UPropertyAliases;->INSTANCE:Landroid/icu/impl/UPropertyAliases;

    .line 3595
    .local v1, "pnames":Landroid/icu/impl/UPropertyAliases;
    const/16 v4, 0x2000

    .line 3596
    .local v4, "p":I
    invoke-virtual {v1, v4, p1}, Landroid/icu/impl/UPropertyAliases;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v5

    .line 3597
    .local v5, "v":I
    if-ne v5, v3, :cond_150

    .line 3598
    const/16 v4, 0x100a

    .line 3599
    invoke-virtual {v1, v4, p1}, Landroid/icu/impl/UPropertyAliases;->getPropertyValueEnum(ILjava/lang/CharSequence;)I

    move-result v5

    .line 3600
    if-ne v5, v3, :cond_14d

    .line 3601
    invoke-virtual {v1, p1}, Landroid/icu/impl/UPropertyAliases;->getPropertyEnum(Ljava/lang/CharSequence;)I

    move-result v4

    .line 3602
    if-ne v4, v3, :cond_ec

    .line 3603
    const/4 v4, -0x1

    .line 3605
    :cond_ec
    if-ltz v4, :cond_f3

    if-ge v4, v2, :cond_f3

    .line 3606
    const/4 v2, 0x1

    move v1, v4

    .end local v5    # "v":I
    .local v2, "v":I
    goto :goto_152

    .line 3607
    .end local v2    # "v":I
    .restart local v5    # "v":I
    :cond_f3
    if-ne v4, v3, :cond_145

    .line 3608
    const-string v2, "ANY"

    invoke-static {v2, p1}, Landroid/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_105

    .line 3609
    const v2, 0x10ffff

    invoke-virtual {p0, v3, v2}, Landroid/icu/text/UnicodeSet;->set(II)Landroid/icu/text/UnicodeSet;

    .line 3610
    return-object p0

    .line 3611
    :cond_105
    const-string v2, "ASCII"

    invoke-static {v2, p1}, Landroid/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_113

    .line 3612
    const/16 v2, 0x7f

    invoke-virtual {p0, v3, v2}, Landroid/icu/text/UnicodeSet;->set(II)Landroid/icu/text/UnicodeSet;

    .line 3613
    return-object p0

    .line 3614
    :cond_113
    const-string v2, "Assigned"

    invoke-static {v2, p1}, Landroid/icu/impl/UPropertyAliases;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_122

    .line 3616
    const/16 v2, 0x2000

    .line 3617
    .end local v4    # "p":I
    .local v2, "p":I
    const/4 v3, 0x1

    .line 3618
    .end local v5    # "v":I
    .restart local v3    # "v":I
    const/4 v0, 0x1

    move v1, v2

    move v2, v3

    goto :goto_152

    .line 3621
    .end local v2    # "p":I
    .end local v3    # "v":I
    .restart local v4    # "p":I
    .restart local v5    # "v":I
    :cond_122
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid property alias: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3626
    :cond_145
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Missing property value"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3600
    :cond_14d
    move v1, v4

    move v2, v5

    goto :goto_152

    .line 3597
    :cond_150
    move v1, v4

    move v2, v5

    .line 3632
    .end local v4    # "p":I
    .end local v5    # "v":I
    .local v1, "p":I
    .local v2, "v":I
    :goto_152
    invoke-virtual {p0, v1, v2}, Landroid/icu/text/UnicodeSet;->applyIntPropertyValue(II)Landroid/icu/text/UnicodeSet;

    .line 3633
    if-eqz v0, :cond_15e

    .line 3634
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->complement()Landroid/icu/text/UnicodeSet;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/text/UnicodeSet;->removeAllStrings()Landroid/icu/text/UnicodeSet;

    .line 3637
    :cond_15e
    return-object p0

    nop

    :sswitch_data_160
    .sparse-switch
        0x3000 -> :sswitch_be
        0x4000 -> :sswitch_a9
        0x4005 -> :sswitch_90
        0x400b -> :sswitch_88
        0x7000 -> :sswitch_80
        0x7001 -> :sswitch_7a
    .end sparse-switch
.end method

.method public whitelist test-api charAt(I)I
    .registers 7
    .param p1, "index"    # I

    .line 1165
    if-ltz p1, :cond_1e

    .line 1169
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    and-int/lit8 v0, v0, -0x2

    .line 1170
    .local v0, "len2":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_1e

    .line 1171
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v1, 0x1

    .end local v1    # "i":I
    .local v3, "i":I
    aget v1, v2, v1

    .line 1172
    .local v1, "start":I
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .local v4, "i":I
    aget v2, v2, v3

    sub-int/2addr v2, v1

    .line 1173
    .local v2, "count":I
    if-ge p1, v2, :cond_1b

    .line 1174
    add-int v3, v1, p1

    return v3

    .line 1176
    :cond_1b
    sub-int/2addr p1, v2

    .line 1177
    .end local v1    # "start":I
    .end local v2    # "count":I
    move v1, v4

    goto :goto_7

    .line 1179
    .end local v0    # "len2":I
    .end local v4    # "i":I
    :cond_1e
    const/4 v0, -0x1

    return v0
.end method

.method public whitelist test-api clear()Landroid/icu/text/UnicodeSet;
    .registers 4

    .line 2311
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2312
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    const/high16 v2, 0x110000

    aput v2, v0, v1

    .line 2313
    const/4 v0, 0x1

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 2314
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 2315
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2316
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->clear()V

    .line 2318
    :cond_1b
    return-object p0
.end method

.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 2

    .line 506
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 507
    return-object p0

    .line 509
    :cond_7
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0, p0}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    return-object v0
.end method

.method public whitelist test-api cloneAsThawed()Landroid/icu/text/UnicodeSet;
    .registers 2

    .line 4350
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0, p0}, Landroid/icu/text/UnicodeSet;-><init>(Landroid/icu/text/UnicodeSet;)V

    .line 4351
    .local v0, "result":Landroid/icu/text/UnicodeSet;
    nop

    .line 4352
    return-object v0
.end method

.method public bridge synthetic whitelist test-api cloneAsThawed()Ljava/lang/Object;
    .registers 2

    .line 296
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->cloneAsThawed()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api closeOver(I)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "attribute"    # I

    .line 3968
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 3969
    and-int/lit8 v0, p1, 0x6

    packed-switch v0, :pswitch_data_1a

    :pswitch_8
    goto :goto_18

    .line 3979
    :pswitch_9
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->closeOverCaseInsensitive(Z)V

    .line 3980
    goto :goto_18

    .line 3976
    :pswitch_e
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->closeOverAddCaseMappings()V

    .line 3977
    goto :goto_18

    .line 3973
    :pswitch_12
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->closeOverCaseInsensitive(Z)V

    .line 3974
    goto :goto_18

    .line 3971
    :pswitch_17
    nop

    .line 3985
    :goto_18
    return-object p0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_8
        :pswitch_12
        :pswitch_8
        :pswitch_e
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method public whitelist test-api compact()Landroid/icu/text/UnicodeSet;
    .registers 3

    .line 2360
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2361
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/lit8 v0, v0, 0x7

    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    array-length v1, v1

    if-ge v0, v1, :cond_16

    .line 2363
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p0, Landroid/icu/text/UnicodeSet;->len:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 2365
    :cond_16
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->rangeList:[I

    .line 2366
    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->buffer:[I

    .line 2367
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    sget-object v1, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    if-eq v0, v1, :cond_2d

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 2368
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 2370
    :cond_2d
    return-object p0
.end method

.method public whitelist test-api compareTo(Landroid/icu/text/UnicodeSet;)I
    .registers 3
    .param p1, "o"    # Landroid/icu/text/UnicodeSet;

    .line 4632
    sget-object v0, Landroid/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Landroid/icu/text/UnicodeSet$ComparisonStyle;

    invoke-virtual {p0, p1, v0}, Landroid/icu/text/UnicodeSet;->compareTo(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet$ComparisonStyle;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api compareTo(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet$ComparisonStyle;)I
    .registers 10
    .param p1, "o"    # Landroid/icu/text/UnicodeSet;
    .param p2, "style"    # Landroid/icu/text/UnicodeSet$ComparisonStyle;

    .line 4639
    sget-object v0, Landroid/icu/text/UnicodeSet$ComparisonStyle;->LEXICOGRAPHIC:Landroid/icu/text/UnicodeSet$ComparisonStyle;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p2, v0, :cond_21

    .line 4640
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->size()I

    move-result v0

    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->size()I

    move-result v4

    sub-int/2addr v0, v4

    .line 4641
    .local v0, "diff":I
    if-eqz v0, :cond_21

    .line 4642
    if-gez v0, :cond_16

    move v4, v3

    goto :goto_17

    :cond_16
    move v4, v2

    :goto_17
    sget-object v5, Landroid/icu/text/UnicodeSet$ComparisonStyle;->SHORTER_FIRST:Landroid/icu/text/UnicodeSet$ComparisonStyle;

    if-ne p2, v5, :cond_1c

    move v2, v3

    :cond_1c
    if-ne v4, v2, :cond_1f

    goto :goto_20

    :cond_1f
    move v1, v3

    :goto_20
    return v1

    .line 4646
    .end local v0    # "diff":I
    :cond_21
    const/4 v0, 0x0

    .line 4647
    .local v0, "i":I
    :goto_22
    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v4, v4, v0

    iget-object v5, p1, Landroid/icu/text/UnicodeSet;->list:[I

    aget v5, v5, v0

    sub-int/2addr v4, v5

    move v5, v4

    .local v5, "result":I
    const/high16 v6, 0x110000

    if-eqz v4, :cond_7c

    .line 4649
    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v4, v4, v0

    if-ne v4, v6, :cond_4e

    .line 4650
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-nez v1, :cond_3d

    return v3

    .line 4651
    :cond_3d
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v1}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 4652
    .local v1, "item":Ljava/lang/String;
    iget-object v2, p1, Landroid/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v0

    invoke-static {v1, v2}, Landroid/icu/text/UnicodeSet;->compare(Ljava/lang/CharSequence;I)I

    move-result v2

    return v2

    .line 4654
    .end local v1    # "item":Ljava/lang/String;
    :cond_4e
    iget-object v4, p1, Landroid/icu/text/UnicodeSet;->list:[I

    aget v4, v4, v0

    if-ne v4, v6, :cond_74

    .line 4655
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v4

    if-nez v4, :cond_5b

    return v1

    .line 4656
    :cond_5b
    iget-object v4, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v4}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 4657
    .local v4, "item":Ljava/lang/String;
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v6, v6, v0

    invoke-static {v4, v6}, Landroid/icu/text/UnicodeSet;->compare(Ljava/lang/CharSequence;I)I

    move-result v6

    .line 4658
    .local v6, "compareResult":I
    if-lez v6, :cond_6e

    goto :goto_73

    :cond_6e
    if-gez v6, :cond_72

    move v1, v3

    goto :goto_73

    :cond_72
    move v1, v2

    :goto_73
    return v1

    .line 4661
    .end local v4    # "item":Ljava/lang/String;
    .end local v6    # "compareResult":I
    :cond_74
    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_7a

    move v1, v5

    goto :goto_7b

    :cond_7a
    neg-int v1, v5

    :goto_7b
    return v1

    .line 4663
    :cond_7c
    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v4, v4, v0

    if-ne v4, v6, :cond_8c

    .line 4664
    nop

    .line 4667
    .end local v0    # "i":I
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-static {v0, v1}, Landroid/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result v0

    return v0

    .line 4646
    .restart local v0    # "i":I
    :cond_8c
    add-int/lit8 v0, v0, 0x1

    goto :goto_22
.end method

.method public whitelist test-api compareTo(Ljava/lang/Iterable;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 4673
    .local p1, "other":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    invoke-static {p0, p1}, Landroid/icu/text/UnicodeSet;->compare(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic whitelist test-api compareTo(Ljava/lang/Object;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 296
    check-cast p1, Landroid/icu/text/UnicodeSet;

    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->compareTo(Landroid/icu/text/UnicodeSet;)I

    move-result p1

    return p1
.end method

.method public whitelist test-api complement()Landroid/icu/text/UnicodeSet;
    .registers 6

    .line 1668
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1669
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-nez v0, :cond_1b

    .line 1670
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v4, v2

    invoke-static {v0, v2, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1671
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v0, v2

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    goto :goto_33

    .line 1673
    :cond_1b
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, v2

    invoke-direct {p0, v0}, Landroid/icu/text/UnicodeSet;->ensureCapacity(I)V

    .line 1674
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    invoke-static {v0, v1, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1675
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aput v1, v0, v1

    .line 1676
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    add-int/2addr v0, v2

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 1678
    :goto_33
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1679
    return-object p0
.end method

.method public final whitelist test-api complement(I)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "c"    # I

    .line 1655
    invoke-virtual {p0, p1, p1}, Landroid/icu/text/UnicodeSet;->complement(II)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api complement(II)Landroid/icu/text/UnicodeSet;
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1635
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1636
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_3c

    const v2, 0x10ffff

    if-gt p1, v2, :cond_3c

    .line 1639
    if-ltz p2, :cond_20

    if-gt p2, v2, :cond_20

    .line 1642
    if-gt p1, p2, :cond_1c

    .line 1643
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->range(II)[I

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->xor([III)Landroid/icu/text/UnicodeSet;

    .line 1645
    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1646
    return-object p0

    .line 1640
    :cond_20
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1637
    :cond_3c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final whitelist test-api complement(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1691
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1692
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1693
    .local v0, "cp":I
    if-gez v0, :cond_22

    .line 1694
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1695
    .local v1, "s2":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 1696
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 1698
    :cond_1b
    invoke-direct {p0, v1}, Landroid/icu/text/UnicodeSet;->addString(Ljava/lang/CharSequence;)V

    .line 1700
    :goto_1e
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1701
    .end local v1    # "s2":Ljava/lang/String;
    goto :goto_25

    .line 1702
    :cond_22
    invoke-virtual {p0, v0, v0}, Landroid/icu/text/UnicodeSet;->complement(II)Landroid/icu/text/UnicodeSet;

    .line 1704
    :goto_25
    return-object p0
.end method

.method public whitelist test-api complementAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "c"    # Landroid/icu/text/UnicodeSet;

    .line 2294
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2295
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->xor([III)Landroid/icu/text/UnicodeSet;

    .line 2296
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 2297
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    sget-object v1, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    if-ne v0, v1, :cond_21

    .line 2298
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/SortedSet;)V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    goto :goto_29

    .line 2300
    :cond_21
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    const/4 v1, 0x5

    iget-object v2, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-static {v0, v1, v2}, Landroid/icu/impl/SortedSetRelation;->doOperation(Ljava/util/SortedSet;ILjava/util/SortedSet;)Ljava/util/SortedSet;

    .line 2303
    :cond_29
    :goto_29
    return-object p0
.end method

.method public final whitelist test-api complementAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1456
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->fromAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->complementAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api contains(I)Z
    .registers 7
    .param p1, "c"    # I

    .line 1714
    if-ltz p1, :cond_29

    const v0, 0x10ffff

    if-gt p1, v0, :cond_29

    .line 1717
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    if-eqz v0, :cond_12

    .line 1718
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    invoke-virtual {v0, p1}, Landroid/icu/impl/BMPSet;->contains(I)Z

    move-result v0

    return v0

    .line 1720
    :cond_12
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v0, :cond_1d

    .line 1721
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    invoke-virtual {v0, p1}, Landroid/icu/impl/UnicodeSetStringSpan;->contains(I)Z

    move-result v0

    return v0

    .line 1733
    :cond_1d
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result v0

    .line 1735
    .local v0, "i":I
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_27

    const/4 v1, 0x1

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    return v1

    .line 1715
    .end local v0    # "i":I
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v2, p1

    const/4 v4, 0x6

    invoke-static {v2, v3, v4}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api contains(II)Z
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1902
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_3c

    const v2, 0x10ffff

    if-gt p1, v2, :cond_3c

    .line 1905
    if-ltz p2, :cond_20

    if-gt p2, v2, :cond_20

    .line 1912
    invoke-direct {p0, p1}, Landroid/icu/text/UnicodeSet;->findCodePoint(I)I

    move-result v0

    .line 1913
    .local v0, "i":I
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v1, v1, v0

    if-ge p2, v1, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    return v1

    .line 1906
    .end local v0    # "i":I
    :cond_20
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1903
    :cond_3c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final whitelist test-api contains(Ljava/lang/CharSequence;)Z
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1924
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1925
    .local v0, "cp":I
    if-gez v0, :cond_11

    .line 1926
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/SortedSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1928
    :cond_11
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    return v1
.end method

.method public whitelist test-api containsAll(Landroid/icu/text/UnicodeSet;)Z
    .registers 20
    .param p1, "b"    # Landroid/icu/text/UnicodeSet;

    .line 1943
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Landroid/icu/text/UnicodeSet;->list:[I

    .line 1944
    .local v2, "listB":[I
    const/4 v3, 0x1

    .line 1945
    .local v3, "needA":Z
    const/4 v4, 0x1

    .line 1946
    .local v4, "needB":Z
    const/4 v5, 0x0

    .line 1947
    .local v5, "aPtr":I
    const/4 v6, 0x0

    .line 1948
    .local v6, "bPtr":I
    iget v7, v0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    .line 1949
    .local v7, "aLen":I
    iget v9, v1, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v9, v8

    .line 1950
    .local v9, "bLen":I
    const/4 v10, 0x0

    .local v10, "startA":I
    const/4 v11, 0x0

    .local v11, "startB":I
    const/4 v12, 0x0

    .local v12, "limitA":I
    const/4 v13, 0x0

    .line 1953
    .local v13, "limitB":I
    :goto_15
    const/4 v14, 0x0

    if-eqz v3, :cond_2f

    .line 1954
    if-lt v5, v7, :cond_20

    .line 1956
    if-eqz v4, :cond_1f

    if-lt v6, v9, :cond_1f

    .line 1957
    goto :goto_34

    .line 1959
    :cond_1f
    return v14

    .line 1961
    :cond_20
    iget-object v15, v0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v16, v5, 0x1

    .end local v5    # "aPtr":I
    .local v16, "aPtr":I
    aget v5, v15, v5

    .line 1962
    .end local v10    # "startA":I
    .local v5, "startA":I
    iget-object v10, v0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v15, v16, 0x1

    .end local v16    # "aPtr":I
    .local v15, "aPtr":I
    aget v10, v10, v16

    move v12, v10

    move v10, v5

    move v5, v15

    .line 1964
    .end local v15    # "aPtr":I
    .local v5, "aPtr":I
    .restart local v10    # "startA":I
    :cond_2f
    if-eqz v4, :cond_4e

    .line 1965
    if-lt v6, v9, :cond_41

    .line 1967
    nop

    .line 1988
    :goto_34
    iget-object v15, v0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v8, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v15, v8}, Ljava/util/SortedSet;->containsAll(Ljava/util/Collection;)Z

    move-result v8

    if-nez v8, :cond_3f

    return v14

    .line 1989
    :cond_3f
    const/4 v8, 0x1

    return v8

    .line 1969
    :cond_41
    add-int/lit8 v15, v6, 0x1

    .end local v6    # "bPtr":I
    .local v15, "bPtr":I
    aget v6, v2, v6

    .line 1970
    .end local v11    # "startB":I
    .local v6, "startB":I
    add-int/lit8 v11, v15, 0x1

    .end local v15    # "bPtr":I
    .local v11, "bPtr":I
    aget v13, v2, v15

    move/from16 v17, v11

    move v11, v6

    move/from16 v6, v17

    .line 1973
    .local v6, "bPtr":I
    .local v11, "startB":I
    :cond_4e
    if-lt v11, v12, :cond_53

    .line 1974
    const/4 v3, 0x1

    .line 1975
    const/4 v4, 0x0

    .line 1976
    goto :goto_15

    .line 1979
    :cond_53
    if-lt v11, v10, :cond_5a

    if-gt v13, v12, :cond_5a

    .line 1980
    const/4 v3, 0x0

    .line 1981
    const/4 v4, 0x1

    .line 1982
    goto :goto_15

    .line 1985
    :cond_5a
    return v14
.end method

.method public whitelist test-api containsAll(Ljava/lang/Iterable;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)Z"
        }
    .end annotation

    .line 4547
    .local p1, "collection":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 4548
    .local v1, "o":Ljava/lang/CharSequence;, "TT;"
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 4549
    const/4 v0, 0x0

    return v0

    .line 4551
    .end local v1    # "o":Ljava/lang/CharSequence;, "TT;"
    :cond_18
    goto :goto_4

    .line 4552
    :cond_19
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist test-api containsAll(Ljava/lang/String;)Z
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 2023
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 2024
    invoke-static {p1, v0}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v1

    .line 2025
    .local v1, "cp":I
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 2026
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_19

    .line 2027
    return v3

    .line 2029
    :cond_19
    invoke-direct {p0, p1, v3}, Landroid/icu/text/UnicodeSet;->containsAll(Ljava/lang/String;I)Z

    move-result v2

    return v2

    .line 2023
    :cond_1e
    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_1

    .line 2032
    .end local v0    # "i":I
    .end local v1    # "cp":I
    :cond_24
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist test-api containsNone(II)Z
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 2088
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_40

    const v2, 0x10ffff

    if-gt p1, v2, :cond_40

    .line 2091
    if-ltz p2, :cond_24

    if-gt p2, v2, :cond_24

    .line 2094
    const/4 v0, -0x1

    .line 2096
    .local v0, "i":I
    :cond_f
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    aget v1, v1, v0

    if-ge p1, v1, :cond_f

    .line 2098
    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_22

    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v1, v1, v0

    if-ge p2, v1, :cond_22

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    return v2

    .line 2092
    .end local v0    # "i":I
    :cond_24
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2089
    :cond_40
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public whitelist test-api containsNone(Landroid/icu/text/UnicodeSet;)Z
    .registers 20
    .param p1, "b"    # Landroid/icu/text/UnicodeSet;

    .line 2112
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Landroid/icu/text/UnicodeSet;->list:[I

    .line 2113
    .local v2, "listB":[I
    const/4 v3, 0x1

    .line 2114
    .local v3, "needA":Z
    const/4 v4, 0x1

    .line 2115
    .local v4, "needB":Z
    const/4 v5, 0x0

    .line 2116
    .local v5, "aPtr":I
    const/4 v6, 0x0

    .line 2117
    .local v6, "bPtr":I
    iget v7, v0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    .line 2118
    .local v7, "aLen":I
    iget v9, v1, Landroid/icu/text/UnicodeSet;->len:I

    sub-int/2addr v9, v8

    .line 2119
    .local v9, "bLen":I
    const/4 v10, 0x0

    .local v10, "startA":I
    const/4 v11, 0x0

    .local v11, "startB":I
    const/4 v12, 0x0

    .local v12, "limitA":I
    const/4 v13, 0x0

    .line 2122
    .local v13, "limitB":I
    :goto_15
    if-eqz v3, :cond_29

    .line 2123
    if-lt v5, v7, :cond_1a

    .line 2125
    goto :goto_2e

    .line 2127
    :cond_1a
    iget-object v15, v0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v16, v5, 0x1

    .end local v5    # "aPtr":I
    .local v16, "aPtr":I
    aget v5, v15, v5

    .line 2128
    .end local v10    # "startA":I
    .local v5, "startA":I
    iget-object v10, v0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v15, v16, 0x1

    .end local v16    # "aPtr":I
    .local v15, "aPtr":I
    aget v10, v10, v16

    move v12, v10

    move v10, v5

    move v5, v15

    .line 2130
    .end local v15    # "aPtr":I
    .local v5, "aPtr":I
    .restart local v10    # "startA":I
    :cond_29
    if-eqz v4, :cond_4a

    .line 2131
    if-lt v6, v9, :cond_3d

    .line 2133
    nop

    .line 2154
    :goto_2e
    iget-object v15, v0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    const/4 v8, 0x5

    iget-object v14, v1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-static {v15, v8, v14}, Landroid/icu/impl/SortedSetRelation;->hasRelation(Ljava/util/SortedSet;ILjava/util/SortedSet;)Z

    move-result v8

    if-nez v8, :cond_3b

    const/4 v8, 0x0

    return v8

    .line 2155
    :cond_3b
    const/4 v8, 0x1

    return v8

    .line 2135
    :cond_3d
    add-int/lit8 v14, v6, 0x1

    .end local v6    # "bPtr":I
    .local v14, "bPtr":I
    aget v6, v2, v6

    .line 2136
    .end local v11    # "startB":I
    .local v6, "startB":I
    add-int/lit8 v11, v14, 0x1

    .end local v14    # "bPtr":I
    .local v11, "bPtr":I
    aget v13, v2, v14

    move/from16 v17, v11

    move v11, v6

    move/from16 v6, v17

    .line 2139
    .local v6, "bPtr":I
    .local v11, "startB":I
    :cond_4a
    if-lt v11, v12, :cond_4f

    .line 2140
    const/4 v3, 0x1

    .line 2141
    const/4 v4, 0x0

    .line 2142
    goto :goto_15

    .line 2145
    :cond_4f
    if-lt v10, v13, :cond_54

    .line 2146
    const/4 v3, 0x0

    .line 2147
    const/4 v4, 0x1

    .line 2148
    goto :goto_15

    .line 2151
    :cond_54
    const/4 v8, 0x0

    return v8
.end method

.method public whitelist test-api containsNone(Ljava/lang/CharSequence;)Z
    .registers 4
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 2188
    sget-object v0, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    invoke-virtual {p0, p1, v0}, Landroid/icu/text/UnicodeSet;->span(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public whitelist test-api containsNone(Ljava/lang/Iterable;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)Z"
        }
    .end annotation

    .line 4559
    .local p1, "collection":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 4560
    .local v1, "o":Ljava/lang/CharSequence;, "TT;"
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 4561
    const/4 v0, 0x0

    return v0

    .line 4563
    .end local v1    # "o":Ljava/lang/CharSequence;, "TT;"
    :cond_18
    goto :goto_4

    .line 4564
    :cond_19
    const/4 v0, 0x1

    return v0
.end method

.method public final whitelist test-api containsSome(II)Z
    .registers 4
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 2199
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->containsNone(II)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final whitelist test-api containsSome(Landroid/icu/text/UnicodeSet;)Z
    .registers 3
    .param p1, "s"    # Landroid/icu/text/UnicodeSet;

    .line 2209
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->containsNone(Landroid/icu/text/UnicodeSet;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final whitelist test-api containsSome(Ljava/lang/CharSequence;)Z
    .registers 3
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 2219
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->containsNone(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final whitelist test-api containsSome(Ljava/lang/Iterable;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)Z"
        }
    .end annotation

    .line 4571
    .local p1, "collection":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-virtual {p0, p1}, Landroid/icu/text/UnicodeSet;->containsNone(Ljava/lang/Iterable;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "o"    # Ljava/lang/Object;

    .line 2385
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 2386
    return v0

    .line 2388
    :cond_4
    const/4 v1, 0x1

    if-ne p0, p1, :cond_8

    .line 2389
    return v1

    .line 2392
    :cond_8
    :try_start_8
    move-object v2, p1

    check-cast v2, Landroid/icu/text/UnicodeSet;

    .line 2393
    .local v2, "that":Landroid/icu/text/UnicodeSet;
    iget v3, p0, Landroid/icu/text/UnicodeSet;->len:I

    iget v4, v2, Landroid/icu/text/UnicodeSet;->len:I

    if-eq v3, v4, :cond_12

    return v0

    .line 2394
    :cond_12
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_13
    iget v4, p0, Landroid/icu/text/UnicodeSet;->len:I

    if-ge v3, v4, :cond_25

    .line 2395
    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v4, v4, v3

    iget-object v5, v2, Landroid/icu/text/UnicodeSet;->list:[I

    aget v5, v5, v3

    if-eq v4, v5, :cond_22

    return v0

    .line 2394
    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 2397
    .end local v3    # "i":I
    :cond_25
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v4, v2, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v3, v4}, Ljava/util/SortedSet;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_2d} :catch_32

    if-nez v3, :cond_30

    return v0

    .line 2400
    .end local v2    # "that":Landroid/icu/text/UnicodeSet;
    :cond_30
    nop

    .line 2401
    return v1

    .line 2398
    :catch_32
    move-exception v1

    .line 2399
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public greylist-max-o findIn(Ljava/lang/CharSequence;IZ)I
    .registers 6
    .param p1, "value"    # Ljava/lang/CharSequence;
    .param p2, "fromIndex"    # I
    .param p3, "findNot"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4839
    nop

    :goto_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p2, v0, :cond_18

    .line 4840
    invoke-static {p1, p2}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 4841
    .local v0, "cp":I
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    if-eq v1, p3, :cond_12

    .line 4842
    goto :goto_18

    .line 4839
    :cond_12
    invoke-static {v0}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v1

    add-int/2addr p2, v1

    goto :goto_1

    .line 4845
    .end local v0    # "cp":I
    :cond_18
    :goto_18
    return p2
.end method

.method public greylist-max-o findLastIn(Ljava/lang/CharSequence;IZ)I
    .registers 7
    .param p1, "value"    # Ljava/lang/CharSequence;
    .param p2, "fromIndex"    # I
    .param p3, "findNot"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4861
    const/4 v0, -0x1

    add-int/2addr p2, v0

    .line 4862
    :goto_2
    if-ltz p2, :cond_15

    .line 4863
    invoke-static {p1, p2}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 4864
    .local v1, "cp":I
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-eq v2, p3, :cond_f

    .line 4865
    goto :goto_15

    .line 4862
    :cond_f
    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v2

    sub-int/2addr p2, v2

    goto :goto_2

    .line 4868
    .end local v1    # "cp":I
    :cond_15
    :goto_15
    if-gez p2, :cond_18

    goto :goto_19

    :cond_18
    move v0, p2

    :goto_19
    return v0
.end method

.method public whitelist test-api freeze()Landroid/icu/text/UnicodeSet;
    .registers 4

    .line 4161
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_36

    .line 4162
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->compact()Landroid/icu/text/UnicodeSet;

    .line 4165
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 4166
    new-instance v0, Landroid/icu/impl/UnicodeSetStringSpan;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/16 v2, 0x7f

    invoke-direct {v0, p0, v1, v2}, Landroid/icu/impl/UnicodeSetStringSpan;-><init>(Landroid/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    .line 4168
    :cond_1f
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    invoke-virtual {v0}, Landroid/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v0

    if-nez v0, :cond_36

    .line 4175
    :cond_2b
    new-instance v0, Landroid/icu/impl/BMPSet;

    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->list:[I

    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    invoke-direct {v0, v1, v2}, Landroid/icu/impl/BMPSet;-><init>([II)V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    .line 4178
    :cond_36
    return-object p0
.end method

.method public bridge synthetic whitelist test-api freeze()Ljava/lang/Object;
    .registers 2

    .line 296
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getRangeCount()I
    .registers 2

    .line 2328
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public whitelist test-api getRangeEnd(I)I
    .registers 4
    .param p1, "index"    # I

    .line 2352
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    mul-int/lit8 v1, p1, 0x2

    add-int/lit8 v1, v1, 0x1

    aget v0, v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public whitelist test-api getRangeStart(I)I
    .registers 4
    .param p1, "index"    # I

    .line 2340
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    mul-int/lit8 v1, p1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public greylist-max-o getRegexEquivalent()Ljava/lang/String;
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2068
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-nez v0, :cond_b

    .line 2069
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2071
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(?:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2072
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2, v1}, Landroid/icu/text/UnicodeSet;->appendNewPattern(Ljava/lang/Appendable;ZZ)Ljava/lang/Appendable;

    .line 2073
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v1}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2074
    .local v3, "s":Ljava/lang/String;
    const/16 v4, 0x7c

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2075
    invoke-static {v0, v3, v2}, Landroid/icu/text/UnicodeSet;->_appendToPat(Ljava/lang/Appendable;Ljava/lang/String;Z)Ljava/lang/Appendable;

    .line 2076
    .end local v3    # "s":Ljava/lang/String;
    goto :goto_1d

    .line 2077
    :cond_32
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api hasStrings()Z
    .registers 2

    .line 887
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 2412
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 2413
    .local v0, "result":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    iget v2, p0, Landroid/icu/text/UnicodeSet;->len:I

    if-ge v1, v2, :cond_13

    .line 2414
    const v2, 0xf4243

    mul-int/2addr v0, v2

    .line 2415
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    .line 2413
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2417
    .end local v1    # "i":I
    :cond_13
    return v0
.end method

.method public whitelist test-api indexOf(I)I
    .registers 7
    .param p1, "c"    # I

    .line 1138
    if-ltz p1, :cond_24

    const v0, 0x10ffff

    if-gt p1, v0, :cond_24

    .line 1141
    const/4 v0, 0x0

    .line 1142
    .local v0, "i":I
    const/4 v1, 0x0

    .line 1144
    .local v1, "n":I
    :goto_9
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v3, v0, 0x1

    .end local v0    # "i":I
    .local v3, "i":I
    aget v0, v2, v0

    .line 1145
    .local v0, "start":I
    if-ge p1, v0, :cond_13

    .line 1146
    const/4 v2, -0x1

    return v2

    .line 1148
    :cond_13
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->list:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .local v4, "i":I
    aget v2, v2, v3

    .line 1149
    .local v2, "limit":I
    if-ge p1, v2, :cond_1f

    .line 1150
    add-int v3, v1, p1

    sub-int/2addr v3, v0

    return v3

    .line 1152
    :cond_1f
    sub-int v3, v2, v0

    add-int/2addr v1, v3

    .line 1153
    .end local v0    # "start":I
    .end local v2    # "limit":I
    move v0, v4

    goto :goto_9

    .line 1139
    .end local v1    # "n":I
    .end local v4    # "i":I
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid code point U+"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v2, p1

    const/4 v4, 0x6

    invoke-static {v2, v3, v4}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api isEmpty()Z
    .registers 3

    .line 880
    iget v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method public whitelist test-api isFrozen()Z
    .registers 2

    .line 4151
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    if-nez v0, :cond_b

    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public whitelist test-api iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4460
    new-instance v0, Landroid/icu/text/UnicodeSet$UnicodeSetIterator2;

    invoke-direct {v0, p0}, Landroid/icu/text/UnicodeSet$UnicodeSetIterator2;-><init>(Landroid/icu/text/UnicodeSet;)V

    return-object v0
.end method

.method public whitelist test-api matches(Landroid/icu/text/Replaceable;[IIZ)I
    .registers 16
    .param p1, "text"    # Landroid/icu/text/Replaceable;
    .param p2, "offset"    # [I
    .param p3, "limit"    # I
    .param p4, "incremental"    # Z

    .line 941
    const/4 v0, 0x0

    aget v1, p2, v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, p3, :cond_15

    .line 942
    const v1, 0xffff

    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 943
    if-eqz p4, :cond_13

    move v2, v3

    :cond_13
    return v2

    .line 945
    :cond_14
    return v0

    .line 948
    :cond_15
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-eqz v1, :cond_88

    .line 957
    aget v1, p2, v0

    if-ge v1, p3, :cond_21

    move v1, v3

    goto :goto_22

    :cond_21
    move v1, v0

    .line 962
    .local v1, "forward":Z
    :goto_22
    aget v4, p2, v0

    invoke-interface {p1, v4}, Landroid/icu/text/Replaceable;->charAt(I)C

    move-result v4

    .line 966
    .local v4, "firstChar":C
    const/4 v5, 0x0

    .line 968
    .local v5, "highWaterLength":I
    iget-object v6, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v6}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2f
    :goto_2f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 969
    .local v7, "trial":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_42

    .line 970
    goto :goto_2f

    .line 973
    :cond_42
    if-eqz v1, :cond_46

    move v8, v0

    goto :goto_4b

    :cond_46
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v3

    :goto_4b
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 977
    .local v8, "c":C
    if-eqz v1, :cond_54

    if-le v8, v4, :cond_54

    goto :goto_7b

    .line 978
    :cond_54
    if-eq v8, v4, :cond_57

    goto :goto_2f

    .line 980
    :cond_57
    aget v9, p2, v0

    invoke-static {p1, v9, p3, v7}, Landroid/icu/text/UnicodeSet;->matchRest(Landroid/icu/text/Replaceable;IILjava/lang/String;)I

    move-result v9

    .line 982
    .local v9, "length":I
    if-eqz p4, :cond_6c

    .line 983
    if-eqz v1, :cond_66

    aget v10, p2, v0

    sub-int v10, p3, v10

    goto :goto_69

    :cond_66
    aget v10, p2, v0

    sub-int/2addr v10, p3

    .line 984
    .local v10, "maxLen":I
    :goto_69
    if-ne v9, v10, :cond_6c

    .line 986
    return v3

    .line 990
    .end local v10    # "maxLen":I
    :cond_6c
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-ne v9, v10, :cond_7a

    .line 992
    if-le v9, v5, :cond_75

    .line 993
    move v5, v9

    .line 997
    :cond_75
    if-eqz v1, :cond_2f

    if-ge v9, v5, :cond_2f

    .line 998
    goto :goto_7b

    .line 1002
    .end local v7    # "trial":Ljava/lang/String;
    .end local v8    # "c":C
    .end local v9    # "length":I
    :cond_7a
    goto :goto_2f

    .line 1006
    :cond_7b
    :goto_7b
    if-eqz v5, :cond_88

    .line 1007
    aget v3, p2, v0

    if-eqz v1, :cond_83

    move v6, v5

    goto :goto_84

    :cond_83
    neg-int v6, v5

    :goto_84
    add-int/2addr v3, v6

    aput v3, p2, v0

    .line 1008
    return v2

    .line 1011
    .end local v1    # "forward":Z
    .end local v4    # "firstChar":C
    .end local v5    # "highWaterLength":I
    :cond_88
    invoke-super {p0, p1, p2, p3, p4}, Landroid/icu/text/UnicodeFilter;->matches(Landroid/icu/text/Replaceable;[IIZ)I

    move-result v0

    return v0
.end method

.method public greylist-max-o matchesAt(Ljava/lang/CharSequence;I)I
    .registers 9
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "offset"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1064
    const/4 v0, -0x1

    .line 1066
    .local v0, "lastLen":I
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-eqz v1, :cond_42

    .line 1067
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 1068
    .local v1, "firstChar":C
    const/4 v2, 0x0

    .line 1070
    .local v2, "trial":Ljava/lang/String;
    iget-object v3, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v3}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1071
    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 1072
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v2, v4

    check-cast v2, Ljava/lang/String;

    .line 1073
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1074
    .local v4, "firstStringChar":C
    if-ge v4, v1, :cond_27

    goto :goto_12

    .line 1075
    :cond_27
    if-le v4, v1, :cond_2a

    goto :goto_42

    .line 1076
    .end local v4    # "firstStringChar":C
    :cond_2a
    goto :goto_12

    .line 1080
    :cond_2b
    :goto_2b
    invoke-static {p1, p2, v2}, Landroid/icu/text/UnicodeSet;->matchesAt(Ljava/lang/CharSequence;ILjava/lang/CharSequence;)I

    move-result v4

    .line 1081
    .local v4, "tempLen":I
    if-le v0, v4, :cond_32

    goto :goto_42

    .line 1082
    :cond_32
    move v0, v4

    .line 1083
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3a

    goto :goto_42

    .line 1084
    :cond_3a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v2, v5

    check-cast v2, Ljava/lang/String;

    .line 1085
    .end local v4    # "tempLen":I
    goto :goto_2b

    .line 1088
    .end local v1    # "firstChar":C
    .end local v2    # "trial":Ljava/lang/String;
    .end local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_42
    :goto_42
    const/4 v1, 0x2

    if-ge v0, v1, :cond_53

    .line 1089
    invoke-static {p1, p2}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1090
    .local v1, "cp":I
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-static {v1}, Landroid/icu/text/UTF16;->getCharCount(I)I

    move-result v0

    .line 1093
    .end local v1    # "cp":I
    :cond_53
    add-int v1, p2, v0

    return v1
.end method

.method public whitelist test-api matchesIndexValue(I)Z
    .registers 8
    .param p1, "v"    # I

    .line 906
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_2c

    .line 907
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v1

    .line 908
    .local v1, "low":I
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v3

    .line 909
    .local v3, "high":I
    and-int/lit16 v4, v1, -0x100

    and-int/lit16 v5, v3, -0x100

    if-ne v4, v5, :cond_1f

    .line 910
    and-int/lit16 v4, v1, 0xff

    if-gt v4, p1, :cond_28

    and-int/lit16 v4, v3, 0xff

    if-gt p1, v4, :cond_28

    .line 911
    return v2

    .line 913
    :cond_1f
    and-int/lit16 v4, v1, 0xff

    if-le v4, p1, :cond_2b

    and-int/lit16 v4, v3, 0xff

    if-gt p1, v4, :cond_28

    goto :goto_2b

    .line 906
    .end local v1    # "low":I
    .end local v3    # "high":I
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 914
    .restart local v1    # "low":I
    .restart local v3    # "high":I
    :cond_2b
    :goto_2b
    return v2

    .line 917
    .end local v0    # "i":I
    .end local v1    # "low":I
    .end local v3    # "high":I
    :cond_2c
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_56

    .line 918
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 919
    .local v3, "s":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4c

    .line 920
    goto :goto_39

    .line 922
    :cond_4c
    invoke-static {v3, v1}, Landroid/icu/text/UTF16;->charAt(Ljava/lang/String;I)I

    move-result v4

    .line 923
    .local v4, "c":I
    and-int/lit16 v5, v4, 0xff

    if-ne v5, p1, :cond_55

    .line 924
    return v2

    .line 926
    .end local v3    # "s":Ljava/lang/String;
    .end local v4    # "c":I
    :cond_55
    goto :goto_39

    .line 928
    :cond_56
    return v1
.end method

.method blacklist maybeOnlyCaseSensitive(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "src"    # Landroid/icu/text/UnicodeSet;

    .line 3899
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->size()I

    move-result v0

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_9

    .line 3900
    return-object p1

    .line 3903
    :cond_9
    const/16 v0, 0x22

    invoke-static {v0}, Landroid/icu/lang/CharacterProperties;->getBinaryPropertySet(I)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    .line 3905
    .local v0, "sensitive":Landroid/icu/text/UnicodeSet;
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-nez v1, :cond_2b

    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v1

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v2

    if-le v1, v2, :cond_20

    goto :goto_2b

    .line 3908
    :cond_20
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/icu/text/UnicodeSet;

    invoke-virtual {v1, v0}, Landroid/icu/text/UnicodeSet;->retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v1

    return-object v1

    .line 3906
    :cond_2b
    :goto_2b
    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->cloneAsThawed()Landroid/icu/text/UnicodeSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/icu/text/UnicodeSet;->retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api ranges()Ljava/lang/Iterable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Landroid/icu/text/UnicodeSet$EntryRange;",
            ">;"
        }
    .end annotation

    .line 4417
    new-instance v0, Landroid/icu/text/UnicodeSet$EntryRangeIterable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/icu/text/UnicodeSet$EntryRangeIterable;-><init>(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet$EntryRangeIterable-IA;)V

    return-object v0
.end method

.method public final whitelist test-api remove(I)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "c"    # I

    .line 1600
    invoke-virtual {p0, p1, p1}, Landroid/icu/text/UnicodeSet;->remove(II)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api remove(II)Landroid/icu/text/UnicodeSet;
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1579
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1580
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_38

    const v2, 0x10ffff

    if-gt p1, v2, :cond_38

    .line 1583
    if-ltz p2, :cond_1c

    if-gt p2, v2, :cond_1c

    .line 1586
    if-gt p1, p2, :cond_1b

    .line 1587
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->range(II)[I

    move-result-object v0

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, v1}, Landroid/icu/text/UnicodeSet;->retain([III)Landroid/icu/text/UnicodeSet;

    .line 1589
    :cond_1b
    return-object p0

    .line 1584
    :cond_1c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1581
    :cond_38
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final whitelist test-api remove(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1611
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1612
    .local v0, "cp":I
    if-gez v0, :cond_1e

    .line 1613
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1614
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1615
    .local v1, "str":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1616
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    .line 1617
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1619
    .end local v1    # "str":Ljava/lang/String;
    :cond_1d
    goto :goto_21

    .line 1620
    :cond_1e
    invoke-virtual {p0, v0, v0}, Landroid/icu/text/UnicodeSet;->remove(II)Landroid/icu/text/UnicodeSet;

    .line 1622
    :goto_21
    return-object p0
.end method

.method public whitelist test-api removeAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "c"    # Landroid/icu/text/UnicodeSet;

    .line 2277
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2278
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->retain([III)Landroid/icu/text/UnicodeSet;

    .line 2279
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 2280
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0, v1}, Ljava/util/SortedSet;->removeAll(Ljava/util/Collection;)Z

    .line 2282
    :cond_1e
    return-object p0
.end method

.method public final whitelist test-api removeAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1466
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->fromAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->removeAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api removeAll(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Landroid/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 4591
    .local p1, "collection":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 4592
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 4593
    .local v1, "o":Ljava/lang/CharSequence;, "TT;"
    invoke-virtual {p0, v1}, Landroid/icu/text/UnicodeSet;->remove(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    .line 4594
    .end local v1    # "o":Ljava/lang/CharSequence;, "TT;"
    goto :goto_7

    .line 4595
    :cond_17
    return-object p0
.end method

.method public final whitelist test-api removeAllStrings()Landroid/icu/text/UnicodeSet;
    .registers 2

    .line 1474
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1475
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1476
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->clear()V

    .line 1477
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1479
    :cond_11
    return-object p0
.end method

.method public final whitelist test-api retain(I)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "c"    # I

    .line 1535
    invoke-virtual {p0, p1, p1}, Landroid/icu/text/UnicodeSet;->retain(II)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api retain(II)Landroid/icu/text/UnicodeSet;
    .registers 8
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 1512
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1513
    const/4 v0, 0x6

    const-string v1, "Invalid code point U+"

    if-ltz p1, :cond_3d

    const v2, 0x10ffff

    if-gt p1, v2, :cond_3d

    .line 1516
    if-ltz p2, :cond_21

    if-gt p2, v2, :cond_21

    .line 1519
    if-gt p1, p2, :cond_1d

    .line 1520
    invoke-direct {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->range(II)[I

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->retain([III)Landroid/icu/text/UnicodeSet;

    goto :goto_20

    .line 1522
    :cond_1d
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 1524
    :goto_20
    return-object p0

    .line 1517
    :cond_21
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p2

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1514
    :cond_3d
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v3, p1

    invoke-static {v3, v4, v0}, Landroid/icu/impl/Utility;->hex(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final whitelist test-api retain(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 7
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .line 1546
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->getSingleCP(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1547
    .local v0, "cp":I
    if-gez v0, :cond_2f

    .line 1548
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 1549
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1550
    .local v1, "s":Ljava/lang/String;
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2, v1}, Ljava/util/SortedSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 1553
    .local v2, "isIn":Z
    if-eqz v2, :cond_23

    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_23

    .line 1554
    return-object p0

    .line 1556
    :cond_23
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 1557
    if-eqz v2, :cond_2b

    .line 1558
    invoke-direct {p0, v1}, Landroid/icu/text/UnicodeSet;->addString(Ljava/lang/CharSequence;)V

    .line 1560
    :cond_2b
    const/4 v3, 0x0

    iput-object v3, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 1561
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "isIn":Z
    goto :goto_32

    .line 1562
    :cond_2f
    invoke-virtual {p0, v0, v0}, Landroid/icu/text/UnicodeSet;->retain(II)Landroid/icu/text/UnicodeSet;

    .line 1564
    :goto_32
    return-object p0
.end method

.method public whitelist test-api retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 5
    .param p1, "c"    # Landroid/icu/text/UnicodeSet;

    .line 2255
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 2256
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Landroid/icu/text/UnicodeSet;->len:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Landroid/icu/text/UnicodeSet;->retain([III)Landroid/icu/text/UnicodeSet;

    .line 2257
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2258
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 2259
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->clear()V

    goto :goto_24

    .line 2261
    :cond_1d
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v0, v1}, Ljava/util/SortedSet;->retainAll(Ljava/util/Collection;)Z

    .line 2264
    :cond_24
    :goto_24
    return-object p0
.end method

.method public final whitelist test-api retainAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 1446
    invoke-static {p1}, Landroid/icu/text/UnicodeSet;->fromAll(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api retainAll(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Landroid/icu/text/UnicodeSet;"
        }
    .end annotation

    .line 4602
    .local p1, "collection":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 4604
    new-instance v0, Landroid/icu/text/UnicodeSet;

    invoke-direct {v0}, Landroid/icu/text/UnicodeSet;-><init>()V

    .line 4605
    .local v0, "toRetain":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v0, p1}, Landroid/icu/text/UnicodeSet;->addAll(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;

    .line 4606
    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->retainAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    .line 4607
    return-object p0
.end method

.method public whitelist test-api set(II)Landroid/icu/text/UnicodeSet;
    .registers 3
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 520
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 521
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 522
    invoke-virtual {p0, p1, p2}, Landroid/icu/text/UnicodeSet;->complement(II)Landroid/icu/text/UnicodeSet;

    .line 523
    return-object p0
.end method

.method public whitelist test-api set(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;
    .registers 4
    .param p1, "other"    # Landroid/icu/text/UnicodeSet;

    .line 532
    invoke-direct {p0}, Landroid/icu/text/UnicodeSet;->checkFrozen()V

    .line 533
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->list:[I

    iget v1, p1, Landroid/icu/text/UnicodeSet;->len:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->list:[I

    .line 534
    iget v0, p1, Landroid/icu/text/UnicodeSet;->len:I

    iput v0, p0, Landroid/icu/text/UnicodeSet;->len:I

    .line 535
    iget-object v0, p1, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    .line 536
    invoke-virtual {p1}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 537
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p1, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/SortedSet;)V

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    goto :goto_29

    .line 539
    :cond_25
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    iput-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    .line 541
    :goto_29
    return-object p0
.end method

.method public whitelist test-api size()I
    .registers 6

    .line 866
    const/4 v0, 0x0

    .line 867
    .local v0, "n":I
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->getRangeCount()I

    move-result v1

    .line 868
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    if-ge v2, v1, :cond_17

    .line 869
    invoke-virtual {p0, v2}, Landroid/icu/text/UnicodeSet;->getRangeEnd(I)I

    move-result v3

    invoke-virtual {p0, v2}, Landroid/icu/text/UnicodeSet;->getRangeStart(I)I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v0, v3

    .line 868
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 871
    .end local v2    # "i":I
    :cond_17
    iget-object v2, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-interface {v2}, Ljava/util/SortedSet;->size()I

    move-result v2

    add-int/2addr v2, v0

    return v2
.end method

.method public whitelist test-api span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I
    .registers 10
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;

    .line 4203
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 4204
    .local v0, "end":I
    if-gez p2, :cond_8

    .line 4205
    const/4 p2, 0x0

    goto :goto_b

    .line 4206
    :cond_8
    if-lt p2, v0, :cond_b

    .line 4207
    return v0

    .line 4209
    :cond_b
    :goto_b
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 4211
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    invoke-virtual {v1, p1, p2, p3, v2}, Landroid/icu/impl/BMPSet;->span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v1

    return v1

    .line 4213
    :cond_17
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v1, :cond_22

    .line 4214
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    invoke-virtual {v1, p1, p2, p3}, Landroid/icu/impl/UnicodeSetStringSpan;->span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v1

    return v1

    .line 4215
    :cond_22
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-eqz v1, :cond_49

    .line 4216
    sget-object v1, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    if-ne p3, v1, :cond_2f

    const/16 v1, 0x21

    goto :goto_31

    .line 4217
    :cond_2f
    const/16 v1, 0x22

    :goto_31
    nop

    .line 4218
    .local v1, "which":I
    new-instance v3, Landroid/icu/impl/UnicodeSetStringSpan;

    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v3, p0, v4, v1}, Landroid/icu/impl/UnicodeSetStringSpan;-><init>(Landroid/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    .line 4219
    .local v3, "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    invoke-virtual {v3}, Landroid/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 4220
    invoke-virtual {v3, p1, p2, p3}, Landroid/icu/impl/UnicodeSetStringSpan;->span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v2

    return v2

    .line 4224
    .end local v1    # "which":I
    .end local v3    # "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    :cond_49
    invoke-direct {p0, p1, p2, p3, v2}, Landroid/icu/text/UnicodeSet;->spanCodePointsAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v1

    return v1
.end method

.method public whitelist test-api span(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)I
    .registers 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;

    .line 4189
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Landroid/icu/text/UnicodeSet;->span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    return v0
.end method

.method public greylist-max-o spanAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I
    .registers 10
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;
    .param p4, "outCount"    # Landroid/icu/util/OutputInt;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4238
    if-eqz p4, :cond_4b

    .line 4241
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 4242
    .local v0, "end":I
    if-gez p2, :cond_a

    .line 4243
    const/4 p2, 0x0

    goto :goto_d

    .line 4244
    :cond_a
    if-lt p2, v0, :cond_d

    .line 4245
    return v0

    .line 4247
    :cond_d
    :goto_d
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v1, :cond_18

    .line 4250
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/icu/impl/UnicodeSetStringSpan;->spanAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v1

    return v1

    .line 4251
    :cond_18
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    if-eqz v1, :cond_23

    .line 4252
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/icu/impl/BMPSet;->span(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v1

    return v1

    .line 4253
    :cond_23
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-eqz v1, :cond_46

    .line 4254
    sget-object v1, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    if-ne p3, v1, :cond_30

    const/16 v1, 0x21

    goto :goto_32

    .line 4255
    :cond_30
    const/16 v1, 0x22

    :goto_32
    nop

    .line 4256
    .local v1, "which":I
    or-int/lit8 v1, v1, 0x40

    .line 4257
    new-instance v2, Landroid/icu/impl/UnicodeSetStringSpan;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, p0, v3, v1}, Landroid/icu/impl/UnicodeSetStringSpan;-><init>(Landroid/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    .line 4258
    .local v2, "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    invoke-virtual {v2, p1, p2, p3, p4}, Landroid/icu/impl/UnicodeSetStringSpan;->spanAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v3

    return v3

    .line 4261
    .end local v1    # "which":I
    .end local v2    # "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    :cond_46
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/icu/text/UnicodeSet;->spanCodePointsAndCount(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;Landroid/icu/util/OutputInt;)I

    move-result v1

    return v1

    .line 4239
    .end local v0    # "end":I
    :cond_4b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "outCount must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api spanBack(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I
    .registers 9
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "fromIndex"    # I
    .param p3, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;

    .line 4307
    const/4 v0, 0x0

    if-gtz p2, :cond_4

    .line 4308
    return v0

    .line 4310
    :cond_4
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-le p2, v1, :cond_e

    .line 4311
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    .line 4313
    :cond_e
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    if-eqz v1, :cond_19

    .line 4315
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->bmpSet:Landroid/icu/impl/BMPSet;

    invoke-virtual {v0, p1, p2, p3}, Landroid/icu/impl/BMPSet;->spanBack(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    return v0

    .line 4317
    :cond_19
    iget-object v1, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    if-eqz v1, :cond_24

    .line 4318
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->stringSpan:Landroid/icu/impl/UnicodeSetStringSpan;

    invoke-virtual {v0, p1, p2, p3}, Landroid/icu/impl/UnicodeSetStringSpan;->spanBack(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    return v0

    .line 4319
    :cond_24
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 4320
    sget-object v1, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    if-ne p3, v1, :cond_31

    .line 4321
    const/16 v1, 0x11

    goto :goto_33

    .line 4322
    :cond_31
    const/16 v1, 0x12

    :goto_33
    nop

    .line 4323
    .local v1, "which":I
    new-instance v2, Landroid/icu/impl/UnicodeSetStringSpan;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, p0, v3, v1}, Landroid/icu/impl/UnicodeSetStringSpan;-><init>(Landroid/icu/text/UnicodeSet;Ljava/util/ArrayList;I)V

    .line 4324
    .local v2, "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    invoke-virtual {v2}, Landroid/icu/impl/UnicodeSetStringSpan;->needsStringSpanUTF16()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 4325
    invoke-virtual {v2, p1, p2, p3}, Landroid/icu/impl/UnicodeSetStringSpan;->spanBack(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    return v0

    .line 4330
    .end local v1    # "which":I
    .end local v2    # "strSpan":Landroid/icu/impl/UnicodeSetStringSpan;
    :cond_4b
    sget-object v1, Landroid/icu/text/UnicodeSet$SpanCondition;->NOT_CONTAINED:Landroid/icu/text/UnicodeSet$SpanCondition;

    if-eq p3, v1, :cond_50

    const/4 v0, 0x1

    .line 4333
    .local v0, "spanContained":Z
    :cond_50
    move v1, p2

    .line 4335
    .local v1, "prev":I
    :cond_51
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v2

    .line 4336
    .local v2, "c":I
    invoke-virtual {p0, v2}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v3

    if-eq v0, v3, :cond_5c

    .line 4337
    goto :goto_63

    .line 4339
    :cond_5c
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    sub-int/2addr v1, v3

    .line 4340
    if-gtz v1, :cond_51

    .line 4341
    :goto_63
    return v1
.end method

.method public whitelist test-api spanBack(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)I
    .registers 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "spanCondition"    # Landroid/icu/text/UnicodeSet$SpanCondition;

    .line 4293
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Landroid/icu/text/UnicodeSet;->spanBack(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api strings()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4787
    invoke-virtual {p0}, Landroid/icu/text/UnicodeSet;->hasStrings()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 4788
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->strings:Ljava/util/SortedSet;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSortedSet(Ljava/util/SortedSet;)Ljava/util/SortedSet;

    move-result-object v0

    return-object v0

    .line 4790
    :cond_d
    sget-object v0, Landroid/icu/text/UnicodeSet;->EMPTY_STRINGS:Ljava/util/SortedSet;

    return-object v0
.end method

.method public greylist-max-o stripFrom(Ljava/lang/CharSequence;Z)Ljava/lang/String;
    .registers 7
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "matches"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4883
    .local v0, "result":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "pos":I
    :goto_6
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_1e

    .line 4884
    xor-int/lit8 v2, p2, 0x1

    invoke-virtual {p0, p1, v1, v2}, Landroid/icu/text/UnicodeSet;->findIn(Ljava/lang/CharSequence;IZ)I

    move-result v2

    .line 4885
    .local v2, "inside":I
    invoke-interface {p1, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 4886
    invoke-virtual {p0, p1, v2, p2}, Landroid/icu/text/UnicodeSet;->findIn(Ljava/lang/CharSequence;IZ)I

    move-result v1

    .line 4887
    .end local v2    # "inside":I
    goto :goto_6

    .line 4888
    .end local v1    # "pos":I
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api toPattern(Z)Ljava/lang/String;
    .registers 4
    .param p1, "escapeUnprintable"    # Z

    .line 706
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    if-eqz v0, :cond_9

    if-nez p1, :cond_9

    .line 707
    iget-object v0, p0, Landroid/icu/text/UnicodeSet;->pat:Ljava/lang/String;

    return-object v0

    .line 709
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 710
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0, p1}, Landroid/icu/text/UnicodeSet;->_toPattern(Ljava/lang/Appendable;Z)Ljava/lang/Appendable;

    move-result-object v1

    check-cast v1, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 2425
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/icu/text/UnicodeSet;->toPattern(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
