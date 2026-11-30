.class public final Landroid/icu/impl/CaseMapImpl;
.super Ljava/lang/Object;
.source "CaseMapImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator;,
        Landroid/icu/impl/CaseMapImpl$StringContextIterator;,
        Landroid/icu/impl/CaseMapImpl$GreekUpper;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist ACUTE:C = '\u0301'

.field private static final blacklist CASE_TRIE:Landroid/icu/impl/Trie2_16;

.field private static final blacklist LNS:I = 0xf020e2e

.field public static final blacklist OMIT_UNCHANGED_TEXT:I = 0x4000

.field private static final blacklist TITLECASE_ADJUSTMENT_MASK:I = 0x600

.field public static final blacklist TITLECASE_ADJUST_TO_CASED:I = 0x400

.field private static final blacklist TITLECASE_ITERATOR_MASK:I = 0xe0

.field public static final blacklist TITLECASE_SENTENCES:I = 0x40

.field public static final blacklist TITLECASE_WHOLE_STRING:I = 0x20

.field private static final blacklist U_GC_M_MASK:I = 0x1c0


# direct methods
.method static bridge synthetic blacklist -$$Nest$smappendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/icu/impl/CaseMapImpl;->appendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 20
    nop

    .line 439
    invoke-static {}, Landroid/icu/impl/UCaseProps;->getTrie()Landroid/icu/impl/Trie2_16;

    move-result-object v0

    sput-object v0, Landroid/icu/impl/CaseMapImpl;->CASE_TRIE:Landroid/icu/impl/Trie2_16;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist addTitleAdjustmentOption(II)I
    .registers 5
    .param p0, "options"    # I
    .param p1, "newOption"    # I

    .line 194
    and-int/lit16 v0, p0, 0x600

    .line 195
    .local v0, "adjOptions":I
    if-eqz v0, :cond_f

    if-ne v0, p1, :cond_7

    goto :goto_f

    .line 196
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "multiple titlecasing index adjustment options"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 198
    :cond_f
    :goto_f
    or-int v1, p0, p1

    return v1
.end method

.method public static blacklist addTitleIteratorOption(II)I
    .registers 5
    .param p0, "options"    # I
    .param p1, "newOption"    # I

    .line 237
    and-int/lit16 v0, p0, 0xe0

    .line 238
    .local v0, "iterOptions":I
    if-eqz v0, :cond_f

    if-ne v0, p1, :cond_7

    goto :goto_f

    .line 239
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "multiple titlecasing iterator options"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 241
    :cond_f
    :goto_f
    or-int v1, p0, p1

    return v1
.end method

.method private static blacklist appendCodePoint(Ljava/lang/Appendable;I)I
    .registers 4
    .param p0, "a"    # Ljava/lang/Appendable;
    .param p1, "c"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 369
    const v0, 0xffff

    if-gt p1, v0, :cond_b

    .line 370
    int-to-char v0, p1

    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 371
    const/4 v0, 0x1

    return v0

    .line 373
    :cond_b
    shr-int/lit8 v0, p1, 0xa

    const v1, 0xd7c0

    add-int/2addr v0, v1

    int-to-char v0, v0

    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 374
    and-int/lit16 v0, p1, 0x3ff

    const v1, 0xdc00

    add-int/2addr v0, v1

    int-to-char v0, v0

    invoke-interface {p0, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 375
    const/4 v0, 0x2

    return v0
.end method

.method private static blacklist appendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V
    .registers 6
    .param p0, "result"    # I
    .param p1, "dest"    # Ljava/lang/Appendable;
    .param p2, "cpLength"    # I
    .param p3, "options"    # I
    .param p4, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    if-gez p0, :cond_11

    .line 388
    if-eqz p4, :cond_7

    .line 389
    invoke-virtual {p4, p2}, Landroid/icu/text/Edits;->addUnchanged(I)V

    .line 391
    :cond_7
    and-int/lit16 v0, p3, 0x4000

    if-eqz v0, :cond_c

    .line 392
    return-void

    .line 394
    :cond_c
    not-int v0, p0

    invoke-static {p1, v0}, Landroid/icu/impl/CaseMapImpl;->appendCodePoint(Ljava/lang/Appendable;I)I

    goto :goto_24

    .line 395
    :cond_11
    const/16 v0, 0x1f

    if-gt p0, v0, :cond_1b

    .line 397
    if-eqz p4, :cond_24

    .line 398
    invoke-virtual {p4, p2, p0}, Landroid/icu/text/Edits;->addReplace(II)V

    goto :goto_24

    .line 402
    :cond_1b
    invoke-static {p1, p0}, Landroid/icu/impl/CaseMapImpl;->appendCodePoint(Ljava/lang/Appendable;I)I

    move-result v0

    .line 403
    .local v0, "length":I
    if-eqz p4, :cond_24

    .line 404
    invoke-virtual {p4, p2, v0}, Landroid/icu/text/Edits;->addReplace(II)V

    .line 407
    .end local v0    # "length":I
    :cond_24
    :goto_24
    return-void
.end method

.method private static final blacklist appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V
    .registers 7
    .param p0, "src"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "length"    # I
    .param p3, "dest"    # Ljava/lang/Appendable;
    .param p4, "options"    # I
    .param p5, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    if-lez p2, :cond_11

    .line 412
    if-eqz p5, :cond_7

    .line 413
    invoke-virtual {p5, p2}, Landroid/icu/text/Edits;->addUnchanged(I)V

    .line 415
    :cond_7
    and-int/lit16 v0, p4, 0x4000

    if-eqz v0, :cond_c

    .line 416
    return-void

    .line 418
    :cond_c
    add-int v0, p1, p2

    invoke-interface {p3, p0, p1, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    .line 420
    :cond_11
    return-void
.end method

.method private static blacklist applyEdits(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/Edits;)Ljava/lang/String;
    .registers 7
    .param p0, "src"    # Ljava/lang/CharSequence;
    .param p1, "replacementChars"    # Ljava/lang/StringBuilder;
    .param p2, "edits"    # Landroid/icu/text/Edits;

    .line 423
    invoke-virtual {p2}, Landroid/icu/text/Edits;->hasChanges()Z

    move-result v0

    if-nez v0, :cond_b

    .line 424
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 426
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p2}, Landroid/icu/text/Edits;->lengthDelta()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 427
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-virtual {p2}, Landroid/icu/text/Edits;->getCoarseIterator()Landroid/icu/text/Edits$Iterator;

    move-result-object v1

    .local v1, "ei":Landroid/icu/text/Edits$Iterator;
    :goto_1d
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->next()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 428
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->hasChange()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 429
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->replacementIndex()I

    move-result v2

    .line 430
    .local v2, "i":I
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->newLength()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v0, p1, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 431
    .end local v2    # "i":I
    goto :goto_1d

    .line 432
    :cond_36
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->sourceIndex()I

    move-result v2

    .line 433
    .restart local v2    # "i":I
    invoke-virtual {v1}, Landroid/icu/text/Edits$Iterator;->oldLength()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v0, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 434
    .end local v2    # "i":I
    goto :goto_1d

    .line 436
    .end local v1    # "ei":Landroid/icu/text/Edits$Iterator;
    :cond_43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist fold(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 13
    .param p0, "options"    # I
    .param p1, "src"    # Ljava/lang/CharSequence;
    .param p3, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(I",
            "Ljava/lang/CharSequence;",
            "TA;",
            "Landroid/icu/text/Edits;",
            ")TA;"
        }
    .end annotation

    .line 886
    .local p2, "dest":Ljava/lang/Appendable;, "TA;"
    if-eqz p3, :cond_5

    .line 887
    :try_start_2
    invoke-virtual {p3}, Landroid/icu/text/Edits;->reset()V

    .line 889
    :cond_5
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/4 v4, 0x0

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    move-object v8, p3

    invoke-static/range {v1 .. v8}, Landroid/icu/impl/CaseMapImpl;->internalToLower(IILjava/lang/CharSequence;IILandroid/icu/impl/CaseMapImpl$StringContextIterator;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_13} :catch_14

    .line 890
    return-object p2

    .line 891
    :catch_14
    move-exception v0

    .line 892
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist fold(ILjava/lang/CharSequence;)Ljava/lang/String;
    .registers 5
    .param p0, "options"    # I
    .param p1, "src"    # Ljava/lang/CharSequence;

    .line 868
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_2e

    and-int/lit16 v0, p0, 0x4000

    if-nez v0, :cond_2e

    .line 869
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_17

    .line 870
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 874
    :cond_17
    new-instance v0, Landroid/icu/text/Edits;

    invoke-direct {v0}, Landroid/icu/text/Edits;-><init>()V

    .line 875
    .local v0, "edits":Landroid/icu/text/Edits;
    or-int/lit16 v1, p0, 0x4000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, p1, v2, v0}, Landroid/icu/impl/CaseMapImpl;->fold(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v1

    check-cast v1, Ljava/lang/StringBuilder;

    .line 877
    .local v1, "replacementChars":Ljava/lang/StringBuilder;
    invoke-static {p1, v1, v0}, Landroid/icu/impl/CaseMapImpl;->applyEdits(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/Edits;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 879
    .end local v0    # "edits":Landroid/icu/text/Edits;
    .end local v1    # "replacementChars":Ljava/lang/StringBuilder;
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Landroid/icu/impl/CaseMapImpl;->fold(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v0

    check-cast v0, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getTitleBreakIterator(Landroid/icu/util/ULocale;ILandroid/icu/text/BreakIterator;)Landroid/icu/text/BreakIterator;
    .registers 5
    .param p0, "locale"    # Landroid/icu/util/ULocale;
    .param p1, "options"    # I
    .param p2, "iter"    # Landroid/icu/text/BreakIterator;

    .line 271
    and-int/lit16 p1, p1, 0xe0

    .line 272
    if-eqz p1, :cond_f

    if-nez p2, :cond_7

    goto :goto_f

    .line 273
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "titlecasing iterator option together with an explicit iterator"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_f
    :goto_f
    if-nez p2, :cond_2e

    .line 277
    sparse-switch p1, :sswitch_data_30

    .line 288
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unknown titlecasing iterator option"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 285
    :sswitch_1c
    invoke-static {p0}, Landroid/icu/text/BreakIterator;->getSentenceInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;

    move-result-object p2

    .line 286
    goto :goto_2e

    .line 282
    :sswitch_21
    new-instance v0, Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator;-><init>(Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator-IA;)V

    move-object p2, v0

    .line 283
    goto :goto_2e

    .line 279
    :sswitch_29
    invoke-static {p0}, Landroid/icu/text/BreakIterator;->getWordInstance(Landroid/icu/util/ULocale;)Landroid/icu/text/BreakIterator;

    move-result-object p2

    .line 280
    nop

    .line 291
    :cond_2e
    :goto_2e
    return-object p2

    nop

    :sswitch_data_30
    .sparse-switch
        0x0 -> :sswitch_29
        0x20 -> :sswitch_21
        0x40 -> :sswitch_1c
    .end sparse-switch
.end method

.method public static blacklist getTitleBreakIterator(Ljava/util/Locale;ILandroid/icu/text/BreakIterator;)Landroid/icu/text/BreakIterator;
    .registers 5
    .param p0, "locale"    # Ljava/util/Locale;
    .param p1, "options"    # I
    .param p2, "iter"    # Landroid/icu/text/BreakIterator;

    .line 246
    and-int/lit16 p1, p1, 0xe0

    .line 247
    if-eqz p1, :cond_f

    if-nez p2, :cond_7

    goto :goto_f

    .line 248
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "titlecasing iterator option together with an explicit iterator"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_f
    :goto_f
    if-nez p2, :cond_2e

    .line 252
    sparse-switch p1, :sswitch_data_30

    .line 263
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "unknown titlecasing iterator option"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 260
    :sswitch_1c
    invoke-static {p0}, Landroid/icu/text/BreakIterator;->getSentenceInstance(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;

    move-result-object p2

    .line 261
    goto :goto_2e

    .line 257
    :sswitch_21
    new-instance v0, Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator;-><init>(Landroid/icu/impl/CaseMapImpl$WholeStringBreakIterator-IA;)V

    move-object p2, v0

    .line 258
    goto :goto_2e

    .line 254
    :sswitch_29
    invoke-static {p0}, Landroid/icu/text/BreakIterator;->getWordInstance(Ljava/util/Locale;)Landroid/icu/text/BreakIterator;

    move-result-object p2

    .line 255
    nop

    .line 266
    :cond_2e
    :goto_2e
    return-object p2

    nop

    :sswitch_data_30
    .sparse-switch
        0x0 -> :sswitch_29
        0x20 -> :sswitch_21
        0x40 -> :sswitch_1c
    .end sparse-switch
.end method

.method private static blacklist internalToLower(IILjava/lang/CharSequence;IILandroid/icu/impl/CaseMapImpl$StringContextIterator;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V
    .registers 25
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;
    .param p3, "srcStart"    # I
    .param p4, "srcLimit"    # I
    .param p5, "iter"    # Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .param p6, "dest"    # Ljava/lang/Appendable;
    .param p7, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 449
    move/from16 v0, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p4

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    const/4 v12, 0x1

    if-eq v0, v12, :cond_21

    if-ltz v0, :cond_18

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1d

    goto :goto_21

    :cond_18
    and-int/lit8 v1, v7, 0x7

    if-nez v1, :cond_1d

    goto :goto_21

    .line 455
    :cond_1d
    sget-object v1, Landroid/icu/impl/UCaseProps$LatinCase;->TO_LOWER_TR_LT:[B

    move-object v13, v1

    .local v1, "latinToLower":[B
    goto :goto_24

    .line 453
    .end local v1    # "latinToLower":[B
    :cond_21
    :goto_21
    sget-object v1, Landroid/icu/impl/UCaseProps$LatinCase;->TO_LOWER_NORMAL:[B

    move-object v13, v1

    .line 457
    .local v13, "latinToLower":[B
    :goto_24
    move/from16 v1, p3

    .line 458
    .local v1, "prev":I
    move/from16 v2, p3

    move-object/from16 v14, p5

    move v15, v1

    move v6, v2

    .line 464
    .end local v1    # "prev":I
    .end local p5    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .local v6, "srcIndex":I
    .local v14, "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .local v15, "prev":I
    :goto_2c
    if-lt v6, v9, :cond_3f

    .line 465
    nop

    .line 525
    sub-int v3, v6, v15

    move-object/from16 v1, p2

    move v2, v15

    move-object/from16 v4, p6

    move/from16 v5, p1

    move v12, v6

    .end local v6    # "srcIndex":I
    .local v12, "srcIndex":I
    move-object/from16 v6, p7

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 526
    return-void

    .line 467
    .end local v12    # "srcIndex":I
    .restart local v6    # "srcIndex":I
    :cond_3f
    move v2, v6

    .end local v6    # "srcIndex":I
    .local v2, "srcIndex":I
    invoke-interface {v8, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 469
    .local v6, "lead":C
    const/16 v1, 0x17f

    if-ge v6, v1, :cond_5c

    .line 470
    aget-byte v1, v13, v6

    .line 471
    .local v1, "d":B
    const/16 v3, -0x80

    if-ne v1, v3, :cond_4f

    goto :goto_6e

    .line 472
    :cond_4f
    add-int/lit8 v2, v2, 0x1

    .line 473
    if-nez v1, :cond_55

    move v6, v2

    goto :goto_2c

    .line 474
    :cond_55
    nop

    .line 475
    .local v1, "delta":I
    move v9, v1

    move v12, v2

    move/from16 v16, v6

    goto/16 :goto_ef

    .end local v1    # "delta":I
    :cond_5c
    const v1, 0xd800

    if-lt v6, v1, :cond_62

    .line 476
    goto :goto_6e

    .line 478
    :cond_62
    sget-object v1, Landroid/icu/impl/CaseMapImpl;->CASE_TRIE:Landroid/icu/impl/Trie2_16;

    invoke-virtual {v1, v6}, Landroid/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v1

    .line 479
    .local v1, "props":I
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v3

    if-eqz v3, :cond_da

    .line 495
    .end local v1    # "props":I
    :goto_6e
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "srcIndex":I
    .local v1, "srcIndex":I
    move v5, v2

    .line 498
    .local v5, "cpStart":I
    invoke-static {v6}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_8d

    if-ge v1, v9, :cond_8d

    .line 499
    invoke-interface {v8, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    move v3, v2

    .local v3, "trail":C
    invoke-static {v2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_8d

    .line 500
    invoke-static {v6, v3}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    .line 501
    .local v2, "c":I
    add-int/lit8 v1, v1, 0x1

    move v3, v1

    move v4, v2

    goto :goto_90

    .line 503
    .end local v2    # "c":I
    .end local v3    # "trail":C
    :cond_8d
    move v2, v6

    move v3, v1

    move v4, v2

    .line 508
    .end local v1    # "srcIndex":I
    .local v3, "srcIndex":I
    .local v4, "c":I
    :goto_90
    sub-int v16, v5, v15

    move-object/from16 v1, p2

    move v2, v15

    move v12, v3

    .end local v3    # "srcIndex":I
    .restart local v12    # "srcIndex":I
    move/from16 v3, v16

    move v9, v4

    .end local v4    # "c":I
    .local v9, "c":I
    move-object/from16 v4, p6

    move/from16 p5, v5

    .end local v5    # "cpStart":I
    .local p5, "cpStart":I
    move/from16 v5, p1

    move/from16 v16, v6

    .end local v6    # "lead":C
    .local v16, "lead":C
    move-object/from16 v6, p7

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 509
    move/from16 v1, p5

    .line 510
    .end local v15    # "prev":I
    .local v1, "prev":I
    if-ltz v0, :cond_c1

    .line 511
    if-nez v14, :cond_b5

    .line 512
    new-instance v2, Landroid/icu/impl/CaseMapImpl$StringContextIterator;

    move/from16 v3, p5

    .end local p5    # "cpStart":I
    .local v3, "cpStart":I
    invoke-direct {v2, v8, v3, v12}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;-><init>(Ljava/lang/CharSequence;II)V

    move-object v14, v2

    goto :goto_ba

    .line 514
    .end local v3    # "cpStart":I
    .restart local p5    # "cpStart":I
    :cond_b5
    move/from16 v3, p5

    .end local p5    # "cpStart":I
    .restart local v3    # "cpStart":I
    invoke-virtual {v14, v3, v12}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->setCPStartAndLimit(II)V

    .line 516
    :goto_ba
    sget-object v2, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v2, v9, v14, v10, v0}, Landroid/icu/impl/UCaseProps;->toFullLower(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v2

    .end local v9    # "c":I
    .restart local v2    # "c":I
    goto :goto_c9

    .line 518
    .end local v2    # "c":I
    .end local v3    # "cpStart":I
    .restart local v9    # "c":I
    .restart local p5    # "cpStart":I
    :cond_c1
    move/from16 v3, p5

    .end local p5    # "cpStart":I
    .restart local v3    # "cpStart":I
    sget-object v2, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v2, v9, v10, v7}, Landroid/icu/impl/UCaseProps;->toFullFolding(ILjava/lang/Appendable;I)I

    move-result v2

    .line 520
    .end local v9    # "c":I
    .restart local v2    # "c":I
    :goto_c9
    if-ltz v2, :cond_d3

    .line 521
    sub-int v4, v12, v3

    invoke-static {v2, v10, v4, v7, v11}, Landroid/icu/impl/CaseMapImpl;->appendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V

    .line 522
    move v1, v12

    move v15, v1

    goto :goto_d4

    .line 520
    :cond_d3
    move v15, v1

    .line 524
    .end local v1    # "prev":I
    .end local v2    # "c":I
    .end local v3    # "cpStart":I
    .end local v16    # "lead":C
    .restart local v15    # "prev":I
    :goto_d4
    move/from16 v9, p4

    move v6, v12

    const/4 v12, 0x1

    goto/16 :goto_2c

    .line 480
    .end local v12    # "srcIndex":I
    .local v1, "props":I
    .local v2, "srcIndex":I
    .restart local v6    # "lead":C
    :cond_da
    move/from16 v16, v6

    .end local v6    # "lead":C
    .restart local v16    # "lead":C
    add-int/lit8 v6, v2, 0x1

    .line 481
    .end local v2    # "srcIndex":I
    .local v6, "srcIndex":I
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->isUpperOrTitleFromProps(I)Z

    move-result v2

    if-eqz v2, :cond_117

    .line 482
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->getDelta(I)I

    move-result v2

    move v3, v2

    .local v3, "delta":I
    if-nez v2, :cond_ed

    .line 483
    const/4 v2, 0x1

    goto :goto_118

    .line 482
    :cond_ed
    move v9, v3

    move v12, v6

    .line 486
    .end local v1    # "props":I
    .end local v3    # "delta":I
    .end local v6    # "srcIndex":I
    .local v9, "delta":I
    .restart local v12    # "srcIndex":I
    :goto_ef
    add-int v6, v16, v9

    int-to-char v6, v6

    .line 487
    .end local v16    # "lead":C
    .local v6, "lead":C
    add-int/lit8 v1, v12, -0x1

    sub-int v3, v1, v15

    move-object/from16 v1, p2

    move v2, v15

    move-object/from16 v4, p6

    move/from16 v5, p1

    move v0, v6

    .end local v6    # "lead":C
    .local v0, "lead":C
    move-object/from16 v6, p7

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 488
    invoke-interface {v10, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 489
    if-eqz v11, :cond_10d

    .line 490
    const/4 v2, 0x1

    invoke-virtual {v11, v2, v2}, Landroid/icu/text/Edits;->addReplace(II)V

    goto :goto_10e

    .line 489
    :cond_10d
    const/4 v2, 0x1

    .line 492
    :goto_10e
    move v15, v12

    .line 493
    .end local v9    # "delta":I
    move/from16 v0, p0

    move/from16 v9, p4

    move v6, v12

    move v12, v2

    goto/16 :goto_2c

    .line 481
    .end local v0    # "lead":C
    .end local v12    # "srcIndex":I
    .restart local v1    # "props":I
    .local v6, "srcIndex":I
    .restart local v16    # "lead":C
    :cond_117
    const/4 v2, 0x1

    .line 464
    .end local v1    # "props":I
    .end local v16    # "lead":C
    :goto_118
    move/from16 v0, p0

    move/from16 v9, p4

    move v12, v2

    goto/16 :goto_2c
.end method

.method private static blacklist internalToUpper(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V
    .registers 22
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;
    .param p3, "dest"    # Ljava/lang/Appendable;
    .param p4, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 530
    move/from16 v0, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    const/4 v1, 0x0

    .line 532
    .local v1, "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    const/4 v2, 0x2

    if-ne v0, v2, :cond_10

    .line 533
    sget-object v2, Landroid/icu/impl/UCaseProps$LatinCase;->TO_UPPER_TR:[B

    move-object v10, v2

    .local v2, "latinToUpper":[B
    goto :goto_13

    .line 535
    .end local v2    # "latinToUpper":[B
    :cond_10
    sget-object v2, Landroid/icu/impl/UCaseProps$LatinCase;->TO_UPPER_NORMAL:[B

    move-object v10, v2

    .line 537
    .local v10, "latinToUpper":[B
    :goto_13
    const/4 v2, 0x0

    .line 538
    .local v2, "prev":I
    const/4 v3, 0x0

    .line 539
    .local v3, "srcIndex":I
    invoke-interface/range {p2 .. p2}, Ljava/lang/CharSequence;->length()I

    move-result v11

    move-object v12, v1

    move v13, v2

    move v14, v3

    .line 545
    .end local v1    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .end local v2    # "prev":I
    .end local v3    # "srcIndex":I
    .local v11, "srcLength":I
    .local v12, "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .local v13, "prev":I
    .local v14, "srcIndex":I
    :goto_1c
    if-lt v14, v11, :cond_2e

    .line 546
    nop

    .line 602
    sub-int v3, v14, v13

    move-object/from16 v1, p2

    move v2, v13

    move-object/from16 v4, p3

    move/from16 v5, p1

    move-object/from16 v6, p4

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 603
    return-void

    .line 548
    :cond_2e
    invoke-interface {v7, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15

    .line 550
    .local v15, "lead":C
    const/16 v1, 0x17f

    const/4 v6, 0x1

    if-ge v15, v1, :cond_4b

    .line 551
    aget-byte v1, v10, v15

    .line 552
    .local v1, "d":B
    const/16 v2, -0x80

    if-ne v1, v2, :cond_3e

    goto :goto_5d

    .line 553
    :cond_3e
    add-int/lit8 v14, v14, 0x1

    .line 554
    if-nez v1, :cond_43

    goto :goto_1c

    .line 555
    :cond_43
    nop

    .line 556
    .local v1, "delta":I
    move/from16 v7, p1

    move/from16 v16, v14

    move v14, v1

    goto/16 :goto_cd

    .end local v1    # "delta":I
    :cond_4b
    const v1, 0xd800

    if-lt v15, v1, :cond_51

    .line 557
    goto :goto_5d

    .line 559
    :cond_51
    sget-object v1, Landroid/icu/impl/CaseMapImpl;->CASE_TRIE:Landroid/icu/impl/Trie2_16;

    invoke-virtual {v1, v15}, Landroid/icu/impl/Trie2_16;->getFromU16SingleLead(C)I

    move-result v1

    .line 560
    .local v1, "props":I
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->propsHasException(I)Z

    move-result v2

    if-eqz v2, :cond_b8

    .line 576
    .end local v1    # "props":I
    :goto_5d
    add-int/lit8 v1, v14, 0x1

    .line 579
    .local v1, "srcIndex":I
    .local v14, "cpStart":I
    invoke-static {v15}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_7b

    if-ge v1, v11, :cond_7b

    .line 580
    invoke-interface {v7, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    move v3, v2

    .local v3, "trail":C
    invoke-static {v2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_7b

    .line 581
    invoke-static {v15, v3}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    .line 582
    .local v2, "c":I
    add-int/lit8 v1, v1, 0x1

    move v5, v1

    move v6, v2

    goto :goto_7e

    .line 584
    .end local v2    # "c":I
    .end local v3    # "trail":C
    :cond_7b
    move v2, v15

    move v5, v1

    move v6, v2

    .line 586
    .end local v1    # "srcIndex":I
    .local v5, "srcIndex":I
    .local v6, "c":I
    :goto_7e
    if-nez v12, :cond_87

    .line 587
    new-instance v1, Landroid/icu/impl/CaseMapImpl$StringContextIterator;

    invoke-direct {v1, v7, v14, v5}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;-><init>(Ljava/lang/CharSequence;II)V

    move-object v12, v1

    .end local v12    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .local v1, "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    goto :goto_8a

    .line 589
    .end local v1    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .restart local v12    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    :cond_87
    invoke-virtual {v12, v14, v5}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->setCPStartAndLimit(II)V

    .line 594
    :goto_8a
    sub-int v3, v14, v13

    move-object/from16 v1, p2

    move v2, v13

    move-object/from16 v4, p3

    move/from16 v16, v5

    .end local v5    # "srcIndex":I
    .local v16, "srcIndex":I
    move/from16 v5, p1

    move v7, v6

    .end local v6    # "c":I
    .local v7, "c":I
    move-object/from16 v6, p4

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 595
    move v1, v14

    .line 596
    .end local v13    # "prev":I
    .local v1, "prev":I
    sget-object v2, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v2, v7, v12, v8, v0}, Landroid/icu/impl/UCaseProps;->toFullUpper(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v2

    .line 597
    .end local v7    # "c":I
    .restart local v2    # "c":I
    if-ltz v2, :cond_af

    .line 598
    sub-int v5, v16, v14

    move/from16 v7, p1

    invoke-static {v2, v8, v5, v7, v9}, Landroid/icu/impl/CaseMapImpl;->appendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V

    .line 599
    move/from16 v1, v16

    move v13, v1

    goto :goto_b2

    .line 597
    :cond_af
    move/from16 v7, p1

    move v13, v1

    .line 601
    .end local v1    # "prev":I
    .end local v2    # "c":I
    .end local v14    # "cpStart":I
    .end local v15    # "lead":C
    .restart local v13    # "prev":I
    :goto_b2
    move-object/from16 v7, p2

    move/from16 v14, v16

    goto/16 :goto_1c

    .line 561
    .end local v16    # "srcIndex":I
    .local v1, "props":I
    .local v14, "srcIndex":I
    .restart local v15    # "lead":C
    :cond_b8
    move/from16 v7, p1

    add-int/lit8 v14, v14, 0x1

    .line 562
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->getTypeFromProps(I)I

    move-result v2

    if-ne v2, v6, :cond_f3

    .line 563
    invoke-static {v1}, Landroid/icu/impl/UCaseProps;->getDelta(I)I

    move-result v2

    move v3, v2

    .local v3, "delta":I
    if-nez v2, :cond_ca

    .line 564
    goto :goto_f3

    .line 563
    :cond_ca
    move/from16 v16, v14

    move v14, v3

    .line 567
    .end local v1    # "props":I
    .end local v3    # "delta":I
    .local v14, "delta":I
    .restart local v16    # "srcIndex":I
    :goto_cd
    add-int v1, v15, v14

    int-to-char v15, v1

    .line 568
    add-int/lit8 v1, v16, -0x1

    sub-int v3, v1, v13

    move-object/from16 v1, p2

    move v2, v13

    move-object/from16 v4, p3

    move/from16 v5, p1

    move v0, v6

    move-object/from16 v6, p4

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 569
    invoke-interface {v8, v15}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 570
    if-eqz v9, :cond_e9

    .line 571
    invoke-virtual {v9, v0, v0}, Landroid/icu/text/Edits;->addReplace(II)V

    .line 573
    :cond_e9
    move/from16 v13, v16

    .line 574
    .end local v14    # "delta":I
    move/from16 v0, p0

    move-object/from16 v7, p2

    move/from16 v14, v16

    goto/16 :goto_1c

    .line 545
    .end local v15    # "lead":C
    .end local v16    # "srcIndex":I
    .local v14, "srcIndex":I
    :cond_f3
    :goto_f3
    move/from16 v0, p0

    move-object/from16 v7, p2

    goto/16 :goto_1c
.end method

.method private static blacklist isLNS(I)Z
    .registers 5
    .param p0, "c"    # I

    .line 230
    sget-object v0, Landroid/icu/impl/UCharacterProperty;->INSTANCE:Landroid/icu/impl/UCharacterProperty;

    invoke-virtual {v0, p0}, Landroid/icu/impl/UCharacterProperty;->getType(I)I

    move-result v0

    .line 231
    .local v0, "gc":I
    const/4 v1, 0x1

    shl-int v2, v1, v0

    const v3, 0xf020e2e

    and-int/2addr v2, v3

    if-nez v2, :cond_1d

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1b

    sget-object v2, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    .line 233
    invoke-virtual {v2, p0}, Landroid/icu/impl/UCaseProps;->getType(I)I

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v1, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    nop

    .line 231
    :goto_1e
    return v1
.end method

.method private static blacklist maybeTitleDutchIJ(Ljava/lang/CharSequence;IIILjava/lang/Appendable;ILandroid/icu/text/Edits;)I
    .registers 24
    .param p0, "src"    # Ljava/lang/CharSequence;
    .param p1, "c"    # I
    .param p2, "start"    # I
    .param p3, "segmentLimit"    # I
    .param p5, "options"    # I
    .param p6, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(",
            "Ljava/lang/CharSequence;",
            "IIITA;I",
            "Landroid/icu/text/Edits;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 802
    .local p4, "dest":Ljava/lang/Appendable;, "TA;"
    move-object/from16 v6, p0

    move/from16 v7, p3

    move-object/from16 v8, p6

    .line 804
    move/from16 v0, p2

    .line 805
    .local v0, "index":I
    const/4 v1, 0x0

    .line 808
    .local v1, "withAcute":Z
    const/4 v2, 0x0

    .line 809
    .local v2, "unchanged1":I
    const/4 v3, 0x0

    .line 810
    .local v3, "doTitleJ":Z
    const/4 v4, 0x0

    .line 813
    .local v4, "unchanged2":I
    add-int/lit8 v5, v0, 0x1

    .end local v0    # "index":I
    .local v5, "index":I
    invoke-interface {v6, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 816
    .local v0, "c2":C
    const/16 v9, 0x49

    const/16 v10, 0x301

    move/from16 v11, p1

    if-ne v11, v9, :cond_2e

    .line 817
    if-ne v0, v10, :cond_2b

    .line 818
    const/4 v1, 0x1

    .line 819
    const/4 v2, 0x1

    .line 820
    if-ne v5, v7, :cond_21

    return p2

    .line 821
    :cond_21
    add-int/lit8 v9, v5, 0x1

    .end local v5    # "index":I
    .local v9, "index":I
    invoke-interface {v6, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    move v12, v1

    move v5, v9

    move v9, v0

    goto :goto_31

    .line 817
    .end local v9    # "index":I
    .restart local v5    # "index":I
    :cond_2b
    move v9, v0

    move v12, v1

    goto :goto_31

    .line 824
    :cond_2e
    const/4 v1, 0x1

    move v9, v0

    move v12, v1

    .line 827
    .end local v0    # "c2":C
    .end local v1    # "withAcute":Z
    .local v9, "c2":C
    .local v12, "withAcute":Z
    :goto_31
    const/16 v0, 0x6a

    const/16 v13, 0x4a

    if-ne v9, v0, :cond_3a

    .line 828
    const/4 v3, 0x1

    move v14, v3

    goto :goto_3f

    .line 829
    :cond_3a
    if-ne v9, v13, :cond_a4

    .line 830
    add-int/lit8 v2, v2, 0x1

    move v14, v3

    .line 836
    .end local v3    # "doTitleJ":Z
    .local v14, "doTitleJ":Z
    :goto_3f
    if-eqz v12, :cond_5b

    .line 837
    if-eq v5, v7, :cond_5a

    add-int/lit8 v0, v5, 0x1

    .end local v5    # "index":I
    .local v0, "index":I
    invoke-interface {v6, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-eq v1, v10, :cond_4d

    move v5, v0

    goto :goto_5a

    .line 838
    :cond_4d
    if-eqz v14, :cond_54

    .line 839
    const/4 v4, 0x1

    move v5, v0

    move v10, v2

    move v15, v4

    goto :goto_5d

    .line 841
    :cond_54
    add-int/lit8 v2, v2, 0x1

    move v5, v0

    move v10, v2

    move v15, v4

    goto :goto_5d

    .line 837
    .end local v0    # "index":I
    .restart local v5    # "index":I
    :cond_5a
    :goto_5a
    return p2

    .line 836
    :cond_5b
    move v10, v2

    move v15, v4

    .line 845
    .end local v2    # "unchanged1":I
    .end local v4    # "unchanged2":I
    .local v10, "unchanged1":I
    .local v15, "unchanged2":I
    :goto_5d
    const/4 v4, 0x1

    if-ge v5, v7, :cond_6f

    .line 846
    invoke-static {v6, v5}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 847
    .local v0, "cp":I
    invoke-static {v0}, Landroid/icu/lang/UCharacter;->getType(I)I

    move-result v1

    shl-int v1, v4, v1

    .line 848
    .local v1, "bit":I
    and-int/lit16 v2, v1, 0x1c0

    if-eqz v2, :cond_6f

    .line 849
    return p2

    .line 853
    .end local v0    # "cp":I
    .end local v1    # "bit":I
    :cond_6f
    move-object/from16 v0, p0

    move/from16 v1, p2

    move v2, v10

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v16, v5

    .end local v5    # "index":I
    .local v16, "index":I
    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 854
    add-int v0, p2, v10

    .line 855
    .end local p2    # "start":I
    .local v0, "start":I
    if-eqz v14, :cond_92

    .line 856
    move-object/from16 v5, p4

    invoke-interface {v5, v13}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 857
    if-eqz v8, :cond_8e

    .line 858
    const/4 v1, 0x1

    invoke-virtual {v8, v1, v1}, Landroid/icu/text/Edits;->addReplace(II)V

    .line 860
    :cond_8e
    add-int/lit8 v0, v0, 0x1

    move v13, v0

    goto :goto_95

    .line 855
    :cond_92
    move-object/from16 v5, p4

    move v13, v0

    .line 862
    .end local v0    # "start":I
    .local v13, "start":I
    :goto_95
    move-object/from16 v0, p0

    move v1, v13

    move v2, v15

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 863
    nop

    .line 864
    return v16

    .line 832
    .end local v10    # "unchanged1":I
    .end local v13    # "start":I
    .end local v14    # "doTitleJ":Z
    .end local v15    # "unchanged2":I
    .end local v16    # "index":I
    .restart local v2    # "unchanged1":I
    .restart local v3    # "doTitleJ":Z
    .restart local v4    # "unchanged2":I
    .restart local v5    # "index":I
    .restart local p2    # "start":I
    :cond_a4
    return p2
.end method

.method public static blacklist toLower(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 14
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;
    .param p4, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(II",
            "Ljava/lang/CharSequence;",
            "TA;",
            "Landroid/icu/text/Edits;",
            ")TA;"
        }
    .end annotation

    .line 625
    .local p3, "dest":Ljava/lang/Appendable;, "TA;"
    if-eqz p4, :cond_5

    .line 626
    :try_start_2
    invoke-virtual {p4}, Landroid/icu/text/Edits;->reset()V

    .line 628
    :cond_5
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v4, 0x0

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v7, p3

    move-object v8, p4

    invoke-static/range {v1 .. v8}, Landroid/icu/impl/CaseMapImpl;->internalToLower(IILjava/lang/CharSequence;IILandroid/icu/impl/CaseMapImpl$StringContextIterator;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_13} :catch_14

    .line 629
    return-object p3

    .line 630
    :catch_14
    move-exception v0

    .line 631
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist toLower(IILjava/lang/CharSequence;)Ljava/lang/String;
    .registers 6
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;

    .line 606
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_2e

    and-int/lit16 v0, p1, 0x4000

    if-nez v0, :cond_2e

    .line 607
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_17

    .line 608
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 612
    :cond_17
    new-instance v0, Landroid/icu/text/Edits;

    invoke-direct {v0}, Landroid/icu/text/Edits;-><init>()V

    .line 613
    .local v0, "edits":Landroid/icu/text/Edits;
    or-int/lit16 v1, p1, 0x4000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v1, p2, v2, v0}, Landroid/icu/impl/CaseMapImpl;->toLower(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v1

    check-cast v1, Ljava/lang/StringBuilder;

    .line 615
    .local v1, "replacementChars":Ljava/lang/StringBuilder;
    invoke-static {p2, v1, v0}, Landroid/icu/impl/CaseMapImpl;->applyEdits(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/Edits;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 617
    .end local v0    # "edits":Landroid/icu/text/Edits;
    .end local v1    # "replacementChars":Ljava/lang/StringBuilder;
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    .line 618
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 617
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Landroid/icu/impl/CaseMapImpl;->toLower(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v0

    check-cast v0, Ljava/lang/StringBuilder;

    .line 618
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 617
    return-object v0
.end method

.method public static blacklist toTitle(IILandroid/icu/text/BreakIterator;Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 27
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "titleIter"    # Landroid/icu/text/BreakIterator;
    .param p3, "src"    # Ljava/lang/CharSequence;
    .param p5, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(II",
            "Landroid/icu/text/BreakIterator;",
            "Ljava/lang/CharSequence;",
            "TA;",
            "Landroid/icu/text/Edits;",
            ")TA;"
        }
    .end annotation

    .line 690
    .local p4, "dest":Ljava/lang/Appendable;, "TA;"
    move/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    if-eqz v12, :cond_d

    .line 691
    :try_start_a
    invoke-virtual/range {p5 .. p5}, Landroid/icu/text/Edits;->reset()V

    .line 695
    :cond_d
    new-instance v0, Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_125

    move-object/from16 v13, p3

    :try_start_11
    invoke-direct {v0, v13}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;-><init>(Ljava/lang/CharSequence;)V

    .line 696
    .local v0, "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    invoke-interface/range {p3 .. p3}, Ljava/lang/CharSequence;->length()I

    move-result v1

    move v14, v1

    .line 697
    .local v14, "srcLength":I
    const/4 v1, 0x0

    .line 698
    .local v1, "prev":I
    const/4 v2, 0x1

    move v15, v1

    .line 701
    .end local v1    # "prev":I
    .local v2, "isFirstIndex":Z
    .local v15, "prev":I
    :goto_1c
    if-ge v15, v14, :cond_122

    .line 704
    if-eqz v2, :cond_28

    .line 705
    const/4 v1, 0x0

    .line 706
    .end local v2    # "isFirstIndex":Z
    .local v1, "isFirstIndex":Z
    invoke-virtual/range {p2 .. p2}, Landroid/icu/text/BreakIterator;->first()I

    move-result v2

    move/from16 v16, v1

    .local v2, "index":I
    goto :goto_2f

    .line 708
    .end local v1    # "isFirstIndex":Z
    .local v2, "isFirstIndex":Z
    :cond_28
    invoke-virtual/range {p2 .. p2}, Landroid/icu/text/BreakIterator;->next()I

    move-result v1

    move/from16 v16, v2

    move v2, v1

    .line 710
    .local v2, "index":I
    .local v16, "isFirstIndex":Z
    :goto_2f
    const/4 v1, -0x1

    if-eq v2, v1, :cond_37

    if-le v2, v14, :cond_35

    goto :goto_37

    :cond_35
    move v8, v2

    goto :goto_39

    .line 711
    :cond_37
    :goto_37
    move v2, v14

    move v8, v2

    .line 720
    .end local v2    # "index":I
    .local v8, "index":I
    :goto_39
    if-ge v15, v8, :cond_11a

    .line 722
    move v1, v15

    .line 723
    .local v1, "titleStart":I
    invoke-virtual {v0, v8}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->setLimit(I)V

    .line 724
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->nextCaseMapCP()I

    move-result v2

    .line 725
    .local v2, "c":I
    and-int/lit16 v3, v10, 0x200

    if-nez v3, :cond_8c

    .line 731
    and-int/lit16 v3, v10, 0x400

    if-eqz v3, :cond_4d

    const/4 v3, 0x1

    goto :goto_4e

    :cond_4d
    const/4 v3, 0x0

    :goto_4e
    move v7, v3

    .line 732
    .local v7, "toCased":Z
    :goto_4f
    if-eqz v7, :cond_5a

    sget-object v3, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    .line 733
    invoke-virtual {v3, v2}, Landroid/icu/impl/UCaseProps;->getType(I)I

    move-result v3

    if-nez v3, :cond_6b

    goto :goto_60

    .line 734
    :cond_5a
    invoke-static {v2}, Landroid/icu/impl/CaseMapImpl;->isLNS(I)Z

    move-result v3

    if-nez v3, :cond_6b

    .line 735
    :goto_60
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->nextCaseMapCP()I

    move-result v3

    move v2, v3

    if-ltz v3, :cond_68

    goto :goto_4f

    :cond_68
    move/from16 v17, v2

    goto :goto_6d

    .line 738
    :cond_6b
    move/from16 v17, v2

    .end local v2    # "c":I
    .local v17, "c":I
    :goto_6d
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->getCPStart()I

    move-result v2

    move v6, v2

    .line 739
    .end local v1    # "titleStart":I
    .local v6, "titleStart":I
    if-ge v15, v6, :cond_85

    .line 740
    sub-int v3, v6, v15

    move-object/from16 v1, p3

    move v2, v15

    move-object/from16 v4, p4

    move/from16 v5, p1

    move/from16 v18, v6

    .end local v6    # "titleStart":I
    .local v18, "titleStart":I
    move-object/from16 v6, p5

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    goto :goto_87

    .line 739
    .end local v18    # "titleStart":I
    .restart local v6    # "titleStart":I
    :cond_85
    move/from16 v18, v6

    .line 744
    .end local v6    # "titleStart":I
    .end local v7    # "toCased":Z
    .restart local v18    # "titleStart":I
    :goto_87
    move/from16 v2, v17

    move/from16 v7, v18

    goto :goto_8d

    .line 725
    .end local v17    # "c":I
    .end local v18    # "titleStart":I
    .restart local v1    # "titleStart":I
    .restart local v2    # "c":I
    :cond_8c
    move v7, v1

    .line 744
    .end local v1    # "titleStart":I
    .local v7, "titleStart":I
    :goto_8d
    if-ge v7, v8, :cond_115

    .line 746
    sget-object v1, Landroid/icu/impl/UCaseProps;->INSTANCE:Landroid/icu/impl/UCaseProps;

    invoke-virtual {v1, v2, v0, v11, v9}, Landroid/icu/impl/UCaseProps;->toFullTitle(ILandroid/icu/impl/UCaseProps$ContextIterator;Ljava/lang/Appendable;I)I

    move-result v1

    .line 747
    .end local v2    # "c":I
    .local v1, "c":I
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->getCPLength()I

    move-result v2

    invoke-static {v1, v11, v2, v10, v12}, Landroid/icu/impl/CaseMapImpl;->appendResult(ILjava/lang/Appendable;IILandroid/icu/text/Edits;)V

    .line 751
    add-int/lit8 v2, v7, 0x1

    if-ge v2, v8, :cond_d5

    const/4 v2, 0x5

    if-ne v9, v2, :cond_d5

    .line 752
    if-gez v1, :cond_a8

    .line 753
    not-int v1, v1

    move v6, v1

    goto :goto_a9

    .line 752
    :cond_a8
    move v6, v1

    .line 755
    .end local v1    # "c":I
    .local v6, "c":I
    :goto_a9
    const/16 v1, 0x49

    if-eq v6, v1, :cond_bc

    const/16 v1, 0xcd

    if-ne v6, v1, :cond_b2

    goto :goto_bc

    .line 760
    :cond_b2
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->getCPLimit()I

    move-result v1

    move/from16 v17, v6

    move/from16 v18, v7

    move v7, v1

    .local v1, "titleLimit":I
    goto :goto_de

    .line 756
    .end local v1    # "titleLimit":I
    :cond_bc
    :goto_bc
    add-int/lit8 v3, v7, 0x1

    move-object/from16 v1, p3

    move v2, v6

    move v4, v8

    move-object/from16 v5, p4

    move/from16 v17, v6

    .end local v6    # "c":I
    .restart local v17    # "c":I
    move/from16 v6, p1

    move/from16 v18, v7

    .end local v7    # "titleStart":I
    .restart local v18    # "titleStart":I
    move-object/from16 v7, p5

    invoke-static/range {v1 .. v7}, Landroid/icu/impl/CaseMapImpl;->maybeTitleDutchIJ(Ljava/lang/CharSequence;IIILjava/lang/Appendable;ILandroid/icu/text/Edits;)I

    move-result v1

    .line 757
    .restart local v1    # "titleLimit":I
    invoke-virtual {v0, v1}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->moveTo(I)V

    move v7, v1

    goto :goto_de

    .line 751
    .end local v17    # "c":I
    .end local v18    # "titleStart":I
    .local v1, "c":I
    .restart local v7    # "titleStart":I
    :cond_d5
    move/from16 v18, v7

    .line 763
    .end local v7    # "titleStart":I
    .restart local v18    # "titleStart":I
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->getCPLimit()I

    move-result v2

    move/from16 v17, v1

    move v7, v2

    .line 767
    .end local v1    # "c":I
    .local v7, "titleLimit":I
    .restart local v17    # "c":I
    :goto_de
    if-ge v7, v8, :cond_110

    .line 768
    and-int/lit16 v1, v10, 0x100

    if-nez v1, :cond_f9

    .line 770
    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p3

    move v4, v7

    move v5, v8

    move-object v6, v0

    move/from16 v19, v7

    .end local v7    # "titleLimit":I
    .local v19, "titleLimit":I
    move-object/from16 v7, p4

    move/from16 v20, v8

    .end local v8    # "index":I
    .local v20, "index":I
    move-object/from16 v8, p5

    invoke-static/range {v1 .. v8}, Landroid/icu/impl/CaseMapImpl;->internalToLower(IILjava/lang/CharSequence;IILandroid/icu/impl/CaseMapImpl$StringContextIterator;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V

    goto :goto_10c

    .line 774
    .end local v19    # "titleLimit":I
    .end local v20    # "index":I
    .restart local v7    # "titleLimit":I
    .restart local v8    # "index":I
    :cond_f9
    move/from16 v19, v7

    move/from16 v20, v8

    .end local v7    # "titleLimit":I
    .end local v8    # "index":I
    .restart local v19    # "titleLimit":I
    .restart local v20    # "index":I
    sub-int v3, v20, v19

    move-object/from16 v1, p3

    move/from16 v2, v19

    move-object/from16 v4, p4

    move/from16 v5, p1

    move-object/from16 v6, p5

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->appendUnchanged(Ljava/lang/CharSequence;IILjava/lang/Appendable;ILandroid/icu/text/Edits;)V

    .line 776
    :goto_10c
    invoke-virtual {v0}, Landroid/icu/impl/CaseMapImpl$StringContextIterator;->moveToLimit()V
    :try_end_10f
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_10f} :catch_123

    goto :goto_11c

    .line 767
    .end local v19    # "titleLimit":I
    .end local v20    # "index":I
    .restart local v7    # "titleLimit":I
    .restart local v8    # "index":I
    :cond_110
    move/from16 v19, v7

    move/from16 v20, v8

    .end local v7    # "titleLimit":I
    .end local v8    # "index":I
    .restart local v19    # "titleLimit":I
    .restart local v20    # "index":I
    goto :goto_11c

    .line 744
    .end local v17    # "c":I
    .end local v18    # "titleStart":I
    .end local v19    # "titleLimit":I
    .end local v20    # "index":I
    .restart local v2    # "c":I
    .local v7, "titleStart":I
    .restart local v8    # "index":I
    :cond_115
    move/from16 v18, v7

    move/from16 v20, v8

    .end local v7    # "titleStart":I
    .end local v8    # "index":I
    .restart local v18    # "titleStart":I
    .restart local v20    # "index":I
    goto :goto_11c

    .line 720
    .end local v2    # "c":I
    .end local v18    # "titleStart":I
    .end local v20    # "index":I
    .restart local v8    # "index":I
    :cond_11a
    move/from16 v20, v8

    .line 781
    .end local v8    # "index":I
    .restart local v20    # "index":I
    :goto_11c
    move/from16 v15, v20

    .line 782
    .end local v20    # "index":I
    move/from16 v2, v16

    goto/16 :goto_1c

    .line 783
    .end local v16    # "isFirstIndex":Z
    .local v2, "isFirstIndex":Z
    :cond_122
    return-object v11

    .line 784
    .end local v0    # "iter":Landroid/icu/impl/CaseMapImpl$StringContextIterator;
    .end local v2    # "isFirstIndex":Z
    .end local v14    # "srcLength":I
    .end local v15    # "prev":I
    :catch_123
    move-exception v0

    goto :goto_128

    :catch_125
    move-exception v0

    move-object/from16 v13, p3

    .line 785
    .local v0, "e":Ljava/io/IOException;
    :goto_128
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist toTitle(IILandroid/icu/text/BreakIterator;Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 13
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "iter"    # Landroid/icu/text/BreakIterator;
    .param p3, "src"    # Ljava/lang/CharSequence;

    .line 669
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_32

    and-int/lit16 v0, p1, 0x4000

    if-nez v0, :cond_32

    .line 670
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_17

    .line 671
    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 675
    :cond_17
    new-instance v0, Landroid/icu/text/Edits;

    invoke-direct {v0}, Landroid/icu/text/Edits;-><init>()V

    .line 676
    .local v0, "edits":Landroid/icu/text/Edits;
    or-int/lit16 v2, p1, 0x4000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object v6, v0

    invoke-static/range {v1 .. v6}, Landroid/icu/impl/CaseMapImpl;->toTitle(IILandroid/icu/text/BreakIterator;Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v1

    check-cast v1, Ljava/lang/StringBuilder;

    .line 679
    .local v1, "replacementChars":Ljava/lang/StringBuilder;
    invoke-static {p3, v1, v0}, Landroid/icu/impl/CaseMapImpl;->applyEdits(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/Edits;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 681
    .end local v0    # "edits":Landroid/icu/text/Edits;
    .end local v1    # "replacementChars":Ljava/lang/StringBuilder;
    :cond_32
    new-instance v7, Ljava/lang/StringBuilder;

    .line 682
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 681
    const/4 v8, 0x0

    move v3, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v3 .. v8}, Landroid/icu/impl/CaseMapImpl;->toTitle(IILandroid/icu/text/BreakIterator;Ljava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v0

    check-cast v0, Ljava/lang/StringBuilder;

    .line 682
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 681
    return-object v0
.end method

.method public static blacklist toUpper(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;
    .registers 7
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;
    .param p4, "edits"    # Landroid/icu/text/Edits;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Ljava/lang/Appendable;",
            ">(II",
            "Ljava/lang/CharSequence;",
            "TA;",
            "Landroid/icu/text/Edits;",
            ")TA;"
        }
    .end annotation

    .line 655
    .local p3, "dest":Ljava/lang/Appendable;, "TA;"
    if-eqz p4, :cond_8

    .line 656
    :try_start_2
    invoke-virtual {p4}, Landroid/icu/text/Edits;->reset()V

    goto :goto_8

    .line 663
    :catch_6
    move-exception v0

    goto :goto_14

    .line 658
    :cond_8
    :goto_8
    const/4 v0, 0x4

    if-ne p0, v0, :cond_10

    .line 659
    invoke-static {p1, p2, p3, p4}, Landroid/icu/impl/CaseMapImpl$GreekUpper;->-$$Nest$smtoUpper(ILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v0

    return-object v0

    .line 661
    :cond_10
    invoke-static {p0, p1, p2, p3, p4}, Landroid/icu/impl/CaseMapImpl;->internalToUpper(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_13} :catch_6

    .line 662
    return-object p3

    .line 664
    .local v0, "e":Ljava/io/IOException;
    :goto_14
    new-instance v1, Landroid/icu/util/ICUUncheckedIOException;

    invoke-direct {v1, v0}, Landroid/icu/util/ICUUncheckedIOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static blacklist toUpper(IILjava/lang/CharSequence;)Ljava/lang/String;
    .registers 6
    .param p0, "caseLocale"    # I
    .param p1, "options"    # I
    .param p2, "src"    # Ljava/lang/CharSequence;

    .line 636
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_2e

    and-int/lit16 v0, p1, 0x4000

    if-nez v0, :cond_2e

    .line 637
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_17

    .line 638
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 642
    :cond_17
    new-instance v0, Landroid/icu/text/Edits;

    invoke-direct {v0}, Landroid/icu/text/Edits;-><init>()V

    .line 643
    .local v0, "edits":Landroid/icu/text/Edits;
    or-int/lit16 v1, p1, 0x4000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v1, p2, v2, v0}, Landroid/icu/impl/CaseMapImpl;->toUpper(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v1

    check-cast v1, Ljava/lang/StringBuilder;

    .line 645
    .local v1, "replacementChars":Ljava/lang/StringBuilder;
    invoke-static {p2, v1, v0}, Landroid/icu/impl/CaseMapImpl;->applyEdits(Ljava/lang/CharSequence;Ljava/lang/StringBuilder;Landroid/icu/text/Edits;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 647
    .end local v0    # "edits":Landroid/icu/text/Edits;
    .end local v1    # "replacementChars":Ljava/lang/StringBuilder;
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    .line 648
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 647
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Landroid/icu/impl/CaseMapImpl;->toUpper(IILjava/lang/CharSequence;Ljava/lang/Appendable;Landroid/icu/text/Edits;)Ljava/lang/Appendable;

    move-result-object v0

    check-cast v0, Ljava/lang/StringBuilder;

    .line 648
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 647
    return-object v0
.end method
