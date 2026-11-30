.class public Landroid/icu/impl/breakiter/CjkBreakEngine;
.super Landroid/icu/impl/breakiter/DictionaryBreakEngine;
.source "CjkBreakEngine.java"


# static fields
.field private static final blacklist kMaxKatakanaGroupLength:I = 0x14

.field private static final blacklist kMaxKatakanaLength:I = 0x8

.field private static final blacklist kint32max:I = 0x7fffffff

.field private static final blacklist maxSnlp:I = 0xff


# instance fields
.field private blacklist fClosePunctuationSet:Landroid/icu/text/UnicodeSet;

.field private blacklist fDictionary:Landroid/icu/impl/breakiter/DictionaryMatcher;

.field private blacklist fDigitOrOpenPunctuationOrAlphabetSet:Landroid/icu/text/UnicodeSet;

.field private blacklist fHangulWordSet:Landroid/icu/text/UnicodeSet;

.field private blacklist fMlBreakEngine:Landroid/icu/impl/breakiter/MlBreakEngine;

.field private blacklist fSkipSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist isCj:Z


# direct methods
.method public constructor blacklist <init>(Z)V
    .registers 6
    .param p1, "korean"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Landroid/icu/impl/breakiter/DictionaryBreakEngine;-><init>()V

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDictionary:Landroid/icu/impl/breakiter/DictionaryMatcher;

    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->isCj:Z

    .line 43
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[\\uac00-\\ud7a3]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fHangulWordSet:Landroid/icu/text/UnicodeSet;

    .line 44
    iget-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fHangulWordSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    .line 46
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[[:Nd:][:Pi:][:Ps:][:Alphabetic:]]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDigitOrOpenPunctuationOrAlphabetSet:Landroid/icu/text/UnicodeSet;

    .line 47
    iget-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDigitOrOpenPunctuationOrAlphabetSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    .line 49
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[[:Pc:][:Pd:][:Pe:][:Pf:][:Po:]]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fClosePunctuationSet:Landroid/icu/text/UnicodeSet;

    .line 50
    iget-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fClosePunctuationSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSkipSet:Ljava/util/HashSet;

    .line 53
    const-string v0, "Hira"

    invoke-static {v0}, Landroid/icu/impl/breakiter/DictionaryData;->loadDictionaryFor(Ljava/lang/String;)Landroid/icu/impl/breakiter/DictionaryMatcher;

    move-result-object v0

    iput-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDictionary:Landroid/icu/impl/breakiter/DictionaryMatcher;

    .line 54
    if-eqz p1, :cond_4a

    .line 55
    iget-object v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fHangulWordSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {p0, v0}, Landroid/icu/impl/breakiter/CjkBreakEngine;->setCharacters(Landroid/icu/text/UnicodeSet;)V

    goto :goto_75

    .line 57
    :cond_4a
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->isCj:Z

    .line 58
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[[:Han:][:Hiragana:][:Katakana:]\\u30fc\\uff70\\uff9e\\uff9f]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    .line 59
    .local v0, "cjSet":Landroid/icu/text/UnicodeSet;
    invoke-virtual {p0, v0}, Landroid/icu/impl/breakiter/CjkBreakEngine;->setCharacters(Landroid/icu/text/UnicodeSet;)V

    .line 60
    nop

    .line 61
    const-string v1, "android.icu.impl.breakiter.useMLPhraseBreaking"

    const-string v2, "false"

    invoke-static {v1, v2}, Landroid/icu/impl/ICUConfig;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 62
    new-instance v1, Landroid/icu/impl/breakiter/MlBreakEngine;

    iget-object v2, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDigitOrOpenPunctuationOrAlphabetSet:Landroid/icu/text/UnicodeSet;

    iget-object v3, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fClosePunctuationSet:Landroid/icu/text/UnicodeSet;

    invoke-direct {v1, v2, v3}, Landroid/icu/impl/breakiter/MlBreakEngine;-><init>(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet;)V

    iput-object v1, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fMlBreakEngine:Landroid/icu/impl/breakiter/MlBreakEngine;

    goto :goto_75

    .line 65
    :cond_72
    invoke-direct {p0}, Landroid/icu/impl/breakiter/CjkBreakEngine;->initializeJapanesePhraseParamater()V

    .line 68
    .end local v0    # "cjSet":Landroid/icu/text/UnicodeSet;
    :goto_75
    return-void
.end method

.method private static blacklist getKatakanaCost(I)I
    .registers 3
    .param p0, "wordlength"    # I

    .line 113
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    .line 114
    .local v0, "katakanaCost":[I
    const/16 v1, 0x8

    if-le p0, v1, :cond_e

    const/16 v1, 0x2000

    goto :goto_10

    :cond_e
    aget v1, v0, p0

    :goto_10
    return v1

    nop

    :array_12
    .array-data 4
        0x2000
        0x3d8
        0x198
        0xf0
        0xcc
        0xfc
        0x12c
        0x174
        0x1e0
    .end array-data
.end method

.method private blacklist getPatternFromText(Ljava/text/CharacterIterator;Ljava/lang/StringBuffer;II)Ljava/lang/String;
    .registers 7
    .param p1, "text"    # Ljava/text/CharacterIterator;
    .param p2, "sb"    # Ljava/lang/StringBuffer;
    .param p3, "start"    # I
    .param p4, "length"    # I

    .line 339
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 340
    if-lez p4, :cond_1d

    .line 341
    invoke-interface {p1, p3}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 342
    invoke-interface {p1}, Ljava/text/CharacterIterator;->current()C

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 343
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_11
    if-ge v0, p4, :cond_1d

    .line 344
    invoke-interface {p1}, Ljava/text/CharacterIterator;->next()C

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 343
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 347
    .end local v0    # "i":I
    :cond_1d
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist initializeJapanesePhraseParamater()V
    .registers 1

    .line 71
    invoke-direct {p0}, Landroid/icu/impl/breakiter/CjkBreakEngine;->loadJapaneseExtensions()V

    .line 72
    invoke-direct {p0}, Landroid/icu/impl/breakiter/CjkBreakEngine;->loadHiragana()V

    .line 73
    return-void
.end method

.method private static blacklist isKatakana(I)Z
    .registers 2
    .param p0, "value"    # I

    .line 118
    const/16 v0, 0x30a1

    if-lt p0, v0, :cond_c

    const/16 v0, 0x30fe

    if-gt p0, v0, :cond_c

    const/16 v0, 0x30fb

    if-ne p0, v0, :cond_16

    :cond_c
    const v0, 0xff66

    if-lt p0, v0, :cond_18

    const v0, 0xff9f

    if-gt p0, v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method private blacklist loadHiragana()V
    .registers 5

    .line 86
    new-instance v0, Landroid/icu/text/UnicodeSet;

    const-string v1, "[:Hiragana:]"

    invoke-direct {v0, v1}, Landroid/icu/text/UnicodeSet;-><init>(Ljava/lang/String;)V

    .line 87
    .local v0, "hiraganaWordSet":Landroid/icu/text/UnicodeSet;
    invoke-virtual {v0}, Landroid/icu/text/UnicodeSet;->freeze()Landroid/icu/text/UnicodeSet;

    .line 88
    new-instance v1, Landroid/icu/text/UnicodeSetIterator;

    invoke-direct {v1, v0}, Landroid/icu/text/UnicodeSetIterator;-><init>(Landroid/icu/text/UnicodeSet;)V

    .line 89
    .local v1, "iterator":Landroid/icu/text/UnicodeSetIterator;
    :goto_f
    invoke-virtual {v1}, Landroid/icu/text/UnicodeSetIterator;->next()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 90
    iget-object v2, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSkipSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Landroid/icu/text/UnicodeSetIterator;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 92
    :cond_1f
    return-void
.end method

.method private blacklist loadJapaneseExtensions()V
    .registers 7

    .line 76
    const-string v0, "android/icu/impl/data/icudt75b/brkitr"

    const-string v1, "ja"

    invoke-static {v0, v1}, Landroid/icu/util/UResourceBundle;->getBundleInstance(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v0

    .line 77
    .local v0, "rb":Landroid/icu/util/UResourceBundle;
    const-string v1, "extensions"

    .line 78
    .local v1, "tag":Ljava/lang/String;
    const-string v2, "extensions"

    invoke-virtual {v0, v2}, Landroid/icu/util/UResourceBundle;->get(Ljava/lang/String;)Landroid/icu/util/UResourceBundle;

    move-result-object v2

    .line 79
    .local v2, "bundle":Landroid/icu/util/UResourceBundle;
    invoke-virtual {v2}, Landroid/icu/util/UResourceBundle;->getIterator()Landroid/icu/util/UResourceBundleIterator;

    move-result-object v3

    .line 80
    .local v3, "iterator":Landroid/icu/util/UResourceBundleIterator;
    :goto_14
    invoke-virtual {v3}, Landroid/icu/util/UResourceBundleIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    .line 81
    iget-object v4, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSkipSet:Ljava/util/HashSet;

    invoke-virtual {v3}, Landroid/icu/util/UResourceBundleIterator;->nextString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 83
    :cond_24
    return-void
.end method


# virtual methods
.method public blacklist divideUpDictionaryRange(Ljava/text/CharacterIterator;IILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;Z)I
    .registers 36
    .param p1, "inText"    # Ljava/text/CharacterIterator;
    .param p2, "startPos"    # I
    .param p3, "endPos"    # I
    .param p4, "foundBreaks"    # Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;
    .param p5, "isPhraseBreaking"    # Z

    .line 125
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    const/4 v1, 0x0

    if-lt v10, v11, :cond_c

    .line 126
    return v1

    .line 129
    :cond_c
    invoke-interface/range {p1 .. p2}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 131
    sub-int v12, v11, v10

    .line 132
    .local v12, "inputLength":I
    add-int/lit8 v2, v12, 0x1

    new-array v2, v2, [I

    .line 133
    .local v2, "charPositions":[I
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, ""

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    move-object v13, v3

    .line 134
    .local v13, "s":Ljava/lang/StringBuffer;
    invoke-interface/range {p1 .. p2}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 135
    :goto_20
    invoke-interface/range {p1 .. p1}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v3

    if-ge v3, v11, :cond_31

    .line 136
    invoke-interface/range {p1 .. p1}, Ljava/text/CharacterIterator;->current()C

    move-result v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 137
    invoke-interface/range {p1 .. p1}, Ljava/text/CharacterIterator;->next()C

    goto :goto_20

    .line 139
    :cond_31
    invoke-virtual {v13}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v14

    .line 140
    .local v14, "prenormstr":Ljava/lang/String;
    sget-object v3, Landroid/icu/text/Normalizer;->NFKC:Landroid/icu/text/Normalizer$Mode;

    invoke-static {v14, v3}, Landroid/icu/text/Normalizer;->quickCheck(Ljava/lang/String;Landroid/icu/text/Normalizer$Mode;)Landroid/icu/text/Normalizer$QuickCheckResult;

    move-result-object v3

    sget-object v4, Landroid/icu/text/Normalizer;->YES:Landroid/icu/text/Normalizer$QuickCheckResult;

    const/4 v5, 0x1

    if-eq v3, v4, :cond_4b

    sget-object v3, Landroid/icu/text/Normalizer;->NFKC:Landroid/icu/text/Normalizer$Mode;

    .line 141
    invoke-static {v14, v3, v1}, Landroid/icu/text/Normalizer;->isNormalized(Ljava/lang/String;Landroid/icu/text/Normalizer$Mode;I)Z

    move-result v3

    if-eqz v3, :cond_49

    goto :goto_4b

    :cond_49
    move v3, v1

    goto :goto_4c

    :cond_4b
    :goto_4b
    move v3, v5

    :goto_4c
    move v15, v3

    .line 143
    .local v15, "isNormalized":Z
    const/4 v3, 0x0

    .line 144
    .local v3, "numCodePts":I
    if-eqz v15, :cond_71

    .line 145
    new-instance v4, Ljava/text/StringCharacterIterator;

    invoke-direct {v4, v14}, Ljava/text/StringCharacterIterator;-><init>(Ljava/lang/String;)V

    .line 146
    .local v4, "text":Ljava/text/CharacterIterator;
    const/4 v6, 0x0

    .line 147
    .local v6, "index":I
    aput v1, v2, v1

    .line 148
    :goto_58
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_6c

    .line 149
    invoke-virtual {v14, v6}, Ljava/lang/String;->codePointAt(I)I

    move-result v7

    .line 150
    .local v7, "codepoint":I
    invoke-static {v7}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v6, v8

    .line 151
    add-int/lit8 v3, v3, 0x1

    .line 152
    aput v6, v2, v3

    .line 153
    .end local v7    # "codepoint":I
    goto :goto_58

    .line 154
    .end local v6    # "index":I
    :cond_6c
    move-object/from16 v17, v2

    move v8, v3

    move-object v7, v4

    goto :goto_a4

    .line 155
    .end local v4    # "text":Ljava/text/CharacterIterator;
    :cond_71
    sget-object v4, Landroid/icu/text/Normalizer;->NFKC:Landroid/icu/text/Normalizer$Mode;

    invoke-static {v14, v4}, Landroid/icu/text/Normalizer;->normalize(Ljava/lang/String;Landroid/icu/text/Normalizer$Mode;)Ljava/lang/String;

    move-result-object v4

    .line 156
    .local v4, "normStr":Ljava/lang/String;
    new-instance v6, Ljava/text/StringCharacterIterator;

    invoke-direct {v6, v4}, Ljava/text/StringCharacterIterator;-><init>(Ljava/lang/String;)V

    .line 157
    .local v6, "text":Ljava/text/CharacterIterator;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v5

    new-array v2, v7, [I

    .line 158
    new-instance v7, Landroid/icu/text/Normalizer;

    sget-object v8, Landroid/icu/text/Normalizer;->NFKC:Landroid/icu/text/Normalizer$Mode;

    invoke-direct {v7, v14, v8, v1}, Landroid/icu/text/Normalizer;-><init>(Ljava/lang/String;Landroid/icu/text/Normalizer$Mode;I)V

    .line 159
    .local v7, "normalizer":Landroid/icu/text/Normalizer;
    const/4 v8, 0x0

    .line 160
    .local v8, "index":I
    aput v1, v2, v1

    .line 161
    :goto_8d
    invoke-virtual {v7}, Landroid/icu/text/Normalizer;->endIndex()I

    move-result v5

    if-ge v8, v5, :cond_a0

    .line 162
    invoke-virtual {v7}, Landroid/icu/text/Normalizer;->next()I

    .line 163
    add-int/lit8 v3, v3, 0x1

    .line 164
    invoke-virtual {v7}, Landroid/icu/text/Normalizer;->getIndex()I

    move-result v8

    .line 165
    aput v8, v2, v3

    const/4 v5, 0x1

    goto :goto_8d

    .line 161
    :cond_a0
    move-object/from16 v17, v2

    move v8, v3

    move-object v7, v6

    .line 169
    .end local v2    # "charPositions":[I
    .end local v3    # "numCodePts":I
    .end local v4    # "normStr":Ljava/lang/String;
    .end local v6    # "text":Ljava/text/CharacterIterator;
    .local v7, "text":Ljava/text/CharacterIterator;
    .local v8, "numCodePts":I
    .local v17, "charPositions":[I
    :goto_a4
    nop

    .line 170
    const-string v2, "android.icu.impl.breakiter.useMLPhraseBreaking"

    const-string v3, "false"

    invoke-static {v2, v3}, Landroid/icu/impl/ICUConfig;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 169
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d9

    .line 172
    if-eqz p5, :cond_d2

    iget-boolean v2, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->isCj:Z

    if-eqz v2, :cond_d2

    .line 173
    iget-object v1, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fMlBreakEngine:Landroid/icu/impl/breakiter/MlBreakEngine;

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object v5, v7

    move v6, v8

    move/from16 v25, v12

    move-object v12, v7

    .end local v7    # "text":Ljava/text/CharacterIterator;
    .local v12, "text":Ljava/text/CharacterIterator;
    .local v25, "inputLength":I
    move-object/from16 v7, v17

    move/from16 v26, v15

    move v15, v8

    .end local v8    # "numCodePts":I
    .local v15, "numCodePts":I
    .local v26, "isNormalized":Z
    move-object/from16 v8, p4

    invoke-virtual/range {v1 .. v8}, Landroid/icu/impl/breakiter/MlBreakEngine;->divideUpRange(Ljava/text/CharacterIterator;IILjava/text/CharacterIterator;I[ILandroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;)I

    move-result v1

    return v1

    .line 172
    .end local v25    # "inputLength":I
    .end local v26    # "isNormalized":Z
    .restart local v7    # "text":Ljava/text/CharacterIterator;
    .restart local v8    # "numCodePts":I
    .local v12, "inputLength":I
    .local v15, "isNormalized":Z
    :cond_d2
    move/from16 v25, v12

    move/from16 v26, v15

    move-object v12, v7

    move v15, v8

    .end local v7    # "text":Ljava/text/CharacterIterator;
    .end local v8    # "numCodePts":I
    .local v12, "text":Ljava/text/CharacterIterator;
    .local v15, "numCodePts":I
    .restart local v25    # "inputLength":I
    .restart local v26    # "isNormalized":Z
    goto :goto_df

    .line 169
    .end local v25    # "inputLength":I
    .end local v26    # "isNormalized":Z
    .restart local v7    # "text":Ljava/text/CharacterIterator;
    .restart local v8    # "numCodePts":I
    .local v12, "inputLength":I
    .local v15, "isNormalized":Z
    :cond_d9
    move/from16 v25, v12

    move/from16 v26, v15

    move-object v12, v7

    move v15, v8

    .line 180
    .end local v7    # "text":Ljava/text/CharacterIterator;
    .end local v8    # "numCodePts":I
    .local v12, "text":Ljava/text/CharacterIterator;
    .local v15, "numCodePts":I
    .restart local v25    # "inputLength":I
    .restart local v26    # "isNormalized":Z
    :goto_df
    add-int/lit8 v8, v15, 0x1

    new-array v2, v8, [I

    .line 181
    .local v2, "bestSnlp":[I
    aput v1, v2, v1

    .line 182
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_e6
    const v4, 0x7fffffff

    if-gt v3, v15, :cond_f0

    .line 183
    aput v4, v2, v3

    .line 182
    add-int/lit8 v3, v3, 0x1

    goto :goto_e6

    .line 186
    .end local v3    # "i":I
    :cond_f0
    add-int/lit8 v8, v15, 0x1

    new-array v3, v8, [I

    .line 187
    .local v3, "prev":[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_f5
    if-gt v5, v15, :cond_fd

    .line 188
    const/4 v6, -0x1

    aput v6, v3, v5

    .line 187
    add-int/lit8 v5, v5, 0x1

    goto :goto_f5

    .line 191
    .end local v5    # "i":I
    :cond_fd
    const/16 v5, 0x14

    .line 192
    .local v5, "maxWordSize":I
    new-array v6, v15, [I

    .line 193
    .local v6, "values":[I
    new-array v7, v15, [I

    .line 199
    .local v7, "lengths":[I
    const/4 v8, 0x0

    .line 200
    .local v8, "ix":I
    invoke-interface {v12, v8}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 201
    const/16 v18, 0x0

    .line 202
    .local v18, "is_prev_katakana":Z
    const/16 v19, 0x0

    move/from16 v27, v18

    move/from16 v1, v19

    .end local v18    # "is_prev_katakana":Z
    .local v1, "i":I
    .local v27, "is_prev_katakana":Z
    :goto_10f
    if-ge v1, v15, :cond_1fe

    .line 203
    invoke-interface {v12}, Ljava/text/CharacterIterator;->getIndex()I

    move-result v8

    .line 204
    move/from16 v28, v5

    .end local v5    # "maxWordSize":I
    .local v28, "maxWordSize":I
    aget v5, v2, v1

    if-ne v5, v4, :cond_121

    .line 205
    move-object/from16 v21, v6

    move-object/from16 v18, v7

    goto/16 :goto_1eb

    .line 208
    :cond_121
    add-int/lit8 v5, v1, 0x14

    if-ge v5, v15, :cond_128

    const/16 v20, 0x14

    goto :goto_12c

    :cond_128
    sub-int v5, v15, v1

    move/from16 v20, v5

    .line 209
    .local v20, "maxSearchLength":I
    :goto_12c
    const/4 v5, 0x1

    new-array v4, v5, [I

    .line 210
    .local v4, "count_":[I
    iget-object v5, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDictionary:Landroid/icu/impl/breakiter/DictionaryMatcher;

    move-object/from16 v18, v5

    move-object/from16 v19, v12

    move-object/from16 v21, v7

    move-object/from16 v22, v4

    move/from16 v23, v20

    move-object/from16 v24, v6

    invoke-virtual/range {v18 .. v24}, Landroid/icu/impl/breakiter/DictionaryMatcher;->matches(Ljava/text/CharacterIterator;I[I[II[I)I

    .line 211
    const/4 v5, 0x0

    aget v18, v4, v5

    .line 218
    .local v18, "count":I
    invoke-interface {v12, v8}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 219
    if-eqz v18, :cond_150

    move-object/from16 v19, v4

    .end local v4    # "count_":[I
    .local v19, "count_":[I
    aget v4, v7, v5

    const/4 v5, 0x1

    if-eq v4, v5, :cond_173

    goto :goto_152

    .end local v19    # "count_":[I
    .restart local v4    # "count_":[I
    :cond_150
    move-object/from16 v19, v4

    .end local v4    # "count_":[I
    .restart local v19    # "count_":[I
    :goto_152
    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v4

    const v5, 0x7fffffff

    if-eq v4, v5, :cond_173

    iget-object v4, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fHangulWordSet:Landroid/icu/text/UnicodeSet;

    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v4

    if-nez v4, :cond_173

    .line 220
    const/16 v4, 0xff

    aput v4, v6, v18

    .line 221
    const/4 v4, 0x1

    aput v4, v7, v18

    .line 222
    add-int/lit8 v18, v18, 0x1

    move/from16 v4, v18

    goto :goto_175

    .line 225
    :cond_173
    move/from16 v4, v18

    .end local v18    # "count":I
    .local v4, "count":I
    :goto_175
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_176
    if-ge v5, v4, :cond_19b

    .line 226
    aget v18, v2, v1

    aget v21, v6, v5

    move/from16 v22, v4

    .end local v4    # "count":I
    .local v22, "count":I
    add-int v4, v18, v21

    .line 227
    .local v4, "newSnlp":I
    aget v18, v7, v5

    add-int v18, v18, v1

    move-object/from16 v21, v6

    .end local v6    # "values":[I
    .local v21, "values":[I
    aget v6, v2, v18

    if-ge v4, v6, :cond_194

    .line 228
    aget v6, v7, v5

    add-int/2addr v6, v1

    aput v4, v2, v6

    .line 229
    aget v6, v7, v5

    add-int/2addr v6, v1

    aput v1, v3, v6

    .line 225
    .end local v4    # "newSnlp":I
    :cond_194
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v6, v21

    move/from16 v4, v22

    goto :goto_176

    .end local v21    # "values":[I
    .end local v22    # "count":I
    .local v4, "count":I
    .restart local v6    # "values":[I
    :cond_19b
    move/from16 v22, v4

    move-object/from16 v21, v6

    .line 238
    .end local v4    # "count":I
    .end local v5    # "j":I
    .end local v6    # "values":[I
    .restart local v21    # "values":[I
    .restart local v22    # "count":I
    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v4

    invoke-static {v4}, Landroid/icu/impl/breakiter/CjkBreakEngine;->isKatakana(I)Z

    move-result v4

    .line 239
    .local v4, "is_katakana":Z
    if-nez v27, :cond_1e6

    if-eqz v4, :cond_1e6

    .line 240
    add-int/lit8 v5, v1, 0x1

    .line 241
    .restart local v5    # "j":I
    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->next32(Ljava/text/CharacterIterator;)I

    .line 242
    :goto_1b0
    if-ge v5, v15, :cond_1cc

    sub-int v6, v5, v1

    move-object/from16 v18, v7

    const/16 v7, 0x14

    .end local v7    # "lengths":[I
    .local v18, "lengths":[I
    if-ge v6, v7, :cond_1ce

    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v6

    invoke-static {v6}, Landroid/icu/impl/breakiter/CjkBreakEngine;->isKatakana(I)Z

    move-result v6

    if-eqz v6, :cond_1ce

    .line 243
    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->next32(Ljava/text/CharacterIterator;)I

    .line 244
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v7, v18

    goto :goto_1b0

    .line 242
    .end local v18    # "lengths":[I
    .restart local v7    # "lengths":[I
    :cond_1cc
    move-object/from16 v18, v7

    .line 247
    .end local v7    # "lengths":[I
    .restart local v18    # "lengths":[I
    :cond_1ce
    sub-int v6, v5, v1

    const/16 v7, 0x14

    if-ge v6, v7, :cond_1e8

    .line 248
    aget v6, v2, v1

    sub-int v7, v5, v1

    invoke-static {v7}, Landroid/icu/impl/breakiter/CjkBreakEngine;->getKatakanaCost(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 249
    .local v6, "newSnlp":I
    aget v7, v2, v5

    if-ge v6, v7, :cond_1e8

    .line 250
    aput v6, v2, v5

    .line 251
    aput v1, v3, v5

    goto :goto_1e8

    .line 239
    .end local v5    # "j":I
    .end local v6    # "newSnlp":I
    .end local v18    # "lengths":[I
    .restart local v7    # "lengths":[I
    :cond_1e6
    move-object/from16 v18, v7

    .line 255
    .end local v7    # "lengths":[I
    .restart local v18    # "lengths":[I
    :cond_1e8
    :goto_1e8
    move v5, v4

    move/from16 v27, v5

    .line 202
    .end local v4    # "is_katakana":Z
    .end local v19    # "count_":[I
    .end local v20    # "maxSearchLength":I
    .end local v22    # "count":I
    :goto_1eb
    add-int/lit8 v1, v1, 0x1

    invoke-interface {v12, v8}, Ljava/text/CharacterIterator;->setIndex(I)C

    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->next32(Ljava/text/CharacterIterator;)I

    move-object/from16 v7, v18

    move-object/from16 v6, v21

    move/from16 v5, v28

    const v4, 0x7fffffff

    goto/16 :goto_10f

    .end local v18    # "lengths":[I
    .end local v21    # "values":[I
    .end local v28    # "maxWordSize":I
    .local v5, "maxWordSize":I
    .local v6, "values":[I
    .restart local v7    # "lengths":[I
    :cond_1fe
    move/from16 v28, v5

    move-object/from16 v21, v6

    move-object/from16 v18, v7

    .line 258
    .end local v1    # "i":I
    .end local v5    # "maxWordSize":I
    .end local v6    # "values":[I
    .end local v7    # "lengths":[I
    .restart local v18    # "lengths":[I
    .restart local v21    # "values":[I
    .restart local v28    # "maxWordSize":I
    add-int/lit8 v1, v15, 0x1

    new-array v1, v1, [I

    .line 259
    .local v1, "t_boundary":[I
    const/4 v4, 0x0

    .line 260
    .local v4, "numBreaks":I
    aget v5, v2, v15

    const v6, 0x7fffffff

    if-ne v5, v6, :cond_218

    .line 261
    aput v15, v1, v4

    .line 262
    const/4 v5, 0x1

    add-int/2addr v4, v5

    move-object/from16 v19, v2

    goto/16 :goto_290

    .line 263
    :cond_218
    const/4 v5, 0x1

    if-eqz p5, :cond_277

    .line 264
    aput v15, v1, v4

    .line 265
    add-int/2addr v4, v5

    .line 266
    move v5, v15

    .line 267
    .local v5, "prevIdx":I
    const/4 v6, 0x0

    .local v6, "codeUnitIdx":I
    const/4 v7, 0x0

    .local v7, "prevCodeUnitIdx":I
    const/16 v16, 0x0

    .line 268
    .local v16, "length":I
    aget v19, v3, v15

    move/from16 v29, v19

    move-object/from16 v19, v2

    move/from16 v2, v29

    .local v2, "i":I
    .local v19, "bestSnlp":[I
    :goto_22b
    if-lez v2, :cond_272

    .line 269
    move/from16 v20, v6

    move/from16 v22, v7

    const/4 v6, 0x0

    .end local v6    # "codeUnitIdx":I
    .end local v7    # "prevCodeUnitIdx":I
    .local v20, "codeUnitIdx":I
    .local v22, "prevCodeUnitIdx":I
    invoke-virtual {v14, v6, v2}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result v7

    .line 270
    .end local v20    # "codeUnitIdx":I
    .local v7, "codeUnitIdx":I
    invoke-virtual {v14, v6, v5}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result v20

    .line 271
    .end local v22    # "prevCodeUnitIdx":I
    .local v20, "prevCodeUnitIdx":I
    sub-int v6, v20, v7

    .line 272
    .end local v16    # "length":I
    .local v6, "length":I
    move v5, v2

    .line 273
    move/from16 v16, v5

    .end local v5    # "prevIdx":I
    .local v16, "prevIdx":I
    invoke-direct {v0, v12, v13, v7, v6}, Landroid/icu/impl/breakiter/CjkBreakEngine;->getPatternFromText(Ljava/text/CharacterIterator;Ljava/lang/StringBuffer;II)Ljava/lang/String;

    move-result-object v5

    .line 276
    .local v5, "pattern":Ljava/lang/String;
    invoke-interface {v12, v7}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 277
    move/from16 v22, v6

    .end local v6    # "length":I
    .local v22, "length":I
    iget-object v6, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSkipSet:Ljava/util/HashSet;

    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_268

    .line 278
    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v6

    invoke-static {v6}, Landroid/icu/impl/breakiter/CjkBreakEngine;->isKatakana(I)Z

    move-result v6

    if-eqz v6, :cond_264

    invoke-static {v12}, Landroid/icu/impl/CharacterIteration;->previous32(Ljava/text/CharacterIterator;)I

    move-result v6

    invoke-static {v6}, Landroid/icu/impl/breakiter/CjkBreakEngine;->isKatakana(I)Z

    move-result v6

    if-nez v6, :cond_268

    .line 279
    :cond_264
    aput v2, v1, v4

    .line 280
    add-int/lit8 v4, v4, 0x1

    .line 268
    .end local v5    # "pattern":Ljava/lang/String;
    :cond_268
    aget v2, v3, v2

    move v6, v7

    move/from16 v5, v16

    move/from16 v7, v20

    move/from16 v16, v22

    goto :goto_22b

    .end local v20    # "prevCodeUnitIdx":I
    .end local v22    # "length":I
    .local v5, "prevIdx":I
    .local v6, "codeUnitIdx":I
    .local v7, "prevCodeUnitIdx":I
    .local v16, "length":I
    :cond_272
    move/from16 v20, v6

    move/from16 v22, v7

    .line 283
    .end local v2    # "i":I
    .end local v5    # "prevIdx":I
    .end local v6    # "codeUnitIdx":I
    .end local v7    # "prevCodeUnitIdx":I
    .end local v16    # "length":I
    goto :goto_290

    .line 284
    .end local v19    # "bestSnlp":[I
    .local v2, "bestSnlp":[I
    :cond_277
    move-object/from16 v19, v2

    .end local v2    # "bestSnlp":[I
    .restart local v19    # "bestSnlp":[I
    move v2, v15

    .local v2, "i":I
    :goto_27a
    if-lez v2, :cond_283

    .line 285
    aput v2, v1, v4

    .line 286
    add-int/lit8 v4, v4, 0x1

    .line 284
    aget v2, v3, v2

    goto :goto_27a

    .line 288
    .end local v2    # "i":I
    :cond_283
    add-int/lit8 v2, v4, -0x1

    aget v2, v1, v2

    aget v2, v3, v2

    if-nez v2, :cond_28c

    goto :goto_28d

    :cond_28c
    const/4 v5, 0x0

    :goto_28d
    invoke-static {v5}, Landroid/icu/impl/Assert;->assrt(Z)V

    .line 291
    :goto_290
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->size()I

    move-result v2

    if-eqz v2, :cond_29c

    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->peek()I

    move-result v2

    if-ge v2, v10, :cond_2a2

    .line 292
    :cond_29c
    add-int/lit8 v2, v4, 0x1

    const/4 v5, 0x0

    .end local v4    # "numBreaks":I
    .local v2, "numBreaks":I
    aput v5, v1, v4

    move v4, v2

    .line 295
    .end local v2    # "numBreaks":I
    .restart local v4    # "numBreaks":I
    :cond_2a2
    const/4 v2, 0x0

    .line 296
    .local v2, "correctedNumBreaks":I
    const/4 v5, -0x1

    .line 297
    .local v5, "previous":I
    add-int/lit8 v6, v4, -0x1

    .local v6, "i":I
    :goto_2a6
    if-ltz v6, :cond_2f2

    .line 298
    aget v7, v1, v6

    aget v7, v17, v7

    add-int/2addr v7, v10

    .line 302
    .local v7, "pos":I
    invoke-interface {v9, v7}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 303
    if-le v7, v5, :cond_2e4

    .line 304
    if-ne v7, v10, :cond_2d3

    if-eqz p5, :cond_2cc

    if-lez v7, :cond_2cc

    move-object/from16 v16, v3

    .end local v3    # "prev":[I
    .local v16, "prev":[I
    iget-object v3, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fClosePunctuationSet:Landroid/icu/text/UnicodeSet;

    .line 306
    move/from16 v20, v4

    .end local v4    # "numBreaks":I
    .local v20, "numBreaks":I
    invoke-static/range {p1 .. p1}, Landroid/icu/impl/CharacterIteration;->previous32(Ljava/text/CharacterIterator;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_2c9

    goto :goto_2d7

    :cond_2c9
    move-object/from16 v4, p4

    goto :goto_2ea

    .line 304
    .end local v16    # "prev":[I
    .end local v20    # "numBreaks":I
    .restart local v3    # "prev":[I
    .restart local v4    # "numBreaks":I
    :cond_2cc
    move-object/from16 v16, v3

    move/from16 v20, v4

    .end local v3    # "prev":[I
    .end local v4    # "numBreaks":I
    .restart local v16    # "prev":[I
    .restart local v20    # "numBreaks":I
    move-object/from16 v4, p4

    goto :goto_2ea

    .end local v16    # "prev":[I
    .end local v20    # "numBreaks":I
    .restart local v3    # "prev":[I
    .restart local v4    # "numBreaks":I
    :cond_2d3
    move-object/from16 v16, v3

    move/from16 v20, v4

    .line 307
    .end local v3    # "prev":[I
    .end local v4    # "numBreaks":I
    .restart local v16    # "prev":[I
    .restart local v20    # "numBreaks":I
    :goto_2d7
    aget v3, v1, v6

    aget v3, v17, v3

    add-int/2addr v3, v10

    move-object/from16 v4, p4

    invoke-virtual {v4, v3}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->push(I)V

    .line 308
    add-int/lit8 v2, v2, 0x1

    goto :goto_2ea

    .line 303
    .end local v16    # "prev":[I
    .end local v20    # "numBreaks":I
    .restart local v3    # "prev":[I
    .restart local v4    # "numBreaks":I
    :cond_2e4
    move-object/from16 v16, v3

    move/from16 v20, v4

    move-object/from16 v4, p4

    .line 311
    .end local v3    # "prev":[I
    .end local v4    # "numBreaks":I
    .restart local v16    # "prev":[I
    .restart local v20    # "numBreaks":I
    :goto_2ea
    move v5, v7

    .line 297
    .end local v7    # "pos":I
    add-int/lit8 v6, v6, -0x1

    move-object/from16 v3, v16

    move/from16 v4, v20

    goto :goto_2a6

    .end local v16    # "prev":[I
    .end local v20    # "numBreaks":I
    .restart local v3    # "prev":[I
    .restart local v4    # "numBreaks":I
    :cond_2f2
    move-object/from16 v16, v3

    move/from16 v20, v4

    move-object/from16 v4, p4

    .line 314
    .end local v3    # "prev":[I
    .end local v4    # "numBreaks":I
    .end local v6    # "i":I
    .restart local v16    # "prev":[I
    .restart local v20    # "numBreaks":I
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_325

    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->peek()I

    move-result v3

    if-ne v3, v11, :cond_325

    .line 320
    if-eqz p5, :cond_320

    .line 321
    invoke-interface {v9, v11}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 322
    invoke-static/range {p1 .. p1}, Landroid/icu/impl/CharacterIteration;->current32(Ljava/text/CharacterIterator;)I

    move-result v3

    .line 323
    .local v3, "current":I
    const v6, 0x7fffffff

    if-eq v3, v6, :cond_31f

    iget-object v6, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fDigitOrOpenPunctuationOrAlphabetSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v6, v3}, Landroid/icu/text/UnicodeSet;->contains(I)Z

    move-result v6

    if-nez v6, :cond_31f

    .line 324
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->pop()I

    .line 325
    add-int/lit8 v2, v2, -0x1

    .line 327
    .end local v3    # "current":I
    :cond_31f
    goto :goto_325

    .line 328
    :cond_320
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->pop()I

    .line 329
    add-int/lit8 v2, v2, -0x1

    .line 332
    :cond_325
    :goto_325
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_332

    .line 333
    invoke-virtual/range {p4 .. p4}, Landroid/icu/impl/breakiter/DictionaryBreakEngine$DequeI;->peek()I

    move-result v3

    invoke-interface {v9, v3}, Ljava/text/CharacterIterator;->setIndex(I)C

    .line 334
    :cond_332
    return v2
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 96
    instance-of v0, p1, Landroid/icu/impl/breakiter/CjkBreakEngine;

    if-eqz v0, :cond_10

    .line 97
    move-object v0, p1

    check-cast v0, Landroid/icu/impl/breakiter/CjkBreakEngine;

    .line 98
    .local v0, "other":Landroid/icu/impl/breakiter/CjkBreakEngine;
    iget-object v1, p0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    iget-object v2, v0, Landroid/icu/impl/breakiter/CjkBreakEngine;->fSet:Landroid/icu/text/UnicodeSet;

    invoke-virtual {v1, v2}, Landroid/icu/text/UnicodeSet;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 100
    .end local v0    # "other":Landroid/icu/impl/breakiter/CjkBreakEngine;
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 105
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
