.class public Landroid/text/StaticLayout;
.super Landroid/text/Layout;
.source "StaticLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/text/StaticLayout$Builder;,
        Landroid/text/StaticLayout$LineBreaks;
    }
.end annotation


# static fields
.field private static final greylist-max-o CHAR_NEW_LINE:C = '\n'

.field private static final greylist-max-o COLUMNS_ELLIPSIZE:I = 0x7

.field private static final greylist-max-o COLUMNS_NORMAL:I = 0x5

.field private static final greylist-max-o DEFAULT_MAX_LINE_HEIGHT:I = -0x1

.field private static final greylist-max-o DESCENT:I = 0x2

.field private static final greylist-max-o DIR:I = 0x0

.field private static final greylist-max-o DIR_SHIFT:I = 0x1e

.field private static final greylist-max-o ELLIPSIS_COUNT:I = 0x6

.field private static final greylist ELLIPSIS_START:I = 0x5

.field private static final blacklist END_HYPHEN_MASK:I = 0x7

.field private static final greylist-max-o EXTRA:I = 0x3

.field private static final greylist-max-o EXTRA_ROUNDING:D = 0.5

.field private static final greylist-max-o HYPHEN:I = 0x4

.field private static final greylist-max-o HYPHEN_MASK:I = 0xff

.field private static final greylist-max-o START:I = 0x0

.field private static final blacklist START_HYPHEN_BITS_SHIFT:I = 0x3

.field private static final blacklist START_HYPHEN_MASK:I = 0x18

.field private static final greylist-max-o START_MASK:I = 0x1fffffff

.field private static final greylist-max-o TAB:I = 0x0

.field private static final blacklist TAB_INCREMENT:F = 20.0f

.field private static final greylist-max-o TAB_MASK:I = 0x20000000

.field static final greylist-max-o TAG:Ljava/lang/String; = "StaticLayout"

.field private static final greylist-max-o TOP:I = 0x1


# instance fields
.field private greylist-max-o mBottomPadding:I

.field private greylist mColumns:I

.field private blacklist mDrawingBounds:Landroid/graphics/RectF;

.field private greylist-max-o mEllipsized:Z

.field private greylist-max-o mLeftIndents:[I

.field private greylist mLineCount:I

.field private greylist mLineDirections:[Landroid/text/Layout$Directions;

.field private greylist mLines:[I

.field private greylist-max-o mMaxLineHeight:I

.field private greylist mMaximumVisibleLineCount:I

.field private greylist-max-o mRightIndents:[I

.field private greylist-max-o mTopPadding:I


# direct methods
.method private constructor blacklist <init>()V
    .registers 23

    move-object/from16 v15, p0

    move-object/from16 v0, p0

    .line 614
    const/16 v20, 0x0

    const/16 v21, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v0 .. v21}, Landroid/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZZILandroid/text/TextUtils$TruncateAt;III[I[IILandroid/graphics/text/LineBreakConfig;ZZLandroid/graphics/Paint$FontMetrics;)V

    .line 1608
    const/4 v0, 0x0

    move-object/from16 v1, p0

    iput-object v0, v1, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    .line 1623
    const/4 v0, -0x1

    iput v0, v1, Landroid/text/StaticLayout;->mMaxLineHeight:I

    .line 1642
    const v0, 0x7fffffff

    iput v0, v1, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    .line 638
    const/4 v0, 0x7

    iput v0, v1, Landroid/text/StaticLayout;->mColumns:I

    .line 639
    const-class v0, Landroid/text/Layout$Directions;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedArray(Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/Layout$Directions;

    iput-object v0, v1, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    .line 640
    iget v0, v1, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v0, v2

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedIntArray(I)[I

    move-result-object v0

    iput-object v0, v1, Landroid/text/StaticLayout;->mLines:[I

    .line 641
    return-void
.end method

.method private constructor blacklist <init>(Landroid/text/StaticLayout$Builder;ZI)V
    .registers 27
    .param p1, "b"    # Landroid/text/StaticLayout$Builder;
    .param p2, "trackPadding"    # Z
    .param p3, "columnSize"    # I

    .line 707
    move-object/from16 v2, p0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsize(Landroid/text/StaticLayout$Builder;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    if-nez v0, :cond_d

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmText(Landroid/text/StaticLayout$Builder;)Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_28

    :cond_d
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmText(Landroid/text/StaticLayout$Builder;)Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v0, v0, Landroid/text/Spanned;

    if-eqz v0, :cond_1f

    .line 708
    new-instance v0, Landroid/text/Layout$SpannedEllipsizer;

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmText(Landroid/text/StaticLayout$Builder;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/Layout$SpannedEllipsizer;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_28

    :cond_1f
    new-instance v0, Landroid/text/Layout$Ellipsizer;

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmText(Landroid/text/StaticLayout$Builder;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/Layout$Ellipsizer;-><init>(Ljava/lang/CharSequence;)V

    :goto_28
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmPaint(Landroid/text/StaticLayout$Builder;)Landroid/text/TextPaint;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmWidth(Landroid/text/StaticLayout$Builder;)I

    move-result v4

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmAlignment(Landroid/text/StaticLayout$Builder;)Landroid/text/Layout$Alignment;

    move-result-object v5

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmTextDir(Landroid/text/StaticLayout$Builder;)Landroid/text/TextDirectionHeuristic;

    move-result-object v6

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmSpacingMult(Landroid/text/StaticLayout$Builder;)F

    move-result v7

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmSpacingAdd(Landroid/text/StaticLayout$Builder;)F

    move-result v8

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmIncludePad(Landroid/text/StaticLayout$Builder;)Z

    move-result v9

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmFallbackLineSpacing(Landroid/text/StaticLayout$Builder;)Z

    move-result v10

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsizedWidth(Landroid/text/StaticLayout$Builder;)I

    move-result v11

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsize(Landroid/text/StaticLayout$Builder;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v12

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMaxLines(Landroid/text/StaticLayout$Builder;)I

    move-result v13

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmBreakStrategy(Landroid/text/StaticLayout$Builder;)I

    move-result v14

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmHyphenationFrequency(Landroid/text/StaticLayout$Builder;)I

    move-result v15

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLeftIndents(Landroid/text/StaticLayout$Builder;)[I

    move-result-object v16

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmRightIndents(Landroid/text/StaticLayout$Builder;)[I

    move-result-object v17

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmJustificationMode(Landroid/text/StaticLayout$Builder;)I

    move-result v18

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLineBreakConfig(Landroid/text/StaticLayout$Builder;)Landroid/graphics/text/LineBreakConfig;

    move-result-object v19

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmUseBoundsForWidth(Landroid/text/StaticLayout$Builder;)Z

    move-result v20

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmShiftDrawingOffsetForStartOverhang(Landroid/text/StaticLayout$Builder;)Z

    move-result v21

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v22

    .line 707
    move-object/from16 v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v22}, Landroid/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZZILandroid/text/TextUtils$TruncateAt;III[I[IILandroid/graphics/text/LineBreakConfig;ZZLandroid/graphics/Paint$FontMetrics;)V

    .line 1608
    const/4 v0, 0x0

    iput-object v0, v1, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    .line 1623
    const/4 v0, -0x1

    iput v0, v1, Landroid/text/StaticLayout;->mMaxLineHeight:I

    .line 1642
    const v0, 0x7fffffff

    iput v0, v1, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    .line 715
    move/from16 v2, p3

    iput v2, v1, Landroid/text/StaticLayout;->mColumns:I

    .line 716
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsize(Landroid/text/StaticLayout$Builder;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 717
    invoke-virtual/range {p0 .. p0}, Landroid/text/StaticLayout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Layout$Ellipsizer;

    .line 719
    .local v0, "e":Landroid/text/Layout$Ellipsizer;
    iput-object v1, v0, Landroid/text/Layout$Ellipsizer;->mLayout:Landroid/text/Layout;

    .line 720
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsizedWidth(Landroid/text/StaticLayout$Builder;)I

    move-result v3

    iput v3, v0, Landroid/text/Layout$Ellipsizer;->mWidth:I

    .line 721
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsize(Landroid/text/StaticLayout$Builder;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v3

    iput-object v3, v0, Landroid/text/Layout$Ellipsizer;->mMethod:Landroid/text/TextUtils$TruncateAt;

    .line 724
    .end local v0    # "e":Landroid/text/Layout$Ellipsizer;
    :cond_a7
    const-class v0, Landroid/text/Layout$Directions;

    const/4 v3, 0x2

    invoke-static {v0, v3}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedArray(Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/Layout$Directions;

    iput-object v0, v1, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    .line 725
    iget v0, v1, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedIntArray(I)[I

    move-result-object v0

    iput-object v0, v1, Landroid/text/StaticLayout;->mLines:[I

    .line 726
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMaxLines(Landroid/text/StaticLayout$Builder;)I

    move-result v0

    iput v0, v1, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    .line 728
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLeftIndents(Landroid/text/StaticLayout$Builder;)[I

    move-result-object v0

    iput-object v0, v1, Landroid/text/StaticLayout;->mLeftIndents:[I

    .line 729
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmRightIndents(Landroid/text/StaticLayout$Builder;)[I

    move-result-object v0

    iput-object v0, v1, Landroid/text/StaticLayout;->mRightIndents:[I

    .line 731
    const-string v0, "Constructing StaticLayout"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 733
    :try_start_d2
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmIncludePad(Landroid/text/StaticLayout$Builder;)Z

    move-result v0
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_e4

    move-object/from16 v3, p1

    move/from16 v4, p2

    :try_start_da
    invoke-virtual {v1, v3, v0, v4}, Landroid/text/StaticLayout;->generate(Landroid/text/StaticLayout$Builder;ZZ)V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_e2

    .line 735
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 736
    nop

    .line 737
    return-void

    .line 735
    :catchall_e2
    move-exception v0

    goto :goto_e9

    :catchall_e4
    move-exception v0

    move-object/from16 v3, p1

    move/from16 v4, p2

    :goto_e9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 736
    throw v0
.end method

.method synthetic constructor blacklist <init>(Landroid/text/StaticLayout$Builder;ZILandroid/text/StaticLayout-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/text/StaticLayout;-><init>(Landroid/text/StaticLayout$Builder;ZI)V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/text/StaticLayout-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/text/StaticLayout;-><init>()V

    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
    .registers 22
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "bufstart"    # I
    .param p3, "bufend"    # I
    .param p4, "paint"    # Landroid/text/TextPaint;
    .param p5, "outerwidth"    # I
    .param p6, "align"    # Landroid/text/Layout$Alignment;
    .param p7, "spacingmult"    # F
    .param p8, "spacingadd"    # F
    .param p9, "includepad"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 664
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v11}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZLandroid/text/TextUtils$TruncateAt;I)V

    .line 666
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZLandroid/text/TextUtils$TruncateAt;I)V
    .registers 26
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "bufstart"    # I
    .param p3, "bufend"    # I
    .param p4, "paint"    # Landroid/text/TextPaint;
    .param p5, "outerwidth"    # I
    .param p6, "align"    # Landroid/text/Layout$Alignment;
    .param p7, "spacingmult"    # F
    .param p8, "spacingadd"    # F
    .param p9, "includepad"    # Z
    .param p10, "ellipsize"    # Landroid/text/TextUtils$TruncateAt;
    .param p11, "ellipsizedWidth"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 678
    sget-object v7, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    const v13, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v0 .. v13}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZLandroid/text/TextUtils$TruncateAt;II)V

    .line 681
    return-void
.end method

.method public constructor greylist-max-p <init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZLandroid/text/TextUtils$TruncateAt;II)V
    .registers 16
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "bufstart"    # I
    .param p3, "bufend"    # I
    .param p4, "paint"    # Landroid/text/TextPaint;
    .param p5, "outerwidth"    # I
    .param p6, "align"    # Landroid/text/Layout$Alignment;
    .param p7, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p8, "spacingmult"    # F
    .param p9, "spacingadd"    # F
    .param p10, "includepad"    # Z
    .param p11, "ellipsize"    # Landroid/text/TextUtils$TruncateAt;
    .param p12, "ellipsizedWidth"    # I
    .param p13, "maxLines"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 695
    invoke-static {p1, p2, p3, p4, p5}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 696
    invoke-virtual {v0, p6}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 697
    invoke-virtual {v0, p7}, Landroid/text/StaticLayout$Builder;->setTextDirection(Landroid/text/TextDirectionHeuristic;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 698
    invoke-virtual {v0, p9, p8}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 699
    invoke-virtual {v0, p10}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 700
    invoke-virtual {v0, p11}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 701
    invoke-virtual {v0, p12}, Landroid/text/StaticLayout$Builder;->setEllipsizedWidth(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 702
    invoke-virtual {v0, p13}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 703
    if-eqz p11, :cond_24

    const/4 v1, 0x7

    goto :goto_25

    :cond_24
    const/4 v1, 0x5

    .line 695
    :goto_25
    invoke-direct {p0, v0, p10, v1}, Landroid/text/StaticLayout;-><init>(Landroid/text/StaticLayout$Builder;ZI)V

    .line 704
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
    .registers 18
    .param p1, "source"    # Ljava/lang/CharSequence;
    .param p2, "paint"    # Landroid/text/TextPaint;
    .param p3, "width"    # I
    .param p4, "align"    # Landroid/text/Layout$Alignment;
    .param p5, "spacingmult"    # F
    .param p6, "spacingadd"    # F
    .param p7, "includepad"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 651
    const/4 v2, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 653
    return-void
.end method

.method private blacklist calculateEllipsis(IILandroid/text/MeasuredParagraph;IFLandroid/text/TextUtils$TruncateAt;IFLandroid/text/TextPaint;Z)V
    .registers 29
    .param p1, "lineStart"    # I
    .param p2, "lineEnd"    # I
    .param p3, "measured"    # Landroid/text/MeasuredParagraph;
    .param p4, "widthStart"    # I
    .param p5, "avail"    # F
    .param p6, "where"    # Landroid/text/TextUtils$TruncateAt;
    .param p7, "line"    # I
    .param p8, "textWidth"    # F
    .param p9, "paint"    # Landroid/text/TextPaint;
    .param p10, "forceEllipsis"    # Z

    .line 1288
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p6

    move/from16 v3, p7

    invoke-direct {v0, v3}, Landroid/text/StaticLayout;->getTotalInsets(I)F

    move-result v4

    sub-float v4, p5, v4

    .line 1289
    .end local p5    # "avail":F
    .local v4, "avail":F
    cmpg-float v5, p8, v4

    const/4 v6, 0x5

    if-gtz v5, :cond_28

    if-nez p10, :cond_28

    .line 1291
    iget-object v5, v0, Landroid/text/StaticLayout;->mLines:[I

    iget v7, v0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v7, v3

    add-int/2addr v7, v6

    const/4 v6, 0x0

    aput v6, v5, v7

    .line 1292
    iget-object v5, v0, Landroid/text/StaticLayout;->mLines:[I

    iget v7, v0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v7, v3

    add-int/lit8 v7, v7, 0x6

    aput v6, v5, v7

    .line 1293
    return-void

    .line 1296
    :cond_28
    invoke-static/range {p6 .. p6}, Landroid/text/TextUtils;->getEllipsisString(Landroid/text/TextUtils$TruncateAt;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v7, p9

    invoke-virtual {v7, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    .line 1297
    .local v5, "ellipsisWidth":F
    const/4 v8, 0x0

    .line 1298
    .local v8, "ellipsisStart":I
    const/4 v9, 0x0

    .line 1299
    .local v9, "ellipsisCount":I
    sub-int v10, p2, p1

    .line 1302
    .local v10, "len":I
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    const/4 v12, 0x0

    const-string v13, "StaticLayout"

    const/4 v14, 0x1

    if-ne v2, v11, :cond_80

    .line 1303
    iget v11, v0, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-ne v11, v14, :cond_73

    .line 1304
    const/4 v11, 0x0

    .line 1307
    .local v11, "sum":F
    move v13, v10

    .local v13, "i":I
    :goto_44
    if-lez v13, :cond_6f

    .line 1308
    add-int/lit8 v15, v13, -0x1

    add-int v15, v15, p1

    sub-int v15, v15, p4

    invoke-virtual {v1, v15}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v15

    .line 1309
    .local v15, "w":F
    add-float v16, v15, v11

    add-float v16, v16, v5

    cmpl-float v16, v16, v4

    if-lez v16, :cond_6a

    .line 1310
    :goto_58
    if-ge v13, v10, :cond_6f

    add-int v16, v13, p1

    sub-int v14, v16, p4

    .line 1311
    invoke-virtual {v1, v14}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v14

    cmpl-float v14, v14, v12

    if-nez v14, :cond_6f

    .line 1312
    add-int/lit8 v13, v13, 0x1

    const/4 v14, 0x1

    goto :goto_58

    .line 1317
    :cond_6a
    add-float/2addr v11, v15

    .line 1307
    .end local v15    # "w":F
    add-int/lit8 v13, v13, -0x1

    const/4 v14, 0x1

    goto :goto_44

    .line 1320
    :cond_6f
    const/4 v8, 0x0

    .line 1321
    move v9, v13

    .line 1322
    .end local v11    # "sum":F
    .end local v13    # "i":I
    goto/16 :goto_11b

    .line 1323
    :cond_73
    invoke-static {v13, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v11

    if-eqz v11, :cond_11b

    .line 1324
    const-string v11, "Start Ellipsis only supported with one line"

    invoke-static {v13, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_11b

    .line 1327
    :cond_80
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq v2, v11, :cond_f6

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    if-eq v2, v11, :cond_f6

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END_SMALL:Landroid/text/TextUtils$TruncateAt;

    if-ne v2, v11, :cond_8e

    goto/16 :goto_f6

    .line 1350
    :cond_8e
    iget v11, v0, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    const/4 v14, 0x1

    if-ne v11, v14, :cond_e9

    .line 1351
    const/4 v11, 0x0

    .local v11, "lsum":F
    const/4 v13, 0x0

    .line 1352
    .local v13, "rsum":F
    const/4 v14, 0x0

    .local v14, "left":I
    move v15, v10

    .line 1354
    .local v15, "right":I
    sub-float v16, v4, v5

    const/high16 v17, 0x40000000    # 2.0f

    div-float v16, v16, v17

    .line 1355
    .local v16, "ravail":F
    nop

    :goto_9e
    if-lez v15, :cond_cc

    .line 1356
    add-int/lit8 v17, v15, -0x1

    add-int v17, v17, p1

    sub-int v6, v17, p4

    invoke-virtual {v1, v6}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v6

    .line 1358
    .local v6, "w":F
    add-float v17, v6, v13

    cmpl-float v17, v17, v16

    if-lez v17, :cond_c5

    .line 1359
    :goto_b0
    if-ge v15, v10, :cond_cc

    add-int v17, v15, p1

    sub-int v12, v17, p4

    .line 1360
    invoke-virtual {v1, v12}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v12

    const/16 v17, 0x0

    cmpl-float v12, v12, v17

    if-nez v12, :cond_cc

    .line 1362
    add-int/lit8 v15, v15, 0x1

    move/from16 v12, v17

    goto :goto_b0

    .line 1366
    :cond_c5
    move/from16 v17, v12

    add-float/2addr v13, v6

    .line 1355
    .end local v6    # "w":F
    add-int/lit8 v15, v15, -0x1

    const/4 v6, 0x5

    goto :goto_9e

    .line 1369
    :cond_cc
    sub-float v6, v4, v5

    sub-float/2addr v6, v13

    .line 1370
    .local v6, "lavail":F
    const/4 v12, 0x0

    .end local v14    # "left":I
    .local v12, "left":I
    :goto_d0
    if-ge v12, v15, :cond_e5

    .line 1371
    add-int v14, v12, p1

    sub-int v14, v14, p4

    invoke-virtual {v1, v14}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v14

    .line 1373
    .local v14, "w":F
    add-float v17, v14, v11

    cmpl-float v17, v17, v6

    if-lez v17, :cond_e1

    .line 1374
    goto :goto_e5

    .line 1377
    :cond_e1
    add-float/2addr v11, v14

    .line 1370
    .end local v14    # "w":F
    add-int/lit8 v12, v12, 0x1

    goto :goto_d0

    .line 1380
    :cond_e5
    :goto_e5
    move v8, v12

    .line 1381
    sub-int v9, v15, v12

    .line 1382
    .end local v6    # "lavail":F
    .end local v11    # "lsum":F
    .end local v12    # "left":I
    .end local v13    # "rsum":F
    .end local v15    # "right":I
    .end local v16    # "ravail":F
    goto :goto_11b

    .line 1383
    :cond_e9
    const/4 v6, 0x5

    invoke-static {v13, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v11

    if-eqz v11, :cond_11b

    .line 1384
    const-string v6, "Middle Ellipsis only supported with one line"

    invoke-static {v13, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11b

    .line 1329
    :cond_f6
    :goto_f6
    const/4 v6, 0x0

    .line 1332
    .local v6, "sum":F
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_f8
    if-ge v11, v10, :cond_10e

    .line 1333
    add-int v12, v11, p1

    sub-int v12, v12, p4

    invoke-virtual {v1, v12}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v12

    .line 1335
    .local v12, "w":F
    add-float v13, v12, v6

    add-float/2addr v13, v5

    cmpl-float v13, v13, v4

    if-lez v13, :cond_10a

    .line 1336
    goto :goto_10e

    .line 1339
    :cond_10a
    add-float/2addr v6, v12

    .line 1332
    .end local v12    # "w":F
    add-int/lit8 v11, v11, 0x1

    goto :goto_f8

    .line 1342
    :cond_10e
    :goto_10e
    move v8, v11

    .line 1343
    sub-int v9, v10, v11

    .line 1344
    if-eqz p10, :cond_11a

    if-nez v9, :cond_11a

    if-lez v10, :cond_11a

    .line 1345
    add-int/lit8 v8, v10, -0x1

    .line 1346
    const/4 v9, 0x1

    .line 1348
    .end local v6    # "sum":F
    .end local v11    # "i":I
    :cond_11a
    nop

    .line 1388
    :cond_11b
    :goto_11b
    const/4 v6, 0x1

    iput-boolean v6, v0, Landroid/text/StaticLayout;->mEllipsized:Z

    .line 1389
    iget-object v6, v0, Landroid/text/StaticLayout;->mLines:[I

    iget v11, v0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v11, v3

    const/4 v12, 0x5

    add-int/2addr v11, v12

    aput v8, v6, v11

    .line 1390
    iget-object v6, v0, Landroid/text/StaticLayout;->mLines:[I

    iget v11, v0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v11, v3

    add-int/lit8 v11, v11, 0x6

    aput v9, v6, v11

    .line 1391
    return-void
.end method

.method private static blacklist getBaseHyphenationFrequency(I)I
    .registers 2
    .param p0, "frequency"    # I

    .line 740
    packed-switch p0, :pswitch_data_a

    .line 749
    const/4 v0, 0x0

    return v0

    .line 743
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 746
    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_5
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private greylist-max-o getTotalInsets(I)F
    .registers 5
    .param p1, "line"    # I

    .line 1394
    const/4 v0, 0x0

    .line 1395
    .local v0, "totalIndent":I
    iget-object v1, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    if-eqz v1, :cond_12

    .line 1396
    iget-object v1, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    iget-object v2, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v0, v1, v2

    .line 1398
    :cond_12
    iget-object v1, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    if-eqz v1, :cond_24

    .line 1399
    iget-object v1, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    iget-object v2, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v1, v1, v2

    add-int/2addr v0, v1

    .line 1401
    :cond_24
    int-to-float v1, v0

    return v1
.end method

.method private blacklist out(Ljava/lang/CharSequence;IIIIIIIFF[Landroid/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZIZLandroid/text/MeasuredParagraph;IZZZ[CILandroid/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I
    .registers 58
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "above"    # I
    .param p5, "below"    # I
    .param p6, "top"    # I
    .param p7, "bottom"    # I
    .param p8, "v"    # I
    .param p9, "spacingmult"    # F
    .param p10, "spacingadd"    # F
    .param p11, "chooseHt"    # [Landroid/text/style/LineHeightSpan;
    .param p12, "chooseHtv"    # [I
    .param p13, "fm"    # Landroid/graphics/Paint$FontMetricsInt;
    .param p14, "hasTab"    # Z
    .param p15, "hyphenEdit"    # I
    .param p16, "needMultiply"    # Z
    .param p17, "measured"    # Landroid/text/MeasuredParagraph;
    .param p18, "bufEnd"    # I
    .param p19, "includePad"    # Z
    .param p20, "trackPad"    # Z
    .param p21, "addLastLineLineSpacing"    # Z
    .param p22, "chs"    # [C
    .param p23, "widthStart"    # I
    .param p24, "ellipsize"    # Landroid/text/TextUtils$TruncateAt;
    .param p25, "ellipsisWidth"    # F
    .param p26, "textWidth"    # F
    .param p27, "paint"    # Landroid/text/TextPaint;
    .param p28, "moreChars"    # Z

    .line 1128
    move-object/from16 v11, p0

    move/from16 v12, p2

    move/from16 v13, p3

    move-object/from16 v14, p11

    move-object/from16 v15, p13

    move/from16 v9, p18

    move/from16 v8, p23

    move-object/from16 v10, p24

    iget v7, v11, Landroid/text/StaticLayout;->mLineCount:I

    .line 1129
    .local v7, "j":I
    iget v0, v11, Landroid/text/StaticLayout;->mColumns:I

    mul-int v16, v7, v0

    .line 1130
    .local v16, "off":I
    iget v0, v11, Landroid/text/StaticLayout;->mColumns:I

    add-int v0, v16, v0

    const/4 v6, 0x1

    add-int/lit8 v5, v0, 0x1

    .line 1131
    .local v5, "want":I
    iget-object v0, v11, Landroid/text/StaticLayout;->mLines:[I

    .line 1132
    .local v0, "lines":[I
    invoke-virtual/range {p17 .. p17}, Landroid/text/MeasuredParagraph;->getParagraphDir()I

    move-result v17

    .line 1134
    .local v17, "dir":I
    array-length v1, v0

    const/4 v4, 0x0

    if-lt v5, v1, :cond_39

    .line 1135
    invoke-static {v5}, Lcom/android/internal/util/GrowingArrayUtils;->growSize(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedIntArray(I)[I

    move-result-object v1

    .line 1136
    .local v1, "grow":[I
    array-length v2, v0

    invoke-static {v0, v4, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1137
    iput-object v1, v11, Landroid/text/StaticLayout;->mLines:[I

    .line 1138
    move-object v0, v1

    move-object/from16 v18, v0

    goto :goto_3b

    .line 1134
    .end local v1    # "grow":[I
    :cond_39
    move-object/from16 v18, v0

    .line 1141
    .end local v0    # "lines":[I
    .local v18, "lines":[I
    :goto_3b
    iget-object v0, v11, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    array-length v0, v0

    if-lt v7, v0, :cond_56

    .line 1142
    const-class v0, Landroid/text/Layout$Directions;

    .line 1143
    invoke-static {v7}, Lcom/android/internal/util/GrowingArrayUtils;->growSize(I)I

    move-result v1

    .line 1142
    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedArray(Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/Layout$Directions;

    .line 1144
    .local v0, "grow":[Landroid/text/Layout$Directions;
    iget-object v1, v11, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    iget-object v2, v11, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    array-length v2, v2

    invoke-static {v1, v4, v0, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1145
    iput-object v0, v11, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    .line 1148
    .end local v0    # "grow":[Landroid/text/Layout$Directions;
    :cond_56
    if-eqz v14, :cond_d3

    .line 1149
    move/from16 v3, p4

    iput v3, v15, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1150
    move/from16 v2, p5

    iput v2, v15, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1151
    move/from16 v1, p6

    iput v1, v15, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1152
    move/from16 v0, p7

    iput v0, v15, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 1154
    const/16 v19, 0x0

    move/from16 v8, v19

    .local v8, "i":I
    :goto_6c
    array-length v4, v14

    if-ge v8, v4, :cond_bd

    .line 1155
    aget-object v4, v14, v8

    instance-of v4, v4, Landroid/text/style/LineHeightSpan$WithDensity;

    if-eqz v4, :cond_94

    .line 1156
    aget-object v4, v14, v8

    check-cast v4, Landroid/text/style/LineHeightSpan$WithDensity;

    aget v20, p12, v8

    .line 1157
    move-object v0, v4

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v12, 0x0

    move/from16 v4, v20

    move/from16 v19, v5

    .end local v5    # "want":I
    .local v19, "want":I
    move/from16 v5, p8

    move v12, v6

    move-object/from16 v6, p13

    move/from16 v21, v7

    .end local v7    # "j":I
    .local v21, "j":I
    move-object/from16 v7, p27

    invoke-interface/range {v0 .. v7}, Landroid/text/style/LineHeightSpan$WithDensity;->chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;)V

    goto :goto_aa

    .line 1159
    .end local v19    # "want":I
    .end local v21    # "j":I
    .restart local v5    # "want":I
    .restart local v7    # "j":I
    :cond_94
    move/from16 v19, v5

    move v12, v6

    move/from16 v21, v7

    .end local v5    # "want":I
    .end local v7    # "j":I
    .restart local v19    # "want":I
    .restart local v21    # "j":I
    aget-object v0, v14, v8

    aget v4, p12, v8

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v5, p8

    move-object/from16 v6, p13

    invoke-interface/range {v0 .. v6}, Landroid/text/style/LineHeightSpan;->chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V

    .line 1154
    :goto_aa
    add-int/lit8 v8, v8, 0x1

    move/from16 v3, p4

    move/from16 v2, p5

    move/from16 v1, p6

    move/from16 v0, p7

    move v6, v12

    move/from16 v5, v19

    move/from16 v7, v21

    const/4 v4, 0x0

    move/from16 v12, p2

    goto :goto_6c

    .end local v19    # "want":I
    .end local v21    # "j":I
    .restart local v5    # "want":I
    .restart local v7    # "j":I
    :cond_bd
    move/from16 v19, v5

    move v12, v6

    move/from16 v21, v7

    .line 1163
    .end local v5    # "want":I
    .end local v7    # "j":I
    .end local v8    # "i":I
    .restart local v19    # "want":I
    .restart local v21    # "j":I
    iget v0, v15, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1164
    .end local p4    # "above":I
    .local v0, "above":I
    iget v1, v15, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1165
    .end local p5    # "below":I
    .local v1, "below":I
    iget v2, v15, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1166
    .end local p6    # "top":I
    .local v2, "top":I
    iget v3, v15, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v22, v0

    move/from16 v23, v1

    move/from16 v24, v2

    move/from16 v25, v3

    .end local p7    # "bottom":I
    .local v3, "bottom":I
    goto :goto_e0

    .line 1148
    .end local v0    # "above":I
    .end local v1    # "below":I
    .end local v2    # "top":I
    .end local v3    # "bottom":I
    .end local v19    # "want":I
    .end local v21    # "j":I
    .restart local v5    # "want":I
    .restart local v7    # "j":I
    .restart local p4    # "above":I
    .restart local p5    # "below":I
    .restart local p6    # "top":I
    .restart local p7    # "bottom":I
    :cond_d3
    move/from16 v19, v5

    move v12, v6

    move/from16 v21, v7

    .end local v5    # "want":I
    .end local v7    # "j":I
    .restart local v19    # "want":I
    .restart local v21    # "j":I
    move/from16 v22, p4

    move/from16 v23, p5

    move/from16 v24, p6

    move/from16 v25, p7

    .line 1169
    .end local p4    # "above":I
    .end local p5    # "below":I
    .end local p6    # "top":I
    .end local p7    # "bottom":I
    .local v22, "above":I
    .local v23, "below":I
    .local v24, "top":I
    .local v25, "bottom":I
    :goto_e0
    if-nez v21, :cond_e4

    move v6, v12

    goto :goto_e5

    :cond_e4
    const/4 v6, 0x0

    :goto_e5
    move/from16 v26, v6

    .line 1170
    .local v26, "firstLine":Z
    add-int/lit8 v7, v21, 0x1

    iget v0, v11, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-ne v7, v0, :cond_ef

    move v6, v12

    goto :goto_f0

    :cond_ef
    const/4 v6, 0x0

    :goto_f0
    move/from16 v27, v6

    .line 1172
    .local v27, "currentLineIsTheLastVisibleOne":Z
    if-eqz v10, :cond_158

    .line 1175
    if-eqz p28, :cond_ff

    iget v0, v11, Landroid/text/StaticLayout;->mLineCount:I

    add-int/2addr v0, v12

    iget v1, v11, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-ne v0, v1, :cond_ff

    move v0, v12

    goto :goto_100

    :cond_ff
    const/4 v0, 0x0

    :goto_100
    move-object v8, v10

    move v10, v0

    .line 1177
    .local v10, "forceEllipsis":Z
    iget v0, v11, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-ne v0, v12, :cond_108

    if-nez p28, :cond_10c

    :cond_108
    if-eqz v26, :cond_110

    if-nez p28, :cond_110

    :cond_10c
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    if-ne v8, v0, :cond_11a

    :cond_110
    if-nez v26, :cond_11c

    if-nez v27, :cond_116

    if-nez p28, :cond_11c

    :cond_116
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne v8, v0, :cond_11c

    :cond_11a
    move v6, v12

    goto :goto_11d

    :cond_11c
    const/4 v6, 0x0

    :goto_11d
    move/from16 v28, v6

    .line 1182
    .local v28, "doEllipsis":Z
    if-eqz v28, :cond_13e

    .line 1183
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p17

    move/from16 v4, p23

    move/from16 v5, p25

    move-object/from16 v6, p24

    move/from16 v7, v21

    move/from16 v12, p23

    move-object v14, v8

    move/from16 v8, p26

    move v15, v9

    move-object/from16 v9, p27

    invoke-direct/range {v0 .. v10}, Landroid/text/StaticLayout;->calculateEllipsis(IILandroid/text/MeasuredParagraph;IFLandroid/text/TextUtils$TruncateAt;IFLandroid/text/TextPaint;Z)V

    const/4 v2, 0x0

    goto :goto_15d

    .line 1187
    :cond_13e
    move/from16 v12, p23

    move-object v14, v8

    move v15, v9

    iget-object v0, v11, Landroid/text/StaticLayout;->mLines:[I

    iget v1, v11, Landroid/text/StaticLayout;->mColumns:I

    mul-int v1, v1, v21

    add-int/lit8 v1, v1, 0x5

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 1188
    iget-object v0, v11, Landroid/text/StaticLayout;->mLines:[I

    iget v1, v11, Landroid/text/StaticLayout;->mColumns:I

    mul-int v1, v1, v21

    add-int/lit8 v1, v1, 0x6

    aput v2, v0, v1

    goto :goto_15d

    .line 1172
    .end local v10    # "forceEllipsis":Z
    .end local v28    # "doEllipsis":Z
    :cond_158
    move/from16 v12, p23

    move v15, v9

    move-object v14, v10

    const/4 v2, 0x0

    .line 1193
    :goto_15d
    iget-boolean v0, v11, Landroid/text/StaticLayout;->mEllipsized:Z

    if-eqz v0, :cond_168

    .line 1194
    const/4 v0, 0x1

    move-object/from16 v1, p1

    move v3, v2

    move/from16 v2, p2

    .local v0, "lastLine":Z
    goto :goto_194

    .line 1196
    .end local v0    # "lastLine":Z
    :cond_168
    if-eq v12, v15, :cond_17a

    if-lez v15, :cond_17a

    add-int/lit8 v0, v15, -0x1

    .line 1197
    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v3, 0xa

    if-ne v0, v3, :cond_17c

    const/4 v6, 0x1

    goto :goto_17d

    .line 1196
    :cond_17a
    move-object/from16 v1, p1

    .line 1197
    :cond_17c
    move v6, v2

    :goto_17d
    move v0, v6

    .line 1198
    .local v0, "lastCharIsNewLine":Z
    if-ne v13, v15, :cond_188

    if-nez v0, :cond_188

    .line 1199
    const/4 v3, 0x1

    move v0, v3

    move v3, v2

    move/from16 v2, p2

    .local v3, "lastLine":Z
    goto :goto_194

    .line 1200
    .end local v3    # "lastLine":Z
    :cond_188
    move v3, v2

    move/from16 v2, p2

    if-ne v2, v15, :cond_192

    if-eqz v0, :cond_192

    .line 1201
    const/4 v4, 0x1

    move v0, v4

    .local v4, "lastLine":Z
    goto :goto_194

    .line 1203
    .end local v4    # "lastLine":Z
    :cond_192
    const/4 v4, 0x0

    move v0, v4

    .line 1207
    .local v0, "lastLine":Z
    :goto_194
    if-eqz v26, :cond_1a0

    .line 1208
    if-eqz p20, :cond_19c

    .line 1209
    sub-int v4, v24, v22

    iput v4, v11, Landroid/text/StaticLayout;->mTopPadding:I

    .line 1212
    :cond_19c
    if-eqz p19, :cond_1a0

    .line 1213
    move/from16 v22, v24

    .line 1219
    :cond_1a0
    if-eqz v0, :cond_1ac

    .line 1220
    if-eqz p20, :cond_1a8

    .line 1221
    sub-int v4, v25, v23

    iput v4, v11, Landroid/text/StaticLayout;->mBottomPadding:I

    .line 1224
    :cond_1a8
    if-eqz p19, :cond_1ac

    .line 1225
    move/from16 v23, v25

    .line 1229
    :cond_1ac
    if-eqz p16, :cond_1cd

    if-nez p21, :cond_1b2

    if-nez v0, :cond_1cd

    .line 1230
    :cond_1b2
    sub-int v4, v23, v22

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v5, p9, v5

    mul-float/2addr v4, v5

    add-float v4, v4, p10

    float-to-double v4, v4

    .line 1231
    .local v4, "ex":D
    const-wide/16 v6, 0x0

    cmpl-double v6, v4, v6

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    if-ltz v6, :cond_1c8

    .line 1232
    add-double/2addr v7, v4

    double-to-int v6, v7

    .local v6, "extra":I
    goto :goto_1cc

    .line 1234
    .end local v6    # "extra":I
    :cond_1c8
    neg-double v9, v4

    add-double/2addr v9, v7

    double-to-int v6, v9

    neg-int v6, v6

    .line 1236
    .end local v4    # "ex":D
    .restart local v6    # "extra":I
    :goto_1cc
    goto :goto_1ce

    .line 1237
    .end local v6    # "extra":I
    :cond_1cd
    const/4 v6, 0x0

    .line 1240
    .restart local v6    # "extra":I
    :goto_1ce
    add-int/lit8 v4, v16, 0x0

    aput v2, v18, v4

    .line 1241
    add-int/lit8 v4, v16, 0x1

    aput p8, v18, v4

    .line 1242
    add-int/lit8 v4, v16, 0x2

    add-int v5, v23, v6

    aput v5, v18, v4

    .line 1243
    add-int/lit8 v4, v16, 0x3

    aput v6, v18, v4

    .line 1247
    iget-boolean v4, v11, Landroid/text/StaticLayout;->mEllipsized:Z

    if-nez v4, :cond_1f3

    if-eqz v27, :cond_1f3

    .line 1249
    if-eqz p19, :cond_1eb

    move/from16 v4, v25

    goto :goto_1ed

    :cond_1eb
    move/from16 v4, v23

    .line 1251
    .local v4, "maxLineBelow":I
    :goto_1ed
    sub-int v5, v4, v22

    add-int v5, p8, v5

    iput v5, v11, Landroid/text/StaticLayout;->mMaxLineHeight:I

    .line 1254
    .end local v4    # "maxLineBelow":I
    :cond_1f3
    sub-int v4, v23, v22

    add-int/2addr v4, v6

    add-int v4, p8, v4

    .line 1255
    .end local p8    # "v":I
    .local v4, "v":I
    iget v5, v11, Landroid/text/StaticLayout;->mColumns:I

    add-int v5, v16, v5

    add-int/2addr v5, v3

    aput v13, v18, v5

    .line 1256
    iget v5, v11, Landroid/text/StaticLayout;->mColumns:I

    add-int v5, v16, v5

    const/4 v7, 0x1

    add-int/2addr v5, v7

    aput v4, v18, v5

    .line 1260
    add-int/lit8 v5, v16, 0x0

    aget v7, v18, v5

    if-eqz p14, :cond_210

    const/high16 v8, 0x20000000

    goto :goto_211

    :cond_210
    move v8, v3

    :goto_211
    or-int/2addr v7, v8

    aput v7, v18, v5

    .line 1261
    iget-boolean v5, v11, Landroid/text/StaticLayout;->mEllipsized:Z

    if-eqz v5, :cond_243

    .line 1262
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    if-ne v14, v5, :cond_229

    .line 1263
    add-int/lit8 v5, v16, 0x4

    .line 1264
    invoke-static/range {p15 .. p15}, Landroid/text/StaticLayout;->unpackEndHyphenEdit(I)I

    move-result v7

    .line 1263
    invoke-static {v3, v7}, Landroid/text/StaticLayout;->packHyphenEdit(II)I

    move-result v3

    aput v3, v18, v5

    goto :goto_247

    .line 1265
    :cond_229
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne v14, v5, :cond_23a

    .line 1266
    add-int/lit8 v5, v16, 0x4

    invoke-static/range {p15 .. p15}, Landroid/text/StaticLayout;->unpackStartHyphenEdit(I)I

    move-result v7

    invoke-static {v7, v3}, Landroid/text/StaticLayout;->packHyphenEdit(II)I

    move-result v3

    aput v3, v18, v5

    goto :goto_247

    .line 1269
    :cond_23a
    add-int/lit8 v5, v16, 0x4

    invoke-static {v3, v3}, Landroid/text/StaticLayout;->packHyphenEdit(II)I

    move-result v3

    aput v3, v18, v5

    goto :goto_247

    .line 1273
    :cond_243
    add-int/lit8 v3, v16, 0x4

    aput p15, v18, v3

    .line 1276
    :goto_247
    add-int/lit8 v3, v16, 0x0

    aget v5, v18, v3

    shl-int/lit8 v7, v17, 0x1e

    or-int/2addr v5, v7

    aput v5, v18, v3

    .line 1277
    iget-object v3, v11, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    sub-int v5, v2, v12

    sub-int v7, v13, v12

    move-object/from16 v8, p17

    invoke-virtual {v8, v5, v7}, Landroid/text/MeasuredParagraph;->getDirections(II)Landroid/text/Layout$Directions;

    move-result-object v5

    aput-object v5, v3, v21

    .line 1279
    iget v3, v11, Landroid/text/StaticLayout;->mLineCount:I

    const/4 v5, 0x1

    add-int/2addr v3, v5

    iput v3, v11, Landroid/text/StaticLayout;->mLineCount:I

    .line 1280
    return v4
.end method

.method static blacklist packHyphenEdit(II)I
    .registers 3
    .param p0, "start"    # I
    .param p1, "end"    # I

    .line 1488
    shl-int/lit8 v0, p0, 0x3

    or-int/2addr v0, p1

    return v0
.end method

.method static blacklist unpackEndHyphenEdit(I)I
    .registers 2
    .param p0, "packedHyphenEdit"    # I

    .line 1496
    and-int/lit8 v0, p0, 0x7

    return v0
.end method

.method static blacklist unpackStartHyphenEdit(I)I
    .registers 2
    .param p0, "packedHyphenEdit"    # I

    .line 1492
    and-int/lit8 v0, p0, 0x18

    shr-int/lit8 v0, v0, 0x3

    return v0
.end method


# virtual methods
.method public whitelist computeDrawingBoundingBox()Landroid/graphics/RectF;
    .registers 2

    .line 1577
    iget-object v0, p0, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    if-nez v0, :cond_a

    .line 1578
    invoke-super {p0}, Landroid/text/Layout;->computeDrawingBoundingBox()Landroid/graphics/RectF;

    move-result-object v0

    iput-object v0, p0, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    .line 1580
    :cond_a
    iget-object v0, p0, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    return-object v0
.end method

.method greylist-max-o generate(Landroid/text/StaticLayout$Builder;ZZ)V
    .registers 96
    .param p1, "b"    # Landroid/text/StaticLayout$Builder;
    .param p2, "includepad"    # Z
    .param p3, "trackpad"    # Z

    .line 754
    move-object/from16 v13, p0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmText(Landroid/text/StaticLayout$Builder;)Ljava/lang/CharSequence;

    move-result-object v12

    .line 755
    .local v12, "source":Ljava/lang/CharSequence;
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmStart(Landroid/text/StaticLayout$Builder;)I

    move-result v11

    .line 756
    .local v11, "bufStart":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEnd(Landroid/text/StaticLayout$Builder;)I

    move-result v10

    .line 757
    .local v10, "bufEnd":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmPaint(Landroid/text/StaticLayout$Builder;)Landroid/text/TextPaint;

    move-result-object v9

    .line 758
    .local v9, "paint":Landroid/text/TextPaint;
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmWidth(Landroid/text/StaticLayout$Builder;)I

    move-result v46

    .line 759
    .local v46, "outerWidth":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmTextDir(Landroid/text/StaticLayout$Builder;)Landroid/text/TextDirectionHeuristic;

    move-result-object v8

    .line 760
    .local v8, "textDir":Landroid/text/TextDirectionHeuristic;
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmSpacingMult(Landroid/text/StaticLayout$Builder;)F

    move-result v47

    .line 761
    .local v47, "spacingmult":F
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmSpacingAdd(Landroid/text/StaticLayout$Builder;)F

    move-result v48

    .line 762
    .local v48, "spacingadd":F
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsizedWidth(Landroid/text/StaticLayout$Builder;)I

    move-result v0

    int-to-float v15, v0

    .line 763
    .local v15, "ellipsizedWidth":F
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmEllipsize(Landroid/text/StaticLayout$Builder;)Landroid/text/TextUtils$TruncateAt;

    move-result-object v14

    .line 764
    .local v14, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmAddLastLineLineSpacing(Landroid/text/StaticLayout$Builder;)Z

    move-result v49

    .line 766
    .local v49, "addLastLineSpacing":Z
    const/16 v17, 0x0

    .line 767
    .local v17, "lineBreakCapacity":I
    const/16 v18, 0x0

    .line 768
    .local v18, "breaks":[I
    const/16 v19, 0x0

    .line 769
    .local v19, "lineWidths":[F
    const/16 v20, 0x0

    .line 770
    .local v20, "ascents":[F
    const/16 v21, 0x0

    .line 771
    .local v21, "descents":[F
    const/16 v22, 0x0

    .line 772
    .local v22, "hasTabs":[Z
    const/16 v23, 0x0

    .line 774
    .local v23, "hyphenEdits":[I
    const/4 v7, 0x0

    iput v7, v13, Landroid/text/StaticLayout;->mLineCount:I

    .line 775
    iput-boolean v7, v13, Landroid/text/StaticLayout;->mEllipsized:Z

    .line 776
    iget v0, v13, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    const/4 v6, 0x1

    if-ge v0, v6, :cond_49

    move v0, v7

    goto :goto_4a

    :cond_49
    const/4 v0, -0x1

    :goto_4a
    iput v0, v13, Landroid/text/StaticLayout;->mMaxLineHeight:I

    .line 777
    const/4 v5, 0x0

    iput-object v5, v13, Landroid/text/StaticLayout;->mDrawingBounds:Landroid/graphics/RectF;

    .line 778
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmFallbackLineSpacing(Landroid/text/StaticLayout$Builder;)Z

    move-result v50

    .line 780
    .local v50, "isFallbackLineSpacing":Z
    const/16 v24, 0x0

    .line 781
    .local v24, "v":I
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v47, v0

    if-nez v0, :cond_64

    const/4 v0, 0x0

    cmpl-float v0, v48, v0

    if-eqz v0, :cond_61

    goto :goto_64

    :cond_61
    move/from16 v16, v7

    goto :goto_66

    :cond_64
    :goto_64
    move/from16 v16, v6

    .line 783
    .local v16, "needMultiply":Z
    :goto_66
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmFontMetricsInt(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v4

    .line 784
    .local v4, "fm":Landroid/graphics/Paint$FontMetricsInt;
    const/16 v25, 0x0

    .line 787
    .local v25, "chooseHtv":[I
    iget-object v0, v13, Landroid/text/StaticLayout;->mLeftIndents:[I

    if-nez v0, :cond_78

    iget-object v0, v13, Landroid/text/StaticLayout;->mRightIndents:[I

    if-eqz v0, :cond_75

    goto :goto_78

    .line 799
    :cond_75
    const/4 v0, 0x0

    move-object v7, v0

    .local v0, "indents":[I
    goto :goto_b1

    .line 788
    .end local v0    # "indents":[I
    :cond_78
    :goto_78
    iget-object v0, v13, Landroid/text/StaticLayout;->mLeftIndents:[I

    if-nez v0, :cond_7e

    move v0, v7

    goto :goto_81

    :cond_7e
    iget-object v0, v13, Landroid/text/StaticLayout;->mLeftIndents:[I

    array-length v0, v0

    .line 789
    .local v0, "leftLen":I
    :goto_81
    iget-object v1, v13, Landroid/text/StaticLayout;->mRightIndents:[I

    if-nez v1, :cond_87

    move v1, v7

    goto :goto_8a

    :cond_87
    iget-object v1, v13, Landroid/text/StaticLayout;->mRightIndents:[I

    array-length v1, v1

    .line 790
    .local v1, "rightLen":I
    :goto_8a
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 791
    .local v2, "indentsLen":I
    new-array v3, v2, [I

    .line 792
    .local v3, "indents":[I
    const/16 v26, 0x0

    move/from16 v5, v26

    .local v5, "i":I
    :goto_94
    if-ge v5, v0, :cond_a0

    .line 793
    iget-object v6, v13, Landroid/text/StaticLayout;->mLeftIndents:[I

    aget v6, v6, v5

    aput v6, v3, v5

    .line 792
    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x1

    goto :goto_94

    .line 795
    .end local v5    # "i":I
    :cond_a0
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_a1
    if-ge v5, v1, :cond_b0

    .line 796
    aget v6, v3, v5

    iget-object v7, v13, Landroid/text/StaticLayout;->mRightIndents:[I

    aget v7, v7, v5

    add-int/2addr v6, v7

    aput v6, v3, v5

    .line 795
    add-int/lit8 v5, v5, 0x1

    const/4 v7, 0x0

    goto :goto_a1

    .line 798
    .end local v0    # "leftLen":I
    .end local v1    # "rightLen":I
    .end local v2    # "indentsLen":I
    .end local v5    # "i":I
    :cond_b0
    move-object v7, v3

    .line 806
    .end local v3    # "indents":[I
    .local v7, "indents":[I
    :goto_b1
    invoke-static {}, Landroid/text/ClientFlags;->fixLineHeightForLocale()Z

    move-result v0

    if-eqz v0, :cond_f9

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    if-eqz v0, :cond_f9

    .line 807
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 808
    .local v0, "defaultTop":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 809
    .local v1, "defaultAscent":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 810
    .local v2, "defaultDescent":I
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmMinimumFontMetrics(Landroid/text/StaticLayout$Builder;)Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->bottom:F

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v3, v5

    .line 814
    .local v3, "defaultBottom":I
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 815
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v6, v0

    move v5, v1

    move/from16 v91, v3

    move v3, v2

    move/from16 v2, v91

    goto :goto_104

    .line 817
    .end local v0    # "defaultTop":I
    .end local v1    # "defaultAscent":I
    .end local v2    # "defaultDescent":I
    .end local v3    # "defaultBottom":I
    :cond_f9
    const/4 v0, 0x0

    .line 818
    .restart local v0    # "defaultTop":I
    const/4 v1, 0x0

    .line 819
    .restart local v1    # "defaultAscent":I
    const/4 v2, 0x0

    .line 820
    .restart local v2    # "defaultDescent":I
    const/4 v3, 0x0

    move v6, v0

    move v5, v1

    move/from16 v91, v3

    move v3, v2

    move/from16 v2, v91

    .line 823
    .end local v0    # "defaultTop":I
    .end local v1    # "defaultAscent":I
    .local v2, "defaultBottom":I
    .local v3, "defaultDescent":I
    .local v5, "defaultAscent":I
    .local v6, "defaultTop":I
    :goto_104
    new-instance v0, Landroid/graphics/text/LineBreaker$Builder;

    invoke-direct {v0}, Landroid/graphics/text/LineBreaker$Builder;-><init>()V

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmBreakStrategy(Landroid/text/StaticLayout$Builder;)I

    move-result v1

    .line 824
    invoke-virtual {v0, v1}, Landroid/graphics/text/LineBreaker$Builder;->setBreakStrategy(I)Landroid/graphics/text/LineBreaker$Builder;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmHyphenationFrequency(Landroid/text/StaticLayout$Builder;)I

    move-result v1

    .line 825
    invoke-static {v1}, Landroid/text/StaticLayout;->getBaseHyphenationFrequency(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/text/LineBreaker$Builder;->setHyphenationFrequency(I)Landroid/graphics/text/LineBreaker$Builder;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmJustificationMode(Landroid/text/StaticLayout$Builder;)I

    move-result v1

    .line 827
    invoke-virtual {v0, v1}, Landroid/graphics/text/LineBreaker$Builder;->setJustificationMode(I)Landroid/graphics/text/LineBreaker$Builder;

    move-result-object v0

    .line 828
    invoke-virtual {v0, v7}, Landroid/graphics/text/LineBreaker$Builder;->setIndents([I)Landroid/graphics/text/LineBreaker$Builder;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmUseBoundsForWidth(Landroid/text/StaticLayout$Builder;)Z

    move-result v1

    .line 829
    invoke-virtual {v0, v1}, Landroid/graphics/text/LineBreaker$Builder;->setUseBoundsForWidth(Z)Landroid/graphics/text/LineBreaker$Builder;

    move-result-object v0

    .line 830
    invoke-virtual {v0}, Landroid/graphics/text/LineBreaker$Builder;->build()Landroid/graphics/text/LineBreaker;

    move-result-object v1

    .line 832
    .local v1, "lineBreaker":Landroid/graphics/text/LineBreaker;
    new-instance v0, Landroid/graphics/text/LineBreaker$ParagraphConstraints;

    invoke-direct {v0}, Landroid/graphics/text/LineBreaker$ParagraphConstraints;-><init>()V

    .line 835
    .local v0, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    const/16 v29, 0x0

    .line 836
    .local v29, "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    move-object/from16 v30, v0

    .end local v0    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v30, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    instance-of v0, v12, Landroid/text/Spanned;

    if-eqz v0, :cond_146

    move-object v0, v12

    check-cast v0, Landroid/text/Spanned;

    goto :goto_147

    :cond_146
    const/4 v0, 0x0

    .line 837
    .local v0, "spanned":Landroid/text/Spanned;
    :goto_147
    move-object/from16 v31, v0

    .end local v0    # "spanned":Landroid/text/Spanned;
    .local v31, "spanned":Landroid/text/Spanned;
    instance-of v0, v12, Landroid/text/PrecomputedText;

    if-eqz v0, :cond_1c3

    .line 838
    move-object v0, v12

    check-cast v0, Landroid/text/PrecomputedText;

    .line 839
    .local v0, "precomputed":Landroid/text/PrecomputedText;
    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmBreakStrategy(Landroid/text/StaticLayout$Builder;)I

    move-result v32

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmHyphenationFrequency(Landroid/text/StaticLayout$Builder;)I

    move-result v33

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLineBreakConfig(Landroid/text/StaticLayout$Builder;)Landroid/graphics/text/LineBreakConfig;

    move-result-object v34

    .line 840
    move/from16 v35, v15

    move-object/from16 v15, v30

    move-object/from16 v30, v14

    move-object/from16 v14, v31

    move-object/from16 v31, v0

    .end local v0    # "precomputed":Landroid/text/PrecomputedText;
    .local v14, "spanned":Landroid/text/Spanned;
    .local v15, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v30, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v31, "precomputed":Landroid/text/PrecomputedText;
    .local v35, "ellipsizedWidth":F
    move-object/from16 v51, v1

    .end local v1    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .local v51, "lineBreaker":Landroid/graphics/text/LineBreaker;
    move v1, v11

    move/from16 v52, v2

    .end local v2    # "defaultBottom":I
    .local v52, "defaultBottom":I
    move v2, v10

    move/from16 v53, v3

    .end local v3    # "defaultDescent":I
    .local v53, "defaultDescent":I
    move-object v3, v8

    move-object/from16 v54, v4

    .end local v4    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v54, "fm":Landroid/graphics/Paint$FontMetricsInt;
    move-object v4, v9

    move/from16 v55, v5

    .end local v5    # "defaultAscent":I
    .local v55, "defaultAscent":I
    move/from16 v5, v32

    move/from16 v56, v6

    move-object/from16 v26, v15

    const/4 v15, 0x1

    .end local v6    # "defaultTop":I
    .end local v15    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v26, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v56, "defaultTop":I
    move/from16 v6, v33

    move-object/from16 v58, v7

    .end local v7    # "indents":[I
    .local v58, "indents":[I
    move-object/from16 v7, v34

    invoke-virtual/range {v0 .. v7}, Landroid/text/PrecomputedText;->checkResultUsable(IILandroid/text/TextDirectionHeuristic;Landroid/text/TextPaint;IILandroid/graphics/text/LineBreakConfig;)I

    move-result v0

    .line 842
    .local v0, "checkResult":I
    packed-switch v0, :pswitch_data_806

    move-object/from16 v2, v31

    .end local v31    # "precomputed":Landroid/text/PrecomputedText;
    .local v2, "precomputed":Landroid/text/PrecomputedText;
    goto :goto_1da

    .line 858
    .end local v2    # "precomputed":Landroid/text/PrecomputedText;
    .restart local v31    # "precomputed":Landroid/text/PrecomputedText;
    :pswitch_18b
    invoke-virtual/range {v31 .. v31}, Landroid/text/PrecomputedText;->getParagraphInfo()[Landroid/text/PrecomputedText$ParagraphInfo;

    move-result-object v29

    goto :goto_1da

    .line 846
    :pswitch_190
    new-instance v1, Landroid/text/PrecomputedText$Params$Builder;

    invoke-direct {v1, v9}, Landroid/text/PrecomputedText$Params$Builder;-><init>(Landroid/text/TextPaint;)V

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmBreakStrategy(Landroid/text/StaticLayout$Builder;)I

    move-result v2

    .line 848
    invoke-virtual {v1, v2}, Landroid/text/PrecomputedText$Params$Builder;->setBreakStrategy(I)Landroid/text/PrecomputedText$Params$Builder;

    move-result-object v1

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmHyphenationFrequency(Landroid/text/StaticLayout$Builder;)I

    move-result v2

    .line 849
    invoke-virtual {v1, v2}, Landroid/text/PrecomputedText$Params$Builder;->setHyphenationFrequency(I)Landroid/text/PrecomputedText$Params$Builder;

    move-result-object v1

    .line 850
    invoke-virtual {v1, v8}, Landroid/text/PrecomputedText$Params$Builder;->setTextDirection(Landroid/text/TextDirectionHeuristic;)Landroid/text/PrecomputedText$Params$Builder;

    move-result-object v1

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLineBreakConfig(Landroid/text/StaticLayout$Builder;)Landroid/graphics/text/LineBreakConfig;

    move-result-object v2

    .line 851
    invoke-virtual {v1, v2}, Landroid/text/PrecomputedText$Params$Builder;->setLineBreakConfig(Landroid/graphics/text/LineBreakConfig;)Landroid/text/PrecomputedText$Params$Builder;

    move-result-object v1

    .line 852
    invoke-virtual {v1}, Landroid/text/PrecomputedText$Params$Builder;->build()Landroid/text/PrecomputedText$Params;

    move-result-object v1

    .line 853
    .local v1, "newParams":Landroid/text/PrecomputedText$Params;
    move-object/from16 v2, v31

    .end local v31    # "precomputed":Landroid/text/PrecomputedText;
    .restart local v2    # "precomputed":Landroid/text/PrecomputedText;
    invoke-static {v2, v1}, Landroid/text/PrecomputedText;->create(Ljava/lang/CharSequence;Landroid/text/PrecomputedText$Params;)Landroid/text/PrecomputedText;

    move-result-object v2

    .line 854
    invoke-virtual {v2}, Landroid/text/PrecomputedText;->getParagraphInfo()[Landroid/text/PrecomputedText$ParagraphInfo;

    move-result-object v29

    .line 855
    goto :goto_1da

    .line 844
    .end local v1    # "newParams":Landroid/text/PrecomputedText$Params;
    .end local v2    # "precomputed":Landroid/text/PrecomputedText;
    .restart local v31    # "precomputed":Landroid/text/PrecomputedText;
    :pswitch_1c0
    move-object/from16 v2, v31

    .end local v31    # "precomputed":Landroid/text/PrecomputedText;
    .restart local v2    # "precomputed":Landroid/text/PrecomputedText;
    goto :goto_1da

    .line 837
    .end local v0    # "checkResult":I
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v35    # "ellipsizedWidth":F
    .end local v51    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .end local v58    # "indents":[I
    .local v1, "lineBreaker":Landroid/graphics/text/LineBreaker;
    .local v2, "defaultBottom":I
    .restart local v3    # "defaultDescent":I
    .restart local v4    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v5    # "defaultAscent":I
    .restart local v6    # "defaultTop":I
    .restart local v7    # "indents":[I
    .local v14, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v15, "ellipsizedWidth":F
    .local v30, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v31, "spanned":Landroid/text/Spanned;
    :cond_1c3
    move-object/from16 v51, v1

    move/from16 v52, v2

    move/from16 v53, v3

    move-object/from16 v54, v4

    move/from16 v55, v5

    move/from16 v56, v6

    move-object/from16 v58, v7

    move/from16 v35, v15

    move-object/from16 v26, v30

    const/4 v15, 0x1

    move-object/from16 v30, v14

    move-object/from16 v14, v31

    .line 863
    .end local v1    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v2    # "defaultBottom":I
    .end local v3    # "defaultDescent":I
    .end local v4    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v5    # "defaultAscent":I
    .end local v6    # "defaultTop":I
    .end local v7    # "indents":[I
    .end local v15    # "ellipsizedWidth":F
    .end local v31    # "spanned":Landroid/text/Spanned;
    .local v14, "spanned":Landroid/text/Spanned;
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v30, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v35    # "ellipsizedWidth":F
    .restart local v51    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .restart local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    .restart local v58    # "indents":[I
    :goto_1da
    if-nez v29, :cond_200

    .line 864
    new-instance v6, Landroid/text/PrecomputedText$Params;

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmLineBreakConfig(Landroid/text/StaticLayout$Builder;)Landroid/graphics/text/LineBreakConfig;

    move-result-object v2

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmBreakStrategy(Landroid/text/StaticLayout$Builder;)I

    move-result v4

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmHyphenationFrequency(Landroid/text/StaticLayout$Builder;)I

    move-result v5

    move-object v0, v6

    move-object v1, v9

    move-object v3, v8

    invoke-direct/range {v0 .. v5}, Landroid/text/PrecomputedText$Params;-><init>(Landroid/text/TextPaint;Landroid/graphics/text/LineBreakConfig;Landroid/text/TextDirectionHeuristic;II)V

    move-object v1, v6

    .line 866
    .local v1, "param":Landroid/text/PrecomputedText$Params;
    const/4 v4, 0x0

    invoke-static/range {p1 .. p1}, Landroid/text/StaticLayout$Builder;->-$$Nest$fgetmCalculateBounds(Landroid/text/StaticLayout$Builder;)Z

    move-result v5

    move-object v0, v12

    move v2, v11

    move v3, v10

    invoke-static/range {v0 .. v5}, Landroid/text/PrecomputedText;->createMeasuredParagraphs(Ljava/lang/CharSequence;Landroid/text/PrecomputedText$Params;IIZZ)[Landroid/text/PrecomputedText$ParagraphInfo;

    move-result-object v29

    move-object/from16 v7, v29

    goto :goto_202

    .line 863
    .end local v1    # "param":Landroid/text/PrecomputedText$Params;
    :cond_200
    move-object/from16 v7, v29

    .line 870
    .end local v29    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .local v7, "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    :goto_202
    const/4 v0, 0x0

    move v6, v0

    move/from16 v0, v17

    move-object/from16 v1, v25

    .end local v17    # "lineBreakCapacity":I
    .end local v25    # "chooseHtv":[I
    .local v0, "lineBreakCapacity":I
    .local v1, "chooseHtv":[I
    .local v6, "paraIndex":I
    :goto_208
    array-length v2, v7

    if-ge v6, v2, :cond_73d

    .line 871
    if-nez v6, :cond_20f

    .line 872
    move v2, v11

    goto :goto_215

    :cond_20f
    add-int/lit8 v2, v6, -0x1

    aget-object v2, v7, v2

    iget v2, v2, Landroid/text/PrecomputedText$ParagraphInfo;->paragraphEnd:I

    :goto_215
    move v5, v2

    .line 873
    .local v5, "paraStart":I
    aget-object v2, v7, v6

    iget v4, v2, Landroid/text/PrecomputedText$ParagraphInfo;->paragraphEnd:I

    .line 875
    .local v4, "paraEnd":I
    const/4 v2, 0x1

    .line 876
    .local v2, "firstWidthLineCount":I
    move/from16 v3, v46

    .line 877
    .local v3, "firstWidth":I
    move/from16 v17, v46

    .line 879
    .local v17, "restWidth":I
    const/16 v25, 0x0

    .line 880
    .local v25, "chooseHt":[Landroid/text/style/LineHeightSpan;
    if-eqz v14, :cond_2b0

    .line 881
    const-class v15, Landroid/text/style/LeadingMarginSpan;

    invoke-static {v14, v5, v4, v15}, Landroid/text/StaticLayout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Landroid/text/style/LeadingMarginSpan;

    .line 883
    .local v15, "sp":[Landroid/text/style/LeadingMarginSpan;
    const/16 v28, 0x0

    move-object/from16 v29, v8

    move/from16 v8, v28

    .local v8, "i":I
    .local v29, "textDir":Landroid/text/TextDirectionHeuristic;
    :goto_231
    move-object/from16 v31, v9

    .end local v9    # "paint":Landroid/text/TextPaint;
    .local v31, "paint":Landroid/text/TextPaint;
    array-length v9, v15

    if-ge v8, v9, :cond_266

    .line 884
    aget-object v9, v15, v8

    .line 885
    .local v9, "lms":Landroid/text/style/LeadingMarginSpan;
    move/from16 v32, v11

    .end local v11    # "bufStart":I
    .local v32, "bufStart":I
    aget-object v11, v15, v8

    move-object/from16 v33, v12

    const/4 v12, 0x1

    .end local v12    # "source":Ljava/lang/CharSequence;
    .local v33, "source":Ljava/lang/CharSequence;
    invoke-interface {v11, v12}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v11

    sub-int/2addr v3, v11

    .line 886
    aget-object v11, v15, v8

    const/4 v12, 0x0

    invoke-interface {v11, v12}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v11

    sub-int v17, v17, v11

    .line 890
    instance-of v11, v9, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v11, :cond_25d

    .line 891
    move-object v11, v9

    check-cast v11, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    .line 892
    .local v11, "lms2":Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;
    nop

    .line 893
    invoke-interface {v11}, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v12

    .line 892
    invoke-static {v2, v12}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 883
    .end local v9    # "lms":Landroid/text/style/LeadingMarginSpan;
    .end local v11    # "lms2":Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;
    :cond_25d
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v9, v31

    move/from16 v11, v32

    move-object/from16 v12, v33

    goto :goto_231

    .end local v32    # "bufStart":I
    .end local v33    # "source":Ljava/lang/CharSequence;
    .local v11, "bufStart":I
    .restart local v12    # "source":Ljava/lang/CharSequence;
    :cond_266
    move/from16 v32, v11

    move-object/from16 v33, v12

    .line 897
    .end local v8    # "i":I
    .end local v11    # "bufStart":I
    .end local v12    # "source":Ljava/lang/CharSequence;
    .restart local v32    # "bufStart":I
    .restart local v33    # "source":Ljava/lang/CharSequence;
    const-class v8, Landroid/text/style/LineHeightSpan;

    invoke-static {v14, v5, v4, v8}, Landroid/text/StaticLayout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroid/text/style/LineHeightSpan;

    .line 899
    .end local v25    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    .local v8, "chooseHt":[Landroid/text/style/LineHeightSpan;
    array-length v9, v8

    if-nez v9, :cond_280

    .line 900
    const/16 v25, 0x0

    move-object/from16 v34, v1

    move v12, v2

    move v11, v3

    move/from16 v9, v17

    move-object/from16 v36, v25

    .end local v8    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    .restart local v25    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    goto :goto_2c0

    .line 902
    .end local v25    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    .restart local v8    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    :cond_280
    if-eqz v1, :cond_286

    array-length v9, v1

    array-length v11, v8

    if-ge v9, v11, :cond_28b

    .line 903
    :cond_286
    array-length v9, v8

    invoke-static {v9}, Lcom/android/internal/util/ArrayUtils;->newUnpaddedIntArray(I)[I

    move-result-object v1

    .line 906
    :cond_28b
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_28c
    array-length v11, v8

    if-ge v9, v11, :cond_2a7

    .line 907
    aget-object v11, v8, v9

    invoke-interface {v14, v11}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v11

    .line 909
    .local v11, "o":I
    if-ge v11, v5, :cond_2a2

    .line 913
    invoke-virtual {v13, v11}, Landroid/text/StaticLayout;->getLineForOffset(I)I

    move-result v12

    invoke-virtual {v13, v12}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v12

    aput v12, v1, v9

    goto :goto_2a4

    .line 917
    :cond_2a2
    aput v24, v1, v9

    .line 906
    .end local v11    # "o":I
    :goto_2a4
    add-int/lit8 v9, v9, 0x1

    goto :goto_28c

    :cond_2a7
    move-object/from16 v34, v1

    move v12, v2

    move v11, v3

    move-object/from16 v36, v8

    move/from16 v9, v17

    goto :goto_2c0

    .line 880
    .end local v15    # "sp":[Landroid/text/style/LeadingMarginSpan;
    .end local v29    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v31    # "paint":Landroid/text/TextPaint;
    .end local v32    # "bufStart":I
    .end local v33    # "source":Ljava/lang/CharSequence;
    .local v8, "textDir":Landroid/text/TextDirectionHeuristic;
    .local v9, "paint":Landroid/text/TextPaint;
    .local v11, "bufStart":I
    .restart local v12    # "source":Ljava/lang/CharSequence;
    .restart local v25    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    :cond_2b0
    move-object/from16 v29, v8

    move-object/from16 v31, v9

    move/from16 v32, v11

    move-object/from16 v33, v12

    .end local v8    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v9    # "paint":Landroid/text/TextPaint;
    .end local v11    # "bufStart":I
    .end local v12    # "source":Ljava/lang/CharSequence;
    .restart local v29    # "textDir":Landroid/text/TextDirectionHeuristic;
    .restart local v31    # "paint":Landroid/text/TextPaint;
    .restart local v32    # "bufStart":I
    .restart local v33    # "source":Ljava/lang/CharSequence;
    move-object/from16 v34, v1

    move v12, v2

    move v11, v3

    move/from16 v9, v17

    move-object/from16 v36, v25

    .line 923
    .end local v1    # "chooseHtv":[I
    .end local v2    # "firstWidthLineCount":I
    .end local v3    # "firstWidth":I
    .end local v17    # "restWidth":I
    .end local v25    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    .local v9, "restWidth":I
    .local v11, "firstWidth":I
    .local v12, "firstWidthLineCount":I
    .local v34, "chooseHtv":[I
    .local v36, "chooseHt":[Landroid/text/style/LineHeightSpan;
    :goto_2c0
    const/4 v1, 0x0

    .line 924
    .local v1, "variableTabStops":[F
    if-eqz v14, :cond_2e9

    .line 925
    const-class v2, Landroid/text/style/TabStopSpan;

    invoke-static {v14, v5, v4, v2}, Landroid/text/StaticLayout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/TabStopSpan;

    .line 927
    .local v2, "spans":[Landroid/text/style/TabStopSpan;
    array-length v3, v2

    if-lez v3, :cond_2e9

    .line 928
    array-length v3, v2

    new-array v3, v3, [F

    .line 929
    .local v3, "stops":[F
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2d2
    array-length v15, v2

    if-ge v8, v15, :cond_2e1

    .line 930
    aget-object v15, v2, v8

    invoke-interface {v15}, Landroid/text/style/TabStopSpan;->getTabStop()I

    move-result v15

    int-to-float v15, v15

    aput v15, v3, v8

    .line 929
    add-int/lit8 v8, v8, 0x1

    goto :goto_2d2

    .line 932
    .end local v8    # "i":I
    :cond_2e1
    array-length v8, v3

    const/4 v15, 0x0

    invoke-static {v3, v15, v8}, Ljava/util/Arrays;->sort([FII)V

    .line 933
    move-object v1, v3

    move-object v8, v1

    goto :goto_2ea

    .line 937
    .end local v2    # "spans":[Landroid/text/style/TabStopSpan;
    .end local v3    # "stops":[F
    :cond_2e9
    move-object v8, v1

    .end local v1    # "variableTabStops":[F
    .local v8, "variableTabStops":[F
    :goto_2ea
    aget-object v1, v7, v6

    iget-object v3, v1, Landroid/text/PrecomputedText$ParagraphInfo;->measured:Landroid/text/MeasuredParagraph;

    .line 938
    .local v3, "measuredPara":Landroid/text/MeasuredParagraph;
    invoke-virtual {v3}, Landroid/text/MeasuredParagraph;->getChars()[C

    move-result-object v37

    .line 939
    .local v37, "chs":[C
    invoke-virtual {v3}, Landroid/text/MeasuredParagraph;->getSpanEndCache()Landroid/text/AutoGrowArray$IntArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$IntArray;->getRawArray()[I

    move-result-object v38

    .line 940
    .local v38, "spanEndCache":[I
    invoke-virtual {v3}, Landroid/text/MeasuredParagraph;->getFontMetrics()Landroid/text/AutoGrowArray$IntArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/AutoGrowArray$IntArray;->getRawArray()[I

    move-result-object v39

    .line 942
    .local v39, "fmCache":[I
    int-to-float v1, v9

    move-object/from16 v2, v26

    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v2, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    invoke-virtual {v2, v1}, Landroid/graphics/text/LineBreaker$ParagraphConstraints;->setWidth(F)V

    .line 943
    int-to-float v1, v11

    invoke-virtual {v2, v1, v12}, Landroid/graphics/text/LineBreaker$ParagraphConstraints;->setIndent(FI)V

    .line 944
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v2, v8, v1}, Landroid/graphics/text/LineBreaker$ParagraphConstraints;->setTabStops([FF)V

    .line 946
    nop

    .line 947
    invoke-virtual {v3}, Landroid/text/MeasuredParagraph;->getMeasuredText()Landroid/graphics/text/MeasuredText;

    move-result-object v1

    iget v15, v13, Landroid/text/StaticLayout;->mLineCount:I

    .line 946
    move/from16 v17, v12

    move-object/from16 v12, v51

    .end local v51    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .local v12, "lineBreaker":Landroid/graphics/text/LineBreaker;
    .local v17, "firstWidthLineCount":I
    invoke-virtual {v12, v1, v2, v15}, Landroid/graphics/text/LineBreaker;->computeLineBreaks(Landroid/graphics/text/MeasuredText;Landroid/graphics/text/LineBreaker$ParagraphConstraints;I)Landroid/graphics/text/LineBreaker$Result;

    move-result-object v1

    .line 948
    .local v1, "res":Landroid/graphics/text/LineBreaker$Result;
    invoke-virtual {v1}, Landroid/graphics/text/LineBreaker$Result;->getLineCount()I

    move-result v15

    .line 949
    .local v15, "breakCount":I
    if-ge v0, v15, :cond_34e

    .line 950
    move v0, v15

    .line 951
    move-object/from16 v26, v2

    .end local v2    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    new-array v2, v0, [I

    .line 952
    .end local v18    # "breaks":[I
    .local v2, "breaks":[I
    move-object/from16 v18, v2

    .end local v2    # "breaks":[I
    .restart local v18    # "breaks":[I
    new-array v2, v0, [F

    .line 953
    .end local v19    # "lineWidths":[F
    .local v2, "lineWidths":[F
    move-object/from16 v19, v2

    .end local v2    # "lineWidths":[F
    .restart local v19    # "lineWidths":[F
    new-array v2, v0, [F

    .line 954
    .end local v20    # "ascents":[F
    .local v2, "ascents":[F
    move-object/from16 v20, v2

    .end local v2    # "ascents":[F
    .restart local v20    # "ascents":[F
    new-array v2, v0, [F

    .line 955
    .end local v21    # "descents":[F
    .local v2, "descents":[F
    move-object/from16 v21, v2

    .end local v2    # "descents":[F
    .restart local v21    # "descents":[F
    new-array v2, v0, [Z

    .line 956
    .end local v22    # "hasTabs":[Z
    .local v2, "hasTabs":[Z
    move-object/from16 v22, v2

    .end local v2    # "hasTabs":[Z
    .restart local v22    # "hasTabs":[Z
    new-array v2, v0, [I

    move/from16 v40, v0

    move-object/from16 v51, v2

    move-object/from16 v41, v18

    move-object/from16 v42, v19

    move-object/from16 v43, v20

    move-object/from16 v44, v21

    move-object/from16 v45, v22

    .end local v23    # "hyphenEdits":[I
    .local v2, "hyphenEdits":[I
    goto :goto_35e

    .line 949
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v2, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v23    # "hyphenEdits":[I
    :cond_34e
    move-object/from16 v26, v2

    .end local v2    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    move/from16 v40, v0

    move-object/from16 v41, v18

    move-object/from16 v42, v19

    move-object/from16 v43, v20

    move-object/from16 v44, v21

    move-object/from16 v45, v22

    move-object/from16 v51, v23

    .line 959
    .end local v0    # "lineBreakCapacity":I
    .end local v18    # "breaks":[I
    .end local v19    # "lineWidths":[F
    .end local v20    # "ascents":[F
    .end local v21    # "descents":[F
    .end local v22    # "hasTabs":[Z
    .end local v23    # "hyphenEdits":[I
    .local v40, "lineBreakCapacity":I
    .local v41, "breaks":[I
    .local v42, "lineWidths":[F
    .local v43, "ascents":[F
    .local v44, "descents":[F
    .local v45, "hasTabs":[Z
    .local v51, "hyphenEdits":[I
    :goto_35e
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_35f
    if-ge v0, v15, :cond_395

    .line 960
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getLineBreakOffset(I)I

    move-result v2

    aput v2, v41, v0

    .line 961
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getLineWidth(I)F

    move-result v2

    aput v2, v42, v0

    .line 962
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getLineAscent(I)F

    move-result v2

    aput v2, v43, v0

    .line 963
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getLineDescent(I)F

    move-result v2

    aput v2, v44, v0

    .line 964
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->hasLineTab(I)Z

    move-result v2

    aput-boolean v2, v45, v0

    .line 965
    nop

    .line 966
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getStartLineHyphenEdit(I)I

    move-result v2

    move/from16 v25, v6

    .end local v6    # "paraIndex":I
    .local v25, "paraIndex":I
    invoke-virtual {v1, v0}, Landroid/graphics/text/LineBreaker$Result;->getEndLineHyphenEdit(I)I

    move-result v6

    invoke-static {v2, v6}, Landroid/text/StaticLayout;->packHyphenEdit(II)I

    move-result v2

    aput v2, v51, v0

    .line 959
    add-int/lit8 v0, v0, 0x1

    move/from16 v6, v25

    goto :goto_35f

    .end local v25    # "paraIndex":I
    .restart local v6    # "paraIndex":I
    :cond_395
    move/from16 v25, v6

    .line 969
    .end local v0    # "i":I
    .end local v6    # "paraIndex":I
    .restart local v25    # "paraIndex":I
    iget v0, v13, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    iget v2, v13, Landroid/text/StaticLayout;->mLineCount:I

    sub-int v6, v0, v2

    .line 970
    .local v6, "remainingLineCount":I
    if-eqz v30, :cond_3b5

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    move-object/from16 v2, v30

    .end local v30    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v2, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    if-eq v2, v0, :cond_3b1

    iget v0, v13, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    move-object/from16 v30, v1

    const/4 v1, 0x1

    .end local v1    # "res":Landroid/graphics/text/LineBreaker$Result;
    .local v30, "res":Landroid/graphics/text/LineBreaker$Result;
    if-ne v0, v1, :cond_3b9

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    if-eq v2, v0, :cond_3b9

    goto :goto_3b3

    .end local v30    # "res":Landroid/graphics/text/LineBreaker$Result;
    .restart local v1    # "res":Landroid/graphics/text/LineBreaker$Result;
    :cond_3b1
    move-object/from16 v30, v1

    .end local v1    # "res":Landroid/graphics/text/LineBreaker$Result;
    .restart local v30    # "res":Landroid/graphics/text/LineBreaker$Result;
    :goto_3b3
    const/4 v0, 0x1

    goto :goto_3ba

    .end local v2    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v1    # "res":Landroid/graphics/text/LineBreaker$Result;
    .local v30, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    :cond_3b5
    move-object/from16 v2, v30

    move-object/from16 v30, v1

    .end local v1    # "res":Landroid/graphics/text/LineBreaker$Result;
    .restart local v2    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v30, "res":Landroid/graphics/text/LineBreaker$Result;
    :cond_3b9
    const/4 v0, 0x0

    :goto_3ba
    move/from16 v59, v0

    .line 974
    .local v59, "ellipsisMayBeApplied":Z
    if-lez v6, :cond_413

    if-ge v6, v15, :cond_413

    if-eqz v59, :cond_413

    .line 977
    const/4 v0, 0x0

    .line 978
    .local v0, "width":F
    const/4 v1, 0x0

    .line 979
    .local v1, "hasTab":Z
    add-int/lit8 v18, v6, -0x1

    move/from16 v91, v18

    move-object/from16 v18, v2

    move/from16 v2, v91

    .local v2, "i":I
    .local v18, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    :goto_3cc
    if-ge v2, v15, :cond_3fc

    .line 980
    move-object/from16 v60, v7

    .end local v7    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .local v60, "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    add-int/lit8 v7, v15, -0x1

    if-ne v2, v7, :cond_3da

    .line 981
    aget v7, v42, v2

    add-float/2addr v0, v7

    move-object/from16 v61, v8

    goto :goto_3f2

    .line 983
    :cond_3da
    if-nez v2, :cond_3de

    const/4 v7, 0x0

    goto :goto_3e2

    :cond_3de
    add-int/lit8 v7, v2, -0x1

    aget v7, v41, v7

    .local v7, "j":I
    :goto_3e2
    move-object/from16 v61, v8

    .end local v8    # "variableTabStops":[F
    .local v61, "variableTabStops":[F
    aget v8, v41, v2

    if-ge v7, v8, :cond_3f2

    .line 984
    invoke-virtual {v3, v7}, Landroid/text/MeasuredParagraph;->getCharWidthAt(I)F

    move-result v8

    add-float/2addr v0, v8

    .line 983
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v8, v61

    goto :goto_3e2

    .line 987
    .end local v7    # "j":I
    :cond_3f2
    :goto_3f2
    aget-boolean v7, v45, v2

    or-int/2addr v1, v7

    .line 979
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v7, v60

    move-object/from16 v8, v61

    goto :goto_3cc

    .end local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v61    # "variableTabStops":[F
    .local v7, "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .restart local v8    # "variableTabStops":[F
    :cond_3fc
    move-object/from16 v60, v7

    move-object/from16 v61, v8

    .line 990
    .end local v2    # "i":I
    .end local v7    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v8    # "variableTabStops":[F
    .restart local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .restart local v61    # "variableTabStops":[F
    add-int/lit8 v2, v6, -0x1

    add-int/lit8 v7, v15, -0x1

    aget v7, v41, v7

    aput v7, v41, v2

    .line 991
    add-int/lit8 v2, v6, -0x1

    aput v0, v42, v2

    .line 992
    add-int/lit8 v2, v6, -0x1

    aput-boolean v1, v45, v2

    .line 994
    move v15, v6

    move v8, v15

    goto :goto_41a

    .line 974
    .end local v0    # "width":F
    .end local v1    # "hasTab":Z
    .end local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v61    # "variableTabStops":[F
    .local v2, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v7    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .restart local v8    # "variableTabStops":[F
    :cond_413
    move-object/from16 v18, v2

    move-object/from16 v60, v7

    move-object/from16 v61, v8

    .line 999
    .end local v2    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v7    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v8    # "variableTabStops":[F
    .restart local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .restart local v61    # "variableTabStops":[F
    move v8, v15

    .end local v15    # "breakCount":I
    .local v8, "breakCount":I
    :goto_41a
    move v0, v5

    .line 1001
    .local v0, "here":I
    move/from16 v1, v56

    .line 1002
    .local v1, "fmTop":I
    move/from16 v2, v52

    .line 1003
    .local v2, "fmBottom":I
    move/from16 v7, v55

    .line 1004
    .local v7, "fmAscent":I
    move/from16 v15, v53

    .line 1005
    .local v15, "fmDescent":I
    const/16 v19, 0x0

    .line 1006
    .local v19, "fmCacheIndex":I
    const/16 v20, 0x0

    .line 1007
    .local v20, "spanEndCacheIndex":I
    const/16 v21, 0x0

    .line 1008
    .local v21, "breakIndex":I
    move/from16 v22, v5

    move/from16 v13, v22

    .local v13, "spanStart":I
    :goto_42d
    if-ge v13, v4, :cond_6b2

    .line 1010
    add-int/lit8 v62, v20, 0x1

    move-object/from16 v63, v12

    .end local v12    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v20    # "spanEndCacheIndex":I
    .local v62, "spanEndCacheIndex":I
    .local v63, "lineBreaker":Landroid/graphics/text/LineBreaker;
    aget v12, v38, v20

    .line 1013
    .local v12, "spanEnd":I
    mul-int/lit8 v20, v19, 0x4

    const/16 v22, 0x0

    add-int/lit8 v20, v20, 0x0

    move/from16 v23, v0

    .end local v0    # "here":I
    .local v23, "here":I
    aget v0, v39, v20

    move/from16 v57, v11

    move-object/from16 v11, v54

    .end local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v11, "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v57, "firstWidth":I
    iput v0, v11, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1014
    mul-int/lit8 v0, v19, 0x4

    const/16 v20, 0x1

    add-int/lit8 v0, v0, 0x1

    aget v0, v39, v0

    iput v0, v11, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 1015
    mul-int/lit8 v0, v19, 0x4

    add-int/lit8 v0, v0, 0x2

    aget v0, v39, v0

    iput v0, v11, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1016
    mul-int/lit8 v0, v19, 0x4

    add-int/lit8 v0, v0, 0x3

    aget v0, v39, v0

    iput v0, v11, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1017
    add-int/lit8 v54, v19, 0x1

    .line 1019
    .end local v19    # "fmCacheIndex":I
    .local v54, "fmCacheIndex":I
    iget v0, v11, Landroid/graphics/Paint$FontMetricsInt;->top:I

    if-ge v0, v1, :cond_467

    .line 1020
    iget v1, v11, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1022
    :cond_467
    iget v0, v11, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    if-ge v0, v7, :cond_46d

    .line 1023
    iget v7, v11, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1025
    :cond_46d
    iget v0, v11, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    if-le v0, v15, :cond_473

    .line 1026
    iget v15, v11, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1028
    :cond_473
    iget v0, v11, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    if-le v0, v2, :cond_47c

    .line 1029
    iget v2, v11, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v0, v21

    goto :goto_47e

    .line 1028
    :cond_47c
    move/from16 v0, v21

    .line 1033
    .end local v21    # "breakIndex":I
    .local v0, "breakIndex":I
    :goto_47e
    if-ge v0, v8, :cond_48d

    aget v19, v41, v0

    move/from16 v27, v1

    .end local v1    # "fmTop":I
    .local v27, "fmTop":I
    add-int v1, v5, v19

    if-ge v1, v13, :cond_48f

    .line 1034
    add-int/lit8 v0, v0, 0x1

    move/from16 v1, v27

    goto :goto_47e

    .line 1033
    .end local v27    # "fmTop":I
    .restart local v1    # "fmTop":I
    :cond_48d
    move/from16 v27, v1

    .line 1037
    .end local v1    # "fmTop":I
    .restart local v27    # "fmTop":I
    :cond_48f
    move/from16 v64, v23

    move/from16 v65, v24

    move/from16 v1, v27

    move/from16 v91, v15

    move v15, v0

    move/from16 v0, v91

    .end local v23    # "here":I
    .end local v24    # "v":I
    .end local v27    # "fmTop":I
    .local v0, "fmDescent":I
    .restart local v1    # "fmTop":I
    .local v15, "breakIndex":I
    .local v64, "here":I
    .local v65, "v":I
    :goto_49a
    if-ge v15, v8, :cond_631

    aget v19, v41, v15

    move-object/from16 v27, v3

    .end local v3    # "measuredPara":Landroid/text/MeasuredParagraph;
    .local v27, "measuredPara":Landroid/text/MeasuredParagraph;
    add-int v3, v5, v19

    if-gt v3, v12, :cond_5f2

    .line 1038
    aget v3, v41, v15

    add-int/2addr v3, v5

    .line 1040
    .local v3, "endPos":I
    if-ge v3, v10, :cond_4ac

    move/from16 v28, v20

    goto :goto_4ae

    :cond_4ac
    move/from16 v28, v22

    .line 1042
    .local v28, "moreChars":Z
    :goto_4ae
    if-eqz v50, :cond_4bd

    .line 1043
    aget v19, v43, v15

    move/from16 v21, v3

    .end local v3    # "endPos":I
    .local v21, "endPos":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_4c0

    .line 1044
    .end local v21    # "endPos":I
    .restart local v3    # "endPos":I
    :cond_4bd
    move/from16 v21, v3

    .end local v3    # "endPos":I
    .restart local v21    # "endPos":I
    move v3, v7

    :goto_4c0
    nop

    .line 1045
    .local v3, "ascent":I
    if-eqz v50, :cond_4d0

    .line 1046
    aget v19, v44, v15

    move/from16 v66, v4

    .end local v4    # "paraEnd":I
    .local v66, "paraEnd":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_4d3

    .line 1047
    .end local v66    # "paraEnd":I
    .restart local v4    # "paraEnd":I
    :cond_4d0
    move/from16 v66, v4

    .end local v4    # "paraEnd":I
    .restart local v66    # "paraEnd":I
    move v4, v0

    :goto_4d3
    nop

    .line 1052
    .local v4, "descent":I
    if-eqz v50, :cond_4e6

    .line 1053
    if-ge v3, v1, :cond_4d9

    .line 1054
    move v1, v3

    .line 1056
    :cond_4d9
    if-le v4, v2, :cond_4e1

    .line 1057
    move v2, v4

    move/from16 v67, v1

    move/from16 v68, v2

    goto :goto_4ea

    .line 1056
    :cond_4e1
    move/from16 v67, v1

    move/from16 v68, v2

    goto :goto_4ea

    .line 1052
    :cond_4e6
    move/from16 v67, v1

    move/from16 v68, v2

    .line 1061
    .end local v1    # "fmTop":I
    .end local v2    # "fmBottom":I
    .local v67, "fmTop":I
    .local v68, "fmBottom":I
    :goto_4ea
    aget-boolean v1, v45, v15

    move-object/from16 v70, v14

    move-object/from16 v69, v18

    .end local v14    # "spanned":Landroid/text/Spanned;
    .end local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v69, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .local v70, "spanned":Landroid/text/Spanned;
    move v14, v1

    aget v1, v51, v15

    move/from16 v73, v20

    move-object/from16 v72, v26

    move/from16 v71, v35

    move/from16 v35, v15

    .end local v15    # "breakIndex":I
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v35, "breakIndex":I
    .local v71, "ellipsizedWidth":F
    .local v72, "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    move v15, v1

    aget v26, v42, v35

    move/from16 v74, v0

    .end local v0    # "fmDescent":I
    .local v74, "fmDescent":I
    move-object/from16 v0, p0

    move-object/from16 v1, v33

    move/from16 v2, v64

    move/from16 v77, v3

    move/from16 v76, v21

    move-object/from16 v75, v27

    .end local v3    # "ascent":I
    .end local v21    # "endPos":I
    .end local v27    # "measuredPara":Landroid/text/MeasuredParagraph;
    .local v75, "measuredPara":Landroid/text/MeasuredParagraph;
    .local v76, "endPos":I
    .local v77, "ascent":I
    move/from16 v3, v76

    move/from16 v78, v66

    move/from16 v66, v4

    .end local v4    # "descent":I
    .local v66, "descent":I
    .local v78, "paraEnd":I
    move/from16 v4, v77

    move/from16 v79, v5

    .end local v5    # "paraStart":I
    .local v79, "paraStart":I
    move/from16 v5, v66

    move/from16 v81, v6

    move/from16 v80, v25

    .end local v6    # "remainingLineCount":I
    .end local v25    # "paraIndex":I
    .local v80, "paraIndex":I
    .local v81, "remainingLineCount":I
    move/from16 v6, v67

    move/from16 v82, v7

    .end local v7    # "fmAscent":I
    .local v82, "fmAscent":I
    move/from16 v7, v68

    move-object/from16 v83, v29

    move-object/from16 v29, v61

    move/from16 v61, v8

    .end local v8    # "breakCount":I
    .local v29, "variableTabStops":[F
    .local v61, "breakCount":I
    .local v83, "textDir":Landroid/text/TextDirectionHeuristic;
    move/from16 v8, v65

    move-object/from16 v84, v31

    move/from16 v31, v9

    .end local v9    # "restWidth":I
    .local v31, "restWidth":I
    .local v84, "paint":Landroid/text/TextPaint;
    move/from16 v9, v47

    move/from16 v85, v10

    .end local v10    # "bufEnd":I
    .local v85, "bufEnd":I
    move/from16 v10, v48

    move/from16 v86, v32

    move/from16 v32, v57

    move-object/from16 v57, v11

    .end local v11    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v32, "firstWidth":I
    .local v57, "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v86, "bufStart":I
    move-object/from16 v11, v36

    move/from16 v88, v12

    move/from16 v89, v22

    move-object/from16 v87, v33

    move/from16 v33, v17

    .end local v12    # "spanEnd":I
    .end local v17    # "firstWidthLineCount":I
    .local v33, "firstWidthLineCount":I
    .local v87, "source":Ljava/lang/CharSequence;
    .local v88, "spanEnd":I
    move-object/from16 v12, v34

    move/from16 v90, v13

    .end local v13    # "spanStart":I
    .local v90, "spanStart":I
    move-object/from16 v13, v57

    move-object/from16 v17, v75

    move/from16 v18, v85

    move/from16 v19, p2

    move/from16 v20, p3

    move/from16 v21, v49

    move-object/from16 v22, v37

    move/from16 v23, v79

    move-object/from16 v24, v69

    move/from16 v25, v71

    move-object/from16 v27, v84

    invoke-direct/range {v0 .. v28}, Landroid/text/StaticLayout;->out(Ljava/lang/CharSequence;IIIIIIIFF[Landroid/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZIZLandroid/text/MeasuredParagraph;IZZZ[CILandroid/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    move-result v65

    .line 1069
    move/from16 v5, v76

    move/from16 v0, v88

    .end local v76    # "endPos":I
    .end local v88    # "spanEnd":I
    .local v0, "spanEnd":I
    .local v5, "endPos":I
    if-ge v5, v0, :cond_590

    .line 1071
    move-object/from16 v3, v57

    .end local v57    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v3, "fm":Landroid/graphics/Paint$FontMetricsInt;
    iget v1, v3, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move/from16 v4, v56

    .end local v56    # "defaultTop":I
    .local v4, "defaultTop":I
    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1072
    .end local v67    # "fmTop":I
    .restart local v1    # "fmTop":I
    iget v2, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v6, v52

    .end local v52    # "defaultBottom":I
    .local v6, "defaultBottom":I
    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1073
    .end local v68    # "fmBottom":I
    .restart local v2    # "fmBottom":I
    iget v7, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    move/from16 v8, v55

    .end local v55    # "defaultAscent":I
    .local v8, "defaultAscent":I
    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 1074
    .end local v82    # "fmAscent":I
    .restart local v7    # "fmAscent":I
    iget v9, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v10, v53

    .end local v53    # "defaultDescent":I
    .local v10, "defaultDescent":I
    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    move/from16 v91, v9

    move v9, v1

    move/from16 v1, v91

    .end local v74    # "fmDescent":I
    .local v9, "fmDescent":I
    goto :goto_5a7

    .line 1076
    .end local v1    # "fmTop":I
    .end local v2    # "fmBottom":I
    .end local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v4    # "defaultTop":I
    .end local v6    # "defaultBottom":I
    .end local v7    # "fmAscent":I
    .end local v8    # "defaultAscent":I
    .end local v9    # "fmDescent":I
    .end local v10    # "defaultDescent":I
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    .restart local v57    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v67    # "fmTop":I
    .restart local v68    # "fmBottom":I
    .restart local v74    # "fmDescent":I
    .restart local v82    # "fmAscent":I
    :cond_590
    move/from16 v6, v52

    move/from16 v10, v53

    move/from16 v8, v55

    move/from16 v4, v56

    move-object/from16 v3, v57

    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .end local v57    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v4    # "defaultTop":I
    .restart local v6    # "defaultBottom":I
    .restart local v8    # "defaultAscent":I
    .restart local v10    # "defaultDescent":I
    move/from16 v1, v89

    .end local v74    # "fmDescent":I
    .local v1, "fmDescent":I
    move/from16 v2, v89

    .end local v82    # "fmAscent":I
    .local v2, "fmAscent":I
    move/from16 v7, v89

    .end local v68    # "fmBottom":I
    .local v7, "fmBottom":I
    move/from16 v9, v89

    move/from16 v91, v7

    move v7, v2

    move/from16 v2, v91

    .line 1079
    .end local v67    # "fmTop":I
    .local v2, "fmBottom":I
    .local v7, "fmAscent":I
    .local v9, "fmTop":I
    :goto_5a7
    move/from16 v64, v5

    .line 1080
    add-int/lit8 v15, v35, 0x1

    .line 1082
    .end local v35    # "breakIndex":I
    .restart local v15    # "breakIndex":I
    move-object/from16 v11, p0

    iget v12, v11, Landroid/text/StaticLayout;->mLineCount:I

    iget v13, v11, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-lt v12, v13, :cond_5b8

    iget-boolean v12, v11, Landroid/text/StaticLayout;->mEllipsized:Z

    if-eqz v12, :cond_5b8

    .line 1083
    return-void

    .line 1085
    .end local v5    # "endPos":I
    .end local v28    # "moreChars":Z
    .end local v66    # "descent":I
    .end local v77    # "ascent":I
    :cond_5b8
    move v12, v0

    move v0, v1

    move-object v11, v3

    move/from16 v56, v4

    move/from16 v52, v6

    move/from16 v55, v8

    move v1, v9

    move/from16 v53, v10

    move/from16 v9, v31

    move/from16 v57, v32

    move/from16 v17, v33

    move/from16 v8, v61

    move-object/from16 v18, v69

    move-object/from16 v14, v70

    move/from16 v35, v71

    move-object/from16 v26, v72

    move/from16 v20, v73

    move-object/from16 v3, v75

    move/from16 v4, v78

    move/from16 v5, v79

    move/from16 v25, v80

    move/from16 v6, v81

    move-object/from16 v31, v84

    move/from16 v10, v85

    move/from16 v32, v86

    move-object/from16 v33, v87

    move/from16 v22, v89

    move/from16 v13, v90

    move-object/from16 v61, v29

    move-object/from16 v29, v83

    goto/16 :goto_49a

    .line 1037
    .end local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v70    # "spanned":Landroid/text/Spanned;
    .end local v71    # "ellipsizedWidth":F
    .end local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v78    # "paraEnd":I
    .end local v79    # "paraStart":I
    .end local v80    # "paraIndex":I
    .end local v81    # "remainingLineCount":I
    .end local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v84    # "paint":Landroid/text/TextPaint;
    .end local v85    # "bufEnd":I
    .end local v86    # "bufStart":I
    .end local v87    # "source":Ljava/lang/CharSequence;
    .end local v90    # "spanStart":I
    .local v0, "fmDescent":I
    .local v1, "fmTop":I
    .local v4, "paraEnd":I
    .local v5, "paraStart":I
    .local v6, "remainingLineCount":I
    .local v8, "breakCount":I
    .local v9, "restWidth":I
    .local v10, "bufEnd":I
    .restart local v11    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v12    # "spanEnd":I
    .restart local v13    # "spanStart":I
    .restart local v14    # "spanned":Landroid/text/Spanned;
    .restart local v17    # "firstWidthLineCount":I
    .restart local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v25    # "paraIndex":I
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v27    # "measuredPara":Landroid/text/MeasuredParagraph;
    .local v29, "textDir":Landroid/text/TextDirectionHeuristic;
    .local v31, "paint":Landroid/text/TextPaint;
    .local v32, "bufStart":I
    .local v33, "source":Ljava/lang/CharSequence;
    .local v35, "ellipsizedWidth":F
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    .local v57, "firstWidth":I
    .local v61, "variableTabStops":[F
    :cond_5f2
    move/from16 v74, v0

    move/from16 v78, v4

    move/from16 v79, v5

    move/from16 v81, v6

    move/from16 v82, v7

    move/from16 v85, v10

    move-object v3, v11

    move v0, v12

    move/from16 v90, v13

    move-object/from16 v70, v14

    move-object/from16 v69, v18

    move/from16 v73, v20

    move/from16 v89, v22

    move/from16 v80, v25

    move-object/from16 v72, v26

    move-object/from16 v75, v27

    move-object/from16 v83, v29

    move-object/from16 v84, v31

    move/from16 v86, v32

    move-object/from16 v87, v33

    move/from16 v71, v35

    move/from16 v6, v52

    move/from16 v10, v53

    move/from16 v4, v56

    move/from16 v32, v57

    move-object/from16 v29, v61

    move-object/from16 v11, p0

    move/from16 v61, v8

    move/from16 v31, v9

    move/from16 v35, v15

    move/from16 v33, v17

    move/from16 v8, v55

    .end local v5    # "paraStart":I
    .end local v7    # "fmAscent":I
    .end local v9    # "restWidth":I
    .end local v11    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v12    # "spanEnd":I
    .end local v13    # "spanStart":I
    .end local v14    # "spanned":Landroid/text/Spanned;
    .end local v15    # "breakIndex":I
    .end local v17    # "firstWidthLineCount":I
    .end local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v25    # "paraIndex":I
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v27    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .end local v57    # "firstWidth":I
    .local v0, "spanEnd":I
    .restart local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v4, "defaultTop":I
    .local v6, "defaultBottom":I
    .local v8, "defaultAscent":I
    .local v10, "defaultDescent":I
    .local v29, "variableTabStops":[F
    .local v31, "restWidth":I
    .local v32, "firstWidth":I
    .local v33, "firstWidthLineCount":I
    .local v35, "breakIndex":I
    .local v61, "breakCount":I
    .restart local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v70    # "spanned":Landroid/text/Spanned;
    .restart local v71    # "ellipsizedWidth":F
    .restart local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v74    # "fmDescent":I
    .restart local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .restart local v78    # "paraEnd":I
    .restart local v79    # "paraStart":I
    .restart local v80    # "paraIndex":I
    .restart local v81    # "remainingLineCount":I
    .restart local v82    # "fmAscent":I
    .restart local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .restart local v84    # "paint":Landroid/text/TextPaint;
    .restart local v85    # "bufEnd":I
    .restart local v86    # "bufStart":I
    .restart local v87    # "source":Ljava/lang/CharSequence;
    .restart local v90    # "spanStart":I
    goto :goto_66f

    .end local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v70    # "spanned":Landroid/text/Spanned;
    .end local v71    # "ellipsizedWidth":F
    .end local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v74    # "fmDescent":I
    .end local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v78    # "paraEnd":I
    .end local v79    # "paraStart":I
    .end local v80    # "paraIndex":I
    .end local v81    # "remainingLineCount":I
    .end local v82    # "fmAscent":I
    .end local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v84    # "paint":Landroid/text/TextPaint;
    .end local v85    # "bufEnd":I
    .end local v86    # "bufStart":I
    .end local v87    # "source":Ljava/lang/CharSequence;
    .end local v90    # "spanStart":I
    .local v0, "fmDescent":I
    .local v3, "measuredPara":Landroid/text/MeasuredParagraph;
    .local v4, "paraEnd":I
    .restart local v5    # "paraStart":I
    .local v6, "remainingLineCount":I
    .restart local v7    # "fmAscent":I
    .local v8, "breakCount":I
    .restart local v9    # "restWidth":I
    .local v10, "bufEnd":I
    .restart local v11    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v12    # "spanEnd":I
    .restart local v13    # "spanStart":I
    .restart local v14    # "spanned":Landroid/text/Spanned;
    .restart local v15    # "breakIndex":I
    .restart local v17    # "firstWidthLineCount":I
    .restart local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v25    # "paraIndex":I
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v29, "textDir":Landroid/text/TextDirectionHeuristic;
    .local v31, "paint":Landroid/text/TextPaint;
    .local v32, "bufStart":I
    .local v33, "source":Ljava/lang/CharSequence;
    .local v35, "ellipsizedWidth":F
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    .restart local v57    # "firstWidth":I
    .local v61, "variableTabStops":[F
    :cond_631
    move/from16 v74, v0

    move-object/from16 v75, v3

    move/from16 v78, v4

    move/from16 v79, v5

    move/from16 v81, v6

    move/from16 v82, v7

    move/from16 v85, v10

    move-object v3, v11

    move v0, v12

    move/from16 v90, v13

    move-object/from16 v70, v14

    move-object/from16 v69, v18

    move/from16 v73, v20

    move/from16 v89, v22

    move/from16 v80, v25

    move-object/from16 v72, v26

    move-object/from16 v83, v29

    move-object/from16 v84, v31

    move/from16 v86, v32

    move-object/from16 v87, v33

    move/from16 v71, v35

    move/from16 v6, v52

    move/from16 v10, v53

    move/from16 v4, v56

    move/from16 v32, v57

    move-object/from16 v29, v61

    move-object/from16 v11, p0

    move/from16 v61, v8

    move/from16 v31, v9

    move/from16 v35, v15

    move/from16 v33, v17

    move/from16 v8, v55

    .line 1008
    .end local v5    # "paraStart":I
    .end local v7    # "fmAscent":I
    .end local v9    # "restWidth":I
    .end local v11    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v12    # "spanEnd":I
    .end local v13    # "spanStart":I
    .end local v14    # "spanned":Landroid/text/Spanned;
    .end local v15    # "breakIndex":I
    .end local v17    # "firstWidthLineCount":I
    .end local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v25    # "paraIndex":I
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .end local v57    # "firstWidth":I
    .local v0, "spanEnd":I
    .local v3, "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v4, "defaultTop":I
    .local v6, "defaultBottom":I
    .local v8, "defaultAscent":I
    .local v10, "defaultDescent":I
    .local v29, "variableTabStops":[F
    .local v31, "restWidth":I
    .local v32, "firstWidth":I
    .local v33, "firstWidthLineCount":I
    .local v35, "breakIndex":I
    .local v61, "breakCount":I
    .restart local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v70    # "spanned":Landroid/text/Spanned;
    .restart local v71    # "ellipsizedWidth":F
    .restart local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v74    # "fmDescent":I
    .restart local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .restart local v78    # "paraEnd":I
    .restart local v79    # "paraStart":I
    .restart local v80    # "paraIndex":I
    .restart local v81    # "remainingLineCount":I
    .restart local v82    # "fmAscent":I
    .restart local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .restart local v84    # "paint":Landroid/text/TextPaint;
    .restart local v85    # "bufEnd":I
    .restart local v86    # "bufStart":I
    .restart local v87    # "source":Ljava/lang/CharSequence;
    .restart local v90    # "spanStart":I
    :goto_66f
    move v13, v0

    move/from16 v56, v4

    move/from16 v52, v6

    move/from16 v55, v8

    move/from16 v53, v10

    move/from16 v9, v31

    move/from16 v11, v32

    move/from16 v17, v33

    move/from16 v21, v35

    move/from16 v19, v54

    move/from16 v8, v61

    move/from16 v20, v62

    move-object/from16 v12, v63

    move/from16 v0, v64

    move/from16 v24, v65

    move-object/from16 v18, v69

    move-object/from16 v14, v70

    move/from16 v35, v71

    move-object/from16 v26, v72

    move/from16 v15, v74

    move/from16 v4, v78

    move/from16 v5, v79

    move/from16 v25, v80

    move/from16 v6, v81

    move/from16 v7, v82

    move-object/from16 v31, v84

    move/from16 v10, v85

    move/from16 v32, v86

    move-object/from16 v33, v87

    move-object/from16 v54, v3

    move-object/from16 v61, v29

    move-object/from16 v3, v75

    move-object/from16 v29, v83

    .end local v90    # "spanStart":I
    .restart local v13    # "spanStart":I
    goto/16 :goto_42d

    .end local v62    # "spanEndCacheIndex":I
    .end local v63    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v64    # "here":I
    .end local v65    # "v":I
    .end local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v70    # "spanned":Landroid/text/Spanned;
    .end local v71    # "ellipsizedWidth":F
    .end local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v74    # "fmDescent":I
    .end local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v78    # "paraEnd":I
    .end local v79    # "paraStart":I
    .end local v80    # "paraIndex":I
    .end local v81    # "remainingLineCount":I
    .end local v82    # "fmAscent":I
    .end local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v84    # "paint":Landroid/text/TextPaint;
    .end local v85    # "bufEnd":I
    .end local v86    # "bufStart":I
    .end local v87    # "source":Ljava/lang/CharSequence;
    .local v0, "here":I
    .local v3, "measuredPara":Landroid/text/MeasuredParagraph;
    .local v4, "paraEnd":I
    .restart local v5    # "paraStart":I
    .local v6, "remainingLineCount":I
    .restart local v7    # "fmAscent":I
    .local v8, "breakCount":I
    .restart local v9    # "restWidth":I
    .local v10, "bufEnd":I
    .local v11, "firstWidth":I
    .local v12, "lineBreaker":Landroid/graphics/text/LineBreaker;
    .restart local v14    # "spanned":Landroid/text/Spanned;
    .local v15, "fmDescent":I
    .restart local v17    # "firstWidthLineCount":I
    .restart local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v19    # "fmCacheIndex":I
    .restart local v20    # "spanEndCacheIndex":I
    .local v21, "breakIndex":I
    .restart local v24    # "v":I
    .restart local v25    # "paraIndex":I
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v29, "textDir":Landroid/text/TextDirectionHeuristic;
    .local v31, "paint":Landroid/text/TextPaint;
    .local v32, "bufStart":I
    .local v33, "source":Ljava/lang/CharSequence;
    .local v35, "ellipsizedWidth":F
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .local v54, "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    .local v61, "variableTabStops":[F
    :cond_6b2
    move/from16 v23, v0

    move-object/from16 v75, v3

    move/from16 v78, v4

    move/from16 v79, v5

    move/from16 v81, v6

    move/from16 v85, v10

    move-object/from16 v63, v12

    move/from16 v90, v13

    move-object/from16 v70, v14

    move-object/from16 v69, v18

    move/from16 v80, v25

    move-object/from16 v72, v26

    move-object/from16 v83, v29

    move-object/from16 v84, v31

    move/from16 v86, v32

    move-object/from16 v87, v33

    move/from16 v71, v35

    move/from16 v6, v52

    move/from16 v10, v53

    move-object/from16 v3, v54

    move/from16 v4, v56

    move-object/from16 v29, v61

    const/16 v73, 0x1

    const/16 v89, 0x0

    move/from16 v61, v8

    move/from16 v31, v9

    move/from16 v32, v11

    move/from16 v33, v17

    move/from16 v8, v55

    move-object/from16 v11, p0

    .line 1088
    .end local v0    # "here":I
    .end local v5    # "paraStart":I
    .end local v9    # "restWidth":I
    .end local v11    # "firstWidth":I
    .end local v12    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v13    # "spanStart":I
    .end local v14    # "spanned":Landroid/text/Spanned;
    .end local v17    # "firstWidthLineCount":I
    .end local v18    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v25    # "paraIndex":I
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v35    # "ellipsizedWidth":F
    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .local v3, "fm":Landroid/graphics/Paint$FontMetricsInt;
    .local v4, "defaultTop":I
    .local v6, "defaultBottom":I
    .local v8, "defaultAscent":I
    .local v10, "defaultDescent":I
    .restart local v23    # "here":I
    .local v29, "variableTabStops":[F
    .local v31, "restWidth":I
    .local v32, "firstWidth":I
    .local v33, "firstWidthLineCount":I
    .local v61, "breakCount":I
    .restart local v63    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .restart local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v70    # "spanned":Landroid/text/Spanned;
    .restart local v71    # "ellipsizedWidth":F
    .restart local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .restart local v78    # "paraEnd":I
    .restart local v79    # "paraStart":I
    .restart local v80    # "paraIndex":I
    .restart local v81    # "remainingLineCount":I
    .restart local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .restart local v84    # "paint":Landroid/text/TextPaint;
    .restart local v85    # "bufEnd":I
    .restart local v86    # "bufStart":I
    .restart local v87    # "source":Ljava/lang/CharSequence;
    move/from16 v0, v78

    move/from16 v5, v85

    .end local v78    # "paraEnd":I
    .end local v85    # "bufEnd":I
    .local v0, "paraEnd":I
    .local v5, "bufEnd":I
    if-ne v0, v5, :cond_706

    .line 1089
    move/from16 v14, v24

    move-object/from16 v1, v34

    move/from16 v0, v40

    move-object/from16 v2, v41

    move-object/from16 v7, v42

    move-object/from16 v9, v43

    move-object/from16 v12, v44

    move-object/from16 v13, v45

    goto/16 :goto_76d

    .line 870
    .end local v0    # "paraEnd":I
    .end local v1    # "fmTop":I
    .end local v2    # "fmBottom":I
    .end local v7    # "fmAscent":I
    .end local v15    # "fmDescent":I
    .end local v19    # "fmCacheIndex":I
    .end local v20    # "spanEndCacheIndex":I
    .end local v21    # "breakIndex":I
    .end local v23    # "here":I
    .end local v29    # "variableTabStops":[F
    .end local v30    # "res":Landroid/graphics/text/LineBreaker$Result;
    .end local v31    # "restWidth":I
    .end local v32    # "firstWidth":I
    .end local v33    # "firstWidthLineCount":I
    .end local v36    # "chooseHt":[Landroid/text/style/LineHeightSpan;
    .end local v37    # "chs":[C
    .end local v38    # "spanEndCache":[I
    .end local v39    # "fmCache":[I
    .end local v59    # "ellipsisMayBeApplied":Z
    .end local v61    # "breakCount":I
    .end local v75    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v79    # "paraStart":I
    .end local v81    # "remainingLineCount":I
    :cond_706
    add-int/lit8 v0, v80, 0x1

    move-object/from16 v54, v3

    move/from16 v56, v4

    move/from16 v52, v6

    move/from16 v55, v8

    move/from16 v53, v10

    move-object v13, v11

    move-object/from16 v1, v34

    move-object/from16 v18, v41

    move-object/from16 v19, v42

    move-object/from16 v20, v43

    move-object/from16 v21, v44

    move-object/from16 v22, v45

    move-object/from16 v23, v51

    move-object/from16 v7, v60

    move-object/from16 v51, v63

    move-object/from16 v30, v69

    move-object/from16 v14, v70

    move/from16 v35, v71

    move-object/from16 v26, v72

    move/from16 v15, v73

    move-object/from16 v8, v83

    move-object/from16 v9, v84

    move/from16 v11, v86

    move-object/from16 v12, v87

    move v6, v0

    move v10, v5

    move/from16 v0, v40

    .end local v80    # "paraIndex":I
    .local v0, "paraIndex":I
    goto/16 :goto_208

    .end local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v4    # "defaultTop":I
    .end local v5    # "bufEnd":I
    .end local v34    # "chooseHtv":[I
    .end local v40    # "lineBreakCapacity":I
    .end local v41    # "breaks":[I
    .end local v42    # "lineWidths":[F
    .end local v43    # "ascents":[F
    .end local v44    # "descents":[F
    .end local v45    # "hasTabs":[Z
    .end local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v63    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v70    # "spanned":Landroid/text/Spanned;
    .end local v71    # "ellipsizedWidth":F
    .end local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .end local v84    # "paint":Landroid/text/TextPaint;
    .end local v86    # "bufStart":I
    .end local v87    # "source":Ljava/lang/CharSequence;
    .local v0, "lineBreakCapacity":I
    .local v1, "chooseHtv":[I
    .local v6, "paraIndex":I
    .local v7, "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .local v8, "textDir":Landroid/text/TextDirectionHeuristic;
    .local v9, "paint":Landroid/text/TextPaint;
    .local v10, "bufEnd":I
    .local v11, "bufStart":I
    .local v12, "source":Ljava/lang/CharSequence;
    .restart local v14    # "spanned":Landroid/text/Spanned;
    .local v18, "breaks":[I
    .local v19, "lineWidths":[F
    .local v20, "ascents":[F
    .local v21, "descents":[F
    .restart local v22    # "hasTabs":[Z
    .local v23, "hyphenEdits":[I
    .restart local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .local v30, "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v35    # "ellipsizedWidth":F
    .local v51, "lineBreaker":Landroid/graphics/text/LineBreaker;
    .restart local v52    # "defaultBottom":I
    .restart local v53    # "defaultDescent":I
    .restart local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v55    # "defaultAscent":I
    .restart local v56    # "defaultTop":I
    :cond_73d
    move/from16 v80, v6

    move-object/from16 v60, v7

    move-object/from16 v83, v8

    move-object/from16 v84, v9

    move v5, v10

    move/from16 v86, v11

    move-object/from16 v87, v12

    move-object v11, v13

    move-object/from16 v70, v14

    move-object/from16 v72, v26

    move-object/from16 v69, v30

    move/from16 v71, v35

    move-object/from16 v63, v51

    move/from16 v6, v52

    move/from16 v10, v53

    move-object/from16 v3, v54

    move/from16 v8, v55

    move/from16 v4, v56

    .end local v7    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .end local v9    # "paint":Landroid/text/TextPaint;
    .end local v11    # "bufStart":I
    .end local v12    # "source":Ljava/lang/CharSequence;
    .end local v14    # "spanned":Landroid/text/Spanned;
    .end local v26    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .end local v30    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .end local v35    # "ellipsizedWidth":F
    .end local v51    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .end local v52    # "defaultBottom":I
    .end local v53    # "defaultDescent":I
    .end local v54    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .end local v55    # "defaultAscent":I
    .end local v56    # "defaultTop":I
    .restart local v3    # "fm":Landroid/graphics/Paint$FontMetricsInt;
    .restart local v4    # "defaultTop":I
    .restart local v5    # "bufEnd":I
    .local v6, "defaultBottom":I
    .local v8, "defaultAscent":I
    .local v10, "defaultDescent":I
    .restart local v60    # "paragraphInfo":[Landroid/text/PrecomputedText$ParagraphInfo;
    .restart local v63    # "lineBreaker":Landroid/graphics/text/LineBreaker;
    .restart local v69    # "ellipsize":Landroid/text/TextUtils$TruncateAt;
    .restart local v70    # "spanned":Landroid/text/Spanned;
    .restart local v71    # "ellipsizedWidth":F
    .restart local v72    # "constraints":Landroid/graphics/text/LineBreaker$ParagraphConstraints;
    .restart local v80    # "paraIndex":I
    .restart local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .restart local v84    # "paint":Landroid/text/TextPaint;
    .restart local v86    # "bufStart":I
    .restart local v87    # "source":Ljava/lang/CharSequence;
    move-object/from16 v2, v18

    move-object/from16 v7, v19

    move-object/from16 v9, v20

    move-object/from16 v12, v21

    move-object/from16 v13, v22

    move-object/from16 v51, v23

    move/from16 v14, v24

    .line 1093
    .end local v18    # "breaks":[I
    .end local v19    # "lineWidths":[F
    .end local v20    # "ascents":[F
    .end local v21    # "descents":[F
    .end local v22    # "hasTabs":[Z
    .end local v23    # "hyphenEdits":[I
    .end local v24    # "v":I
    .end local v80    # "paraIndex":I
    .local v2, "breaks":[I
    .local v7, "lineWidths":[F
    .local v9, "ascents":[F
    .local v12, "descents":[F
    .local v13, "hasTabs":[Z
    .local v14, "v":I
    .local v51, "hyphenEdits":[I
    :goto_76d
    move/from16 v15, v86

    .end local v86    # "bufStart":I
    .local v15, "bufStart":I
    if-eq v5, v15, :cond_78a

    move/from16 v52, v0

    .end local v0    # "lineBreakCapacity":I
    .local v52, "lineBreakCapacity":I
    add-int/lit8 v0, v5, -0x1

    move-object/from16 v53, v1

    move-object/from16 v1, v87

    .end local v87    # "source":Ljava/lang/CharSequence;
    .local v1, "source":Ljava/lang/CharSequence;
    .local v53, "chooseHtv":[I
    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    move-object/from16 v54, v2

    .end local v2    # "breaks":[I
    .local v54, "breaks":[I
    const/16 v2, 0xa

    if-ne v0, v2, :cond_784

    goto :goto_792

    :cond_784
    move/from16 v56, v4

    move-object/from16 v0, v84

    goto/16 :goto_805

    .end local v52    # "lineBreakCapacity":I
    .end local v53    # "chooseHtv":[I
    .end local v54    # "breaks":[I
    .restart local v0    # "lineBreakCapacity":I
    .local v1, "chooseHtv":[I
    .restart local v2    # "breaks":[I
    .restart local v87    # "source":Ljava/lang/CharSequence;
    :cond_78a
    move/from16 v52, v0

    move-object/from16 v53, v1

    move-object/from16 v54, v2

    move-object/from16 v1, v87

    .end local v0    # "lineBreakCapacity":I
    .end local v2    # "breaks":[I
    .end local v87    # "source":Ljava/lang/CharSequence;
    .local v1, "source":Ljava/lang/CharSequence;
    .restart local v52    # "lineBreakCapacity":I
    .restart local v53    # "chooseHtv":[I
    .restart local v54    # "breaks":[I
    :goto_792
    iget v0, v11, Landroid/text/StaticLayout;->mLineCount:I

    iget v2, v11, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-ge v0, v2, :cond_801

    .line 1095
    nop

    .line 1096
    move-object/from16 v0, v83

    const/4 v2, 0x0

    .end local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    .local v0, "textDir":Landroid/text/TextDirectionHeuristic;
    invoke-static {v1, v5, v5, v0, v2}, Landroid/text/MeasuredParagraph;->buildForBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/MeasuredParagraph;)Landroid/text/MeasuredParagraph;

    move-result-object v2

    .line 1097
    .local v2, "measuredPara":Landroid/text/MeasuredParagraph;
    if-eqz v8, :cond_7b1

    if-eqz v10, :cond_7b1

    .line 1098
    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 1099
    iput v8, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 1100
    iput v10, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 1101
    iput v6, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move-object/from16 v83, v0

    move-object/from16 v0, v84

    goto :goto_7b8

    .line 1103
    :cond_7b1
    move-object/from16 v83, v0

    move-object/from16 v0, v84

    .end local v84    # "paint":Landroid/text/TextPaint;
    .local v0, "paint":Landroid/text/TextPaint;
    .restart local v83    # "textDir":Landroid/text/TextDirectionHeuristic;
    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 1106
    :goto_7b8
    move/from16 v56, v4

    .end local v4    # "defaultTop":I
    .restart local v56    # "defaultTop":I
    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    move/from16 v21, v4

    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v22, v4

    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move/from16 v23, v4

    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v24, v4

    const/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v39, 0x0

    move-object/from16 v17, p0

    move-object/from16 v18, v1

    move/from16 v19, v5

    move/from16 v20, v5

    move/from16 v25, v14

    move/from16 v26, v47

    move/from16 v27, v48

    move-object/from16 v30, v3

    move/from16 v33, v16

    move-object/from16 v34, v2

    move/from16 v35, v5

    move/from16 v36, p2

    move/from16 v37, p3

    move/from16 v38, v49

    move/from16 v40, v15

    move-object/from16 v41, v69

    move/from16 v42, v71

    move-object/from16 v44, v0

    invoke-direct/range {v17 .. v45}, Landroid/text/StaticLayout;->out(Ljava/lang/CharSequence;IIIIIIIFF[Landroid/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZIZLandroid/text/MeasuredParagraph;IZZZ[CILandroid/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    move-result v14

    goto :goto_805

    .line 1093
    .end local v0    # "paint":Landroid/text/TextPaint;
    .end local v2    # "measuredPara":Landroid/text/MeasuredParagraph;
    .end local v56    # "defaultTop":I
    .restart local v4    # "defaultTop":I
    .restart local v84    # "paint":Landroid/text/TextPaint;
    :cond_801
    move/from16 v56, v4

    move-object/from16 v0, v84

    .line 1117
    .end local v4    # "defaultTop":I
    .end local v84    # "paint":Landroid/text/TextPaint;
    .restart local v0    # "paint":Landroid/text/TextPaint;
    .restart local v56    # "defaultTop":I
    :goto_805
    return-void

    :pswitch_data_806
    .packed-switch 0x0
        :pswitch_1c0
        :pswitch_190
        :pswitch_18b
    .end packed-switch
.end method

.method public whitelist getBottomPadding()I
    .registers 2

    .line 1482
    iget v0, p0, Landroid/text/StaticLayout;->mBottomPadding:I

    return v0
.end method

.method public whitelist getEllipsisCount(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1557
    iget v0, p0, Landroid/text/StaticLayout;->mColumns:I

    const/4 v1, 0x7

    if-ge v0, v1, :cond_7

    .line 1558
    const/4 v0, 0x0

    return v0

    .line 1561
    :cond_7
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x6

    aget v0, v0, v1

    return v0
.end method

.method public whitelist getEllipsisStart(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1566
    iget v0, p0, Landroid/text/StaticLayout;->mColumns:I

    const/4 v1, 0x7

    if-ge v0, v1, :cond_7

    .line 1567
    const/4 v0, 0x0

    return v0

    .line 1570
    :cond_7
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method public blacklist getEndHyphenEdit(I)I
    .registers 4
    .param p1, "lineNumber"    # I

    .line 1520
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x4

    aget v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Landroid/text/StaticLayout;->unpackEndHyphenEdit(I)I

    move-result v0

    return v0
.end method

.method public greylist-max-p getHeight(Z)I
    .registers 6
    .param p1, "cap"    # Z

    .line 1592
    const/4 v0, -0x1

    if-eqz p1, :cond_3b

    iget v1, p0, Landroid/text/StaticLayout;->mLineCount:I

    iget v2, p0, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-le v1, v2, :cond_3b

    iget v1, p0, Landroid/text/StaticLayout;->mMaxLineHeight:I

    if-ne v1, v0, :cond_3b

    .line 1593
    const-string v1, "StaticLayout"

    const/4 v2, 0x5

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 1594
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "maxLineHeight should not be -1.  maxLines:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lineCount:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/text/StaticLayout;->mLineCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1599
    :cond_3b
    if-eqz p1, :cond_4a

    iget v1, p0, Landroid/text/StaticLayout;->mLineCount:I

    iget v2, p0, Landroid/text/StaticLayout;->mMaximumVisibleLineCount:I

    if-le v1, v2, :cond_4a

    iget v1, p0, Landroid/text/StaticLayout;->mMaxLineHeight:I

    if-eq v1, v0, :cond_4a

    .line 1600
    iget v0, p0, Landroid/text/StaticLayout;->mMaxLineHeight:I

    goto :goto_4e

    :cond_4a
    invoke-super {p0}, Landroid/text/Layout;->getHeight()I

    move-result v0

    .line 1599
    :goto_4e
    return v0
.end method

.method public greylist-max-o getIndentAdjust(ILandroid/text/Layout$Alignment;)I
    .registers 7
    .param p1, "line"    # I
    .param p2, "align"    # Landroid/text/Layout$Alignment;

    .line 1528
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_18

    .line 1529
    iget-object v0, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    if-nez v0, :cond_a

    .line 1530
    return v1

    .line 1532
    :cond_a
    iget-object v0, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    iget-object v1, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget v0, v0, v1

    return v0

    .line 1534
    :cond_18
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    if-ne p2, v0, :cond_30

    .line 1535
    iget-object v0, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    if-nez v0, :cond_21

    .line 1536
    return v1

    .line 1538
    :cond_21
    iget-object v0, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    iget-object v1, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget v0, v0, v1

    neg-int v0, v0

    return v0

    .line 1540
    :cond_30
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    if-ne p2, v0, :cond_5d

    .line 1541
    const/4 v0, 0x0

    .line 1542
    .local v0, "left":I
    iget-object v1, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    if-eqz v1, :cond_46

    .line 1543
    iget-object v1, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    iget-object v2, p0, Landroid/text/StaticLayout;->mLeftIndents:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v0, v1, v2

    .line 1545
    :cond_46
    const/4 v1, 0x0

    .line 1546
    .local v1, "right":I
    iget-object v2, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    if-eqz v2, :cond_58

    .line 1547
    iget-object v2, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    iget-object v3, p0, Landroid/text/StaticLayout;->mRightIndents:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget v1, v2, v3

    .line 1549
    :cond_58
    sub-int v2, v0, v1

    shr-int/lit8 v2, v2, 0x1

    return v2

    .line 1551
    .end local v0    # "left":I
    .end local v1    # "right":I
    :cond_5d
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unhandled alignment "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public whitelist getLineContainsTab(I)Z
    .registers 5
    .param p1, "line"    # I

    .line 1464
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    const/4 v2, 0x0

    add-int/2addr v1, v2

    aget v0, v0, v1

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_f

    const/4 v2, 0x1

    :cond_f
    return v2
.end method

.method public whitelist getLineCount()I
    .registers 2

    .line 1431
    iget v0, p0, Landroid/text/StaticLayout;->mLineCount:I

    return v0
.end method

.method public whitelist getLineDescent(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1449
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public final whitelist getLineDirections(I)Landroid/text/Layout$Directions;
    .registers 3
    .param p1, "line"    # I

    .line 1469
    invoke-virtual {p0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    if-gt p1, v0, :cond_b

    .line 1472
    iget-object v0, p0, Landroid/text/StaticLayout;->mLineDirections:[Landroid/text/Layout$Directions;

    aget-object v0, v0, p1

    return-object v0

    .line 1470
    :cond_b
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public greylist-max-o getLineExtra(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1444
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x3

    aget v0, v0, v1

    return v0
.end method

.method public whitelist getLineForVertical(I)I
    .registers 8
    .param p1, "vertical"    # I

    .line 1410
    iget v0, p0, Landroid/text/StaticLayout;->mLineCount:I

    .line 1411
    .local v0, "high":I
    const/4 v1, -0x1

    .line 1413
    .local v1, "low":I
    iget-object v2, p0, Landroid/text/StaticLayout;->mLines:[I

    .line 1414
    .local v2, "lines":[I
    :goto_5
    sub-int v3, v0, v1

    const/4 v4, 0x1

    if-le v3, v4, :cond_19

    .line 1415
    add-int v3, v0, v1

    shr-int/2addr v3, v4

    .line 1416
    .local v3, "guess":I
    iget v5, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v5, v3

    add-int/2addr v5, v4

    aget v4, v2, v5

    if-le v4, p1, :cond_17

    .line 1417
    move v0, v3

    goto :goto_5

    .line 1419
    :cond_17
    move v1, v3

    goto :goto_5

    .line 1422
    .end local v3    # "guess":I
    :cond_19
    if-gez v1, :cond_1d

    .line 1423
    const/4 v3, 0x0

    return v3

    .line 1425
    :cond_1d
    return v1
.end method

.method public whitelist getLineStart(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1454
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x0

    aget v0, v0, v1

    const v1, 0x1fffffff

    and-int/2addr v0, v1

    return v0
.end method

.method public whitelist getLineTop(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1436
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public whitelist getParagraphDirection(I)I
    .registers 4
    .param p1, "line"    # I

    .line 1459
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x0

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x1e

    return v0
.end method

.method public blacklist getStartHyphenEdit(I)I
    .registers 4
    .param p1, "lineNumber"    # I

    .line 1508
    iget-object v0, p0, Landroid/text/StaticLayout;->mLines:[I

    iget v1, p0, Landroid/text/StaticLayout;->mColumns:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x4

    aget v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Landroid/text/StaticLayout;->unpackStartHyphenEdit(I)I

    move-result v0

    return v0
.end method

.method public whitelist getTopPadding()I
    .registers 2

    .line 1477
    iget v0, p0, Landroid/text/StaticLayout;->mTopPadding:I

    return v0
.end method
