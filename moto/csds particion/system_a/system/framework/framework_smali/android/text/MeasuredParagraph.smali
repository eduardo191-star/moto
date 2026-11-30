.class public Landroid/text/MeasuredParagraph;
.super Ljava/lang/Object;
.source "MeasuredParagraph.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/text/MeasuredParagraph$StyleRunCallback;
    }
.end annotation


# static fields
.field private static final greylist-max-o OBJECT_REPLACEMENT_CHARACTER:C = '\ufffc'

.field private static final greylist-max-o sPool:Landroid/util/Pools$SynchronizedPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pools$SynchronizedPool<",
            "Landroid/text/MeasuredParagraph;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mBidi:Landroid/icu/text/Bidi;

.field private greylist-max-o mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

.field private final greylist-max-o mCachedPaint:Landroid/text/TextPaint;

.field private greylist-max-o mCopiedBuffer:[C

.field private greylist-max-o mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

.field private greylist-max-o mLevels:Landroid/text/AutoGrowArray$ByteArray;

.field private final blacklist mLineBreakConfigBuilder:Landroid/graphics/text/LineBreakConfig$Builder;

.field private greylist-max-o mLtrWithoutBidi:Z

.field private blacklist mMeasuredText:Landroid/graphics/text/MeasuredText;

.field private greylist-max-o mParaDir:I

.field private greylist-max-o mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

.field private greylist-max-o mSpanned:Landroid/text/Spanned;

.field private greylist-max-o mTextLength:I

.field private greylist-max-o mTextStart:I

.field private greylist-max-o mWholeWidth:F

.field private greylist-max-o mWidths:Landroid/text/AutoGrowArray$FloatArray;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 76
    new-instance v0, Landroid/util/Pools$SynchronizedPool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/util/Pools$SynchronizedPool;-><init>(I)V

    sput-object v0, Landroid/text/MeasuredParagraph;->sPool:Landroid/util/Pools$SynchronizedPool;

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 3

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Landroid/text/AutoGrowArray$ByteArray;

    invoke-direct {v0}, Landroid/text/AutoGrowArray$ByteArray;-><init>()V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    .line 129
    new-instance v0, Landroid/text/AutoGrowArray$FloatArray;

    invoke-direct {v0}, Landroid/text/AutoGrowArray$FloatArray;-><init>()V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    .line 133
    new-instance v0, Landroid/text/AutoGrowArray$IntArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/text/AutoGrowArray$IntArray;-><init>(I)V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    .line 137
    new-instance v0, Landroid/text/AutoGrowArray$IntArray;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/text/AutoGrowArray$IntArray;-><init>(I)V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    .line 143
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    .line 145
    new-instance v0, Landroid/graphics/text/LineBreakConfig$Builder;

    invoke-direct {v0}, Landroid/graphics/text/LineBreakConfig$Builder;-><init>()V

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mLineBreakConfigBuilder:Landroid/graphics/text/LineBreakConfig$Builder;

    .line 74
    return-void
.end method

.method private blacklist applyMetricsAffectingSpan(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;[Landroid/text/style/MetricAffectingSpan;[Landroid/text/style/LineBreakConfigSpan;IILandroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V
    .registers 25
    .param p1, "paint"    # Landroid/text/TextPaint;
    .param p2, "lineBreakConfig"    # Landroid/graphics/text/LineBreakConfig;
    .param p3, "spans"    # [Landroid/text/style/MetricAffectingSpan;
    .param p4, "lbcSpans"    # [Landroid/text/style/LineBreakConfigSpan;
    .param p5, "start"    # I
    .param p6, "end"    # I
    .param p7, "builder"    # Landroid/graphics/text/MeasuredText$Builder;
    .param p8, "testCallback"    # Landroid/text/MeasuredParagraph$StyleRunCallback;

    .line 861
    move-object/from16 v7, p0

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    move-object/from16 v10, p1

    invoke-virtual {v0, v10}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 863
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    const/4 v1, 0x0

    iput v1, v0, Landroid/text/TextPaint;->baselineShift:I

    .line 865
    if-eqz p7, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    move v0, v1

    :goto_17
    move v11, v0

    .line 867
    .local v11, "needFontMetrics":Z
    if-eqz v11, :cond_25

    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    if-nez v0, :cond_25

    .line 868
    new-instance v0, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    .line 871
    :cond_25
    const/4 v0, 0x0

    .line 872
    .local v0, "replacement":Landroid/text/style/ReplacementSpan;
    if-eqz v8, :cond_40

    .line 873
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_29
    array-length v3, v8

    if-ge v2, v3, :cond_3e

    .line 874
    aget-object v3, v8, v2

    .line 875
    .local v3, "span":Landroid/text/style/MetricAffectingSpan;
    instance-of v4, v3, Landroid/text/style/ReplacementSpan;

    if-eqz v4, :cond_36

    .line 877
    move-object v0, v3

    check-cast v0, Landroid/text/style/ReplacementSpan;

    goto :goto_3b

    .line 880
    :cond_36
    iget-object v4, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    invoke-virtual {v3, v4}, Landroid/text/style/MetricAffectingSpan;->updateMeasureState(Landroid/text/TextPaint;)V

    .line 873
    .end local v3    # "span":Landroid/text/style/MetricAffectingSpan;
    :goto_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_3e
    move-object v12, v0

    goto :goto_41

    .line 872
    .end local v2    # "i":I
    :cond_40
    move-object v12, v0

    .line 885
    .end local v0    # "replacement":Landroid/text/style/ReplacementSpan;
    .local v12, "replacement":Landroid/text/style/ReplacementSpan;
    :goto_41
    if-eqz v9, :cond_63

    .line 886
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mLineBreakConfigBuilder:Landroid/graphics/text/LineBreakConfig$Builder;

    move-object/from16 v2, p2

    invoke-virtual {v0, v2}, Landroid/graphics/text/LineBreakConfig$Builder;->reset(Landroid/graphics/text/LineBreakConfig;)Landroid/graphics/text/LineBreakConfig$Builder;

    .line 887
    array-length v0, v9

    :goto_4b
    if-ge v1, v0, :cond_5b

    aget-object v3, v9, v1

    .line 888
    .local v3, "lbcSpan":Landroid/text/style/LineBreakConfigSpan;
    iget-object v4, v7, Landroid/text/MeasuredParagraph;->mLineBreakConfigBuilder:Landroid/graphics/text/LineBreakConfig$Builder;

    invoke-virtual {v3}, Landroid/text/style/LineBreakConfigSpan;->getLineBreakConfig()Landroid/graphics/text/LineBreakConfig;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/text/LineBreakConfig$Builder;->merge(Landroid/graphics/text/LineBreakConfig;)Landroid/graphics/text/LineBreakConfig$Builder;

    .line 887
    .end local v3    # "lbcSpan":Landroid/text/style/LineBreakConfigSpan;
    add-int/lit8 v1, v1, 0x1

    goto :goto_4b

    .line 890
    :cond_5b
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mLineBreakConfigBuilder:Landroid/graphics/text/LineBreakConfig$Builder;

    invoke-virtual {v0}, Landroid/graphics/text/LineBreakConfig$Builder;->build()Landroid/graphics/text/LineBreakConfig;

    move-result-object v0

    move-object v13, v0

    .end local p2    # "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    .local v0, "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    goto :goto_66

    .line 885
    .end local v0    # "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    .restart local p2    # "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    :cond_63
    move-object/from16 v2, p2

    move-object v13, v2

    .line 893
    .end local p2    # "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    .local v13, "lineBreakConfig":Landroid/graphics/text/LineBreakConfig;
    :goto_66
    iget v0, v7, Landroid/text/MeasuredParagraph;->mTextStart:I

    sub-int v14, p5, v0

    .line 894
    .local v14, "startInCopiedBuffer":I
    iget v0, v7, Landroid/text/MeasuredParagraph;->mTextStart:I

    sub-int v15, p6, v0

    .line 896
    .local v15, "endInCopiedBuffer":I
    if-eqz p7, :cond_77

    .line 897
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget-object v1, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 900
    :cond_77
    if-eqz v12, :cond_88

    .line 901
    iget-object v4, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    move-object/from16 v0, p0

    move-object v1, v12

    move v2, v14

    move v3, v15

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/text/MeasuredParagraph;->applyReplacementRun(Landroid/text/style/ReplacementSpan;IILandroid/text/TextPaint;Landroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    goto :goto_96

    .line 904
    :cond_88
    iget-object v3, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    move-object/from16 v0, p0

    move v1, v14

    move v2, v15

    move-object v4, v13

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroid/text/MeasuredParagraph;->applyStyleRun(IILandroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Landroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    .line 908
    :goto_96
    if-eqz v11, :cond_ef

    .line 909
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget v0, v0, Landroid/text/TextPaint;->baselineShift:I

    if-gez v0, :cond_b5

    .line 910
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iget-object v2, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget v2, v2, Landroid/text/TextPaint;->baselineShift:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 911
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget-object v2, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget v2, v2, Landroid/text/TextPaint;->baselineShift:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    goto :goto_cb

    .line 913
    :cond_b5
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget-object v2, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget v2, v2, Landroid/text/TextPaint;->baselineShift:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 914
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget-object v2, v7, Landroid/text/MeasuredParagraph;->mCachedPaint:Landroid/text/TextPaint;

    iget v2, v2, Landroid/text/TextPaint;->baselineShift:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 917
    :goto_cb
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    iget-object v1, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    invoke-virtual {v0, v1}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    .line 918
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    iget-object v1, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    invoke-virtual {v0, v1}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    .line 919
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    iget-object v1, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    invoke-virtual {v0, v1}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    .line 920
    iget-object v0, v7, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    iget-object v1, v7, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    invoke-virtual {v0, v1}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    .line 922
    :cond_ef
    return-void
.end method

.method private blacklist applyReplacementRun(Landroid/text/style/ReplacementSpan;IILandroid/text/TextPaint;Landroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V
    .registers 13
    .param p1, "replacement"    # Landroid/text/style/ReplacementSpan;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "paint"    # Landroid/text/TextPaint;
    .param p5, "builder"    # Landroid/graphics/text/MeasuredText$Builder;
    .param p6, "testCallback"    # Landroid/text/MeasuredParagraph$StyleRunCallback;

    .line 771
    iget-object v2, p0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    iget v0, p0, Landroid/text/MeasuredParagraph;->mTextStart:I

    add-int v3, p2, v0

    iget v0, p0, Landroid/text/MeasuredParagraph;->mTextStart:I

    add-int v4, p3, v0

    iget-object v5, p0, Landroid/text/MeasuredParagraph;->mCachedFm:Landroid/graphics/Paint$FontMetricsInt;

    move-object v0, p1

    move-object v1, p4

    invoke-virtual/range {v0 .. v5}, Landroid/text/style/ReplacementSpan;->getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I

    move-result v0

    int-to-float v0, v0

    .line 773
    .local v0, "width":F
    if-nez p5, :cond_30

    .line 775
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v1, p2, v0}, Landroid/text/AutoGrowArray$FloatArray;->set(IF)V

    .line 776
    add-int/lit8 v1, p2, 0x1

    if-le p3, v1, :cond_2a

    .line 777
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, p3, v3}, Ljava/util/Arrays;->fill([FIIF)V

    .line 779
    :cond_2a
    iget v1, p0, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    add-float/2addr v1, v0

    iput v1, p0, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    goto :goto_35

    .line 781
    :cond_30
    sub-int v1, p3, p2

    invoke-virtual {p5, p4, v1, v0}, Landroid/graphics/text/MeasuredText$Builder;->appendReplacementRun(Landroid/graphics/Paint;IF)Landroid/graphics/text/MeasuredText$Builder;

    .line 783
    :goto_35
    if-eqz p6, :cond_3c

    .line 784
    sub-int v1, p3, p2

    invoke-interface {p6, p4, v1, v0}, Landroid/text/MeasuredParagraph$StyleRunCallback;->onAppendReplacementRun(Landroid/graphics/Paint;IF)V

    .line 786
    :cond_3c
    return-void
.end method

.method private blacklist applyStyleRun(IILandroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Landroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V
    .registers 29
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "paint"    # Landroid/text/TextPaint;
    .param p4, "config"    # Landroid/graphics/text/LineBreakConfig;
    .param p5, "builder"    # Landroid/graphics/text/MeasuredText$Builder;
    .param p6, "testCallback"    # Landroid/text/MeasuredParagraph$StyleRunCallback;

    .line 795
    move-object/from16 v1, p0

    move/from16 v11, p1

    move/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move-object/from16 v10, p6

    iget-boolean v0, v1, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    const/4 v9, 0x0

    if-eqz v0, :cond_6f

    .line 797
    if-nez v15, :cond_56

    .line 800
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getFlags()I

    move-result v8

    .line 801
    .local v8, "oldFlag":I
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getFlags()I

    move-result v0

    or-int/lit16 v0, v0, 0x6000

    invoke-virtual {v13, v0}, Landroid/text/TextPaint;->setFlags(I)V

    .line 804
    :try_start_22
    iget v0, v1, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    iget-object v3, v1, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    sub-int v5, v12, v11

    sub-int v7, v12, v11

    iget-object v2, v1, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    .line 806
    invoke-virtual {v2}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v16
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_50

    .line 804
    const/16 v17, 0x0

    move-object/from16 v2, p3

    move/from16 v4, p1

    move/from16 v6, p1

    move v14, v8

    .end local v8    # "oldFlag":I
    .local v14, "oldFlag":I
    move/from16 v8, v17

    move-object/from16 v9, v16

    move/from16 v10, p1

    :try_start_3f
    invoke-virtual/range {v2 .. v10}, Landroid/text/TextPaint;->getTextRunAdvances([CIIIIZ[FI)F

    move-result v2

    add-float/2addr v0, v2

    iput v0, v1, Landroid/text/MeasuredParagraph;->mWholeWidth:F
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_4e

    .line 808
    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setFlags(I)V

    .line 809
    nop

    .line 810
    .end local v14    # "oldFlag":I
    move-object/from16 v14, p4

    const/4 v10, 0x0

    goto :goto_5e

    .line 808
    .restart local v14    # "oldFlag":I
    :catchall_4e
    move-exception v0

    goto :goto_52

    .end local v14    # "oldFlag":I
    .restart local v8    # "oldFlag":I
    :catchall_50
    move-exception v0

    move v14, v8

    .end local v8    # "oldFlag":I
    .restart local v14    # "oldFlag":I
    :goto_52
    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->setFlags(I)V

    .line 809
    throw v0

    .line 811
    .end local v14    # "oldFlag":I
    :cond_56
    sub-int v0, v12, v11

    move-object/from16 v14, p4

    const/4 v10, 0x0

    invoke-virtual {v15, v13, v14, v0, v10}, Landroid/graphics/text/MeasuredText$Builder;->appendStyleRun(Landroid/graphics/Paint;Landroid/graphics/text/LineBreakConfig;IZ)Landroid/graphics/text/MeasuredText$Builder;

    .line 813
    :goto_5e
    move-object/from16 v9, p6

    if-eqz v9, :cond_6b

    .line 814
    sub-int v0, v12, v11

    invoke-interface {v9, v13, v14, v0, v10}, Landroid/text/MeasuredParagraph$StyleRunCallback;->onAppendStyleRun(Landroid/graphics/Paint;Landroid/graphics/text/LineBreakConfig;IZ)V

    move-object v3, v9

    move v4, v12

    goto/16 :goto_107

    .line 813
    :cond_6b
    move-object v3, v9

    move v4, v12

    goto/16 :goto_107

    .line 818
    :cond_6f
    move-object/from16 v21, v10

    move v10, v9

    move-object/from16 v9, v21

    iget-object v0, v1, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v0, v11}, Landroid/text/AutoGrowArray$ByteArray;->get(I)B

    move-result v0

    .line 821
    .local v0, "level":B
    move/from16 v2, p1

    .local v2, "levelStart":I
    add-int/lit8 v3, v11, 0x1

    move v8, v0

    move/from16 v16, v2

    move v7, v3

    .line 822
    .end local v0    # "level":B
    .end local v2    # "levelStart":I
    .local v7, "levelEnd":I
    .local v8, "level":B
    .local v16, "levelStart":I
    :goto_82
    if-eq v7, v12, :cond_94

    iget-object v0, v1, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v0, v7}, Landroid/text/AutoGrowArray$ByteArray;->get(I)B

    move-result v0

    if-eq v0, v8, :cond_8d

    goto :goto_94

    :cond_8d
    move v5, v7

    move-object v3, v9

    move/from16 v18, v10

    move v4, v12

    goto/16 :goto_112

    .line 823
    :cond_94
    :goto_94
    and-int/lit8 v0, v8, 0x1

    if-eqz v0, :cond_9a

    const/4 v0, 0x1

    goto :goto_9b

    :cond_9a
    move v0, v10

    :goto_9b
    move v6, v0

    .line 824
    .local v6, "isRtl":Z
    if-nez v15, :cond_ea

    .line 825
    sub-int v17, v7, v16

    .line 826
    .local v17, "levelLength":I
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getFlags()I

    move-result v5

    .line 827
    .local v5, "oldFlag":I
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getFlags()I

    move-result v0

    or-int/lit16 v0, v0, 0x6000

    invoke-virtual {v13, v0}, Landroid/text/TextPaint;->setFlags(I)V

    .line 830
    :try_start_ad
    iget v0, v1, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    iget-object v3, v1, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget-object v2, v1, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    .line 832
    invoke-virtual {v2}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v18
    :try_end_b7
    .catchall {:try_start_ad .. :try_end_b7} :catchall_df

    .line 830
    move-object/from16 v2, p3

    move/from16 v4, v16

    move v11, v5

    .end local v5    # "oldFlag":I
    .local v11, "oldFlag":I
    move/from16 v5, v17

    move/from16 v19, v6

    .end local v6    # "isRtl":Z
    .local v19, "isRtl":Z
    move/from16 v6, v16

    move v12, v7

    .end local v7    # "levelEnd":I
    .local v12, "levelEnd":I
    move/from16 v7, v17

    move/from16 v20, v8

    .end local v8    # "level":B
    .local v20, "level":B
    move/from16 v8, v19

    move-object/from16 v9, v18

    move/from16 v18, v10

    move/from16 v10, v16

    :try_start_cf
    invoke-virtual/range {v2 .. v10}, Landroid/text/TextPaint;->getTextRunAdvances([CIIIIZ[FI)F

    move-result v2

    add-float/2addr v0, v2

    iput v0, v1, Landroid/text/MeasuredParagraph;->mWholeWidth:F
    :try_end_d6
    .catchall {:try_start_cf .. :try_end_d6} :catchall_dd

    .line 834
    invoke-virtual {v13, v11}, Landroid/text/TextPaint;->setFlags(I)V

    .line 835
    nop

    .line 836
    .end local v11    # "oldFlag":I
    .end local v17    # "levelLength":I
    move/from16 v2, v19

    goto :goto_f8

    .line 834
    .restart local v11    # "oldFlag":I
    .restart local v17    # "levelLength":I
    :catchall_dd
    move-exception v0

    goto :goto_e6

    .end local v11    # "oldFlag":I
    .end local v12    # "levelEnd":I
    .end local v19    # "isRtl":Z
    .end local v20    # "level":B
    .restart local v5    # "oldFlag":I
    .restart local v6    # "isRtl":Z
    .restart local v7    # "levelEnd":I
    .restart local v8    # "level":B
    :catchall_df
    move-exception v0

    move v11, v5

    move/from16 v19, v6

    move v12, v7

    move/from16 v20, v8

    .end local v5    # "oldFlag":I
    .end local v6    # "isRtl":Z
    .end local v7    # "levelEnd":I
    .end local v8    # "level":B
    .restart local v11    # "oldFlag":I
    .restart local v12    # "levelEnd":I
    .restart local v19    # "isRtl":Z
    .restart local v20    # "level":B
    :goto_e6
    invoke-virtual {v13, v11}, Landroid/text/TextPaint;->setFlags(I)V

    .line 835
    throw v0

    .line 837
    .end local v11    # "oldFlag":I
    .end local v12    # "levelEnd":I
    .end local v17    # "levelLength":I
    .end local v19    # "isRtl":Z
    .end local v20    # "level":B
    .restart local v6    # "isRtl":Z
    .restart local v7    # "levelEnd":I
    .restart local v8    # "level":B
    :cond_ea
    move/from16 v19, v6

    move v12, v7

    move/from16 v20, v8

    move/from16 v18, v10

    .end local v6    # "isRtl":Z
    .end local v7    # "levelEnd":I
    .end local v8    # "level":B
    .restart local v12    # "levelEnd":I
    .restart local v19    # "isRtl":Z
    .restart local v20    # "level":B
    sub-int v7, v12, v16

    move/from16 v2, v19

    .end local v19    # "isRtl":Z
    .local v2, "isRtl":Z
    invoke-virtual {v15, v13, v14, v7, v2}, Landroid/graphics/text/MeasuredText$Builder;->appendStyleRun(Landroid/graphics/Paint;Landroid/graphics/text/LineBreakConfig;IZ)Landroid/graphics/text/MeasuredText$Builder;

    .line 839
    :goto_f8
    move-object/from16 v3, p6

    if-eqz v3, :cond_101

    .line 840
    sub-int v7, v12, v16

    invoke-interface {v3, v13, v14, v7, v2}, Landroid/text/MeasuredParagraph$StyleRunCallback;->onAppendStyleRun(Landroid/graphics/Paint;Landroid/graphics/text/LineBreakConfig;IZ)V

    .line 842
    :cond_101
    move/from16 v4, p2

    move v5, v12

    .end local v12    # "levelEnd":I
    .local v5, "levelEnd":I
    if-ne v5, v4, :cond_108

    .line 843
    nop

    .line 850
    .end local v2    # "isRtl":Z
    .end local v5    # "levelEnd":I
    .end local v16    # "levelStart":I
    .end local v20    # "level":B
    :goto_107
    return-void

    .line 845
    .restart local v2    # "isRtl":Z
    .restart local v5    # "levelEnd":I
    .restart local v16    # "levelStart":I
    .restart local v20    # "level":B
    :cond_108
    move v0, v5

    .line 846
    .end local v16    # "levelStart":I
    .local v0, "levelStart":I
    iget-object v6, v1, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v6, v5}, Landroid/text/AutoGrowArray$ByteArray;->get(I)B

    move-result v6

    move/from16 v16, v0

    move v8, v6

    .line 821
    .end local v0    # "levelStart":I
    .end local v2    # "isRtl":Z
    .end local v20    # "level":B
    .restart local v8    # "level":B
    .restart local v16    # "levelStart":I
    :goto_112
    add-int/lit8 v7, v5, 0x1

    move/from16 v11, p1

    move-object v9, v3

    move v12, v4

    move/from16 v10, v18

    .end local v5    # "levelEnd":I
    .restart local v7    # "levelEnd":I
    goto/16 :goto_82
.end method

.method public static greylist-max-o buildForBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/MeasuredParagraph;)Landroid/text/MeasuredParagraph;
    .registers 6
    .param p0, "text"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p4, "recycle"    # Landroid/text/MeasuredParagraph;

    .line 424
    if-nez p4, :cond_7

    invoke-static {}, Landroid/text/MeasuredParagraph;->obtain()Landroid/text/MeasuredParagraph;

    move-result-object v0

    goto :goto_8

    :cond_7
    move-object v0, p4

    .line 425
    .local v0, "mt":Landroid/text/MeasuredParagraph;
    :goto_8
    invoke-direct {v0, p0, p1, p2, p3}, Landroid/text/MeasuredParagraph;->resetAndAnalyzeBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;)V

    .line 426
    return-object v0
.end method

.method public static greylist-max-o buildForMeasurement(Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/MeasuredParagraph;)Landroid/text/MeasuredParagraph;
    .registers 25
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p5, "recycle"    # Landroid/text/MeasuredParagraph;

    .line 451
    move/from16 v9, p3

    if-nez p5, :cond_9

    invoke-static {}, Landroid/text/MeasuredParagraph;->obtain()Landroid/text/MeasuredParagraph;

    move-result-object v0

    goto :goto_b

    :cond_9
    move-object/from16 v0, p5

    :goto_b
    move-object v15, v0

    .line 452
    .local v15, "mt":Landroid/text/MeasuredParagraph;
    move-object/from16 v14, p1

    move/from16 v13, p2

    move-object/from16 v12, p4

    invoke-direct {v15, v14, v13, v9, v12}, Landroid/text/MeasuredParagraph;->resetAndAnalyzeBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;)V

    .line 454
    iget-object v0, v15, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    iget v1, v15, Landroid/text/MeasuredParagraph;->mTextLength:I

    invoke-virtual {v0, v1}, Landroid/text/AutoGrowArray$FloatArray;->resize(I)V

    .line 455
    iget v0, v15, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-nez v0, :cond_21

    .line 456
    return-object v15

    .line 459
    :cond_21
    iget-object v0, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    if-nez v0, :cond_36

    .line 461
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, v15

    move-object/from16 v1, p0

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-direct/range {v0 .. v8}, Landroid/text/MeasuredParagraph;->applyMetricsAffectingSpan(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;[Landroid/text/style/MetricAffectingSpan;[Landroid/text/style/LineBreakConfigSpan;IILandroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    move-object v6, v15

    goto :goto_94

    .line 467
    :cond_36
    move/from16 v0, p2

    .local v0, "spanStart":I
    :goto_38
    if-ge v0, v9, :cond_93

    .line 468
    iget-object v1, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v2, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v1, v0, v9, v2}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v1

    .line 470
    .local v1, "maSpanEnd":I
    iget-object v2, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v3, Landroid/text/style/LineBreakConfigSpan;

    invoke-interface {v2, v0, v9, v3}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v2

    .line 472
    .local v2, "lbcSpanEnd":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 473
    .local v3, "spanEnd":I
    iget-object v4, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v5, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v4, v0, v3, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/text/style/MetricAffectingSpan;

    .line 475
    .local v4, "spans":[Landroid/text/style/MetricAffectingSpan;
    iget-object v5, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v6, Landroid/text/style/LineBreakConfigSpan;

    invoke-interface {v5, v0, v3, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/text/style/LineBreakConfigSpan;

    .line 477
    .local v5, "lbcSpans":[Landroid/text/style/LineBreakConfigSpan;
    iget-object v6, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v7, Landroid/text/style/MetricAffectingSpan;

    invoke-static {v4, v6, v7}, Landroid/text/TextUtils;->removeEmptySpans([Ljava/lang/Object;Landroid/text/Spanned;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    move-object v4, v6

    check-cast v4, [Landroid/text/style/MetricAffectingSpan;

    .line 478
    iget-object v6, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v7, Landroid/text/style/LineBreakConfigSpan;

    invoke-static {v5, v6, v7}, Landroid/text/TextUtils;->removeEmptySpans([Ljava/lang/Object;Landroid/text/Spanned;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    check-cast v5, [Landroid/text/style/LineBreakConfigSpan;

    .line 480
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v6, 0x0

    move-object v10, v15

    move-object/from16 v11, p0

    move-object v12, v6

    move-object v13, v4

    move-object v14, v5

    move-object v6, v15

    .end local v15    # "mt":Landroid/text/MeasuredParagraph;
    .local v6, "mt":Landroid/text/MeasuredParagraph;
    move v15, v0

    move/from16 v16, v3

    invoke-direct/range {v10 .. v18}, Landroid/text/MeasuredParagraph;->applyMetricsAffectingSpan(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;[Landroid/text/style/MetricAffectingSpan;[Landroid/text/style/LineBreakConfigSpan;IILandroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    .line 467
    .end local v1    # "maSpanEnd":I
    .end local v2    # "lbcSpanEnd":I
    .end local v4    # "spans":[Landroid/text/style/MetricAffectingSpan;
    .end local v5    # "lbcSpans":[Landroid/text/style/LineBreakConfigSpan;
    move v0, v3

    move-object/from16 v14, p1

    move/from16 v13, p2

    move-object/from16 v12, p4

    move-object v15, v6

    goto :goto_38

    .end local v3    # "spanEnd":I
    .end local v6    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v15    # "mt":Landroid/text/MeasuredParagraph;
    :cond_93
    move-object v6, v15

    .line 485
    .end local v0    # "spanStart":I
    .end local v15    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v6    # "mt":Landroid/text/MeasuredParagraph;
    :goto_94
    return-object v6
.end method

.method public static blacklist buildForStaticLayout(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;IZZLandroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph;)Landroid/text/MeasuredParagraph;
    .registers 23
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "lineBreakConfig"    # Landroid/graphics/text/LineBreakConfig;
    .param p2, "text"    # Ljava/lang/CharSequence;
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p6, "hyphenationMode"    # I
    .param p7, "computeLayout"    # Z
    .param p8, "computeBounds"    # Z
    .param p9, "hint"    # Landroid/text/MeasuredParagraph;
    .param p10, "recycle"    # Landroid/text/MeasuredParagraph;

    .line 543
    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    invoke-static/range {v0 .. v11}, Landroid/text/MeasuredParagraph;->buildForStaticLayoutInternal(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;IZZLandroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph$StyleRunCallback;)Landroid/text/MeasuredParagraph;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist buildForStaticLayoutInternal(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;IZZLandroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph$StyleRunCallback;)Landroid/text/MeasuredParagraph;
    .registers 33
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "lineBreakConfig"    # Landroid/graphics/text/LineBreakConfig;
    .param p2, "text"    # Ljava/lang/CharSequence;
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p6, "hyphenationMode"    # I
    .param p7, "computeLayout"    # Z
    .param p8, "computeBounds"    # Z
    .param p9, "hint"    # Landroid/text/MeasuredParagraph;
    .param p10, "recycle"    # Landroid/text/MeasuredParagraph;
    .param p11, "testCallback"    # Landroid/text/MeasuredParagraph$StyleRunCallback;

    .line 596
    move/from16 v9, p4

    move-object/from16 v10, p9

    if-nez p10, :cond_b

    invoke-static {}, Landroid/text/MeasuredParagraph;->obtain()Landroid/text/MeasuredParagraph;

    move-result-object v0

    goto :goto_d

    :cond_b
    move-object/from16 v0, p10

    :goto_d
    move-object v15, v0

    .line 597
    .local v15, "mt":Landroid/text/MeasuredParagraph;
    move-object/from16 v14, p2

    move/from16 v13, p3

    move-object/from16 v12, p5

    invoke-direct {v15, v14, v13, v9, v12}, Landroid/text/MeasuredParagraph;->resetAndAnalyzeBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;)V

    .line 599
    if-nez v10, :cond_35

    .line 600
    new-instance v0, Landroid/graphics/text/MeasuredText$Builder;

    iget-object v1, v15, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    invoke-direct {v0, v1}, Landroid/graphics/text/MeasuredText$Builder;-><init>([C)V

    .line 601
    move/from16 v11, p6

    invoke-virtual {v0, v11}, Landroid/graphics/text/MeasuredText$Builder;->setComputeHyphenation(I)Landroid/graphics/text/MeasuredText$Builder;

    move-result-object v0

    .line 602
    move/from16 v8, p7

    invoke-virtual {v0, v8}, Landroid/graphics/text/MeasuredText$Builder;->setComputeLayout(Z)Landroid/graphics/text/MeasuredText$Builder;

    move-result-object v0

    .line 603
    move/from16 v7, p8

    invoke-virtual {v0, v7}, Landroid/graphics/text/MeasuredText$Builder;->setComputeBounds(Z)Landroid/graphics/text/MeasuredText$Builder;

    move-result-object v0

    move-object/from16 v20, v0

    .local v0, "builder":Landroid/graphics/text/MeasuredText$Builder;
    goto :goto_44

    .line 605
    .end local v0    # "builder":Landroid/graphics/text/MeasuredText$Builder;
    :cond_35
    move/from16 v11, p6

    move/from16 v8, p7

    move/from16 v7, p8

    new-instance v0, Landroid/graphics/text/MeasuredText$Builder;

    iget-object v1, v10, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-direct {v0, v1}, Landroid/graphics/text/MeasuredText$Builder;-><init>(Landroid/graphics/text/MeasuredText;)V

    move-object/from16 v20, v0

    .line 607
    .local v20, "builder":Landroid/graphics/text/MeasuredText$Builder;
    :goto_44
    iget v0, v15, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-nez v0, :cond_51

    .line 610
    invoke-virtual/range {v20 .. v20}, Landroid/graphics/text/MeasuredText$Builder;->build()Landroid/graphics/text/MeasuredText;

    move-result-object v0

    iput-object v0, v15, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    move-object v6, v15

    goto/16 :goto_db

    .line 612
    :cond_51
    iget-object v0, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    if-nez v0, :cond_6f

    .line 614
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, v20

    move-object/from16 v8, p11

    invoke-direct/range {v0 .. v8}, Landroid/text/MeasuredParagraph;->applyMetricsAffectingSpan(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;[Landroid/text/style/MetricAffectingSpan;[Landroid/text/style/LineBreakConfigSpan;IILandroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    .line 616
    iget-object v0, v15, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v0, v9}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    move-object v6, v15

    goto/16 :goto_d5

    .line 621
    :cond_6f
    move/from16 v0, p3

    .local v0, "spanStart":I
    :goto_71
    if-ge v0, v9, :cond_d4

    .line 622
    iget-object v1, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v2, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v1, v0, v9, v2}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v1

    .line 624
    .local v1, "maSpanEnd":I
    iget-object v2, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v3, Landroid/text/style/LineBreakConfigSpan;

    invoke-interface {v2, v0, v9, v3}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v2

    .line 626
    .local v2, "lbcSpanEnd":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 627
    .local v3, "spanEnd":I
    iget-object v4, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v5, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v4, v0, v3, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/text/style/MetricAffectingSpan;

    .line 629
    .local v4, "spans":[Landroid/text/style/MetricAffectingSpan;
    iget-object v5, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v6, Landroid/text/style/LineBreakConfigSpan;

    invoke-interface {v5, v0, v3, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/text/style/LineBreakConfigSpan;

    .line 631
    .local v5, "lbcSpans":[Landroid/text/style/LineBreakConfigSpan;
    iget-object v6, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v7, Landroid/text/style/MetricAffectingSpan;

    invoke-static {v4, v6, v7}, Landroid/text/TextUtils;->removeEmptySpans([Ljava/lang/Object;Landroid/text/Spanned;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    move-object v4, v6

    check-cast v4, [Landroid/text/style/MetricAffectingSpan;

    .line 633
    iget-object v6, v15, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v7, Landroid/text/style/LineBreakConfigSpan;

    invoke-static {v5, v6, v7}, Landroid/text/TextUtils;->removeEmptySpans([Ljava/lang/Object;Landroid/text/Spanned;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    check-cast v5, [Landroid/text/style/LineBreakConfigSpan;

    .line 635
    move-object v11, v15

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move-object v14, v4

    move-object v6, v15

    .end local v15    # "mt":Landroid/text/MeasuredParagraph;
    .local v6, "mt":Landroid/text/MeasuredParagraph;
    move-object v15, v5

    move/from16 v16, v0

    move/from16 v17, v3

    move-object/from16 v18, v20

    move-object/from16 v19, p11

    invoke-direct/range {v11 .. v19}, Landroid/text/MeasuredParagraph;->applyMetricsAffectingSpan(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;[Landroid/text/style/MetricAffectingSpan;[Landroid/text/style/LineBreakConfigSpan;IILandroid/graphics/text/MeasuredText$Builder;Landroid/text/MeasuredParagraph$StyleRunCallback;)V

    .line 637
    iget-object v7, v6, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v7, v3}, Landroid/text/AutoGrowArray$IntArray;->append(I)V

    .line 621
    .end local v1    # "maSpanEnd":I
    .end local v2    # "lbcSpanEnd":I
    .end local v4    # "spans":[Landroid/text/style/MetricAffectingSpan;
    .end local v5    # "lbcSpans":[Landroid/text/style/LineBreakConfigSpan;
    move v0, v3

    move-object/from16 v14, p2

    move/from16 v13, p3

    move-object/from16 v12, p5

    move/from16 v11, p6

    move-object v15, v6

    goto :goto_71

    .end local v3    # "spanEnd":I
    .end local v6    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v15    # "mt":Landroid/text/MeasuredParagraph;
    :cond_d4
    move-object v6, v15

    .line 640
    .end local v0    # "spanStart":I
    .end local v15    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v6    # "mt":Landroid/text/MeasuredParagraph;
    :goto_d5
    invoke-virtual/range {v20 .. v20}, Landroid/graphics/text/MeasuredText$Builder;->build()Landroid/graphics/text/MeasuredText;

    move-result-object v0

    iput-object v0, v6, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    .line 643
    :goto_db
    return-object v6
.end method

.method public static blacklist buildForStaticLayoutTest(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;IZLandroid/text/MeasuredParagraph$StyleRunCallback;)Landroid/text/MeasuredParagraph;
    .registers 21
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "lineBreakConfig"    # Landroid/graphics/text/LineBreakConfig;
    .param p2, "text"    # Ljava/lang/CharSequence;
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p6, "hyphenationMode"    # I
    .param p7, "computeLayout"    # Z
    .param p8, "testCallback"    # Landroid/text/MeasuredParagraph$StyleRunCallback;

    .line 579
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v11, p8

    invoke-static/range {v0 .. v11}, Landroid/text/MeasuredParagraph;->buildForStaticLayoutInternal(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;IZZLandroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph;Landroid/text/MeasuredParagraph$StyleRunCallback;)Landroid/text/MeasuredParagraph;

    move-result-object v0

    return-object v0
.end method

.method private static greylist-max-o obtain()Landroid/text/MeasuredParagraph;
    .registers 2

    .line 79
    sget-object v0, Landroid/text/MeasuredParagraph;->sPool:Landroid/util/Pools$SynchronizedPool;

    invoke-virtual {v0}, Landroid/util/Pools$SynchronizedPool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/MeasuredParagraph;

    .line 80
    .local v0, "mt":Landroid/text/MeasuredParagraph;
    if-eqz v0, :cond_c

    move-object v1, v0

    goto :goto_11

    :cond_c
    new-instance v1, Landroid/text/MeasuredParagraph;

    invoke-direct {v1}, Landroid/text/MeasuredParagraph;-><init>()V

    :goto_11
    return-object v1
.end method

.method private greylist-max-o reset()V
    .registers 3

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    .line 165
    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    .line 166
    const/4 v1, 0x0

    iput v1, p0, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    .line 167
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$ByteArray;->clear()V

    .line 168
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$FloatArray;->clear()V

    .line 169
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$IntArray;->clear()V

    .line 170
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$IntArray;->clear()V

    .line 171
    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    .line 172
    iput-object v0, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    .line 173
    return-void
.end method

.method private greylist-max-o resetAndAnalyzeBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;)V
    .registers 22
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "textDir"    # Landroid/text/TextDirectionHeuristic;

    .line 658
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    invoke-direct/range {p0 .. p0}, Landroid/text/MeasuredParagraph;->reset()V

    .line 659
    instance-of v5, v1, Landroid/text/Spanned;

    if-eqz v5, :cond_15

    move-object v5, v1

    check-cast v5, Landroid/text/Spanned;

    goto :goto_16

    :cond_15
    const/4 v5, 0x0

    :goto_16
    iput-object v5, v0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    .line 660
    iput v2, v0, Landroid/text/MeasuredParagraph;->mTextStart:I

    .line 661
    sub-int v5, v3, v2

    iput v5, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    .line 663
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    if-eqz v5, :cond_29

    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    array-length v5, v5

    iget v6, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-eq v5, v6, :cond_2f

    .line 664
    :cond_29
    iget v5, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    new-array v5, v5, [C

    iput-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    .line 666
    :cond_2f
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    const/4 v6, 0x0

    invoke-static {v1, v2, v3, v5, v6}, Landroid/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 669
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const v7, 0xfffc

    if-eqz v5, :cond_6d

    .line 670
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    const-class v8, Landroid/text/style/ReplacementSpan;

    invoke-interface {v5, v2, v3, v8}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/text/style/ReplacementSpan;

    .line 672
    .local v5, "spans":[Landroid/text/style/ReplacementSpan;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_47
    array-length v9, v5

    if-ge v8, v9, :cond_6d

    .line 673
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    aget-object v10, v5, v8

    invoke-interface {v9, v10}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v9

    sub-int/2addr v9, v2

    .line 674
    .local v9, "startInPara":I
    iget-object v10, v0, Landroid/text/MeasuredParagraph;->mSpanned:Landroid/text/Spanned;

    aget-object v11, v5, v8

    invoke-interface {v10, v11}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v10

    sub-int/2addr v10, v2

    .line 676
    .local v10, "endInPara":I
    if-gez v9, :cond_5f

    const/4 v9, 0x0

    .line 677
    :cond_5f
    iget v11, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-le v10, v11, :cond_65

    iget v10, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    .line 678
    :cond_65
    iget-object v11, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    invoke-static {v11, v9, v10, v7}, Ljava/util/Arrays;->fill([CIIC)V

    .line 672
    .end local v9    # "startInPara":I
    .end local v10    # "endInPara":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_47

    .line 682
    .end local v5    # "spans":[Landroid/text/style/ReplacementSpan;
    .end local v8    # "i":I
    :cond_6d
    invoke-static {}, Landroid/text/ClientFlags;->icuBidiMigration()Z

    move-result v5

    const/4 v8, 0x1

    if-eqz v5, :cond_12c

    .line 683
    sget-object v5, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    if-eq v4, v5, :cond_80

    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    if-eq v4, v5, :cond_80

    sget-object v5, Landroid/text/TextDirectionHeuristics;->ANYRTL_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_92

    :cond_80
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget v9, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    .line 686
    invoke-static {v5, v6, v9}, Landroid/text/TextUtils;->doesNotNeedBidi([CII)Z

    move-result v5

    if-eqz v5, :cond_92

    .line 687
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v5}, Landroid/text/AutoGrowArray$ByteArray;->clear()V

    .line 688
    iput-boolean v8, v0, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    .line 689
    return-void

    .line 692
    :cond_92
    sget-object v5, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_98

    .line 693
    const/4 v5, 0x0

    .local v5, "bidiRequest":I
    goto :goto_b5

    .line 694
    .end local v5    # "bidiRequest":I
    :cond_98
    sget-object v5, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_9e

    .line 695
    const/4 v5, 0x1

    .restart local v5    # "bidiRequest":I
    goto :goto_b5

    .line 696
    .end local v5    # "bidiRequest":I
    :cond_9e
    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_a5

    .line 697
    const/16 v5, 0x7e

    .restart local v5    # "bidiRequest":I
    goto :goto_b5

    .line 698
    .end local v5    # "bidiRequest":I
    :cond_a5
    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_RTL:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_ac

    .line 699
    const/16 v5, 0x7f

    .restart local v5    # "bidiRequest":I
    goto :goto_b5

    .line 701
    .end local v5    # "bidiRequest":I
    :cond_ac
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget v9, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    invoke-interface {v4, v5, v6, v9}, Landroid/text/TextDirectionHeuristic;->isRtl([CII)Z

    move-result v5

    .line 702
    .local v5, "isRtl":Z
    move v9, v5

    .line 704
    .local v5, "bidiRequest":I
    :goto_b5
    new-instance v9, Landroid/icu/text/Bidi;

    iget-object v11, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget-object v10, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    array-length v15, v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v10, v9

    move/from16 v16, v5

    invoke-direct/range {v10 .. v16}, Landroid/icu/text/Bidi;-><init>([CI[BIII)V

    iput-object v9, v0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    .line 706
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    array-length v9, v9

    if-lez v9, :cond_10c

    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    iget-object v10, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    array-length v10, v10

    sub-int/2addr v10, v8

    .line 707
    invoke-virtual {v9, v10}, Landroid/icu/text/Bidi;->getParagraphIndex(I)I

    move-result v8

    if-eqz v8, :cond_10c

    .line 715
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_d9
    iget v9, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-ge v8, v9, :cond_fa

    .line 716
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    aget-char v9, v9, v8

    invoke-static {v9}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v9

    if-eqz v9, :cond_e8

    .line 718
    goto :goto_f7

    .line 720
    :cond_e8
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    aget-char v9, v9, v8

    invoke-static {v9}, Landroid/icu/lang/UCharacter;->getDirection(I)I

    move-result v9

    const/4 v10, 0x7

    if-ne v9, v10, :cond_f7

    .line 722
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    aput-char v7, v9, v8

    .line 715
    :cond_f7
    :goto_f7
    add-int/lit8 v8, v8, 0x1

    goto :goto_d9

    .line 725
    .end local v8    # "i":I
    :cond_fa
    new-instance v7, Landroid/icu/text/Bidi;

    iget-object v11, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget-object v8, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    array-length v15, v8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v10, v7

    move/from16 v16, v5

    invoke-direct/range {v10 .. v16}, Landroid/icu/text/Bidi;-><init>([CI[BIII)V

    iput-object v7, v0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    .line 727
    :cond_10c
    iget-object v7, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    iget v8, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    invoke-virtual {v7, v8}, Landroid/text/AutoGrowArray$ByteArray;->resize(I)V

    .line 728
    iget-object v7, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v7}, Landroid/text/AutoGrowArray$ByteArray;->getRawArray()[B

    move-result-object v7

    .line 729
    .local v7, "rawArray":[B
    const/4 v8, 0x0

    .restart local v8    # "i":I
    :goto_11a
    iget v9, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    if-ge v8, v9, :cond_129

    .line 730
    iget-object v9, v0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    invoke-virtual {v9, v8}, Landroid/icu/text/Bidi;->getLevelAt(I)B

    move-result v9

    aput-byte v9, v7, v8

    .line 729
    add-int/lit8 v8, v8, 0x1

    goto :goto_11a

    .line 732
    .end local v8    # "i":I
    :cond_129
    iput-boolean v6, v0, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    .line 733
    return-void

    .line 735
    .end local v5    # "bidiRequest":I
    .end local v7    # "rawArray":[B
    :cond_12c
    sget-object v5, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    if-eq v4, v5, :cond_138

    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    if-eq v4, v5, :cond_138

    sget-object v5, Landroid/text/TextDirectionHeuristics;->ANYRTL_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_14c

    :cond_138
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget v7, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    .line 738
    invoke-static {v5, v6, v7}, Landroid/text/TextUtils;->doesNotNeedBidi([CII)Z

    move-result v5

    if-eqz v5, :cond_14c

    .line 739
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v5}, Landroid/text/AutoGrowArray$ByteArray;->clear()V

    .line 740
    iput v8, v0, Landroid/text/MeasuredParagraph;->mParaDir:I

    .line 741
    iput-boolean v8, v0, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    goto :goto_188

    .line 744
    :cond_14c
    sget-object v5, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_152

    .line 745
    const/4 v5, 0x1

    .restart local v5    # "bidiRequest":I
    goto :goto_171

    .line 746
    .end local v5    # "bidiRequest":I
    :cond_152
    sget-object v5, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_158

    .line 747
    const/4 v5, -0x1

    .restart local v5    # "bidiRequest":I
    goto :goto_171

    .line 748
    .end local v5    # "bidiRequest":I
    :cond_158
    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_15e

    .line 749
    const/4 v5, 0x2

    .restart local v5    # "bidiRequest":I
    goto :goto_171

    .line 750
    .end local v5    # "bidiRequest":I
    :cond_15e
    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_RTL:Landroid/text/TextDirectionHeuristic;

    if-ne v4, v5, :cond_164

    .line 751
    const/4 v5, -0x2

    .restart local v5    # "bidiRequest":I
    goto :goto_171

    .line 753
    .end local v5    # "bidiRequest":I
    :cond_164
    iget-object v5, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget v7, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    invoke-interface {v4, v5, v6, v7}, Landroid/text/TextDirectionHeuristic;->isRtl([CII)Z

    move-result v5

    .line 754
    .local v5, "isRtl":Z
    if-eqz v5, :cond_16f

    const/4 v8, -0x1

    :cond_16f
    move v7, v8

    move v5, v7

    .line 756
    .local v5, "bidiRequest":I
    :goto_171
    iget-object v7, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    iget v8, v0, Landroid/text/MeasuredParagraph;->mTextLength:I

    invoke-virtual {v7, v8}, Landroid/text/AutoGrowArray$ByteArray;->resize(I)V

    .line 757
    iget-object v7, v0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    iget-object v8, v0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v8}, Landroid/text/AutoGrowArray$ByteArray;->getRawArray()[B

    move-result-object v8

    invoke-static {v5, v7, v8}, Landroid/text/AndroidBidi;->bidi(I[C[B)I

    move-result v7

    iput v7, v0, Landroid/text/MeasuredParagraph;->mParaDir:I

    .line 758
    iput-boolean v6, v0, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    .line 760
    .end local v5    # "bidiRequest":I
    :goto_188
    return-void
.end method


# virtual methods
.method greylist-max-o breakText(IZF)I
    .registers 10
    .param p1, "limit"    # I
    .param p2, "forwards"    # Z
    .param p3, "width"    # F

    .line 933
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v0

    .line 934
    .local v0, "w":[F
    const/16 v1, 0x20

    const/4 v2, 0x0

    if-eqz p2, :cond_27

    .line 935
    const/4 v3, 0x0

    .line 936
    .local v3, "i":I
    :goto_c
    if-ge v3, p1, :cond_19

    .line 937
    aget v4, v0, v3

    sub-float/2addr p3, v4

    .line 938
    cmpg-float v4, p3, v2

    if-gez v4, :cond_16

    goto :goto_19

    .line 939
    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 941
    :cond_19
    :goto_19
    if-lez v3, :cond_26

    iget-object v2, p0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    add-int/lit8 v4, v3, -0x1

    aget-char v2, v2, v4

    if-ne v2, v1, :cond_26

    add-int/lit8 v3, v3, -0x1

    goto :goto_19

    .line 942
    :cond_26
    return v3

    .line 944
    .end local v3    # "i":I
    :cond_27
    add-int/lit8 v3, p1, -0x1

    .line 945
    .restart local v3    # "i":I
    :goto_29
    if-ltz v3, :cond_36

    .line 946
    aget v4, v0, v3

    sub-float/2addr p3, v4

    .line 947
    cmpg-float v4, p3, v2

    if-gez v4, :cond_33

    goto :goto_36

    .line 948
    :cond_33
    add-int/lit8 v3, v3, -0x1

    goto :goto_29

    .line 950
    :cond_36
    :goto_36
    add-int/lit8 v4, p1, -0x1

    if-ge v3, v4, :cond_4d

    iget-object v4, p0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    add-int/lit8 v5, v3, 0x1

    aget-char v4, v4, v5

    if-eq v4, v1, :cond_4a

    add-int/lit8 v4, v3, 0x1

    aget v4, v0, v4

    cmpl-float v4, v4, v2

    if-nez v4, :cond_4d

    .line 951
    :cond_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    .line 953
    :cond_4d
    sub-int v1, p1, v3

    add-int/lit8 v1, v1, -0x1

    return v1
.end method

.method public greylist-max-o getBounds(IILandroid/graphics/Rect;)V
    .registers 5
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "bounds"    # Landroid/graphics/Rect;

    .line 380
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/text/MeasuredText;->getBounds(IILandroid/graphics/Rect;)V

    .line 381
    return-void
.end method

.method public blacklist getCharWidthAt(I)F
    .registers 3
    .param p1, "offset"    # I

    .line 401
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-virtual {v0, p1}, Landroid/graphics/text/MeasuredText;->getCharWidthAt(I)F

    move-result v0

    return v0
.end method

.method public greylist-max-o getChars()[C
    .registers 2

    .line 192
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    return-object v0
.end method

.method public greylist-max-o getDirections(II)Landroid/text/Layout$Directions;
    .registers 14
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 220
    invoke-static {}, Landroid/text/ClientFlags;->icuBidiMigration()Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 222
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    if-nez v0, :cond_d

    .line 223
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    return-object v0

    .line 228
    :cond_d
    const/4 v0, 0x1

    if-ne p1, p2, :cond_1f

    .line 229
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getParaLevel()B

    move-result v1

    and-int/2addr v0, v1

    if-nez v0, :cond_1c

    .line 230
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    return-object v0

    .line 232
    :cond_1c
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    return-object v0

    .line 237
    :cond_1f
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    invoke-virtual {v1, p1, p2}, Landroid/icu/text/Bidi;->createLineBidi(II)Landroid/icu/text/Bidi;

    move-result-object v1

    .line 241
    .local v1, "bidi":Landroid/icu/text/Bidi;
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v2

    if-ne v2, v0, :cond_51

    .line 242
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/icu/text/Bidi;->getRunLevel(I)I

    move-result v3

    if-ne v3, v0, :cond_35

    .line 243
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    return-object v0

    .line 244
    :cond_35
    invoke-virtual {v1, v2}, Landroid/icu/text/Bidi;->getRunLevel(I)I

    move-result v0

    if-nez v0, :cond_3e

    .line 245
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    return-object v0

    .line 247
    :cond_3e
    new-instance v0, Landroid/text/Layout$Directions;

    .line 248
    invoke-virtual {v1, v2}, Landroid/icu/text/Bidi;->getRunLevel(I)I

    move-result v3

    shl-int/lit8 v3, v3, 0x1a

    sub-int v4, p2, p1

    or-int/2addr v3, v4

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/text/Layout$Directions;-><init>([I)V

    .line 247
    return-object v0

    .line 253
    :cond_51
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v2

    new-array v2, v2, [B

    .line 254
    .local v2, "levels":[B
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_58
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v4

    if-ge v3, v4, :cond_68

    .line 255
    invoke-virtual {v1, v3}, Landroid/icu/text/Bidi;->getRunLevel(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 254
    add-int/lit8 v3, v3, 0x1

    goto :goto_58

    .line 257
    .end local v3    # "i":I
    :cond_68
    invoke-static {v2}, Landroid/icu/text/Bidi;->reorderVisual([B)[I

    move-result-object v3

    .line 259
    .local v3, "visualOrders":[I
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [I

    .line 260
    .local v4, "dirs":[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_75
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v6

    if-ge v5, v6, :cond_af

    .line 262
    iget-object v6, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    invoke-virtual {v6}, Landroid/icu/text/Bidi;->getBaseLevel()I

    move-result v6

    and-int/2addr v6, v0

    if-ne v6, v0, :cond_8d

    .line 265
    invoke-virtual {v1}, Landroid/icu/text/Bidi;->getRunCount()I

    move-result v6

    sub-int/2addr v6, v5

    sub-int/2addr v6, v0

    aget v6, v3, v6

    .local v6, "vIndex":I
    goto :goto_8f

    .line 267
    .end local v6    # "vIndex":I
    :cond_8d
    aget v6, v3, v5

    .line 271
    .restart local v6    # "vIndex":I
    :goto_8f
    mul-int/lit8 v7, v5, 0x2

    invoke-virtual {v1, v6}, Landroid/icu/text/Bidi;->getRunStart(I)I

    move-result v8

    aput v8, v4, v7

    .line 272
    mul-int/lit8 v7, v5, 0x2

    add-int/2addr v7, v0

    invoke-virtual {v1, v6}, Landroid/icu/text/Bidi;->getRunLevel(I)I

    move-result v8

    shl-int/lit8 v8, v8, 0x1a

    .line 273
    invoke-virtual {v1, v6}, Landroid/icu/text/Bidi;->getRunLimit(I)I

    move-result v9

    mul-int/lit8 v10, v5, 0x2

    aget v10, v4, v10

    sub-int/2addr v9, v10

    or-int/2addr v8, v9

    aput v8, v4, v7

    .line 260
    .end local v6    # "vIndex":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_75

    .line 276
    .end local v5    # "i":I
    :cond_af
    new-instance v0, Landroid/text/Layout$Directions;

    invoke-direct {v0, v4}, Landroid/text/Layout$Directions;-><init>([I)V

    return-object v0

    .line 278
    .end local v1    # "bidi":Landroid/icu/text/Bidi;
    .end local v2    # "levels":[B
    .end local v3    # "visualOrders":[I
    .end local v4    # "dirs":[I
    :cond_b5
    iget-boolean v0, p0, Landroid/text/MeasuredParagraph;->mLtrWithoutBidi:Z

    if-eqz v0, :cond_bc

    .line 279
    sget-object v0, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    return-object v0

    .line 282
    :cond_bc
    sub-int v0, p2, p1

    .line 283
    .local v0, "length":I
    iget v1, p0, Landroid/text/MeasuredParagraph;->mParaDir:I

    iget-object v2, p0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v2}, Landroid/text/AutoGrowArray$ByteArray;->getRawArray()[B

    move-result-object v2

    iget-object v4, p0, Landroid/text/MeasuredParagraph;->mCopiedBuffer:[C

    move v3, p1

    move v5, p1

    move v6, v0

    invoke-static/range {v1 .. v6}, Landroid/text/AndroidBidi;->directions(I[BI[CII)Landroid/text/Layout$Directions;

    move-result-object v1

    return-object v1
.end method

.method public greylist-max-o getFontMetrics()Landroid/text/AutoGrowArray$IntArray;
    .registers 2

    .line 332
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    return-object v0
.end method

.method public blacklist getFontMetricsInt(IILandroid/graphics/Paint$FontMetricsInt;)V
    .registers 5
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "fmi"    # Landroid/graphics/Paint$FontMetricsInt;

    .line 391
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/text/MeasuredText;->getFontMetricsInt(IILandroid/graphics/Paint$FontMetricsInt;)V

    .line 392
    return-void
.end method

.method public blacklist getMeasuredText()Landroid/graphics/text/MeasuredText;
    .registers 2

    .line 343
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    return-object v0
.end method

.method public greylist-max-o getMemoryUsage()I
    .registers 2

    .line 977
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-virtual {v0}, Landroid/graphics/text/MeasuredText;->getMemoryUsage()I

    move-result v0

    return v0
.end method

.method public greylist-max-o getParagraphDir()I
    .registers 3

    .line 202
    invoke-static {}, Landroid/text/ClientFlags;->icuBidiMigration()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 203
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    const/4 v1, 0x1

    if-nez v0, :cond_c

    .line 204
    return v1

    .line 206
    :cond_c
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mBidi:Landroid/icu/text/Bidi;

    invoke-virtual {v0}, Landroid/icu/text/Bidi;->getParaLevel()B

    move-result v0

    and-int/2addr v0, v1

    if-nez v0, :cond_16

    .line 207
    goto :goto_17

    :cond_16
    const/4 v1, -0x1

    .line 206
    :goto_17
    return v1

    .line 209
    :cond_18
    iget v0, p0, Landroid/text/MeasuredParagraph;->mParaDir:I

    return v0
.end method

.method public greylist-max-o getSpanEndCache()Landroid/text/AutoGrowArray$IntArray;
    .registers 2

    .line 319
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    return-object v0
.end method

.method public greylist-max-o getTextLength()I
    .registers 2

    .line 182
    iget v0, p0, Landroid/text/MeasuredParagraph;->mTextLength:I

    return v0
.end method

.method public greylist-max-o getWholeWidth()F
    .registers 2

    .line 295
    iget v0, p0, Landroid/text/MeasuredParagraph;->mWholeWidth:F

    return v0
.end method

.method public greylist-max-o getWidth(II)F
    .registers 7
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 357
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    if-nez v0, :cond_15

    .line 359
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v0

    .line 360
    .local v0, "widths":[F
    const/4 v1, 0x0

    .line 361
    .local v1, "r":F
    move v2, p1

    .local v2, "i":I
    :goto_c
    if-ge v2, p2, :cond_14

    .line 362
    aget v3, v0, v2

    add-float/2addr v1, v3

    .line 361
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 364
    .end local v2    # "i":I
    :cond_14
    return v1

    .line 367
    .end local v0    # "widths":[F
    .end local v1    # "r":F
    :cond_15
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mMeasuredText:Landroid/graphics/text/MeasuredText;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/text/MeasuredText;->getWidth(II)F

    move-result v0

    return v0
.end method

.method public greylist-max-o getWidths()Landroid/text/AutoGrowArray$FloatArray;
    .registers 2

    .line 306
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    return-object v0
.end method

.method greylist-max-o measure(II)F
    .registers 7
    .param p1, "start"    # I
    .param p2, "limit"    # I

    .line 964
    const/4 v0, 0x0

    .line 965
    .local v0, "width":F
    iget-object v1, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$FloatArray;->getRawArray()[F

    move-result-object v1

    .line 966
    .local v1, "w":[F
    move v2, p1

    .local v2, "i":I
    :goto_8
    if-ge v2, p2, :cond_10

    .line 967
    aget v3, v1, v2

    add-float/2addr v0, v3

    .line 966
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 969
    .end local v2    # "i":I
    :cond_10
    return v0
.end method

.method public greylist-max-o recycle()V
    .registers 2

    .line 90
    invoke-virtual {p0}, Landroid/text/MeasuredParagraph;->release()V

    .line 91
    sget-object v0, Landroid/text/MeasuredParagraph;->sPool:Landroid/util/Pools$SynchronizedPool;

    invoke-virtual {v0, p0}, Landroid/util/Pools$SynchronizedPool;->release(Ljava/lang/Object;)Z

    .line 92
    return-void
.end method

.method public greylist-max-o release()V
    .registers 2

    .line 153
    invoke-direct {p0}, Landroid/text/MeasuredParagraph;->reset()V

    .line 154
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mLevels:Landroid/text/AutoGrowArray$ByteArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$ByteArray;->clearWithReleasingLargeArray()V

    .line 155
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mWidths:Landroid/text/AutoGrowArray$FloatArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$FloatArray;->clearWithReleasingLargeArray()V

    .line 156
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mFontMetrics:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$IntArray;->clearWithReleasingLargeArray()V

    .line 157
    iget-object v0, p0, Landroid/text/MeasuredParagraph;->mSpanEndCache:Landroid/text/AutoGrowArray$IntArray;

    invoke-virtual {v0}, Landroid/text/AutoGrowArray$IntArray;->clearWithReleasingLargeArray()V

    .line 158
    return-void
.end method
