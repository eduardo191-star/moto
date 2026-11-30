.class public final Landroid/icu/impl/Normalizer2Impl;
.super Ljava/lang/Object;
.source "Normalizer2Impl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/Normalizer2Impl$IsAcceptable;,
        Landroid/icu/impl/Normalizer2Impl$Hangul;,
        Landroid/icu/impl/Normalizer2Impl$UTF16Plus;,
        Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o CANON_HAS_COMPOSITIONS:I = 0x40000000

.field private static final greylist-max-o CANON_HAS_SET:I = 0x200000

.field private static final greylist-max-o CANON_NOT_SEGMENT_STARTER:I = -0x80000000

.field private static final greylist-max-o CANON_VALUE_MASK:I = 0x1fffff

.field public static final blacklist COMP_1_LAST_TUPLE:I = 0x8000

.field public static final blacklist COMP_1_TRAIL_LIMIT:I = 0x3400

.field public static final blacklist COMP_1_TRAIL_MASK:I = 0x7ffe

.field public static final blacklist COMP_1_TRAIL_SHIFT:I = 0x9

.field public static final blacklist COMP_1_TRIPLE:I = 0x1

.field public static final blacklist COMP_2_TRAIL_MASK:I = 0xffc0

.field public static final blacklist COMP_2_TRAIL_SHIFT:I = 0x6

.field private static final greylist-max-o DATA_FORMAT:I = 0x4e726d32

.field public static final blacklist DELTA_SHIFT:I = 0x3

.field public static final blacklist DELTA_TCCC_0:I = 0x0

.field public static final blacklist DELTA_TCCC_1:I = 0x2

.field public static final blacklist DELTA_TCCC_GT_1:I = 0x4

.field public static final blacklist DELTA_TCCC_MASK:I = 0x6

.field public static final blacklist HAS_COMP_BOUNDARY_AFTER:I = 0x1

.field public static final blacklist INERT:I = 0x1

.field private static final greylist-max-o IS_ACCEPTABLE:Landroid/icu/impl/Normalizer2Impl$IsAcceptable;

.field public static final blacklist IX_COUNT:I = 0x14

.field public static final blacklist IX_EXTRA_DATA_OFFSET:I = 0x1

.field public static final blacklist IX_LIMIT_NO_NO:I = 0xc

.field public static final blacklist IX_MIN_COMP_NO_MAYBE_CP:I = 0x9

.field public static final blacklist IX_MIN_DECOMP_NO_CP:I = 0x8

.field public static final blacklist IX_MIN_LCCC_CP:I = 0x12

.field public static final blacklist IX_MIN_MAYBE_YES:I = 0xd

.field public static final blacklist IX_MIN_NO_NO:I = 0xb

.field public static final blacklist IX_MIN_NO_NO_COMP_BOUNDARY_BEFORE:I = 0xf

.field public static final blacklist IX_MIN_NO_NO_COMP_NO_MAYBE_CC:I = 0x10

.field public static final blacklist IX_MIN_NO_NO_EMPTY:I = 0x11

.field public static final blacklist IX_MIN_YES_NO:I = 0xa

.field public static final blacklist IX_MIN_YES_NO_MAPPINGS_ONLY:I = 0xe

.field public static final blacklist IX_NORM_TRIE_OFFSET:I = 0x0

.field public static final blacklist IX_RESERVED3_OFFSET:I = 0x3

.field public static final blacklist IX_SMALL_FCD_OFFSET:I = 0x2

.field public static final blacklist IX_TOTAL_SIZE:I = 0x7

.field public static final blacklist JAMO_L:I = 0x2

.field public static final blacklist JAMO_VT:I = 0xfe00

.field public static final blacklist MAPPING_HAS_CCC_LCCC_WORD:I = 0x80

.field public static final blacklist MAPPING_HAS_RAW_MAPPING:I = 0x40

.field public static final blacklist MAPPING_LENGTH_MASK:I = 0x1f

.field public static final blacklist MAX_DELTA:I = 0x40

.field public static final blacklist MIN_NORMAL_MAYBE_YES:I = 0xfc00

.field public static final blacklist MIN_YES_YES_WITH_CC:I = 0xfe02

.field public static final blacklist OFFSET_SHIFT:I = 0x1

.field private static final blacklist segmentStarterMapper:Landroid/icu/util/CodePointMap$ValueFilter;


# instance fields
.field private blacklist canonIterData:Landroid/icu/util/CodePointTrie;

.field private greylist-max-o canonStartSets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/icu/text/UnicodeSet;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o centerNoNoDelta:I

.field private greylist-max-o dataVersion:Landroid/icu/util/VersionInfo;

.field private greylist-max-o extraData:Ljava/lang/String;

.field private greylist-max-o limitNoNo:I

.field private greylist-max-o maybeYesCompositions:Ljava/lang/String;

.field private greylist-max-o minCompNoMaybeCP:I

.field private greylist-max-o minDecompNoCP:I

.field private greylist-max-o minLcccCP:I

.field private greylist-max-o minMaybeYes:I

.field private greylist-max-o minNoNo:I

.field private greylist-max-o minNoNoCompBoundaryBefore:I

.field private greylist-max-o minNoNoCompNoMaybeCC:I

.field private greylist-max-o minNoNoEmpty:I

.field private greylist-max-o minYesNo:I

.field private greylist-max-o minYesNoMappingsOnly:I

.field private blacklist normTrie:Landroid/icu/util/CodePointTrie$Fast16;

.field private greylist-max-o smallFCD:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 32
    nop

    .line 457
    new-instance v0, Landroid/icu/impl/Normalizer2Impl$IsAcceptable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/Normalizer2Impl$IsAcceptable;-><init>(Landroid/icu/impl/Normalizer2Impl$IsAcceptable-IA;)V

    sput-object v0, Landroid/icu/impl/Normalizer2Impl;->IS_ACCEPTABLE:Landroid/icu/impl/Normalizer2Impl$IsAcceptable;

    .line 583
    new-instance v0, Landroid/icu/impl/Normalizer2Impl$1;

    invoke-direct {v0}, Landroid/icu/impl/Normalizer2Impl$1;-><init>()V

    sput-object v0, Landroid/icu/impl/Normalizer2Impl;->segmentStarterMapper:Landroid/icu/util/CodePointMap$ValueFilter;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 449
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private greylist-max-o addComposites(ILandroid/icu/text/UnicodeSet;)V
    .registers 7
    .param p1, "list"    # I
    .param p2, "set"    # Landroid/icu/text/UnicodeSet;

    .line 1933
    nop

    :cond_1
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1934
    .local v0, "firstUnit":I
    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_16

    .line 1935
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1936
    .local v1, "compositeAndFwd":I
    add-int/lit8 p1, p1, 0x2

    goto :goto_2f

    .line 1938
    .end local v1    # "compositeAndFwd":I
    :cond_16
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const v2, -0xffc1

    and-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x10

    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    add-int/lit8 v3, p1, 0x2

    .line 1939
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    or-int/2addr v1, v2

    .line 1940
    .restart local v1    # "compositeAndFwd":I
    add-int/lit8 p1, p1, 0x3

    .line 1942
    :goto_2f
    shr-int/lit8 v2, v1, 0x1

    .line 1943
    .local v2, "composite":I
    and-int/lit8 v3, v1, 0x1

    if-eqz v3, :cond_40

    .line 1944
    invoke-virtual {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v3

    invoke-direct {p0, v3}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result v3

    invoke-direct {p0, v3, p2}, Landroid/icu/impl/Normalizer2Impl;->addComposites(ILandroid/icu/text/UnicodeSet;)V

    .line 1946
    :cond_40
    invoke-virtual {p2, v2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 1947
    .end local v2    # "composite":I
    const v2, 0x8000

    and-int/2addr v2, v0

    if-eqz v2, :cond_1

    .line 1948
    return-void
.end method

.method private blacklist addToStartSet(Landroid/icu/util/MutableCodePointTrie;II)V
    .registers 9
    .param p1, "mutableTrie"    # Landroid/icu/util/MutableCodePointTrie;
    .param p2, "origin"    # I
    .param p3, "decompLead"    # I

    .line 2244
    invoke-virtual {p1, p3}, Landroid/icu/util/MutableCodePointTrie;->get(I)I

    move-result v0

    .line 2245
    .local v0, "canonValue":I
    const v1, 0x3fffff

    and-int/2addr v1, v0

    if-nez v1, :cond_12

    if-eqz p2, :cond_12

    .line 2248
    or-int v1, v0, p2

    invoke-virtual {p1, p3, v1}, Landroid/icu/util/MutableCodePointTrie;->set(II)V

    goto :goto_4b

    .line 2252
    :cond_12
    const/high16 v1, 0x200000

    and-int v2, v0, v1

    const v3, 0x1fffff

    if-nez v2, :cond_3d

    .line 2253
    and-int v2, v0, v3

    .line 2254
    .local v2, "firstOrigin":I
    const/high16 v3, -0x200000

    and-int/2addr v3, v0

    or-int/2addr v1, v3

    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    or-int v0, v1, v3

    .line 2255
    invoke-virtual {p1, p3, v0}, Landroid/icu/util/MutableCodePointTrie;->set(II)V

    .line 2256
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    new-instance v3, Landroid/icu/text/UnicodeSet;

    invoke-direct {v3}, Landroid/icu/text/UnicodeSet;-><init>()V

    move-object v4, v3

    .local v4, "set":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2257
    if-eqz v2, :cond_3c

    .line 2258
    invoke-virtual {v4, v2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 2260
    .end local v2    # "firstOrigin":I
    :cond_3c
    goto :goto_48

    .line 2261
    .end local v4    # "set":Landroid/icu/text/UnicodeSet;
    :cond_3d
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    and-int v2, v0, v3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/icu/text/UnicodeSet;

    .line 2263
    .restart local v4    # "set":Landroid/icu/text/UnicodeSet;
    :goto_48
    invoke-virtual {v4, p2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 2265
    .end local v4    # "set":Landroid/icu/text/UnicodeSet;
    :goto_4b
    return-void
.end method

.method private static greylist-max-o combine(Ljava/lang/String;II)I
    .registers 9
    .param p0, "compositions"    # Ljava/lang/String;
    .param p1, "list"    # I
    .param p2, "trail"    # I

    .line 1884
    const/16 v0, 0x3400

    if-ge p2, v0, :cond_32

    .line 1887
    shl-int/lit8 v0, p2, 0x1

    .line 1888
    .local v0, "key1":I
    :goto_6
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    move v2, v1

    .local v2, "firstUnit":I
    if-le v0, v1, :cond_13

    .line 1889
    and-int/lit8 v1, v2, 0x1

    add-int/lit8 v1, v1, 0x2

    add-int/2addr p1, v1

    goto :goto_6

    .line 1891
    :cond_13
    and-int/lit16 v1, v2, 0x7ffe

    if-ne v0, v1, :cond_76

    .line 1892
    and-int/lit8 v1, v2, 0x1

    if-eqz v1, :cond_2b

    .line 1893
    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    add-int/lit8 v3, p1, 0x2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    or-int/2addr v1, v3

    return v1

    .line 1895
    :cond_2b
    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    return v1

    .line 1901
    .end local v0    # "key1":I
    .end local v2    # "firstUnit":I
    :cond_32
    shr-int/lit8 v1, p2, 0x9

    and-int/lit8 v1, v1, -0x2

    add-int/2addr v0, v1

    .line 1902
    .restart local v0    # "key1":I
    shl-int/lit8 v1, p2, 0x6

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 1905
    .local v1, "key2":I
    :goto_3d
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move v3, v2

    .local v3, "firstUnit":I
    if-le v0, v2, :cond_4a

    .line 1906
    and-int/lit8 v2, v3, 0x1

    add-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    goto :goto_3d

    .line 1907
    :cond_4a
    and-int/lit16 v2, v3, 0x7ffe

    if-ne v0, v2, :cond_75

    .line 1908
    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move v4, v2

    .local v4, "secondUnit":I
    if-le v1, v2, :cond_61

    .line 1909
    const v2, 0x8000

    and-int/2addr v2, v3

    if-eqz v2, :cond_5e

    .line 1910
    goto :goto_75

    .line 1912
    :cond_5e
    add-int/lit8 p1, p1, 0x3

    goto :goto_3d

    .line 1914
    :cond_61
    const v2, 0xffc0

    and-int/2addr v2, v4

    if-ne v1, v2, :cond_75

    .line 1915
    const v2, -0xffc1

    and-int/2addr v2, v4

    shl-int/lit8 v2, v2, 0x10

    add-int/lit8 v5, p1, 0x2

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    or-int/2addr v2, v5

    return v2

    .line 1924
    .end local v1    # "key2":I
    .end local v4    # "secondUnit":I
    :cond_75
    :goto_75
    move v2, v3

    .end local v3    # "firstUnit":I
    .restart local v2    # "firstUnit":I
    :cond_76
    const/4 v1, -0x1

    return v1
.end method

.method private greylist-max-o decompose(IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .registers 16
    .param p1, "c"    # I
    .param p2, "norm16"    # I
    .param p3, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1826
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-lt p2, v0, :cond_1a

    .line 1827
    invoke-direct {p0, p2}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1828
    invoke-static {p2}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v0

    invoke-virtual {p3, p1, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(II)V

    .line 1829
    return-void

    .line 1832
    :cond_12
    invoke-direct {p0, p1, p2}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    .line 1833
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result p2

    .line 1835
    :cond_1a
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ge p2, v0, :cond_23

    .line 1837
    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(II)V

    goto :goto_60

    .line 1838
    :cond_23
    invoke-direct {p0, p2}, Landroid/icu/impl/Normalizer2Impl;->isHangulLV(I)Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-direct {p0, p2}, Landroid/icu/impl/Normalizer2Impl;->isHangulLVT(I)Z

    move-result v0

    if-eqz v0, :cond_30

    goto :goto_5d

    .line 1843
    :cond_30
    shr-int/lit8 v0, p2, 0x1

    .line 1844
    .local v0, "mapping":I
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1845
    .local v1, "firstUnit":I
    and-int/lit8 v2, v1, 0x1f

    .line 1847
    .local v2, "length":I
    shr-int/lit8 v10, v1, 0x8

    .line 1848
    .local v10, "trailCC":I
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_4c

    .line 1849
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    shr-int/lit8 v3, v3, 0x8

    move v11, v3

    .local v3, "leadCC":I
    goto :goto_4e

    .line 1851
    .end local v3    # "leadCC":I
    :cond_4c
    const/4 v3, 0x0

    move v11, v3

    .line 1853
    .local v11, "leadCC":I
    :goto_4e
    add-int/lit8 v0, v0, 0x1

    .line 1854
    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v6, v0, v2

    const/4 v7, 0x1

    move-object v3, p3

    move v5, v0

    move v8, v11

    move v9, v10

    invoke-virtual/range {v3 .. v9}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;IIZII)V

    goto :goto_60

    .line 1840
    .end local v0    # "mapping":I
    .end local v1    # "firstUnit":I
    .end local v2    # "length":I
    .end local v10    # "trailCC":I
    .end local v11    # "leadCC":I
    :cond_5d
    :goto_5d
    invoke-static {p1, p3}, Landroid/icu/impl/Normalizer2Impl$Hangul;->decompose(ILjava/lang/Appendable;)I

    .line 1856
    :goto_60
    return-void
.end method

.method private greylist-max-o decomposeShort(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I
    .registers 10
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "stopAtCompBoundary"    # Z
    .param p5, "onlyContiguous"    # Z
    .param p6, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1807
    nop

    :goto_1
    if-ge p2, p3, :cond_2d

    .line 1808
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 1809
    .local v0, "c":I
    if-eqz p4, :cond_e

    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    if-ge v0, v1, :cond_e

    .line 1810
    return p2

    .line 1812
    :cond_e
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    .line 1813
    .local v1, "norm16":I
    if-eqz p4, :cond_1b

    invoke-direct {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 1814
    return p2

    .line 1816
    :cond_1b
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr p2, v2

    .line 1817
    invoke-direct {p0, v0, v1, p6}, Landroid/icu/impl/Normalizer2Impl;->decompose(IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    .line 1818
    if-eqz p4, :cond_2c

    invoke-direct {p0, v1, p5}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 1819
    return p2

    .line 1821
    .end local v0    # "c":I
    .end local v1    # "norm16":I
    :cond_2c
    goto :goto_1

    .line 1822
    :cond_2d
    return p2
.end method

.method private greylist-max-o findNextCompBoundary(Ljava/lang/CharSequence;IIZ)I
    .registers 8
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "p"    # I
    .param p3, "limit"    # I
    .param p4, "onlyContiguous"    # Z

    .line 2193
    nop

    :goto_1
    if-ge p2, p3, :cond_21

    .line 2194
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2195
    .local v0, "c":I
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v1, v0}, Landroid/icu/util/CodePointTrie$Fast16;->get(I)I

    move-result v1

    .line 2196
    .local v1, "norm16":I
    invoke-direct {p0, v0, v1}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(II)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 2197
    goto :goto_21

    .line 2199
    :cond_14
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr p2, v2

    .line 2200
    invoke-direct {p0, v1, p4}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 2201
    goto :goto_21

    .line 2203
    .end local v0    # "c":I
    .end local v1    # "norm16":I
    :cond_20
    goto :goto_1

    .line 2204
    :cond_21
    :goto_21
    return p2
.end method

.method private greylist-max-o findNextFCDBoundary(Ljava/lang/CharSequence;II)I
    .registers 7
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "p"    # I
    .param p3, "limit"    # I

    .line 2222
    nop

    :goto_1
    if-ge p2, p3, :cond_24

    .line 2223
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2225
    .local v0, "c":I
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minLcccCP:I

    if-lt v0, v1, :cond_24

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    move v2, v1

    .local v2, "norm16":I
    invoke-virtual {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryBefore(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2226
    goto :goto_24

    .line 2228
    :cond_17
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    add-int/2addr p2, v1

    .line 2229
    invoke-virtual {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryAfter(I)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 2230
    goto :goto_24

    .line 2232
    .end local v0    # "c":I
    .end local v2    # "norm16":I
    :cond_23
    goto :goto_1

    .line 2233
    :cond_24
    :goto_24
    return p2
.end method

.method private greylist-max-o findPreviousCompBoundary(Ljava/lang/CharSequence;IZ)I
    .registers 7
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "p"    # I
    .param p3, "onlyContiguous"    # Z

    .line 2179
    nop

    :goto_1
    if-lez p2, :cond_1f

    .line 2180
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2181
    .local v0, "c":I
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    .line 2182
    .local v1, "norm16":I
    invoke-direct {p0, v1, p3}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 2183
    goto :goto_1f

    .line 2185
    :cond_12
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    sub-int/2addr p2, v2

    .line 2186
    invoke-direct {p0, v0, v1}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(II)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 2187
    goto :goto_1f

    .line 2189
    .end local v0    # "c":I
    .end local v1    # "norm16":I
    :cond_1e
    goto :goto_1

    .line 2190
    :cond_1f
    :goto_1f
    return p2
.end method

.method private greylist-max-o findPreviousFCDBoundary(Ljava/lang/CharSequence;I)I
    .registers 6
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "p"    # I

    .line 2208
    nop

    :goto_1
    if-lez p2, :cond_24

    .line 2209
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2211
    .local v0, "c":I
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    if-lt v0, v1, :cond_24

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v1

    move v2, v1

    .local v2, "norm16":I
    invoke-virtual {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryAfter(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2212
    goto :goto_24

    .line 2214
    :cond_17
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    sub-int/2addr p2, v1

    .line 2215
    invoke-virtual {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryBefore(I)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 2216
    goto :goto_24

    .line 2218
    .end local v0    # "c":I
    .end local v2    # "norm16":I
    :cond_23
    goto :goto_1

    .line 2219
    :cond_24
    :goto_24
    return p2
.end method

.method private greylist-max-o getCCFromNoNo(I)I
    .registers 5
    .param p1, "norm16"    # I

    .line 1733
    shr-int/lit8 v0, p1, 0x1

    .line 1734
    .local v0, "mapping":I
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_17

    .line 1735
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    and-int/lit16 v1, v1, 0xff

    return v1

    .line 1737
    :cond_17
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist getCCFromNormalYesOrMaybe(I)I
    .registers 2
    .param p0, "norm16"    # I

    .line 728
    shr-int/lit8 v0, p0, 0x1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public static blacklist getCCFromYesOrMaybe(I)I
    .registers 2
    .param p0, "norm16"    # I

    .line 731
    const v0, 0xfc00

    if-lt p0, v0, :cond_a

    invoke-static {p0}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNormalYesOrMaybe(I)I

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private greylist-max-o getCompositionsList(I)I
    .registers 3
    .param p1, "norm16"    # I

    .line 1793
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1794
    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForDecompYes(I)I

    move-result v0

    goto :goto_f

    .line 1795
    :cond_b
    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result v0

    .line 1793
    :goto_f
    return v0
.end method

.method private greylist-max-o getCompositionsListForComposite(I)I
    .registers 6
    .param p1, "norm16"    # I

    .line 1778
    const v0, 0xfc00

    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p1

    shr-int/lit8 v0, v0, 0x1

    .line 1779
    .local v0, "list":I
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1780
    .local v1, "firstUnit":I
    add-int/lit8 v2, v0, 0x1

    and-int/lit8 v3, v1, 0x1f

    add-int/2addr v2, v3

    return v2
.end method

.method private greylist-max-o getCompositionsListForDecompYes(I)I
    .registers 4
    .param p1, "norm16"    # I

    .line 1761
    const/4 v0, 0x2

    if-lt p1, v0, :cond_14

    const v0, 0xfc00

    if-gt v0, p1, :cond_9

    goto :goto_14

    .line 1764
    :cond_9
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int v1, p1, v1

    move p1, v1

    if-gez v1, :cond_11

    .line 1768
    add-int/2addr p1, v0

    .line 1770
    :cond_11
    shr-int/lit8 v0, p1, 0x1

    return v0

    .line 1762
    :cond_14
    :goto_14
    const/4 v0, -0x1

    return v0
.end method

.method private greylist-max-o getCompositionsListForMaybe(I)I
    .registers 3
    .param p1, "norm16"    # I

    .line 1786
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int v0, p1, v0

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private greylist-max-o getPreviousTrailCC(Ljava/lang/CharSequence;II)I
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "p"    # I

    .line 2237
    if-ne p2, p3, :cond_4

    .line 2238
    const/4 v0, 0x0

    return v0

    .line 2240
    :cond_4
    invoke-static {p1, p3}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v0

    return v0
.end method

.method private greylist-max-o hangulLVT()I
    .registers 2

    .line 1697
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNoMappingsOnly:I

    or-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private greylist-max-o hasCompBoundaryAfter(Ljava/lang/CharSequence;IIZ)Z
    .registers 6
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "p"    # I
    .param p4, "onlyContiguous"    # Z

    .line 2170
    if-eq p2, p3, :cond_f

    invoke-static {p1, p3}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    invoke-virtual {p0, v0, p4}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryAfter(IZ)Z

    move-result v0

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

.method private greylist-max-o hasCompBoundaryBefore(II)Z
    .registers 4
    .param p1, "c"    # I
    .param p2, "norm16"    # I

    .line 2157
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    if-lt p1, v0, :cond_d

    invoke-direct {p0, p2}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method private greylist-max-o hasCompBoundaryBefore(Ljava/lang/CharSequence;II)Z
    .registers 5
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I

    .line 2163
    if-eq p2, p3, :cond_f

    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(I)Z

    move-result v0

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

.method private greylist-max-o isCompYesAndZeroCC(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1702
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-ge p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private greylist-max-o isDecompNoAlgorithmic(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1725
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-lt p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private greylist-max-o isDecompYesAndZeroCC(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1713
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_15

    const v0, 0xfe00

    if-eq p1, v0, :cond_15

    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_13

    const v0, 0xfc00

    if-gt p1, v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method private greylist-max-o isHangulLV(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1698
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ne p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private greylist-max-o isHangulLVT(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1700
    invoke-direct {p0}, Landroid/icu/impl/Normalizer2Impl;->hangulLVT()I

    move-result v0

    if-ne p1, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static greylist-max-o isInert(I)Z
    .registers 2
    .param p0, "norm16"    # I

    .line 1694
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static greylist-max-o isJamoL(I)Z
    .registers 2
    .param p0, "norm16"    # I

    .line 1695
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method private static greylist-max-o isJamoVT(I)Z
    .registers 2
    .param p0, "norm16"    # I

    .line 1696
    const v0, 0xfe00

    if-ne p0, v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private greylist-max-o isMaybe(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1692
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_b

    const v0, 0xfe00

    if-gt p1, v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private greylist-max-o isMaybeOrNonZeroCC(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1693
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-lt p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private greylist-max-o isMostDecompYesAndZeroCC(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 1723
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_11

    const v0, 0xfc00

    if-eq p1, v0, :cond_11

    const v0, 0xfe00

    if-ne p1, v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method private greylist-max-o isTrailCC01ForCompBoundaryAfter(I)Z
    .registers 4
    .param p1, "norm16"    # I

    .line 2174
    invoke-static {p1}, Landroid/icu/impl/Normalizer2Impl;->isInert(I)Z

    move-result v0

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v0

    if-eqz v0, :cond_12

    and-int/lit8 v0, p1, 0x6

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1f

    goto :goto_21

    :cond_12
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    shr-int/lit8 v1, p1, 0x1

    .line 2175
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x1ff

    if-gt v0, v1, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 v0, 0x1

    .line 2174
    :goto_22
    return v0
.end method

.method private greylist-max-o mapAlgorithmic(II)I
    .registers 5
    .param p1, "c"    # I
    .param p2, "norm16"    # I

    .line 1751
    shr-int/lit8 v0, p2, 0x3

    add-int/2addr v0, p1

    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->centerNoNoDelta:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private greylist-max-o norm16HasCompBoundaryAfter(IZ)Z
    .registers 4
    .param p1, "norm16"    # I
    .param p2, "onlyContiguous"    # Z

    .line 2166
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_e

    if-eqz p2, :cond_c

    .line 2167
    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isTrailCC01ForCompBoundaryAfter(I)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 2166
    :goto_f
    return v0
.end method

.method private greylist-max-o norm16HasCompBoundaryBefore(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 2160
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompNoMaybeCC:I

    if-lt p1, v0, :cond_d

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isAlgorithmicNoNo(I)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method private greylist-max-o recompose(Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;IZ)V
    .registers 20
    .param p1, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;
    .param p2, "recomposeStartIndex"    # I
    .param p3, "onlyContiguous"    # Z

    .line 1961
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1962
    .local v1, "sb":Ljava/lang/StringBuilder;
    move/from16 v2, p2

    .line 1963
    .local v2, "p":I
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ne v2, v3, :cond_f

    .line 1964
    return-void

    .line 1976
    :cond_f
    const/4 v3, -0x1

    .line 1977
    .local v3, "compositionsList":I
    const/4 v4, -0x1

    .line 1978
    .local v4, "starter":I
    const/4 v5, 0x0

    .line 1979
    .local v5, "starterIsSupplementary":Z
    const/4 v6, 0x0

    .line 1982
    .local v6, "prevCC":I
    :cond_13
    :goto_13
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->codePointAt(I)I

    move-result v7

    .line 1983
    .local v7, "c":I
    invoke-static {v7}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v2, v8

    .line 1984
    invoke-virtual {v0, v7}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v8

    .line 1985
    .local v8, "norm16":I
    invoke-static {v8}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v9

    .line 1986
    .local v9, "cc":I
    nop

    .line 1987
    invoke-direct {v0, v8}, Landroid/icu/impl/Normalizer2Impl;->isMaybe(I)Z

    move-result v10

    const v11, 0xffff

    if-eqz v10, :cond_e7

    if-ltz v3, :cond_e7

    if-lt v6, v9, :cond_34

    if-nez v6, :cond_e7

    .line 1993
    :cond_34
    invoke-static {v8}, Landroid/icu/impl/Normalizer2Impl;->isJamoVT(I)Z

    move-result v10

    if-eqz v10, :cond_7d

    .line 1995
    const/16 v10, 0x11a7

    if-ge v7, v10, :cond_73

    .line 1997
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v11

    add-int/lit16 v11, v11, -0x1100

    int-to-char v11, v11

    .line 1998
    .local v11, "prev":C
    const/16 v12, 0x13

    if-ge v11, v12, :cond_73

    .line 1999
    add-int/lit8 v12, v2, -0x1

    .line 2000
    .local v12, "pRemove":I
    mul-int/lit8 v13, v11, 0x15

    add-int/lit16 v14, v7, -0x1161

    add-int/2addr v13, v14

    const/16 v14, 0x1c

    mul-int/2addr v13, v14

    const v15, 0xac00

    add-int/2addr v13, v15

    int-to-char v13, v13

    .line 2005
    .local v13, "syllable":C
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    if-eq v2, v15, :cond_6c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v15

    sub-int/2addr v15, v10

    int-to-char v10, v15

    move v15, v10

    .local v15, "t":C
    if-ge v10, v14, :cond_6c

    .line 2006
    add-int/lit8 v2, v2, 0x1

    .line 2007
    add-int v10, v13, v15

    int-to-char v13, v10

    .line 2009
    .end local v15    # "t":C
    :cond_6c
    invoke-virtual {v1, v4, v13}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2011
    invoke-virtual {v1, v12, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 2012
    move v2, v12

    .line 2021
    .end local v11    # "prev":C
    .end local v12    # "pRemove":I
    .end local v13    # "syllable":C
    :cond_73
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-ne v2, v10, :cond_7b

    .line 2022
    goto/16 :goto_ef

    .line 2024
    :cond_7b
    const/4 v3, -0x1

    .line 2025
    goto :goto_13

    .line 2026
    :cond_7d
    iget-object v10, v0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-static {v10, v3, v7}, Landroid/icu/impl/Normalizer2Impl;->combine(Ljava/lang/String;II)I

    move-result v10

    move v12, v10

    .local v12, "compositeAndFwd":I
    if-ltz v10, :cond_e7

    .line 2028
    shr-int/lit8 v10, v12, 0x1

    .line 2031
    .local v10, "composite":I
    invoke-static {v7}, Ljava/lang/Character;->charCount(I)I

    move-result v13

    sub-int v13, v2, v13

    .line 2032
    .local v13, "pRemove":I
    invoke-virtual {v1, v13, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 2033
    move v2, v13

    .line 2035
    if-eqz v5, :cond_b4

    .line 2036
    if-le v10, v11, :cond_a7

    .line 2038
    invoke-static {v10}, Landroid/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v11

    invoke-virtual {v1, v4, v11}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2039
    add-int/lit8 v11, v4, 0x1

    invoke-static {v10}, Landroid/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v14

    invoke-virtual {v1, v11, v14}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_ce

    .line 2041
    :cond_a7
    int-to-char v11, v7

    invoke-virtual {v1, v4, v11}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2042
    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 2045
    const/4 v5, 0x0

    .line 2046
    add-int/lit8 v2, v2, -0x1

    goto :goto_ce

    .line 2048
    :cond_b4
    if-le v10, v11, :cond_ca

    .line 2051
    const/4 v5, 0x1

    .line 2052
    invoke-static {v10}, Landroid/icu/text/UTF16;->getLeadSurrogate(I)C

    move-result v11

    invoke-virtual {v1, v4, v11}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2053
    add-int/lit8 v11, v4, 0x1

    invoke-static {v10}, Landroid/icu/text/UTF16;->getTrailSurrogate(I)C

    move-result v14

    invoke-virtual {v1, v11, v14}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 2054
    add-int/lit8 v2, v2, 0x1

    goto :goto_ce

    .line 2057
    :cond_ca
    int-to-char v11, v10

    invoke-virtual {v1, v4, v11}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 2062
    :goto_ce
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-ne v2, v11, :cond_d5

    .line 2063
    goto :goto_ef

    .line 2066
    :cond_d5
    and-int/lit8 v11, v12, 0x1

    if-eqz v11, :cond_e4

    .line 2067
    nop

    .line 2068
    invoke-virtual {v0, v10}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v11

    invoke-direct {v0, v11}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForComposite(I)I

    move-result v3

    goto/16 :goto_13

    .line 2070
    :cond_e4
    const/4 v3, -0x1

    .line 2074
    goto/16 :goto_13

    .line 2079
    .end local v10    # "composite":I
    .end local v12    # "compositeAndFwd":I
    .end local v13    # "pRemove":I
    :cond_e7
    move v6, v9

    .line 2080
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-ne v2, v10, :cond_f3

    .line 2081
    nop

    .line 2102
    :goto_ef
    invoke-virtual/range {p1 .. p1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->flush()V

    .line 2103
    return-void

    .line 2085
    :cond_f3
    if-nez v9, :cond_108

    .line 2087
    invoke-direct {v0, v8}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForDecompYes(I)I

    move-result v10

    move v3, v10

    if-ltz v10, :cond_13

    .line 2089
    if-gt v7, v11, :cond_103

    .line 2090
    const/4 v5, 0x0

    .line 2091
    add-int/lit8 v4, v2, -0x1

    goto/16 :goto_13

    .line 2093
    :cond_103
    const/4 v5, 0x1

    .line 2094
    add-int/lit8 v4, v2, -0x2

    goto/16 :goto_13

    .line 2097
    :cond_108
    if-eqz p3, :cond_13

    .line 2099
    const/4 v3, -0x1

    goto/16 :goto_13
.end method


# virtual methods
.method public blacklist addCanonIterPropertyStarts(Landroid/icu/text/UnicodeSet;)V
    .registers 6
    .param p1, "set"    # Landroid/icu/text/UnicodeSet;

    .line 574
    invoke-virtual {p0}, Landroid/icu/impl/Normalizer2Impl;->ensureCanonIterData()Landroid/icu/impl/Normalizer2Impl;

    .line 576
    const/4 v0, 0x0

    .line 577
    .local v0, "start":I
    new-instance v1, Landroid/icu/util/CodePointMap$Range;

    invoke-direct {v1}, Landroid/icu/util/CodePointMap$Range;-><init>()V

    .line 578
    .local v1, "range":Landroid/icu/util/CodePointMap$Range;
    :goto_9
    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->canonIterData:Landroid/icu/util/CodePointTrie;

    sget-object v3, Landroid/icu/impl/Normalizer2Impl;->segmentStarterMapper:Landroid/icu/util/CodePointMap$ValueFilter;

    invoke-virtual {v2, v0, v3, v1}, Landroid/icu/util/CodePointTrie;->getRange(ILandroid/icu/util/CodePointMap$ValueFilter;Landroid/icu/util/CodePointMap$Range;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 579
    invoke-virtual {p1, v0}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 580
    invoke-virtual {v1}, Landroid/icu/util/CodePointMap$Range;->getEnd()I

    move-result v2

    add-int/lit8 v0, v2, 0x1

    goto :goto_9

    .line 582
    :cond_1d
    return-void
.end method

.method public blacklist addLcccChars(Landroid/icu/text/UnicodeSet;)V
    .registers 9
    .param p1, "set"    # Landroid/icu/text/UnicodeSet;

    .line 523
    const/4 v0, 0x0

    .line 524
    .local v0, "start":I
    new-instance v6, Landroid/icu/util/CodePointMap$Range;

    invoke-direct {v6}, Landroid/icu/util/CodePointMap$Range;-><init>()V

    .line 525
    .local v6, "range":Landroid/icu/util/CodePointMap$Range;
    :goto_6
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    sget-object v3, Landroid/icu/util/CodePointMap$RangeOption;->FIXED_LEAD_SURROGATES:Landroid/icu/util/CodePointMap$RangeOption;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/icu/util/CodePointTrie$Fast16;->getRange(ILandroid/icu/util/CodePointMap$RangeOption;ILandroid/icu/util/CodePointMap$ValueFilter;Landroid/icu/util/CodePointMap$Range;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 527
    invoke-virtual {v6}, Landroid/icu/util/CodePointMap$Range;->getEnd()I

    move-result v1

    .line 528
    .local v1, "end":I
    invoke-virtual {v6}, Landroid/icu/util/CodePointMap$Range;->getValue()I

    move-result v2

    .line 529
    .local v2, "norm16":I
    const v3, 0xfc00

    if-le v2, v3, :cond_29

    const v3, 0xfe00

    if-eq v2, v3, :cond_29

    .line 530
    invoke-virtual {p1, v0, v1}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    goto :goto_3c

    .line 531
    :cond_29
    iget v3, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompNoMaybeCC:I

    if-gt v3, v2, :cond_3c

    iget v3, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-ge v2, v3, :cond_3c

    .line 532
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v3

    .line 533
    .local v3, "fcd16":I
    const/16 v4, 0xff

    if-le v3, v4, :cond_3c

    invoke-virtual {p1, v0, v1}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    .line 535
    .end local v3    # "fcd16":I
    :cond_3c
    :goto_3c
    add-int/lit8 v0, v1, 0x1

    .line 536
    .end local v1    # "end":I
    .end local v2    # "norm16":I
    goto :goto_6

    .line 537
    :cond_3f
    return-void
.end method

.method public blacklist addPropertyStarts(Landroid/icu/text/UnicodeSet;)V
    .registers 9
    .param p1, "set"    # Landroid/icu/text/UnicodeSet;

    .line 541
    const/4 v0, 0x0

    .line 542
    .local v0, "start":I
    new-instance v6, Landroid/icu/util/CodePointMap$Range;

    invoke-direct {v6}, Landroid/icu/util/CodePointMap$Range;-><init>()V

    .line 543
    .local v6, "range":Landroid/icu/util/CodePointMap$Range;
    :goto_6
    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    sget-object v3, Landroid/icu/util/CodePointMap$RangeOption;->FIXED_LEAD_SURROGATES:Landroid/icu/util/CodePointMap$RangeOption;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/icu/util/CodePointTrie$Fast16;->getRange(ILandroid/icu/util/CodePointMap$RangeOption;ILandroid/icu/util/CodePointMap$ValueFilter;Landroid/icu/util/CodePointMap$Range;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 545
    invoke-virtual {v6}, Landroid/icu/util/CodePointMap$Range;->getEnd()I

    move-result v1

    .line 546
    .local v1, "end":I
    invoke-virtual {v6}, Landroid/icu/util/CodePointMap$Range;->getValue()I

    move-result v2

    .line 547
    .local v2, "value":I
    invoke-virtual {p1, v0}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 548
    if-eq v0, v1, :cond_3e

    invoke-virtual {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isAlgorithmicNoNo(I)Z

    move-result v3

    if-eqz v3, :cond_3e

    and-int/lit8 v3, v2, 0x6

    const/4 v4, 0x2

    if-le v3, v4, :cond_3e

    .line 552
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v3

    .line 553
    .local v3, "prevFCD16":I
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    if-gt v0, v1, :cond_3e

    .line 554
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v4

    .line 555
    .local v4, "fcd16":I
    if-eq v4, v3, :cond_3d

    .line 556
    invoke-virtual {p1, v0}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 557
    move v3, v4

    .line 559
    .end local v4    # "fcd16":I
    :cond_3d
    goto :goto_2f

    .line 561
    .end local v3    # "prevFCD16":I
    :cond_3e
    add-int/lit8 v0, v1, 0x1

    .line 562
    .end local v1    # "end":I
    .end local v2    # "value":I
    goto :goto_6

    .line 565
    :cond_41
    const v1, 0xac00

    .local v1, "c":I
    :goto_44
    const v2, 0xd7a4

    if-ge v1, v2, :cond_54

    .line 566
    invoke-virtual {p1, v1}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 567
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 565
    add-int/lit8 v1, v1, 0x1c

    goto :goto_44

    .line 569
    .end local v1    # "c":I
    :cond_54
    invoke-virtual {p1, v2}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 570
    return-void
.end method

.method public blacklist compose(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z
    .registers 25
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "onlyContiguous"    # Z
    .param p5, "doCompose"    # Z
    .param p6, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1108
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p6

    move/from16 v0, p2

    .line 1109
    .local v0, "prevBoundary":I
    iget v12, v7, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    move v13, v0

    .line 1115
    .end local p2    # "src":I
    .local v0, "src":I
    .local v12, "minNoMaybeCP":I
    .local v13, "prevBoundary":I
    :goto_f
    const/4 v1, 0x0

    .line 1116
    .local v1, "c":I
    const/4 v2, 0x0

    .line 1118
    .local v2, "norm16":I
    :goto_11
    const/4 v3, 0x1

    if-ne v0, v9, :cond_1c

    .line 1119
    if-eq v13, v9, :cond_1b

    if-eqz p5, :cond_1b

    .line 1120
    invoke-virtual {v11, v8, v13, v9}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1122
    :cond_1b
    return v3

    .line 1124
    :cond_1c
    invoke-interface {v8, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    move v1, v4

    if-lt v4, v12, :cond_206

    iget-object v4, v7, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    .line 1125
    invoke-virtual {v4, v1}, Landroid/icu/util/CodePointTrie$Fast16;->bmpGet(I)I

    move-result v4

    move v2, v4

    invoke-direct {v7, v4}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v4

    if-eqz v4, :cond_32

    goto/16 :goto_206

    .line 1129
    :cond_32
    add-int/lit8 v4, v0, 0x1

    .line 1130
    .local v0, "prevSrc":I
    .local v4, "src":I
    invoke-static {v1}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isLeadSurrogate(I)Z

    move-result v5

    if-nez v5, :cond_3b

    .line 1131
    goto :goto_5c

    .line 1134
    :cond_3b
    if-eq v4, v9, :cond_201

    invoke-interface {v8, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    move v6, v5

    .local v6, "c2":C
    invoke-static {v5}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v5

    if-eqz v5, :cond_201

    .line 1135
    add-int/lit8 v4, v4, 0x1

    .line 1136
    int-to-char v5, v1

    invoke-static {v5, v6}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    .line 1137
    iget-object v5, v7, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v5, v1}, Landroid/icu/util/CodePointTrie$Fast16;->suppGet(I)I

    move-result v2

    .line 1138
    invoke-direct {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v5

    if-nez v5, :cond_201

    .line 1139
    nop

    .line 1152
    .end local v6    # "c2":C
    :goto_5c
    invoke-direct {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v5

    const/4 v14, 0x0

    if-nez v5, :cond_cc

    .line 1153
    if-nez p5, :cond_66

    .line 1154
    return v14

    .line 1158
    :cond_66
    invoke-direct {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v3

    if-eqz v3, :cond_87

    .line 1161
    invoke-direct {v7, v2, v10}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v3

    if-nez v3, :cond_78

    .line 1162
    invoke-direct {v7, v8, v4, v9}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(Ljava/lang/CharSequence;II)Z

    move-result v3

    if-eqz v3, :cond_19b

    .line 1163
    :cond_78
    if-eq v13, v0, :cond_7d

    .line 1164
    invoke-virtual {v11, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1166
    :cond_7d
    invoke-direct {v7, v1, v2}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v3

    invoke-virtual {v11, v3, v14}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(II)V

    .line 1167
    move v13, v4

    .line 1168
    move v0, v4

    goto :goto_f

    .line 1170
    :cond_87
    iget v3, v7, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompBoundaryBefore:I

    if-ge v2, v3, :cond_b3

    .line 1172
    invoke-direct {v7, v2, v10}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v3

    if-nez v3, :cond_97

    .line 1173
    invoke-direct {v7, v8, v4, v9}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(Ljava/lang/CharSequence;II)Z

    move-result v3

    if-eqz v3, :cond_19b

    .line 1174
    :cond_97
    if-eq v13, v0, :cond_9c

    .line 1175
    invoke-virtual {v11, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1177
    :cond_9c
    shr-int/lit8 v3, v2, 0x1

    .line 1178
    .local v3, "mapping":I
    iget-object v5, v7, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "mapping":I
    .local v6, "mapping":I
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit8 v3, v3, 0x1f

    .line 1179
    .local v3, "length":I
    iget-object v5, v7, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v14, v6, v3

    invoke-virtual {v11, v5, v6, v14}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1180
    move v13, v4

    .line 1181
    move v0, v4

    goto/16 :goto_f

    .line 1183
    .end local v3    # "length":I
    .end local v6    # "mapping":I
    :cond_b3
    iget v3, v7, Landroid/icu/impl/Normalizer2Impl;->minNoNoEmpty:I

    if-lt v2, v3, :cond_19b

    .line 1187
    invoke-direct {v7, v8, v4, v9}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(Ljava/lang/CharSequence;II)Z

    move-result v3

    if-nez v3, :cond_c3

    .line 1188
    invoke-direct {v7, v8, v13, v0, v10}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryAfter(Ljava/lang/CharSequence;IIZ)Z

    move-result v3

    if-eqz v3, :cond_19b

    .line 1189
    :cond_c3
    if-eq v13, v0, :cond_c8

    .line 1190
    invoke-virtual {v11, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1192
    :cond_c8
    move v13, v4

    .line 1193
    move v0, v4

    goto/16 :goto_f

    .line 1198
    :cond_cc
    invoke-static {v2}, Landroid/icu/impl/Normalizer2Impl;->isJamoVT(I)Z

    move-result v5

    if-eqz v5, :cond_145

    if-eq v13, v0, :cond_145

    .line 1199
    add-int/lit8 v3, v0, -0x1

    invoke-interface {v8, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 1200
    .local v3, "prev":C
    const/16 v5, 0x11a7

    if-ge v1, v5, :cond_126

    .line 1203
    add-int/lit16 v6, v3, -0x1100

    int-to-char v6, v6

    .line 1204
    .local v6, "l":C
    const/16 v15, 0x13

    if-ge v6, v15, :cond_123

    .line 1205
    if-nez p5, :cond_e8

    .line 1206
    return v14

    .line 1209
    :cond_e8
    const/16 v15, 0x1c

    if-eq v4, v9, :cond_f9

    .line 1210
    invoke-interface {v8, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    sub-int/2addr v14, v5

    move v5, v14

    .local v5, "t":I
    if-lez v14, :cond_f9

    if-ge v5, v15, :cond_f9

    .line 1213
    add-int/lit8 v4, v4, 0x1

    goto :goto_102

    .line 1214
    .end local v5    # "t":I
    :cond_f9
    invoke-direct {v7, v8, v4, v9}, Landroid/icu/impl/Normalizer2Impl;->hasCompBoundaryBefore(Ljava/lang/CharSequence;II)Z

    move-result v5

    if-eqz v5, :cond_101

    .line 1216
    const/4 v5, 0x0

    .restart local v5    # "t":I
    goto :goto_102

    .line 1218
    .end local v5    # "t":I
    :cond_101
    const/4 v5, -0x1

    .line 1220
    .restart local v5    # "t":I
    :goto_102
    if-ltz v5, :cond_120

    .line 1221
    mul-int/lit8 v14, v6, 0x15

    move/from16 v16, v6

    .end local v6    # "l":C
    .local v16, "l":C
    add-int/lit16 v6, v1, -0x1161

    add-int/2addr v14, v6

    mul-int/2addr v14, v15

    const v6, 0xac00

    add-int/2addr v14, v6

    add-int/2addr v14, v5

    .line 1224
    .local v14, "syllable":I
    add-int/lit8 v0, v0, -0x1

    .line 1225
    if-eq v13, v0, :cond_118

    .line 1226
    invoke-virtual {v11, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1228
    :cond_118
    int-to-char v6, v14

    invoke-virtual {v11, v6}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(C)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1229
    move v13, v4

    .line 1230
    move v0, v4

    goto/16 :goto_f

    .line 1220
    .end local v14    # "syllable":I
    .end local v16    # "l":C
    .restart local v6    # "l":C
    :cond_120
    move/from16 v16, v6

    .end local v6    # "l":C
    .restart local v16    # "l":C
    goto :goto_142

    .line 1204
    .end local v5    # "t":I
    .end local v16    # "l":C
    .restart local v6    # "l":C
    :cond_123
    move/from16 v16, v6

    .end local v6    # "l":C
    .restart local v16    # "l":C
    goto :goto_142

    .line 1240
    .end local v16    # "l":C
    :cond_126
    invoke-static {v3}, Landroid/icu/impl/Normalizer2Impl$Hangul;->isHangulLV(I)Z

    move-result v6

    if-eqz v6, :cond_142

    .line 1243
    if-nez p5, :cond_130

    .line 1244
    const/4 v5, 0x0

    return v5

    .line 1246
    :cond_130
    add-int v6, v3, v1

    sub-int/2addr v6, v5

    .line 1247
    .local v6, "syllable":I
    add-int/lit8 v0, v0, -0x1

    .line 1248
    if-eq v13, v0, :cond_13a

    .line 1249
    invoke-virtual {v11, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1251
    :cond_13a
    int-to-char v5, v6

    invoke-virtual {v11, v5}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(C)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1252
    move v13, v4

    .line 1253
    move v0, v4

    goto/16 :goto_f

    .line 1240
    .end local v6    # "syllable":I
    :cond_142
    :goto_142
    nop

    .line 1257
    .end local v3    # "prev":C
    move v14, v4

    goto :goto_19c

    :cond_145
    const v5, 0xfe00

    if-le v2, v5, :cond_19b

    .line 1261
    invoke-static {v2}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNormalYesOrMaybe(I)I

    move-result v5

    .line 1262
    .local v5, "cc":I
    if-eqz v10, :cond_15a

    invoke-direct {v7, v8, v13, v0}, Landroid/icu/impl/Normalizer2Impl;->getPreviousTrailCC(Ljava/lang/CharSequence;II)I

    move-result v6

    if-le v6, v5, :cond_15a

    .line 1264
    if-nez p5, :cond_19b

    .line 1265
    const/4 v3, 0x0

    return v3

    .line 1272
    :cond_15a
    :goto_15a
    if-ne v4, v9, :cond_162

    .line 1273
    if-eqz p5, :cond_161

    .line 1274
    invoke-virtual {v11, v8, v13, v9}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1276
    :cond_161
    return v3

    .line 1278
    :cond_162
    move v6, v5

    .line 1279
    .local v6, "prevCC":I
    invoke-static {v8, v4}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1280
    iget-object v14, v7, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v14, v1}, Landroid/icu/util/CodePointTrie$Fast16;->get(I)I

    move-result v14

    .line 1281
    .local v14, "n16":I
    const v15, 0xfe02

    if-lt v14, v15, :cond_182

    .line 1282
    invoke-static {v14}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNormalYesOrMaybe(I)I

    move-result v5

    .line 1283
    if-le v6, v5, :cond_17c

    .line 1284
    if-nez p5, :cond_182

    .line 1285
    const/4 v3, 0x0

    return v3

    .line 1292
    :cond_17c
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v15

    add-int/2addr v4, v15

    .line 1293
    .end local v6    # "prevCC":I
    goto :goto_15a

    .line 1296
    :cond_182
    invoke-direct {v7, v14}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v3

    if-eqz v3, :cond_199

    .line 1297
    invoke-direct {v7, v14}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v3

    if-eqz v3, :cond_196

    .line 1298
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    add-int/2addr v3, v4

    move v0, v3

    .end local v4    # "src":I
    .local v3, "src":I
    goto/16 :goto_f

    .line 1297
    .end local v3    # "src":I
    .restart local v4    # "src":I
    :cond_196
    move v0, v4

    goto/16 :goto_f

    .line 1296
    :cond_199
    move v14, v4

    goto :goto_19c

    .line 1308
    .end local v5    # "cc":I
    .end local v14    # "n16":I
    :cond_19b
    move v14, v4

    .end local v4    # "src":I
    .local v14, "src":I
    :goto_19c
    if-eq v13, v0, :cond_1c5

    invoke-direct {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v3

    if-nez v3, :cond_1c5

    .line 1309
    invoke-static {v8, v0}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1310
    iget-object v3, v7, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v3, v1}, Landroid/icu/util/CodePointTrie$Fast16;->get(I)I

    move-result v2

    .line 1311
    invoke-direct {v7, v2, v10}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v3

    if-nez v3, :cond_1bf

    .line 1312
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    sub-int/2addr v0, v3

    move v15, v0

    move/from16 v16, v1

    move/from16 v17, v2

    goto :goto_1ca

    .line 1311
    :cond_1bf
    move v15, v0

    move/from16 v16, v1

    move/from16 v17, v2

    goto :goto_1ca

    .line 1315
    :cond_1c5
    move v15, v0

    move/from16 v16, v1

    move/from16 v17, v2

    .end local v0    # "prevSrc":I
    .end local v1    # "c":I
    .end local v2    # "norm16":I
    .local v15, "prevSrc":I
    .local v16, "c":I
    .local v17, "norm16":I
    :goto_1ca
    if-eqz p5, :cond_1d1

    if-eq v13, v15, :cond_1d1

    .line 1316
    invoke-virtual {v11, v8, v13, v15}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1318
    :cond_1d1
    invoke-virtual/range {p6 .. p6}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    .line 1320
    .local v6, "recomposeStartIndex":I
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v15

    move v3, v14

    move/from16 v5, p4

    move v9, v6

    .end local v6    # "recomposeStartIndex":I
    .local v9, "recomposeStartIndex":I
    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Landroid/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    .line 1323
    const/4 v4, 0x1

    move v2, v14

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Landroid/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    move-result v0

    .line 1325
    .end local v14    # "src":I
    .local v0, "src":I
    invoke-direct {v7, v11, v9, v10}, Landroid/icu/impl/Normalizer2Impl;->recompose(Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;IZ)V

    .line 1326
    if-nez p5, :cond_1fc

    .line 1327
    invoke-virtual {v11, v8, v15, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->equals(Ljava/lang/CharSequence;II)Z

    move-result v1

    if-nez v1, :cond_1f9

    .line 1328
    const/4 v1, 0x0

    return v1

    .line 1330
    :cond_1f9
    invoke-virtual/range {p6 .. p6}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->remove()V

    .line 1332
    :cond_1fc
    move v13, v0

    .line 1333
    .end local v9    # "recomposeStartIndex":I
    .end local v15    # "prevSrc":I
    .end local v16    # "c":I
    .end local v17    # "norm16":I
    move/from16 v9, p3

    goto/16 :goto_f

    .line 1142
    .local v0, "prevSrc":I
    .restart local v1    # "c":I
    .restart local v2    # "norm16":I
    .restart local v4    # "src":I
    :cond_201
    move/from16 v9, p3

    move v0, v4

    goto/16 :goto_11

    .line 1127
    .end local v4    # "src":I
    .local v0, "src":I
    :cond_206
    :goto_206
    add-int/lit8 v0, v0, 0x1

    move/from16 v9, p3

    goto/16 :goto_11
.end method

.method public blacklist composeAndAppend(Ljava/lang/CharSequence;ZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .registers 21
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "doCompose"    # Z
    .param p3, "onlyContiguous"    # Z
    .param p4, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1449
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p4

    const/4 v11, 0x0

    .local v11, "src":I
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v12

    .line 1450
    .local v12, "limit":I
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 1451
    const/4 v0, 0x0

    invoke-direct {v7, v8, v0, v12, v9}, Landroid/icu/impl/Normalizer2Impl;->findNextCompBoundary(Ljava/lang/CharSequence;IIZ)I

    move-result v13

    .line 1452
    .local v13, "firstStarterInSrc":I
    if-eqz v13, :cond_5b

    .line 1453
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1454
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v2

    .line 1453
    invoke-direct {v7, v1, v2, v9}, Landroid/icu/impl/Normalizer2Impl;->findPreviousCompBoundary(Ljava/lang/CharSequence;IZ)I

    move-result v14

    .line 1455
    .local v14, "lastStarterInDest":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v14

    add-int/2addr v2, v13

    add-int/lit8 v2, v2, 0x10

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v15, v1

    .line 1457
    .local v15, "middle":Ljava/lang/StringBuilder;
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v2

    invoke-virtual {v15, v1, v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1458
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v14

    invoke-virtual {v10, v1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1459
    invoke-virtual {v15, v8, v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1460
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/4 v5, 0x1

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v4, p3

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v6}, Landroid/icu/impl/Normalizer2Impl;->compose(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z

    .line 1461
    move v11, v13

    .line 1464
    .end local v13    # "firstStarterInSrc":I
    .end local v14    # "lastStarterInDest":I
    .end local v15    # "middle":Ljava/lang/StringBuilder;
    :cond_5b
    if-eqz p2, :cond_6c

    .line 1465
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v12

    move/from16 v4, p3

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v6}, Landroid/icu/impl/Normalizer2Impl;->compose(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)Z

    goto :goto_6f

    .line 1467
    :cond_6c
    invoke-virtual {v10, v8, v11, v12}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1469
    :goto_6f
    return-void
.end method

.method public blacklist composePair(II)I
    .registers 8
    .param p1, "a"    # I
    .param p2, "b"    # I

    .line 2106
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    .line 2108
    .local v0, "norm16":I
    invoke-static {v0}, Landroid/icu/impl/Normalizer2Impl;->isInert(I)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_c

    .line 2109
    return v2

    .line 2110
    :cond_c
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNoMappingsOnly:I

    const v3, 0xfc00

    if-ge v0, v1, :cond_54

    .line 2112
    invoke-static {v0}, Landroid/icu/impl/Normalizer2Impl;->isJamoL(I)Z

    move-result v1

    const/16 v4, 0x1c

    if-eqz v1, :cond_2e

    .line 2113
    add-int/lit16 p2, p2, -0x1161

    .line 2114
    if-ltz p2, :cond_2d

    const/16 v1, 0x15

    if-ge p2, v1, :cond_2d

    .line 2115
    add-int/lit16 v2, p1, -0x1100

    mul-int/2addr v2, v1

    add-int/2addr v2, p2

    mul-int/2addr v2, v4

    const v1, 0xac00

    add-int/2addr v2, v1

    return v2

    .line 2120
    :cond_2d
    return v2

    .line 2122
    :cond_2e
    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isHangulLV(I)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 2123
    add-int/lit16 p2, p2, -0x11a7

    .line 2124
    if-lez p2, :cond_3d

    if-ge p2, v4, :cond_3d

    .line 2125
    add-int v1, p1, p2

    return v1

    .line 2127
    :cond_3d
    return v2

    .line 2131
    :cond_3e
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    sub-int/2addr v3, v1

    add-int/2addr v3, v0

    shr-int/lit8 v1, v3, 0x1

    .line 2132
    .local v1, "list":I
    iget v3, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-le v0, v3, :cond_5f

    .line 2133
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    .line 2135
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit8 v3, v3, 0x1f

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v1, v3

    goto :goto_5f

    .line 2138
    .end local v1    # "list":I
    :cond_54
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-lt v0, v1, :cond_71

    if-gt v3, v0, :cond_5b

    goto :goto_71

    .line 2141
    :cond_5b
    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsListForMaybe(I)I

    move-result v1

    .line 2143
    .restart local v1    # "list":I
    :cond_5f
    :goto_5f
    if-ltz p2, :cond_70

    const v3, 0x10ffff

    if-ge v3, p2, :cond_67

    goto :goto_70

    .line 2146
    :cond_67
    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    invoke-static {v2, v1, p2}, Landroid/icu/impl/Normalizer2Impl;->combine(Ljava/lang/String;II)I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    return v2

    .line 2144
    :cond_70
    :goto_70
    return v2

    .line 2139
    .end local v1    # "list":I
    :cond_71
    :goto_71
    return v2
.end method

.method public blacklist composeQuickCheck(Ljava/lang/CharSequence;IIZZ)I
    .registers 16
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "onlyContiguous"    # Z
    .param p5, "doSpan"    # Z

    .line 1346
    const/4 v0, 0x0

    .line 1347
    .local v0, "qcResult":I
    move v1, p2

    .line 1348
    .local v1, "prevBoundary":I
    iget v2, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    .line 1354
    .local v2, "minNoMaybeCP":I
    :goto_4
    const/4 v3, 0x0

    .line 1355
    .local v3, "c":I
    const/4 v4, 0x0

    .line 1357
    .local v4, "norm16":I
    :goto_6
    if-ne p2, p3, :cond_c

    .line 1358
    shl-int/lit8 v5, p2, 0x1

    or-int/2addr v5, v0

    return v5

    .line 1360
    :cond_c
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    move v3, v5

    if-lt v5, v2, :cond_c4

    iget-object v5, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    .line 1361
    invoke-virtual {v5, v3}, Landroid/icu/util/CodePointTrie$Fast16;->bmpGet(I)I

    move-result v5

    move v4, v5

    invoke-direct {p0, v5}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v5

    if-eqz v5, :cond_22

    goto/16 :goto_c4

    .line 1365
    :cond_22
    add-int/lit8 v5, p2, 0x1

    .line 1366
    .local v5, "src":I
    .local p2, "prevSrc":I
    invoke-static {v3}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isLeadSurrogate(I)Z

    move-result v6

    if-nez v6, :cond_2b

    .line 1367
    goto :goto_4c

    .line 1370
    :cond_2b
    if-eq v5, p3, :cond_c1

    invoke-interface {p1, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    move v7, v6

    .local v7, "c2":C
    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_c1

    .line 1371
    add-int/lit8 v5, v5, 0x1

    .line 1372
    int-to-char v6, v3

    invoke-static {v6, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    .line 1373
    iget-object v6, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v6, v3}, Landroid/icu/util/CodePointTrie$Fast16;->suppGet(I)I

    move-result v4

    .line 1374
    invoke-direct {p0, v4}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v6

    if-nez v6, :cond_c1

    .line 1375
    nop

    .line 1387
    .end local v7    # "c2":C
    :goto_4c
    const/4 v6, 0x1

    .line 1388
    .local v6, "prevNorm16":I
    if-eq v1, p2, :cond_6a

    .line 1389
    move v1, p2

    .line 1390
    invoke-direct {p0, v4}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v7

    if-nez v7, :cond_6a

    .line 1391
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 1392
    invoke-virtual {p0, v3}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v7

    .line 1393
    .local v7, "n16":I
    invoke-direct {p0, v7, p4}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v8

    if-nez v8, :cond_6a

    .line 1394
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    sub-int/2addr v1, v8

    .line 1395
    move v6, v7

    .line 1400
    .end local v7    # "n16":I
    :cond_6a
    invoke-direct {p0, v4}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v7

    if-eqz v7, :cond_be

    .line 1401
    invoke-static {v4}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v7

    .line 1402
    .local v7, "cc":I
    if-eqz p4, :cond_7f

    if-eqz v7, :cond_7f

    .line 1403
    invoke-virtual {p0, v6}, Landroid/icu/impl/Normalizer2Impl;->getTrailCCFromCompYesAndZeroCC(I)I

    move-result v8

    if-le v8, v7, :cond_7f

    goto :goto_be

    .line 1411
    :cond_7f
    :goto_7f
    const v8, 0xfe02

    if-ge v4, v8, :cond_8b

    .line 1412
    if-nez p5, :cond_88

    .line 1413
    const/4 v0, 0x1

    goto :goto_8b

    .line 1415
    :cond_88
    shl-int/lit8 v8, v1, 0x1

    return v8

    .line 1418
    :cond_8b
    :goto_8b
    if-ne v5, p3, :cond_91

    .line 1419
    shl-int/lit8 v8, v5, 0x1

    or-int/2addr v8, v0

    return v8

    .line 1421
    :cond_91
    move v8, v7

    .line 1422
    .local v8, "prevCC":I
    invoke-static {p1, v5}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v3

    .line 1423
    invoke-virtual {p0, v3}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v4

    .line 1424
    invoke-direct {p0, v4}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v9

    if-eqz v9, :cond_af

    .line 1425
    invoke-static {v4}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v7

    .line 1426
    if-le v8, v7, :cond_a9

    if-eqz v7, :cond_a9

    .line 1427
    goto :goto_af

    .line 1432
    :cond_a9
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v9

    add-int/2addr v5, v9

    .line 1433
    .end local v8    # "prevCC":I
    goto :goto_7f

    .line 1435
    :cond_af
    :goto_af
    invoke-direct {p0, v4}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v8

    if-eqz v8, :cond_be

    .line 1436
    move v1, v5

    .line 1437
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v5, v8

    .line 1438
    move p2, v5

    goto/16 :goto_4

    .line 1442
    .end local v7    # "cc":I
    :cond_be
    :goto_be
    shl-int/lit8 v7, v1, 0x1

    return v7

    .line 1378
    .end local v6    # "prevNorm16":I
    :cond_c1
    move p2, v5

    goto/16 :goto_6

    .line 1363
    .end local v5    # "src":I
    .local p2, "src":I
    :cond_c4
    :goto_c4
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_6
.end method

.method public blacklist decompose(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I
    .registers 13
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1007
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    .line 1010
    .local v0, "minNoCP":I
    const/4 v1, 0x0

    .line 1011
    .local v1, "c":I
    const/4 v2, 0x0

    .line 1014
    .local v2, "norm16":I
    move v3, p2

    .line 1015
    .local v3, "prevBoundary":I
    const/4 v4, 0x0

    .line 1019
    .local v4, "prevCC":I
    :cond_6
    :goto_6
    move v5, p2

    .local v5, "prevSrc":I
    :goto_7
    if-eq p2, p3, :cond_50

    .line 1020
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    move v1, v6

    if-lt v6, v0, :cond_4d

    iget-object v6, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    .line 1021
    invoke-virtual {v6, v1}, Landroid/icu/util/CodePointTrie$Fast16;->bmpGet(I)I

    move-result v6

    move v2, v6

    invoke-direct {p0, v6}, Landroid/icu/impl/Normalizer2Impl;->isMostDecompYesAndZeroCC(I)Z

    move-result v6

    if-eqz v6, :cond_1e

    goto :goto_4d

    .line 1024
    :cond_1e
    invoke-static {v1}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isLeadSurrogate(I)Z

    move-result v6

    if-nez v6, :cond_25

    .line 1025
    goto :goto_50

    .line 1028
    :cond_25
    add-int/lit8 v6, p2, 0x1

    if-eq v6, p3, :cond_4a

    add-int/lit8 v6, p2, 0x1

    invoke-interface {p1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    move v7, v6

    .local v7, "c2":C
    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_4a

    .line 1029
    int-to-char v6, v1

    invoke-static {v6, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    .line 1030
    iget-object v6, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v6, v1}, Landroid/icu/util/CodePointTrie$Fast16;->suppGet(I)I

    move-result v2

    .line 1031
    invoke-direct {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isMostDecompYesAndZeroCC(I)Z

    move-result v6

    if-eqz v6, :cond_50

    .line 1032
    add-int/lit8 p2, p2, 0x2

    goto :goto_7

    .line 1037
    .end local v7    # "c2":C
    :cond_4a
    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    .line 1023
    :cond_4d
    :goto_4d
    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    .line 1042
    :cond_50
    :goto_50
    if-eq p2, v5, :cond_5a

    .line 1043
    if-eqz p4, :cond_58

    .line 1044
    invoke-virtual {p4, p1, v5, p2}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_5a

    .line 1046
    :cond_58
    const/4 v4, 0x0

    .line 1047
    move v3, p2

    .line 1050
    :cond_5a
    :goto_5a
    if-ne p2, p3, :cond_5e

    .line 1051
    nop

    .line 1072
    return p2

    .line 1055
    :cond_5e
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr p2, v6

    .line 1056
    if-eqz p4, :cond_69

    .line 1057
    invoke-direct {p0, v1, v2, p4}, Landroid/icu/impl/Normalizer2Impl;->decompose(IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V

    goto :goto_6

    .line 1059
    :cond_69
    invoke-virtual {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v6

    if-eqz v6, :cond_7d

    .line 1060
    invoke-static {v2}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v6

    .line 1061
    .local v6, "cc":I
    if-le v4, v6, :cond_77

    if-nez v6, :cond_7d

    .line 1062
    :cond_77
    move v4, v6

    .line 1063
    const/4 v7, 0x1

    if-gt v6, v7, :cond_6

    .line 1064
    move v3, p2

    goto :goto_6

    .line 1069
    .end local v6    # "cc":I
    :cond_7d
    return v3
.end method

.method public blacklist decompose(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;)Ljava/lang/Appendable;
    .registers 9
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "dest"    # Ljava/lang/StringBuilder;

    .line 984
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Landroid/icu/impl/Normalizer2Impl;->decompose(Ljava/lang/CharSequence;IILjava/lang/StringBuilder;I)V

    .line 985
    return-object p2
.end method

.method public blacklist decompose(Ljava/lang/CharSequence;IILjava/lang/StringBuilder;I)V
    .registers 7
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "dest"    # Ljava/lang/StringBuilder;
    .param p5, "destLengthEstimate"    # I

    .line 994
    if-gez p5, :cond_4

    .line 995
    sub-int p5, p3, p2

    .line 997
    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 998
    new-instance v0, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    invoke-direct {v0, p0, p4, p5}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;-><init>(Landroid/icu/impl/Normalizer2Impl;Ljava/lang/Appendable;I)V

    .line 999
    .local v0, "buffer":Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/icu/impl/Normalizer2Impl;->decompose(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    .line 1000
    return-void
.end method

.method public blacklist decomposeAndAppend(Ljava/lang/CharSequence;ZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .registers 16
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "doDecompose"    # Z
    .param p3, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1075
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1076
    .local v0, "limit":I
    if-nez v0, :cond_7

    .line 1077
    return-void

    .line 1079
    :cond_7
    const/4 v1, 0x0

    if-eqz p2, :cond_e

    .line 1080
    invoke-virtual {p0, p1, v1, v0, p3}, Landroid/icu/impl/Normalizer2Impl;->decompose(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    .line 1081
    return-void

    .line 1084
    :cond_e
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1085
    .local v1, "c":I
    const/4 v2, 0x0

    .line 1087
    .local v2, "src":I
    invoke-virtual {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result v9

    move v3, v9

    .local v3, "cc":I
    move v4, v9

    .line 1088
    .local v4, "prevCC":I
    .local v9, "firstCC":I
    :goto_1d
    if-eqz v3, :cond_36

    .line 1089
    move v4, v3

    .line 1090
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v2, v5

    .line 1091
    if-lt v2, v0, :cond_29

    .line 1092
    move v11, v4

    goto :goto_37

    .line 1094
    :cond_29
    invoke-static {p1, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v1

    .line 1095
    invoke-virtual {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v5

    invoke-virtual {p0, v5}, Landroid/icu/impl/Normalizer2Impl;->getCC(I)I

    move-result v3

    goto :goto_1d

    .line 1088
    :cond_36
    move v11, v4

    .line 1097
    .end local v4    # "prevCC":I
    .local v11, "prevCC":I
    :goto_37
    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v4, p3

    move-object v5, p1

    move v7, v2

    move v10, v11

    invoke-virtual/range {v4 .. v10}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;IIZII)V

    .line 1098
    invoke-virtual {p3, p1, v2, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1099
    return-void
.end method

.method public declared-synchronized blacklist ensureCanonIterData()Landroid/icu/impl/Normalizer2Impl;
    .registers 19

    move-object/from16 v1, p0

    monitor-enter p0

    .line 609
    :try_start_3
    iget-object v0, v1, Landroid/icu/impl/Normalizer2Impl;->canonIterData:Landroid/icu/util/CodePointTrie;

    if-nez v0, :cond_10d

    .line 610
    new-instance v0, Landroid/icu/util/MutableCodePointTrie;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2}, Landroid/icu/util/MutableCodePointTrie;-><init>(II)V

    .line 611
    .local v0, "mutableTrie":Landroid/icu/util/MutableCodePointTrie;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Landroid/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    .line 612
    const/4 v2, 0x0

    .line 613
    .local v2, "start":I
    new-instance v3, Landroid/icu/util/CodePointMap$Range;

    invoke-direct {v3}, Landroid/icu/util/CodePointMap$Range;-><init>()V

    move-object v9, v3

    .line 614
    .local v9, "range":Landroid/icu/util/CodePointMap$Range;
    :goto_1b
    iget-object v4, v1, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    sget-object v6, Landroid/icu/util/CodePointMap$RangeOption;->FIXED_LEAD_SURROGATES:Landroid/icu/util/CodePointMap$RangeOption;

    const/4 v7, 0x1

    const/4 v8, 0x0

    move v5, v2

    invoke-virtual/range {v4 .. v9}, Landroid/icu/util/CodePointTrie$Fast16;->getRange(ILandroid/icu/util/CodePointMap$RangeOption;ILandroid/icu/util/CodePointMap$ValueFilter;Landroid/icu/util/CodePointMap$Range;)Z

    move-result v3

    if-eqz v3, :cond_101

    .line 616
    invoke-virtual {v9}, Landroid/icu/util/CodePointMap$Range;->getEnd()I

    move-result v3

    .line 617
    .local v3, "end":I
    invoke-virtual {v9}, Landroid/icu/util/CodePointMap$Range;->getValue()I

    move-result v4

    .line 618
    .local v4, "norm16":I
    invoke-static {v4}, Landroid/icu/impl/Normalizer2Impl;->isInert(I)Z

    move-result v5

    if-nez v5, :cond_fb

    iget v5, v1, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-gt v5, v4, :cond_42

    iget v5, v1, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-ge v4, v5, :cond_42

    move/from16 v17, v2

    goto/16 :goto_fd

    .line 628
    .end local p0    # "this":Landroid/icu/impl/Normalizer2Impl;
    :cond_42
    move v5, v2

    .local v5, "c":I
    :goto_43
    if-gt v5, v3, :cond_f5

    .line 629
    invoke-virtual {v0, v5}, Landroid/icu/util/MutableCodePointTrie;->get(I)I

    move-result v6

    .line 630
    .local v6, "oldValue":I
    move v7, v6

    .line 631
    .local v7, "newValue":I
    invoke-direct {v1, v4}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v8

    const/high16 v10, 0x40000000    # 2.0f

    const/high16 v11, -0x80000000

    if-eqz v8, :cond_63

    .line 633
    or-int/2addr v7, v11

    .line 634
    const v8, 0xfc00

    if-ge v4, v8, :cond_5f

    .line 635
    or-int/2addr v7, v10

    move/from16 v17, v2

    goto/16 :goto_ea

    .line 634
    :cond_5f
    move/from16 v17, v2

    goto/16 :goto_ea

    .line 637
    :cond_63
    iget v8, v1, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ge v4, v8, :cond_6c

    .line 638
    or-int/2addr v7, v10

    move/from16 v17, v2

    goto/16 :goto_ea

    .line 641
    :cond_6c
    move v8, v5

    .line 643
    .local v8, "c2":I
    move v10, v4

    .line 644
    .local v10, "norm16_2":I
    invoke-direct {v1, v10}, Landroid/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v12

    if-eqz v12, :cond_7f

    .line 646
    invoke-direct {v1, v8, v10}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v12

    move v8, v12

    .line 647
    invoke-virtual {v1, v8}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v12

    move v10, v12

    .line 649
    nop

    .line 651
    :cond_7f
    iget v12, v1, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-le v10, v12, :cond_e5

    .line 653
    shr-int/lit8 v12, v10, 0x1

    .line 654
    .local v12, "mapping":I
    iget-object v13, v1, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 655
    .local v13, "firstUnit":I
    and-int/lit8 v14, v13, 0x1f

    .line 656
    .local v14, "length":I
    and-int/lit16 v15, v13, 0x80

    if-eqz v15, :cond_a2

    .line 657
    if-ne v5, v8, :cond_a2

    iget-object v15, v1, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v11, v12, -0x1

    invoke-virtual {v15, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    and-int/lit16 v11, v11, 0xff

    if-eqz v11, :cond_a2

    .line 658
    const/high16 v11, -0x80000000

    or-int/2addr v7, v11

    .line 662
    :cond_a2
    if-eqz v14, :cond_e2

    .line 663
    add-int/lit8 v12, v12, 0x1

    .line 665
    add-int v11, v12, v14

    .line 666
    .local v11, "limit":I
    iget-object v15, v1, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v15, v12}, Ljava/lang/String;->codePointAt(I)I

    move-result v15

    move v8, v15

    .line 667
    invoke-direct {v1, v0, v5, v8}, Landroid/icu/impl/Normalizer2Impl;->addToStartSet(Landroid/icu/util/MutableCodePointTrie;II)V

    .line 671
    iget v15, v1, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt v10, v15, :cond_df

    .line 672
    :goto_b6
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v15

    add-int/2addr v15, v12

    move v12, v15

    if-ge v15, v11, :cond_dc

    .line 673
    iget-object v15, v1, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v15, v12}, Ljava/lang/String;->codePointAt(I)I

    move-result v15

    move v8, v15

    .line 674
    invoke-virtual {v0, v8}, Landroid/icu/util/MutableCodePointTrie;->get(I)I

    move-result v15

    .line 675
    .local v15, "c2Value":I
    const/high16 v16, -0x80000000

    and-int v17, v15, v16

    if-nez v17, :cond_d7

    .line 676
    move/from16 v17, v2

    .end local v2    # "start":I
    .local v17, "start":I
    or-int v2, v15, v16

    invoke-virtual {v0, v8, v2}, Landroid/icu/util/MutableCodePointTrie;->set(II)V

    goto :goto_d9

    .line 675
    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_d7
    move/from16 v17, v2

    .line 678
    .end local v2    # "start":I
    .end local v15    # "c2Value":I
    .restart local v17    # "start":I
    :goto_d9
    move/from16 v2, v17

    goto :goto_b6

    .line 672
    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_dc
    move/from16 v17, v2

    .end local v2    # "start":I
    .restart local v17    # "start":I
    goto :goto_e4

    .line 671
    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_df
    move/from16 v17, v2

    .end local v2    # "start":I
    .restart local v17    # "start":I
    goto :goto_e4

    .line 662
    .end local v11    # "limit":I
    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_e2
    move/from16 v17, v2

    .line 681
    .end local v2    # "start":I
    .end local v12    # "mapping":I
    .end local v13    # "firstUnit":I
    .end local v14    # "length":I
    .restart local v17    # "start":I
    :goto_e4
    goto :goto_ea

    .line 683
    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_e5
    move/from16 v17, v2

    .end local v2    # "start":I
    .restart local v17    # "start":I
    invoke-direct {v1, v0, v5, v8}, Landroid/icu/impl/Normalizer2Impl;->addToStartSet(Landroid/icu/util/MutableCodePointTrie;II)V

    .line 686
    .end local v8    # "c2":I
    .end local v10    # "norm16_2":I
    :goto_ea
    if-eq v7, v6, :cond_ef

    .line 687
    invoke-virtual {v0, v5, v7}, Landroid/icu/util/MutableCodePointTrie;->set(II)V

    .line 628
    .end local v6    # "oldValue":I
    .end local v7    # "newValue":I
    :cond_ef
    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v17

    goto/16 :goto_43

    .end local v17    # "start":I
    .restart local v2    # "start":I
    :cond_f5
    move/from16 v17, v2

    .line 690
    .end local v2    # "start":I
    .end local v5    # "c":I
    .restart local v17    # "start":I
    add-int/lit8 v2, v3, 0x1

    .line 691
    .end local v3    # "end":I
    .end local v4    # "norm16":I
    .end local v17    # "start":I
    .restart local v2    # "start":I
    goto/16 :goto_1b

    .line 618
    .restart local v3    # "end":I
    .restart local v4    # "norm16":I
    :cond_fb
    move/from16 v17, v2

    .line 625
    .end local v2    # "start":I
    .restart local v17    # "start":I
    :goto_fd
    add-int/lit8 v2, v3, 0x1

    .line 626
    .end local v17    # "start":I
    .restart local v2    # "start":I
    goto/16 :goto_1b

    .line 692
    .end local v3    # "end":I
    .end local v4    # "norm16":I
    :cond_101
    move/from16 v17, v2

    .end local v2    # "start":I
    .restart local v17    # "start":I
    sget-object v2, Landroid/icu/util/CodePointTrie$Type;->SMALL:Landroid/icu/util/CodePointTrie$Type;

    sget-object v3, Landroid/icu/util/CodePointTrie$ValueWidth;->BITS_32:Landroid/icu/util/CodePointTrie$ValueWidth;

    invoke-virtual {v0, v2, v3}, Landroid/icu/util/MutableCodePointTrie;->buildImmutable(Landroid/icu/util/CodePointTrie$Type;Landroid/icu/util/CodePointTrie$ValueWidth;)Landroid/icu/util/CodePointTrie;

    move-result-object v2

    iput-object v2, v1, Landroid/icu/impl/Normalizer2Impl;->canonIterData:Landroid/icu/util/CodePointTrie;
    :try_end_10d
    .catchall {:try_start_3 .. :try_end_10d} :catchall_10f

    .line 695
    .end local v0    # "mutableTrie":Landroid/icu/util/MutableCodePointTrie;
    .end local v9    # "range":Landroid/icu/util/CodePointMap$Range;
    .end local v17    # "start":I
    :cond_10d
    monitor-exit p0

    return-object v1

    .line 608
    :catchall_10f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist getCC(I)I
    .registers 3
    .param p1, "norm16"    # I

    .line 719
    const v0, 0xfc00

    if-lt p1, v0, :cond_a

    .line 720
    invoke-static {p1}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNormalYesOrMaybe(I)I

    move-result v0

    return v0

    .line 722
    :cond_a
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt p1, v0, :cond_18

    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-gt v0, p1, :cond_13

    goto :goto_18

    .line 725
    :cond_13
    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNoNo(I)I

    move-result v0

    return v0

    .line 723
    :cond_18
    :goto_18
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getCCFromYesOrMaybeCP(I)I
    .registers 3
    .param p1, "c"    # I

    .line 734
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    if-ge p1, v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 735
    :cond_6
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-static {v0}, Landroid/icu/impl/Normalizer2Impl;->getCCFromYesOrMaybe(I)I

    move-result v0

    return v0
.end method

.method public blacklist getCanonStartSet(ILandroid/icu/text/UnicodeSet;)Z
    .registers 9
    .param p1, "c"    # I
    .param p2, "set"    # Landroid/icu/text/UnicodeSet;

    .line 891
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->canonIterData:Landroid/icu/util/CodePointTrie;

    invoke-virtual {v0, p1}, Landroid/icu/util/CodePointTrie;->get(I)I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 892
    .local v0, "canonValue":I
    if-nez v0, :cond_e

    .line 893
    const/4 v1, 0x0

    return v1

    .line 895
    :cond_e
    invoke-virtual {p2}, Landroid/icu/text/UnicodeSet;->clear()Landroid/icu/text/UnicodeSet;

    .line 896
    const v1, 0x1fffff

    and-int/2addr v1, v0

    .line 897
    .local v1, "value":I
    const/high16 v2, 0x200000

    and-int/2addr v2, v0

    if-eqz v2, :cond_26

    .line 898
    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->canonStartSets:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/icu/text/UnicodeSet;

    invoke-virtual {p2, v2}, Landroid/icu/text/UnicodeSet;->addAll(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;

    goto :goto_2b

    .line 899
    :cond_26
    if-eqz v1, :cond_2b

    .line 900
    invoke-virtual {p2, v1}, Landroid/icu/text/UnicodeSet;->add(I)Landroid/icu/text/UnicodeSet;

    .line 902
    :cond_2b
    :goto_2b
    const/high16 v2, 0x40000000    # 2.0f

    and-int/2addr v2, v0

    const/4 v3, 0x1

    if-eqz v2, :cond_4e

    .line 903
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v2

    .line 904
    .local v2, "norm16":I
    const/4 v4, 0x2

    if-ne v2, v4, :cond_47

    .line 905
    add-int/lit16 v4, p1, -0x1100

    mul-int/lit16 v4, v4, 0x24c

    const v5, 0xac00

    add-int/2addr v4, v5

    .line 906
    .local v4, "syllable":I
    add-int/lit16 v5, v4, 0x24c

    sub-int/2addr v5, v3

    invoke-virtual {p2, v4, v5}, Landroid/icu/text/UnicodeSet;->add(II)Landroid/icu/text/UnicodeSet;

    .line 907
    .end local v4    # "syllable":I
    goto :goto_4e

    .line 908
    :cond_47
    invoke-direct {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->getCompositionsList(I)I

    move-result v4

    invoke-direct {p0, v4, p2}, Landroid/icu/impl/Normalizer2Impl;->addComposites(ILandroid/icu/text/UnicodeSet;)V

    .line 911
    .end local v2    # "norm16":I
    :cond_4e
    :goto_4e
    return v3
.end method

.method public blacklist getCompQuickCheck(I)I
    .registers 3
    .param p1, "norm16"    # I

    .line 706
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-lt p1, v0, :cond_12

    const v0, 0xfe02

    if-gt v0, p1, :cond_a

    goto :goto_12

    .line 708
    :cond_a
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_10

    .line 709
    const/4 v0, 0x2

    return v0

    .line 711
    :cond_10
    const/4 v0, 0x0

    return v0

    .line 707
    :cond_12
    :goto_12
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getDecomposition(I)Ljava/lang/String;
    .registers 8
    .param p1, "c"    # I

    .line 800
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/4 v1, 0x0

    if-lt p1, v0, :cond_5d

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    move v2, v0

    .local v2, "norm16":I
    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_5d

    .line 804
    :cond_11
    const/4 v0, -0x1

    .line 805
    .local v0, "decomp":I
    invoke-direct {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 807
    invoke-direct {p0, p1, v2}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v3

    move p1, v3

    move v0, v3

    .line 809
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v2

    .line 811
    :cond_22
    iget v3, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-ge v2, v3, :cond_2e

    .line 812
    if-gez v0, :cond_29

    .line 813
    return-object v1

    .line 815
    :cond_29
    invoke-static {v0}, Landroid/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 817
    :cond_2e
    invoke-direct {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isHangulLV(I)Z

    move-result v1

    if-nez v1, :cond_50

    invoke-direct {p0, v2}, Landroid/icu/impl/Normalizer2Impl;->isHangulLVT(I)Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_50

    .line 824
    :cond_3b
    shr-int/lit8 v1, v2, 0x1

    .line 825
    .local v1, "mapping":I
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    .end local v1    # "mapping":I
    .local v4, "mapping":I
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    and-int/lit8 v1, v1, 0x1f

    .line 826
    .local v1, "length":I
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v5, v4, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 819
    .end local v1    # "length":I
    .end local v4    # "mapping":I
    :cond_50
    :goto_50
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 820
    .local v1, "buffer":Ljava/lang/StringBuilder;
    invoke-static {p1, v1}, Landroid/icu/impl/Normalizer2Impl$Hangul;->decompose(ILjava/lang/Appendable;)I

    .line 821
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 802
    .end local v0    # "decomp":I
    .end local v1    # "buffer":Ljava/lang/StringBuilder;
    .end local v2    # "norm16":I
    :cond_5d
    :goto_5d
    return-object v1
.end method

.method public blacklist getFCD16(I)I
    .registers 4
    .param p1, "c"    # I

    .line 744
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_6

    .line 745
    return v1

    .line 746
    :cond_6
    const v0, 0xffff

    if-gt p1, v0, :cond_12

    .line 747
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->singleLeadMightHaveNonZeroFCD16(I)Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 749
    :cond_12
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getFCD16FromNormData(I)I

    move-result v0

    return v0
.end method

.method public blacklist getFCD16FromNormData(I)I
    .registers 8
    .param p1, "c"    # I

    .line 761
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    .line 762
    .local v0, "norm16":I
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2b

    .line 763
    const v1, 0xfc00

    if-lt v0, v1, :cond_16

    .line 765
    invoke-static {v0}, Landroid/icu/impl/Normalizer2Impl;->getCCFromNormalYesOrMaybe(I)I

    move-result v0

    .line 766
    shl-int/lit8 v1, v0, 0x8

    or-int/2addr v1, v0

    return v1

    .line 767
    :cond_16
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-lt v0, v1, :cond_1b

    .line 768
    return v2

    .line 770
    :cond_1b
    and-int/lit8 v1, v0, 0x6

    .line 771
    .local v1, "deltaTrailCC":I
    const/4 v3, 0x2

    if-gt v1, v3, :cond_23

    .line 772
    shr-int/lit8 v2, v1, 0x1

    return v2

    .line 775
    :cond_23
    invoke-direct {p0, p1, v0}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result p1

    .line 776
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getRawNorm16(I)I

    move-result v0

    .line 779
    .end local v1    # "deltaTrailCC":I
    :cond_2b
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-le v0, v1, :cond_52

    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isHangulLVT(I)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_52

    .line 784
    :cond_36
    shr-int/lit8 v1, v0, 0x1

    .line 785
    .local v1, "mapping":I
    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 786
    .local v2, "firstUnit":I
    shr-int/lit8 v3, v2, 0x8

    .line 787
    .local v3, "fcd16":I
    and-int/lit16 v4, v2, 0x80

    if-eqz v4, :cond_51

    .line 788
    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v5, v1, -0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v5, 0xff00

    and-int/2addr v4, v5

    or-int/2addr v3, v4

    .line 790
    :cond_51
    return v3

    .line 781
    .end local v1    # "mapping":I
    .end local v2    # "firstUnit":I
    .end local v3    # "fcd16":I
    :cond_52
    :goto_52
    return v2
.end method

.method public blacklist getNorm16(I)I
    .registers 3
    .param p1, "c"    # I

    .line 701
    invoke-static {p1}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isLeadSurrogate(I)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_e

    :cond_8
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v0, p1}, Landroid/icu/util/CodePointTrie$Fast16;->get(I)I

    move-result v0

    :goto_e
    return v0
.end method

.method public blacklist getRawDecomposition(I)Ljava/lang/String;
    .registers 11
    .param p1, "c"    # I

    .line 836
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    if-lt p1, v0, :cond_8a

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    move v1, v0

    .local v1, "norm16":I
    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isDecompYes(I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_8a

    .line 839
    :cond_11
    invoke-direct {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->isHangulLV(I)Z

    move-result v0

    if-nez v0, :cond_7d

    invoke-direct {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->isHangulLVT(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_7d

    .line 844
    :cond_1e
    invoke-direct {p0, v1}, Landroid/icu/impl/Normalizer2Impl;->isDecompNoAlgorithmic(I)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 845
    invoke-direct {p0, p1, v1}, Landroid/icu/impl/Normalizer2Impl;->mapAlgorithmic(II)I

    move-result v0

    invoke-static {v0}, Landroid/icu/text/UTF16;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 848
    :cond_2d
    shr-int/lit8 v0, v1, 0x1

    .line 849
    .local v0, "mapping":I
    iget-object v2, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 850
    .local v2, "firstUnit":I
    and-int/lit8 v3, v2, 0x1f

    .line 851
    .local v3, "mLength":I
    and-int/lit8 v4, v2, 0x40

    if-eqz v4, :cond_72

    .line 854
    shr-int/lit8 v4, v2, 0x7

    and-int/lit8 v4, v4, 0x1

    sub-int v4, v0, v4

    add-int/lit8 v4, v4, -0x1

    .line 855
    .local v4, "rawMapping":I
    iget-object v5, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 856
    .local v5, "rm0":C
    const/16 v6, 0x1f

    if-gt v5, v6, :cond_56

    .line 857
    iget-object v6, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    sub-int v7, v4, v5

    invoke-virtual {v6, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 860
    :cond_56
    new-instance v6, Ljava/lang/StringBuilder;

    add-int/lit8 v7, v3, -0x1

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 861
    .local v6, "buffer":Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 0x3

    .line 862
    iget-object v7, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v8, v0, v3

    add-int/lit8 v8, v8, -0x2

    invoke-virtual {v6, v7, v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 865
    .end local v4    # "rawMapping":I
    .end local v5    # "rm0":C
    .end local v6    # "buffer":Ljava/lang/StringBuilder;
    :cond_72
    add-int/lit8 v0, v0, 0x1

    .line 866
    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int v5, v0, v3

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 841
    .end local v0    # "mapping":I
    .end local v2    # "firstUnit":I
    .end local v3    # "mLength":I
    :cond_7d
    :goto_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 842
    .local v0, "buffer":Ljava/lang/StringBuilder;
    invoke-static {p1, v0}, Landroid/icu/impl/Normalizer2Impl$Hangul;->getRawDecomposition(ILjava/lang/Appendable;)V

    .line 843
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 838
    .end local v0    # "buffer":Ljava/lang/StringBuilder;
    .end local v1    # "norm16":I
    :cond_8a
    :goto_8a
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getRawNorm16(I)I
    .registers 3
    .param p1, "c"    # I

    .line 703
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    invoke-virtual {v0, p1}, Landroid/icu/util/CodePointTrie$Fast16;->get(I)I

    move-result v0

    return v0
.end method

.method greylist-max-o getTrailCCFromCompYesAndZeroCC(I)I
    .registers 4
    .param p1, "norm16"    # I

    .line 1741
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-gt p1, v0, :cond_6

    .line 1742
    const/4 v0, 0x0

    return v0

    .line 1745
    :cond_6
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    shr-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    return v0
.end method

.method public blacklist hasCompBoundaryAfter(IZ)Z
    .registers 4
    .param p1, "c"    # I
    .param p2, "onlyContiguous"    # Z

    .line 1679
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-direct {p0, v0, p2}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryAfter(IZ)Z

    move-result v0

    return v0
.end method

.method public blacklist hasCompBoundaryBefore(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 1676
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    if-lt p1, v0, :cond_11

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->norm16HasCompBoundaryBefore(I)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method public blacklist hasDecompBoundaryAfter(I)Z
    .registers 4
    .param p1, "c"    # I

    .line 1639
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_6

    .line 1640
    return v1

    .line 1642
    :cond_6
    const v0, 0xffff

    if-gt p1, v0, :cond_12

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->singleLeadMightHaveNonZeroFCD16(I)Z

    move-result v0

    if-nez v0, :cond_12

    .line 1643
    return v1

    .line 1645
    :cond_12
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryAfter(I)Z

    move-result v0

    return v0
.end method

.method public blacklist hasDecompBoundaryBefore(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 1622
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minLcccCP:I

    if-lt p1, v0, :cond_1c

    const v0, 0xffff

    if-gt p1, v0, :cond_f

    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->singleLeadMightHaveNonZeroFCD16(I)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1623
    :cond_f
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->norm16HasDecompBoundaryBefore(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 v0, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v0, 0x1

    .line 1622
    :goto_1d
    return v0
.end method

.method public blacklist hasFCDBoundaryAfter(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 1689
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->hasDecompBoundaryAfter(I)Z

    move-result v0

    return v0
.end method

.method public blacklist hasFCDBoundaryBefore(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 1688
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->hasDecompBoundaryBefore(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isAlgorithmicNoNo(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 714
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    if-gt v0, p1, :cond_a

    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-ge p1, v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isCanonSegmentStarter(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 878
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->canonIterData:Landroid/icu/util/CodePointTrie;

    invoke-virtual {v0, p1}, Landroid/icu/util/CodePointTrie;->get(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isCompInert(IZ)Z
    .registers 6
    .param p1, "c"    # I
    .param p2, "onlyContiguous"    # Z

    .line 1682
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    .line 1683
    .local v0, "norm16":I
    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isCompYesAndZeroCC(I)Z

    move-result v1

    if-eqz v1, :cond_24

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_24

    if-eqz p2, :cond_22

    .line 1685
    invoke-static {v0}, Landroid/icu/impl/Normalizer2Impl;->isInert(I)Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    shr-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x1ff

    if-gt v1, v2, :cond_24

    :cond_22
    const/4 v1, 0x1

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    .line 1683
    :goto_25
    return v1
.end method

.method public blacklist isCompNo(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 715
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    if-gt v0, p1, :cond_a

    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-ge p1, v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isDecompInert(I)Z
    .registers 3
    .param p1, "c"    # I

    .line 1673
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getNorm16(I)I

    move-result v0

    invoke-direct {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->isDecompYesAndZeroCC(I)Z

    move-result v0

    return v0
.end method

.method public blacklist isDecompYes(I)Z
    .registers 3
    .param p1, "norm16"    # I

    .line 716
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    if-lt p1, v0, :cond_b

    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    if-gt v0, p1, :cond_9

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

.method public blacklist isFCDInert(I)Z
    .registers 4
    .param p1, "c"    # I

    .line 1690
    invoke-virtual {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->getFCD16(I)I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method public blacklist load(Ljava/lang/String;)Landroid/icu/impl/Normalizer2Impl;
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 519
    invoke-static {p1}, Landroid/icu/impl/ICUBinary;->getRequiredData(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/icu/impl/Normalizer2Impl;->load(Ljava/nio/ByteBuffer;)Landroid/icu/impl/Normalizer2Impl;

    move-result-object v0

    return-object v0
.end method

.method public blacklist load(Ljava/nio/ByteBuffer;)Landroid/icu/impl/Normalizer2Impl;
    .registers 13
    .param p1, "bytes"    # Ljava/nio/ByteBuffer;

    .line 462
    :try_start_0
    sget-object v0, Landroid/icu/impl/Normalizer2Impl;->IS_ACCEPTABLE:Landroid/icu/impl/Normalizer2Impl$IsAcceptable;

    const v1, 0x4e726d32

    invoke-static {p1, v1, v0}, Landroid/icu/impl/ICUBinary;->readHeaderAndDataVersion(Ljava/nio/ByteBuffer;ILandroid/icu/impl/ICUBinary$Authenticate;)Landroid/icu/util/VersionInfo;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->dataVersion:Landroid/icu/util/VersionInfo;

    .line 463
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    .line 464
    .local v0, "indexesLength":I
    const/16 v1, 0x12

    if-le v0, v1, :cond_c6

    .line 467
    new-array v2, v0, [I

    .line 468
    .local v2, "inIndexes":[I
    mul-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    aput v3, v2, v4

    .line 469
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_1d
    if-ge v3, v0, :cond_28

    .line 470
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    aput v5, v2, v3

    .line 469
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 473
    .end local v3    # "i":I
    :cond_28
    const/16 v3, 0x8

    aget v3, v2, v3

    iput v3, p0, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    .line 474
    const/16 v3, 0x9

    aget v3, v2, v3

    iput v3, p0, Landroid/icu/impl/Normalizer2Impl;->minCompNoMaybeCP:I

    .line 475
    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minLcccCP:I

    .line 477
    const/16 v1, 0xa

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    .line 478
    const/16 v1, 0xe

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNoMappingsOnly:I

    .line 479
    const/16 v1, 0xb

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNo:I

    .line 480
    const/16 v1, 0xf

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompBoundaryBefore:I

    .line 481
    const/16 v1, 0x10

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompNoMaybeCC:I

    .line 482
    const/16 v1, 0x11

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoEmpty:I

    .line 483
    const/16 v1, 0xc

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    .line 484
    const/16 v1, 0xd

    aget v1, v2, v1

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    .line 485
    nop

    .line 486
    iget v1, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    shr-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, -0x40

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    iput v1, p0, Landroid/icu/impl/Normalizer2Impl;->centerNoNoDelta:I

    .line 489
    aget v1, v2, v4

    .line 490
    .local v1, "offset":I
    aget v5, v2, v3

    .line 491
    .local v5, "nextOffset":I
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    .line 492
    .local v6, "triePosition":I
    invoke-static {p1}, Landroid/icu/util/CodePointTrie$Fast16;->fromBinary(Ljava/nio/ByteBuffer;)Landroid/icu/util/CodePointTrie$Fast16;

    move-result-object v7

    iput-object v7, p0, Landroid/icu/impl/Normalizer2Impl;->normTrie:Landroid/icu/util/CodePointTrie$Fast16;

    .line 493
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    sub-int/2addr v7, v6

    .line 494
    .local v7, "trieLength":I
    sub-int v8, v5, v1

    if-gt v7, v8, :cond_be

    .line 497
    sub-int v8, v5, v1

    sub-int/2addr v8, v7

    invoke-static {p1, v8}, Landroid/icu/impl/ICUBinary;->skipBytes(Ljava/nio/ByteBuffer;I)V

    .line 500
    move v1, v5

    .line 501
    const/4 v8, 0x2

    aget v9, v2, v8

    move v5, v9

    .line 502
    sub-int v9, v5, v1

    div-int/2addr v9, v8

    move v8, v9

    .line 503
    .local v8, "numChars":I
    if-eqz v8, :cond_b1

    .line 504
    invoke-static {p1, v8, v4}, Landroid/icu/impl/ICUBinary;->getString(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    .line 505
    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->maybeYesCompositions:Ljava/lang/String;

    iget v9, p0, Landroid/icu/impl/Normalizer2Impl;->minMaybeYes:I

    const v10, 0xfc00

    sub-int/2addr v10, v9

    shr-int/lit8 v3, v10, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    .line 509
    :cond_b1
    move v1, v5

    .line 510
    const/16 v3, 0x100

    new-array v3, v3, [B

    iput-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->smallFCD:[B

    .line 511
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->smallFCD:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 513
    return-object p0

    .line 495
    .end local v8    # "numChars":I
    :cond_be
    new-instance v3, Landroid/icu/util/ICUUncheckedIOException;

    const-string v4, "Normalizer2 data: not enough bytes for normTrie"

    invoke-direct {v3, v4}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/icu/impl/Normalizer2Impl;
    .end local p1    # "bytes":Ljava/nio/ByteBuffer;
    throw v3

    .line 465
    .end local v1    # "offset":I
    .end local v2    # "inIndexes":[I
    .end local v5    # "nextOffset":I
    .end local v6    # "triePosition":I
    .end local v7    # "trieLength":I
    .restart local p0    # "this":Landroid/icu/impl/Normalizer2Impl;
    .restart local p1    # "bytes":Ljava/nio/ByteBuffer;
    :cond_c6
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    const-string v2, "Normalizer2 data: not enough indexes"

    invoke-direct {v1, v2}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/icu/impl/Normalizer2Impl;
    .end local p1    # "bytes":Ljava/nio/ByteBuffer;
    throw v1
    :try_end_ce
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_ce} :catch_ce

    .line 514
    .end local v0    # "indexesLength":I
    .restart local p0    # "this":Landroid/icu/impl/Normalizer2Impl;
    .restart local p1    # "bytes":Ljava/nio/ByteBuffer;
    :catch_ce
    move-exception v0

    .line 515
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist makeFCD(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I
    .registers 22
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "src"    # I
    .param p3, "limit"    # I
    .param p4, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1482
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v0, p2

    .line 1484
    .local v0, "prevBoundary":I
    const/4 v1, 0x0

    .line 1485
    .local v1, "c":I
    const/4 v2, 0x0

    .line 1486
    .local v2, "prevFCD16":I
    const/4 v3, 0x0

    move v4, v3

    move v3, v2

    move v2, v1

    move v1, v0

    .line 1490
    .end local p2    # "src":I
    .local v0, "src":I
    .local v1, "prevBoundary":I
    .local v2, "c":I
    .local v3, "prevFCD16":I
    .local v4, "fcd16":I
    :goto_11
    move v5, v0

    .local v5, "prevSrc":I
    :goto_12
    if-eq v0, v9, :cond_5a

    .line 1491
    invoke-interface {v8, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    move v2, v6

    iget v11, v7, Landroid/icu/impl/Normalizer2Impl;->minLcccCP:I

    if-ge v6, v11, :cond_21

    .line 1492
    not-int v3, v2

    .line 1493
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 1494
    :cond_21
    invoke-virtual {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->singleLeadMightHaveNonZeroFCD16(I)Z

    move-result v6

    if-nez v6, :cond_2b

    .line 1495
    const/4 v3, 0x0

    .line 1496
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 1498
    :cond_2b
    invoke-static {v2}, Landroid/icu/impl/Normalizer2Impl$UTF16Plus;->isLeadSurrogate(I)Z

    move-result v6

    if-eqz v6, :cond_47

    .line 1500
    add-int/lit8 v6, v0, 0x1

    if-eq v6, v9, :cond_47

    add-int/lit8 v6, v0, 0x1

    invoke-interface {v8, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    move v11, v6

    .local v11, "c2":C
    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_47

    .line 1501
    int-to-char v6, v2

    invoke-static {v6, v11}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    .line 1504
    .end local v11    # "c2":C
    :cond_47
    invoke-virtual {v7, v2}, Landroid/icu/impl/Normalizer2Impl;->getFCD16FromNormData(I)I

    move-result v6

    move v4, v6

    const/16 v11, 0xff

    if-gt v6, v11, :cond_57

    .line 1505
    move v3, v4

    .line 1506
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v0, v6

    goto :goto_12

    .line 1504
    :cond_57
    move v11, v2

    move v12, v4

    goto :goto_5c

    .line 1490
    :cond_5a
    move v11, v2

    move v12, v4

    .line 1513
    .end local v2    # "c":I
    .end local v4    # "fcd16":I
    .local v11, "c":I
    .local v12, "fcd16":I
    :goto_5c
    const/4 v2, 0x1

    if-eq v0, v5, :cond_b8

    .line 1514
    if-ne v0, v9, :cond_67

    .line 1515
    if-eqz v10, :cond_bb

    .line 1516
    invoke-virtual {v10, v8, v5, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    goto :goto_bb

    .line 1520
    :cond_67
    move v1, v0

    .line 1522
    if-gez v3, :cond_7a

    .line 1524
    not-int v4, v3

    .line 1525
    .local v4, "prev":I
    iget v6, v7, Landroid/icu/impl/Normalizer2Impl;->minDecompNoCP:I

    if-ge v4, v6, :cond_71

    .line 1526
    const/4 v3, 0x0

    goto :goto_79

    .line 1528
    :cond_71
    invoke-virtual {v7, v4}, Landroid/icu/impl/Normalizer2Impl;->getFCD16FromNormData(I)I

    move-result v3

    .line 1529
    if-le v3, v2, :cond_79

    .line 1530
    add-int/lit8 v1, v1, -0x1

    .line 1533
    .end local v4    # "prev":I
    :cond_79
    :goto_79
    goto :goto_ab

    .line 1534
    :cond_7a
    add-int/lit8 v4, v0, -0x1

    .line 1535
    .local v4, "p":I
    invoke-interface {v8, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_a8

    if-ge v5, v4, :cond_a8

    add-int/lit8 v6, v4, -0x1

    .line 1536
    invoke-interface {v8, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 1538
    add-int/lit8 v4, v4, -0x1

    .line 1541
    invoke-interface {v8, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    add-int/lit8 v13, v4, 0x1

    invoke-interface {v8, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    invoke-static {v6, v13}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/icu/impl/Normalizer2Impl;->getFCD16FromNormData(I)I

    move-result v3

    .line 1544
    :cond_a8
    if-le v3, v2, :cond_ab

    .line 1545
    move v1, v4

    .line 1548
    .end local v4    # "p":I
    :cond_ab
    :goto_ab
    if-eqz v10, :cond_b3

    .line 1551
    invoke-virtual {v10, v8, v5, v1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->flushAndAppendZeroCC(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1552
    invoke-virtual {v10, v8, v1, v0}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1555
    :cond_b3
    move v5, v0

    move v13, v1

    move v14, v3

    move v15, v5

    goto :goto_bf

    .line 1556
    :cond_b8
    if-ne v0, v9, :cond_bc

    .line 1557
    nop

    .line 1596
    :cond_bb
    :goto_bb
    return v0

    .line 1556
    :cond_bc
    move v13, v1

    move v14, v3

    move v15, v5

    .line 1560
    .end local v1    # "prevBoundary":I
    .end local v3    # "prevFCD16":I
    .end local v5    # "prevSrc":I
    .local v13, "prevBoundary":I
    .local v14, "prevFCD16":I
    .local v15, "prevSrc":I
    :goto_bf
    invoke-static {v11}, Ljava/lang/Character;->charCount(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 1563
    and-int/lit16 v1, v14, 0xff

    shr-int/lit8 v3, v12, 0x8

    if-gt v1, v3, :cond_db

    .line 1565
    and-int/lit16 v1, v12, 0xff

    if-gt v1, v2, :cond_d0

    .line 1566
    move v1, v0

    .end local v13    # "prevBoundary":I
    .restart local v1    # "prevBoundary":I
    goto :goto_d1

    .line 1565
    .end local v1    # "prevBoundary":I
    .restart local v13    # "prevBoundary":I
    :cond_d0
    move v1, v13

    .line 1568
    .end local v13    # "prevBoundary":I
    .restart local v1    # "prevBoundary":I
    :goto_d1
    if-eqz v10, :cond_d6

    .line 1569
    invoke-virtual {v10, v11}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->appendZeroCC(I)V

    .line 1571
    :cond_d6
    move v3, v12

    .line 1572
    .end local v14    # "prevFCD16":I
    .restart local v3    # "prevFCD16":I
    move v2, v11

    move v4, v12

    goto/16 :goto_11

    .line 1573
    .end local v1    # "prevBoundary":I
    .end local v3    # "prevFCD16":I
    .restart local v13    # "prevBoundary":I
    .restart local v14    # "prevFCD16":I
    :cond_db
    if-nez v10, :cond_de

    .line 1574
    return v13

    .line 1581
    :cond_de
    sub-int v1, v15, v13

    invoke-virtual {v10, v1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1586
    invoke-direct {v7, v8, v0, v9}, Landroid/icu/impl/Normalizer2Impl;->findNextFCDBoundary(Ljava/lang/CharSequence;II)I

    move-result v16

    .line 1591
    .end local v0    # "src":I
    .local v16, "src":I
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move/from16 v3, v16

    move-object/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Landroid/icu/impl/Normalizer2Impl;->decomposeShort(Ljava/lang/CharSequence;IIZZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    .line 1592
    move/from16 v1, v16

    .line 1593
    .end local v13    # "prevBoundary":I
    .restart local v1    # "prevBoundary":I
    const/4 v3, 0x0

    move v2, v11

    move v4, v12

    move/from16 v0, v16

    .end local v14    # "prevFCD16":I
    .restart local v3    # "prevFCD16":I
    goto/16 :goto_11
.end method

.method public blacklist makeFCDAndAppend(Ljava/lang/CharSequence;ZLandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)V
    .registers 12
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "doMakeFCD"    # Z
    .param p3, "buffer"    # Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1599
    const/4 v0, 0x0

    .local v0, "src":I
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 1600
    .local v1, "limit":I
    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_49

    .line 1601
    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v1}, Landroid/icu/impl/Normalizer2Impl;->findNextFCDBoundary(Ljava/lang/CharSequence;II)I

    move-result v3

    .line 1602
    .local v3, "firstBoundaryInSrc":I
    if-eqz v3, :cond_49

    .line 1603
    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1604
    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v5

    .line 1603
    invoke-direct {p0, v4, v5}, Landroid/icu/impl/Normalizer2Impl;->findPreviousFCDBoundary(Ljava/lang/CharSequence;I)I

    move-result v4

    .line 1605
    .local v4, "lastBoundaryInDest":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    sub-int/2addr v6, v4

    add-int/2addr v6, v3

    add-int/lit8 v6, v6, 0x10

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1607
    .local v5, "middle":Ljava/lang/StringBuilder;
    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v7

    invoke-virtual {v5, v6, v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1608
    invoke-virtual {p3}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->length()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-virtual {p3, v6}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->removeSuffix(I)V

    .line 1609
    invoke-virtual {v5, p1, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1610
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    invoke-virtual {p0, v5, v2, v6, p3}, Landroid/icu/impl/Normalizer2Impl;->makeFCD(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    .line 1611
    move v0, v3

    .line 1614
    .end local v3    # "firstBoundaryInSrc":I
    .end local v4    # "lastBoundaryInDest":I
    .end local v5    # "middle":Ljava/lang/StringBuilder;
    :cond_49
    if-eqz p2, :cond_4f

    .line 1615
    invoke-virtual {p0, p1, v0, v1, p3}, Landroid/icu/impl/Normalizer2Impl;->makeFCD(Ljava/lang/CharSequence;IILandroid/icu/impl/Normalizer2Impl$ReorderingBuffer;)I

    goto :goto_52

    .line 1617
    :cond_4f
    invoke-virtual {p3, p1, v0, v1}, Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;->append(Ljava/lang/CharSequence;II)Landroid/icu/impl/Normalizer2Impl$ReorderingBuffer;

    .line 1619
    :goto_52
    return-void
.end method

.method public blacklist norm16HasDecompBoundaryAfter(I)Z
    .registers 8
    .param p1, "norm16"    # I

    .line 1648
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minYesNo:I

    const/4 v1, 0x1

    if-le p1, v0, :cond_53

    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isHangulLVT(I)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_53

    .line 1651
    :cond_c
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    const/4 v2, 0x0

    if-lt p1, v0, :cond_2c

    .line 1652
    invoke-direct {p0, p1}, Landroid/icu/impl/Normalizer2Impl;->isMaybeOrNonZeroCC(I)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 1653
    const v0, 0xfc00

    if-le p1, v0, :cond_23

    const v0, 0xfe00

    if-ne p1, v0, :cond_22

    goto :goto_23

    :cond_22
    move v1, v2

    :cond_23
    :goto_23
    return v1

    .line 1656
    :cond_24
    and-int/lit8 v0, p1, 0x6

    const/4 v3, 0x2

    if-gt v0, v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v2

    :goto_2b
    return v1

    .line 1659
    :cond_2c
    shr-int/lit8 v0, p1, 0x1

    .line 1660
    .local v0, "mapping":I
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1663
    .local v3, "firstUnit":I
    const/16 v4, 0x1ff

    if-le v3, v4, :cond_39

    .line 1664
    return v2

    .line 1666
    :cond_39
    const/16 v4, 0xff

    if-gt v3, v4, :cond_3e

    .line 1667
    return v1

    .line 1671
    :cond_3e
    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_52

    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v5, 0xff00

    and-int/2addr v4, v5

    if-nez v4, :cond_51

    goto :goto_52

    :cond_51
    move v1, v2

    :cond_52
    :goto_52
    return v1

    .line 1649
    .end local v0    # "mapping":I
    .end local v3    # "firstUnit":I
    :cond_53
    :goto_53
    return v1
.end method

.method public blacklist norm16HasDecompBoundaryBefore(I)Z
    .registers 8
    .param p1, "norm16"    # I

    .line 1626
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->minNoNoCompNoMaybeCC:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_6

    .line 1627
    return v1

    .line 1629
    :cond_6
    iget v0, p0, Landroid/icu/impl/Normalizer2Impl;->limitNoNo:I

    const/4 v2, 0x0

    if-lt p1, v0, :cond_18

    .line 1630
    const v0, 0xfc00

    if-le p1, v0, :cond_17

    const v0, 0xfe00

    if-ne p1, v0, :cond_16

    goto :goto_17

    :cond_16
    move v1, v2

    :cond_17
    :goto_17
    return v1

    .line 1633
    :cond_18
    shr-int/lit8 v0, p1, 0x1

    .line 1634
    .local v0, "mapping":I
    iget-object v3, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1636
    .local v3, "firstUnit":I
    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_34

    iget-object v4, p0, Landroid/icu/impl/Normalizer2Impl;->extraData:Ljava/lang/String;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v5, 0xff00

    and-int/2addr v4, v5

    if-nez v4, :cond_33

    goto :goto_34

    :cond_33
    move v1, v2

    :cond_34
    :goto_34
    return v1
.end method

.method public blacklist singleLeadMightHaveNonZeroFCD16(I)Z
    .registers 6
    .param p1, "lead"    # I

    .line 754
    iget-object v0, p0, Landroid/icu/impl/Normalizer2Impl;->smallFCD:[B

    shr-int/lit8 v1, p1, 0x8

    aget-byte v0, v0, v1

    .line 755
    .local v0, "bits":B
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 756
    :cond_a
    shr-int/lit8 v2, p1, 0x5

    and-int/lit8 v2, v2, 0x7

    shr-int v2, v0, v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_15

    move v1, v3

    :cond_15
    return v1
.end method
