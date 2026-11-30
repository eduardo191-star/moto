.class public abstract Landroid/text/Layout;
.super Ljava/lang/Object;
.source "Layout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/text/Layout$Alignment;,
        Landroid/text/Layout$TabStops;,
        Landroid/text/Layout$Directions;,
        Landroid/text/Layout$CharacterBoundsListener;,
        Landroid/text/Layout$HorizontalMeasurementProvider;,
        Landroid/text/Layout$TextInclusionStrategy;,
        Landroid/text/Layout$SelectionRectangleConsumer;,
        Landroid/text/Layout$Builder;,
        Landroid/text/Layout$TextSelectionLayout;,
        Landroid/text/Layout$Direction;,
        Landroid/text/Layout$SpannedEllipsizer;,
        Landroid/text/Layout$Ellipsizer;,
        Landroid/text/Layout$JustificationMode;,
        Landroid/text/Layout$HyphenationFrequency;,
        Landroid/text/Layout$BreakStrategy;
    }
.end annotation


# static fields
.field public static final whitelist BREAK_STRATEGY_BALANCED:I = 0x2

.field public static final whitelist BREAK_STRATEGY_HIGH_QUALITY:I = 0x1

.field public static final whitelist BREAK_STRATEGY_SIMPLE:I = 0x0

.field public static final whitelist DEFAULT_LINESPACING_ADDITION:F = 0.0f

.field public static final whitelist DEFAULT_LINESPACING_MULTIPLIER:F = 1.0f

.field public static final greylist DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

.field public static final greylist DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

.field public static final whitelist DIR_LEFT_TO_RIGHT:I = 0x1

.field static final greylist DIR_REQUEST_DEFAULT_LTR:I = 0x2

.field static final greylist-max-o DIR_REQUEST_DEFAULT_RTL:I = -0x2

.field static final greylist-max-o DIR_REQUEST_LTR:I = 0x1

.field static final greylist-max-o DIR_REQUEST_RTL:I = -0x1

.field public static final whitelist DIR_RIGHT_TO_LEFT:I = -0x1

.field private static final blacklist HIGH_CONTRAST_TEXT_BORDER_WIDTH_FACTOR:F = 0.2f

.field private static final blacklist HIGH_CONTRAST_TEXT_BORDER_WIDTH_MIN_PX:F = 4.0f

.field public static final whitelist HYPHENATION_FREQUENCY_FULL:I = 0x2

.field public static final whitelist HYPHENATION_FREQUENCY_FULL_FAST:I = 0x4

.field public static final whitelist HYPHENATION_FREQUENCY_NONE:I = 0x0

.field public static final whitelist HYPHENATION_FREQUENCY_NORMAL:I = 0x1

.field public static final whitelist HYPHENATION_FREQUENCY_NORMAL_FAST:I = 0x3

.field public static final whitelist INCLUSION_STRATEGY_ANY_OVERLAP:Landroid/text/Layout$TextInclusionStrategy;

.field public static final whitelist INCLUSION_STRATEGY_CONTAINS_ALL:Landroid/text/Layout$TextInclusionStrategy;

.field public static final whitelist INCLUSION_STRATEGY_CONTAINS_CENTER:Landroid/text/Layout$TextInclusionStrategy;

.field public static final whitelist JUSTIFICATION_MODE_INTER_CHARACTER:I = 0x2

.field public static final whitelist JUSTIFICATION_MODE_INTER_WORD:I = 0x1

.field public static final whitelist JUSTIFICATION_MODE_NONE:I = 0x0

.field private static final greylist-max-o NO_PARA_SPANS:[Landroid/text/style/ParagraphStyle;

.field static final greylist-max-o RUN_LENGTH_MASK:I = 0x3ffffff

.field static final greylist-max-o RUN_LEVEL_MASK:I = 0x3f

.field static final greylist-max-o RUN_LEVEL_SHIFT:I = 0x1a

.field static final greylist-max-o RUN_RTL_FLAG:I = 0x4000000

.field private static final blacklist TAB_INCREMENT:F = 20.0f

.field public static final greylist-max-o TEXT_SELECTION_LAYOUT_LEFT_TO_RIGHT:I = 0x1

.field public static final greylist-max-o TEXT_SELECTION_LAYOUT_RIGHT_TO_LEFT:I

.field private static final greylist-max-o sTempRect:Landroid/graphics/Rect;


# instance fields
.field private greylist-max-o mAlignment:Landroid/text/Layout$Alignment;

.field private blacklist mBreakStrategy:I

.field private blacklist mEllipsize:Landroid/text/TextUtils$TruncateAt;

.field private blacklist mEllipsizedWidth:I

.field private blacklist mFallbackLineSpacing:Z

.field private blacklist mHyphenationFrequency:I

.field private blacklist mIncludePad:Z

.field private greylist-max-o mJustificationMode:I

.field private blacklist mLeftIndents:[I

.field private greylist-max-o mLineBackgroundSpans:Landroid/text/SpanSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/text/SpanSet<",
            "Landroid/text/style/LineBackgroundSpan;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mLineBreakConfig:Landroid/graphics/text/LineBreakConfig;

.field private blacklist mLineInfo:Landroid/text/TextLine$LineInfo;

.field private blacklist mMaxLines:I

.field private blacklist mMinimumFontMetrics:Landroid/graphics/Paint$FontMetrics;

.field private greylist mPaint:Landroid/text/TextPaint;

.field private blacklist mRightIndents:[I

.field private blacklist mShiftDrawingOffsetForStartOverhang:Z

.field private greylist-max-o mSpacingAdd:F

.field private greylist-max-o mSpacingMult:F

.field private blacklist mSpanColors:Landroid/text/SpanColors;

.field private greylist-max-o mSpannedText:Z

.field private greylist-max-o mText:Ljava/lang/CharSequence;

.field private greylist-max-o mTextDir:Landroid/text/TextDirectionHeuristic;

.field private blacklist mUseBoundsForWidth:Z

.field private greylist-max-o mWidth:I

.field private final greylist-max-o mWorkPaint:Landroid/text/TextPaint;

.field private final blacklist mWorkPlainPaint:Landroid/graphics/Paint;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmSpanColors(Landroid/text/Layout;)Landroid/text/SpanColors;
    .registers 1

    iget-object p0, p0, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSpannedText(Landroid/text/Layout;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/text/Layout;->mSpannedText:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mellipsize(Landroid/text/Layout;III[CILandroid/text/TextUtils$TruncateAt;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Landroid/text/Layout;->ellipsize(III[CILandroid/text/TextUtils$TruncateAt;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetHorizontal(Landroid/text/Layout;IZ)F
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/text/Layout;->getHorizontal(IZ)F

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetLineHorizontals(Landroid/text/Layout;IZZ)[F
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/text/Layout;->getLineHorizontals(IZZ)[F

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$misHighContrastTextDark(Landroid/text/Layout;I)Z
    .registers 2

    invoke-direct {p0, p1}, Landroid/text/Layout;->isHighContrastTextDark(I)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 161
    const-class v0, Landroid/text/style/ParagraphStyle;

    .line 162
    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->emptyArray(Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/ParagraphStyle;

    sput-object v0, Landroid/text/Layout;->NO_PARA_SPANS:[Landroid/text/style/ParagraphStyle;

    .line 206
    new-instance v0, Landroid/text/Layout$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/text/Layout$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Landroid/text/Layout;->INCLUSION_STRATEGY_ANY_OVERLAP:Landroid/text/Layout$TextInclusionStrategy;

    .line 214
    new-instance v0, Landroid/text/Layout$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/text/Layout$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Landroid/text/Layout;->INCLUSION_STRATEGY_CONTAINS_CENTER:Landroid/text/Layout$TextInclusionStrategy;

    .line 223
    new-instance v0, Landroid/text/Layout$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/text/Layout$$ExternalSyntheticLambda3;-><init>()V

    sput-object v0, Landroid/text/Layout;->INCLUSION_STRATEGY_CONTAINS_ALL:Landroid/text/Layout$TextInclusionStrategy;

    .line 3643
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Landroid/text/Layout;->sTempRect:Landroid/graphics/Rect;

    .line 3704
    new-instance v0, Landroid/text/Layout$Directions;

    const v1, 0x3ffffff

    const/4 v2, 0x0

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/Layout$Directions;-><init>([I)V

    sput-object v0, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    .line 3710
    new-instance v0, Landroid/text/Layout$Directions;

    const v1, 0x7ffffff

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/Layout$Directions;-><init>([I)V

    sput-object v0, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    return-void
.end method

.method protected constructor whitelist <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FF)V
    .registers 29
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "paint"    # Landroid/text/TextPaint;
    .param p3, "width"    # I
    .param p4, "align"    # Landroid/text/Layout$Alignment;
    .param p5, "spacingMult"    # F
    .param p6, "spacingAdd"    # F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v6, p5

    move/from16 v7, p6

    .line 311
    sget-object v5, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    sget-object v18, Landroid/graphics/text/LineBreakConfig;->NONE:Landroid/graphics/text/LineBreakConfig;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x7fffffff

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v0 .. v21}, Landroid/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZZILandroid/text/TextUtils$TruncateAt;III[I[IILandroid/graphics/text/LineBreakConfig;ZZLandroid/graphics/Paint$FontMetrics;)V

    .line 315
    return-void
.end method

.method protected constructor blacklist <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/TextDirectionHeuristic;FFZZILandroid/text/TextUtils$TruncateAt;III[I[IILandroid/graphics/text/LineBreakConfig;ZZLandroid/graphics/Paint$FontMetrics;)V
    .registers 38
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "paint"    # Landroid/text/TextPaint;
    .param p3, "width"    # I
    .param p4, "align"    # Landroid/text/Layout$Alignment;
    .param p5, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p6, "spacingMult"    # F
    .param p7, "spacingAdd"    # F
    .param p8, "includePad"    # Z
    .param p9, "fallbackLineSpacing"    # Z
    .param p10, "ellipsizedWidth"    # I
    .param p11, "ellipsize"    # Landroid/text/TextUtils$TruncateAt;
    .param p12, "maxLines"    # I
    .param p13, "breakStrategy"    # I
    .param p14, "hyphenationFrequency"    # I
    .param p15, "leftIndents"    # [I
    .param p16, "rightIndents"    # [I
    .param p17, "justificationMode"    # I
    .param p18, "lineBreakConfig"    # Landroid/graphics/text/LineBreakConfig;
    .param p19, "useBoundsForWidth"    # Z
    .param p20, "shiftDrawingOffsetForStartOverhang"    # Z
    .param p21, "minimumFontMetrics"    # Landroid/graphics/Paint$FontMetrics;

    .line 366
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p11

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 3637
    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5}, Landroid/text/TextPaint;-><init>()V

    iput-object v5, v0, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 3638
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    iput-object v5, v0, Landroid/text/Layout;->mWorkPlainPaint:Landroid/graphics/Paint;

    .line 3640
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iput-object v5, v0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 3663
    const/4 v5, 0x0

    iput-object v5, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    .line 368
    if-ltz v3, :cond_83

    .line 375
    if-eqz v2, :cond_2b

    .line 376
    const/4 v5, 0x0

    iput v5, v2, Landroid/text/TextPaint;->bgColor:I

    .line 377
    iput v5, v2, Landroid/text/TextPaint;->baselineShift:I

    .line 380
    :cond_2b
    iput-object v1, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 381
    iput-object v2, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    .line 382
    iput v3, v0, Landroid/text/Layout;->mWidth:I

    .line 383
    move-object/from16 v5, p4

    iput-object v5, v0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 384
    move/from16 v6, p6

    iput v6, v0, Landroid/text/Layout;->mSpacingMult:F

    .line 385
    move/from16 v7, p7

    iput v7, v0, Landroid/text/Layout;->mSpacingAdd:F

    .line 386
    instance-of v8, v1, Landroid/text/Spanned;

    iput-boolean v8, v0, Landroid/text/Layout;->mSpannedText:Z

    .line 387
    move-object/from16 v8, p5

    iput-object v8, v0, Landroid/text/Layout;->mTextDir:Landroid/text/TextDirectionHeuristic;

    .line 388
    move/from16 v9, p8

    iput-boolean v9, v0, Landroid/text/Layout;->mIncludePad:Z

    .line 389
    move/from16 v10, p9

    iput-boolean v10, v0, Landroid/text/Layout;->mFallbackLineSpacing:Z

    .line 390
    if-nez v4, :cond_51

    move v11, v3

    goto :goto_53

    :cond_51
    move/from16 v11, p10

    :goto_53
    iput v11, v0, Landroid/text/Layout;->mEllipsizedWidth:I

    .line 391
    iput-object v4, v0, Landroid/text/Layout;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    .line 392
    move/from16 v11, p12

    iput v11, v0, Landroid/text/Layout;->mMaxLines:I

    .line 393
    move/from16 v12, p13

    iput v12, v0, Landroid/text/Layout;->mBreakStrategy:I

    .line 394
    move/from16 v13, p14

    iput v13, v0, Landroid/text/Layout;->mHyphenationFrequency:I

    .line 395
    move-object/from16 v14, p15

    iput-object v14, v0, Landroid/text/Layout;->mLeftIndents:[I

    .line 396
    move-object/from16 v15, p16

    iput-object v15, v0, Landroid/text/Layout;->mRightIndents:[I

    .line 397
    move/from16 v1, p17

    iput v1, v0, Landroid/text/Layout;->mJustificationMode:I

    .line 398
    move-object/from16 v1, p18

    iput-object v1, v0, Landroid/text/Layout;->mLineBreakConfig:Landroid/graphics/text/LineBreakConfig;

    .line 399
    move/from16 v1, p19

    iput-boolean v1, v0, Landroid/text/Layout;->mUseBoundsForWidth:Z

    .line 400
    move/from16 v1, p20

    iput-boolean v1, v0, Landroid/text/Layout;->mShiftDrawingOffsetForStartOverhang:Z

    .line 401
    move-object/from16 v1, p21

    iput-object v1, v0, Landroid/text/Layout;->mMinimumFontMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 403
    invoke-direct/range {p0 .. p0}, Landroid/text/Layout;->initSpanColors()V

    .line 404
    return-void

    .line 369
    :cond_83
    move-object/from16 v5, p4

    move-object/from16 v8, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p12

    move/from16 v12, p13

    move/from16 v13, p14

    move-object/from16 v14, p15

    move-object/from16 v15, p16

    move-object/from16 v1, p21

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Layout: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " < 0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o addSelection(IIIIILandroid/text/Layout$SelectionRectangleConsumer;)V
    .registers 31
    .param p1, "line"    # I
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "top"    # I
    .param p5, "bottom"    # I
    .param p6, "consumer"    # Landroid/text/Layout$SelectionRectangleConsumer;

    .line 3014
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 3015
    .local v4, "linestart":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    .line 3016
    .local v5, "lineend":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v6

    .line 3018
    .local v6, "dirs":Landroid/text/Layout$Directions;
    if-le v5, v4, :cond_24

    iget-object v7, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    add-int/lit8 v8, v5, -0x1

    invoke-interface {v7, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_24

    .line 3019
    add-int/lit8 v5, v5, -0x1

    .line 3022
    :cond_24
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_25
    iget-object v8, v6, Landroid/text/Layout$Directions;->mDirections:[I

    array-length v8, v8

    if-ge v7, v8, :cond_93

    .line 3023
    iget-object v8, v6, Landroid/text/Layout$Directions;->mDirections:[I

    aget v8, v8, v7

    add-int/2addr v8, v4

    .line 3024
    .local v8, "here":I
    iget-object v9, v6, Landroid/text/Layout$Directions;->mDirections:[I

    add-int/lit8 v10, v7, 0x1

    aget v9, v9, v10

    const v10, 0x3ffffff

    and-int/2addr v9, v10

    add-int/2addr v9, v8

    .line 3026
    .local v9, "there":I
    if-le v9, v5, :cond_3d

    .line 3027
    move v9, v5

    .line 3030
    :cond_3d
    if-gt v2, v9, :cond_88

    if-lt v3, v8, :cond_88

    .line 3031
    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 3032
    .local v10, "st":I
    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 3034
    .local v11, "en":I
    if-eq v10, v11, :cond_83

    .line 3035
    const/4 v12, 0x0

    invoke-direct {v0, v10, v12, v1, v12}, Landroid/text/Layout;->getHorizontal(IZIZ)F

    move-result v13

    .line 3036
    .local v13, "h1":F
    const/4 v14, 0x1

    invoke-direct {v0, v11, v14, v1, v12}, Landroid/text/Layout;->getHorizontal(IZIZ)F

    move-result v15

    .line 3038
    .local v15, "h2":F
    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v22

    .line 3039
    .local v22, "left":F
    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v23

    .line 3042
    .local v23, "right":F
    iget-object v12, v6, Landroid/text/Layout$Directions;->mDirections:[I

    add-int/lit8 v17, v7, 0x1

    aget v12, v12, v17

    const/high16 v17, 0x4000000

    and-int v12, v12, v17

    if-eqz v12, :cond_6c

    .line 3043
    const/16 v21, 0x0

    goto :goto_6e

    .line 3044
    :cond_6c
    move/from16 v21, v14

    :goto_6e
    nop

    .line 3046
    .local v21, "layout":I
    move/from16 v12, p4

    int-to-float v14, v12

    move/from16 v0, p5

    int-to-float v1, v0

    move-object/from16 v16, p6

    move/from16 v17, v22

    move/from16 v18, v14

    move/from16 v19, v23

    move/from16 v20, v1

    invoke-interface/range {v16 .. v21}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    goto :goto_8c

    .line 3034
    .end local v13    # "h1":F
    .end local v15    # "h2":F
    .end local v21    # "layout":I
    .end local v22    # "left":F
    .end local v23    # "right":F
    :cond_83
    move/from16 v12, p4

    move/from16 v0, p5

    goto :goto_8c

    .line 3030
    .end local v10    # "st":I
    .end local v11    # "en":I
    :cond_88
    move/from16 v12, p4

    move/from16 v0, p5

    .line 3022
    .end local v8    # "here":I
    .end local v9    # "there":I
    :goto_8c
    add-int/lit8 v7, v7, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p1

    goto :goto_25

    :cond_93
    move/from16 v12, p4

    move/from16 v0, p5

    .line 3050
    .end local v7    # "i":I
    return-void
.end method

.method private blacklist determineHighContrastHighlightBlendMode(Landroid/graphics/Canvas;)Landroid/graphics/BlendMode;
    .registers 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 658
    invoke-static {p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 659
    const/4 v0, 0x0

    return-object v0

    .line 662
    :cond_8
    iget-object v0, p0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/text/Layout;->isHighContrastTextDark(I)Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Landroid/graphics/BlendMode;->MULTIPLY:Landroid/graphics/BlendMode;

    goto :goto_19

    .line 663
    :cond_17
    sget-object v0, Landroid/graphics/BlendMode;->DIFFERENCE:Landroid/graphics/BlendMode;

    .line 662
    :goto_19
    return-object v0
.end method

.method private blacklist drawHighContrastBackground(Landroid/graphics/Canvas;II)V
    .registers 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "firstLine"    # I
    .param p3, "lastLine"    # I

    .line 1022
    move-object v6, p0

    invoke-static/range {p1 .. p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1023
    return-void

    .line 1026
    :cond_8
    iget-object v0, v6, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    .line 1027
    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v1

    .line 1026
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 1029
    .local v7, "padding":F
    iget-object v0, v6, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v8

    .line 1030
    .local v8, "originalTextColor":I
    iget-object v9, v6, Landroid/text/Layout;->mWorkPlainPaint:Landroid/graphics/Paint;

    .line 1031
    .local v9, "bgPaint":Landroid/graphics/Paint;
    invoke-virtual {v9}, Landroid/graphics/Paint;->reset()V

    .line 1032
    invoke-direct {p0, v8}, Landroid/text/Layout;->isHighContrastTextDark(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, -0x1

    goto :goto_2d

    :cond_2b
    const/high16 v0, -0x1000000

    :goto_2d
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1033
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1035
    move/from16 v10, p2

    invoke-virtual {p0, v10}, Landroid/text/Layout;->getLineStart(I)I

    move-result v11

    .line 1036
    .local v11, "start":I
    move/from16 v12, p3

    invoke-virtual {p0, v12}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v13

    .line 1041
    .local v13, "end":I
    iget-boolean v0, v6, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v0, :cond_54

    iget-object v0, v6, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    if-eqz v0, :cond_54

    .line 1042
    iget-object v0, v6, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    iget-object v1, v6, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    iget-object v2, v6, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spanned;

    invoke-virtual {v0, v1, v2, v11, v13}, Landroid/text/SpanColors;->init(Landroid/text/TextPaint;Landroid/text/Spanned;II)V

    .line 1045
    :cond_54
    new-instance v14, Landroid/text/Layout$1;

    move-object v0, v14

    move-object v1, p0

    move v2, v8

    move-object v3, v9

    move v4, v7

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout$1;-><init>(Landroid/text/Layout;ILandroid/graphics/Paint;FLandroid/graphics/Canvas;)V

    move-object v0, p0

    move v1, v11

    move v2, v13

    move/from16 v3, p2

    move/from16 v4, p3

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout;->forEachCharacterBounds(IIIILandroid/text/Layout$CharacterBoundsListener;)V

    .line 1115
    iget-object v0, v6, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    if-eqz v0, :cond_74

    .line 1116
    iget-object v0, v6, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    invoke-virtual {v0}, Landroid/text/SpanColors;->recycle()V

    .line 1118
    :cond_74
    return-void
.end method

.method private greylist-max-o ellipsize(III[CILandroid/text/TextUtils$TruncateAt;)V
    .registers 21
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "line"    # I
    .param p4, "dest"    # [C
    .param p5, "destoff"    # I
    .param p6, "method"    # Landroid/text/TextUtils$TruncateAt;

    .line 3420
    move-object v0, p0

    move/from16 v1, p3

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v2

    .line 3421
    .local v2, "ellipsisCount":I
    if-nez v2, :cond_a

    .line 3422
    return-void

    .line 3424
    :cond_a
    invoke-virtual {p0, v1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v3

    .line 3425
    .local v3, "ellipsisStart":I
    invoke-virtual {p0, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 3427
    .local v4, "lineStart":I
    invoke-static/range {p6 .. p6}, Landroid/text/TextUtils;->getEllipsisString(Landroid/text/TextUtils$TruncateAt;)Ljava/lang/String;

    move-result-object v5

    .line 3428
    .local v5, "ellipsisString":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    .line 3430
    .local v6, "ellipsisStringLen":I
    const/4 v7, 0x0

    if-lt v2, v6, :cond_1f

    const/4 v8, 0x1

    goto :goto_20

    :cond_1f
    move v8, v7

    .line 3431
    .local v8, "useEllipsisString":Z
    :goto_20
    sub-int v9, p1, v3

    sub-int/2addr v9, v4

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 3432
    .local v7, "min":I
    sub-int v9, p2, v3

    sub-int/2addr v9, v4

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 3434
    .local v9, "max":I
    move v10, v7

    .local v10, "i":I
    :goto_2f
    if-ge v10, v9, :cond_48

    .line 3436
    if-eqz v8, :cond_3a

    if-ge v10, v6, :cond_3a

    .line 3437
    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .local v11, "c":C
    goto :goto_3d

    .line 3439
    .end local v11    # "c":C
    :cond_3a
    const v11, 0xfeff

    .line 3442
    .restart local v11    # "c":C
    :goto_3d
    add-int v12, v10, v3

    add-int/2addr v12, v4

    .line 3443
    .local v12, "a":I
    add-int v13, p5, v12

    sub-int/2addr v13, p1

    aput-char v11, p4, v13

    .line 3434
    .end local v11    # "c":C
    .end local v12    # "a":I
    add-int/lit8 v10, v10, 0x1

    goto :goto_2f

    .line 3445
    .end local v10    # "i":I
    :cond_48
    return-void
.end method

.method private blacklist fillHorizontalBoundsForLine(I[F)V
    .registers 25
    .param p1, "line"    # I
    .param p2, "horizontalBounds"    # [F

    .line 1759
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v14

    .line 1760
    .local v14, "lineStart":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v15

    .line 1761
    .local v15, "lineEnd":I
    sub-int v16, v15, v14

    .line 1763
    .local v16, "lineLength":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v17

    .line 1764
    .local v17, "dir":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v18

    .line 1766
    .local v18, "directions":Landroid/text/Layout$Directions;
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v19

    .line 1767
    .local v19, "hasTab":Z
    const/4 v2, 0x0

    .line 1768
    .local v2, "tabStops":Landroid/text/Layout$TabStops;
    if-eqz v19, :cond_3d

    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    instance-of v3, v3, Landroid/text/Spanned;

    if-eqz v3, :cond_3d

    .line 1771
    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v3, Landroid/text/Spanned;

    const-class v4, Landroid/text/style/TabStopSpan;

    .line 1772
    invoke-static {v3, v14, v15, v4}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/text/style/TabStopSpan;

    .line 1773
    .local v3, "tabs":[Landroid/text/style/TabStopSpan;
    array-length v4, v3

    if-lez v4, :cond_3d

    .line 1774
    new-instance v4, Landroid/text/Layout$TabStops;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v4, v5, v3}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v2, v4

    move-object/from16 v20, v2

    goto :goto_3f

    .line 1778
    .end local v3    # "tabs":[Landroid/text/style/TabStopSpan;
    :cond_3d
    move-object/from16 v20, v2

    .end local v2    # "tabStops":Landroid/text/Layout$TabStops;
    .local v20, "tabStops":Landroid/text/Layout$TabStops;
    :goto_3f
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v13

    .line 1779
    .local v13, "tl":Landroid/text/TextLine;
    iget-object v3, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    iget-object v4, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 1780
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v11

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v2

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v5

    add-int v12, v2, v5

    .line 1781
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v21

    .line 1779
    move-object v2, v13

    move v5, v14

    move v6, v15

    move/from16 v7, v17

    move-object/from16 v8, v18

    move/from16 v9, v19

    move-object/from16 v10, v20

    move-object v0, v13

    .end local v13    # "tl":Landroid/text/TextLine;
    .local v0, "tl":Landroid/text/TextLine;
    move/from16 v13, v21

    invoke-virtual/range {v2 .. v13}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 1782
    if-eqz v1, :cond_71

    array-length v2, v1

    mul-int/lit8 v3, v16, 0x2

    if-ge v2, v3, :cond_75

    .line 1783
    :cond_71
    mul-int/lit8 v2, v16, 0x2

    new-array v1, v2, [F

    .line 1786
    .end local p2    # "horizontalBounds":[F
    .local v1, "horizontalBounds":[F
    :cond_75
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/text/TextLine;->measureAllBounds([F[F)V

    .line 1787
    invoke-static {v0}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 1788
    return-void
.end method

.method private blacklist forEachCharacterBounds(IIIILandroid/text/Layout$CharacterBoundsListener;)V
    .registers 30
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "startLine"    # I
    .param p4, "endLine"    # I
    .param p5, "listener"    # Landroid/text/Layout$CharacterBoundsListener;

    .line 1859
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1860
    .local v1, "horizontalBounds":[F
    move/from16 v2, p3

    move v9, v2

    .local v9, "line":I
    :goto_6
    move/from16 v10, p4

    if-gt v9, v10, :cond_95

    .line 1861
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getLineStart(I)I

    move-result v11

    .line 1862
    .local v11, "lineStart":I
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v12

    .line 1863
    .local v12, "lineEnd":I
    sub-int v13, v12, v11

    .line 1864
    .local v13, "lineLength":I
    if-eqz v1, :cond_1b

    array-length v2, v1

    mul-int/lit8 v3, v13, 0x2

    if-ge v2, v3, :cond_1f

    .line 1865
    :cond_1b
    mul-int/lit8 v2, v13, 0x2

    new-array v1, v2, [F

    .line 1867
    :cond_1f
    invoke-direct {v0, v9, v1}, Landroid/text/Layout;->fillHorizontalBoundsForLine(I[F)V

    .line 1869
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v14

    .line 1870
    .local v14, "lineLeft":I
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v15

    .line 1871
    .local v15, "lineRight":I
    invoke-direct {v0, v9, v14, v15}, Landroid/text/Layout;->getLineStartPos(III)I

    move-result v8

    .line 1873
    .local v8, "lineStartPos":I
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getLineTop(I)I

    move-result v7

    .line 1874
    .local v7, "lineTop":I
    invoke-virtual {v0, v9}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v6

    .line 1876
    .local v6, "lineBottom":I
    move/from16 v5, p1

    invoke-static {v5, v11}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 1877
    .local v16, "startIndex":I
    move/from16 v4, p2

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1878
    .local v3, "endIndex":I
    move/from16 v2, v16

    .local v2, "index":I
    :goto_44
    if-ge v2, v3, :cond_82

    .line 1879
    sub-int v17, v2, v11

    .line 1880
    .local v17, "offset":I
    mul-int/lit8 v18, v17, 0x2

    aget v18, v1, v18

    int-to-float v0, v8

    add-float v18, v18, v0

    .line 1881
    .local v18, "left":F
    mul-int/lit8 v0, v17, 0x2

    add-int/lit8 v0, v0, 0x1

    aget v0, v1, v0

    move-object/from16 v19, v1

    .end local v1    # "horizontalBounds":[F
    .local v19, "horizontalBounds":[F
    int-to-float v1, v8

    add-float/2addr v0, v1

    .line 1883
    .local v0, "right":F
    int-to-float v1, v7

    move/from16 v20, v8

    .end local v8    # "lineStartPos":I
    .local v20, "lineStartPos":I
    int-to-float v8, v6

    move/from16 v21, v2

    .end local v2    # "index":I
    .local v21, "index":I
    move-object/from16 v2, p5

    move/from16 v22, v3

    .end local v3    # "endIndex":I
    .local v22, "endIndex":I
    move/from16 v3, v21

    move v4, v9

    move/from16 v5, v18

    move/from16 v23, v6

    .end local v6    # "lineBottom":I
    .local v23, "lineBottom":I
    move v6, v1

    move v1, v7

    .end local v7    # "lineTop":I
    .local v1, "lineTop":I
    move v7, v0

    invoke-interface/range {v2 .. v8}, Landroid/text/Layout$CharacterBoundsListener;->onCharacterBounds(IIFFFF)V

    .line 1878
    .end local v0    # "right":F
    .end local v17    # "offset":I
    .end local v18    # "left":F
    add-int/lit8 v2, v21, 0x1

    move-object/from16 v0, p0

    move/from16 v5, p1

    move/from16 v4, p2

    move v7, v1

    move-object/from16 v1, v19

    move/from16 v8, v20

    move/from16 v3, v22

    move/from16 v6, v23

    .end local v21    # "index":I
    .restart local v2    # "index":I
    goto :goto_44

    .end local v19    # "horizontalBounds":[F
    .end local v20    # "lineStartPos":I
    .end local v22    # "endIndex":I
    .end local v23    # "lineBottom":I
    .local v1, "horizontalBounds":[F
    .restart local v3    # "endIndex":I
    .restart local v6    # "lineBottom":I
    .restart local v7    # "lineTop":I
    .restart local v8    # "lineStartPos":I
    :cond_82
    move-object/from16 v19, v1

    move/from16 v21, v2

    move/from16 v22, v3

    move/from16 v23, v6

    move v1, v7

    move/from16 v20, v8

    .line 1860
    .end local v1    # "horizontalBounds":[F
    .end local v2    # "index":I
    .end local v3    # "endIndex":I
    .end local v6    # "lineBottom":I
    .end local v7    # "lineTop":I
    .end local v8    # "lineStartPos":I
    .end local v11    # "lineStart":I
    .end local v12    # "lineEnd":I
    .end local v13    # "lineLength":I
    .end local v14    # "lineLeft":I
    .end local v15    # "lineRight":I
    .end local v16    # "startIndex":I
    .restart local v19    # "horizontalBounds":[F
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    goto/16 :goto_6

    .line 1886
    .end local v9    # "line":I
    .end local v19    # "horizontalBounds":[F
    .restart local v1    # "horizontalBounds":[F
    :cond_95
    invoke-interface/range {p5 .. p5}, Landroid/text/Layout$CharacterBoundsListener;->onEnd()V

    .line 1887
    return-void
.end method

.method public static whitelist getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F
    .registers 5
    .param p0, "source"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "paint"    # Landroid/text/TextPaint;

    .line 248
    sget-object v0, Landroid/text/TextDirectionHeuristics;->FIRSTSTRONG_LTR:Landroid/text/TextDirectionHeuristic;

    invoke-static {p0, p1, p2, p3, v0}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;)F

    move-result v0

    return v0
.end method

.method public static greylist-max-o getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;)F
    .registers 12
    .param p0, "source"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "paint"    # Landroid/text/TextPaint;
    .param p4, "textDir"    # Landroid/text/TextDirectionHeuristic;

    .line 259
    const v5, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Landroid/text/Layout;->getDesiredWidthWithLimit(Ljava/lang/CharSequence;IILandroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;FZ)F

    move-result v0

    return v0
.end method

.method public static whitelist getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F
    .registers 4
    .param p0, "source"    # Ljava/lang/CharSequence;
    .param p1, "paint"    # Landroid/text/TextPaint;

    .line 236
    const/4 v0, 0x0

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-static {p0, v0, v1, p1}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v0

    return v0
.end method

.method public static blacklist getDesiredWidthWithLimit(Ljava/lang/CharSequence;IILandroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;FZ)F
    .registers 16
    .param p0, "source"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "paint"    # Landroid/text/TextPaint;
    .param p4, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p5, "upperLimit"    # F
    .param p6, "useBoundsForWidth"    # Z

    .line 271
    const/4 v0, 0x0

    .line 274
    .local v0, "need":F
    move v1, p1

    move v7, v1

    .local v7, "i":I
    :goto_3
    if-gt v7, p2, :cond_2a

    .line 275
    const/16 v1, 0xa

    invoke-static {p0, v1, v7, p2}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CII)I

    move-result v1

    .line 277
    .local v1, "next":I
    if-gez v1, :cond_10

    .line 278
    move v1, p2

    move v8, v1

    goto :goto_11

    .line 277
    :cond_10
    move v8, v1

    .line 281
    .end local v1    # "next":I
    .local v8, "next":I
    :goto_11
    move-object v1, p3

    move-object v2, p0

    move v3, v7

    move v4, v8

    move-object v5, p4

    move v6, p6

    invoke-static/range {v1 .. v6}, Landroid/text/Layout;->measurePara(Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Z)F

    move-result v1

    .line 282
    .local v1, "w":F
    cmpl-float v2, v1, p5

    if-lez v2, :cond_20

    .line 283
    return p5

    .line 286
    :cond_20
    cmpl-float v2, v1, v0

    if-lez v2, :cond_25

    .line 287
    move v0, v1

    .line 289
    :cond_25
    nop

    .end local v1    # "w":F
    add-int/lit8 v8, v8, 0x1

    .line 274
    move v7, v8

    goto :goto_3

    .line 292
    .end local v7    # "i":I
    .end local v8    # "next":I
    :cond_2a
    return v0
.end method

.method private static blacklist getEndOffsetForAreaWithinRun(Landroid/graphics/RectF;IIII[FIIFFZLandroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)I
    .registers 28
    .param p0, "area"    # Landroid/graphics/RectF;
    .param p1, "lineTop"    # I
    .param p2, "lineBottom"    # I
    .param p3, "lineStartOffset"    # I
    .param p4, "lineStartPos"    # I
    .param p5, "horizontalBounds"    # [F
    .param p6, "runStartOffset"    # I
    .param p7, "runEndOffset"    # I
    .param p8, "runLeft"    # F
    .param p9, "runRight"    # F
    .param p10, "isRtl"    # Z
    .param p11, "segmentFinder"    # Landroid/text/SegmentFinder;
    .param p12, "inclusionStrategy"    # Landroid/text/Layout$TextInclusionStrategy;

    .line 2652
    move-object v0, p0

    move/from16 v1, p4

    move-object/from16 v2, p11

    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v3, p9, v3

    const/4 v4, -0x1

    if-ltz v3, :cond_da

    iget v3, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v3, p8, v3

    if-lez v3, :cond_1a

    move/from16 v9, p1

    move/from16 v11, p2

    move-object/from16 v13, p12

    goto/16 :goto_e0

    .line 2660
    :cond_1a
    const/4 v3, 0x1

    if-nez p10, :cond_23

    iget v5, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v5, v5, p9

    if-gez v5, :cond_2b

    :cond_23
    if-eqz p10, :cond_2e

    iget v5, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v5, v5, p8

    if-gtz v5, :cond_2e

    .line 2661
    :cond_2b
    add-int/lit8 v5, p7, -0x1

    .local v5, "lastCharOffset":I
    goto :goto_5a

    .line 2663
    .end local v5    # "lastCharOffset":I
    :cond_2e
    move/from16 v5, p6

    .line 2664
    .local v5, "low":I
    move/from16 v6, p7

    .line 2666
    .local v6, "high":I
    :goto_32
    sub-int v7, v6, v5

    if-le v7, v3, :cond_54

    .line 2667
    add-int v7, v6, v5

    div-int/lit8 v7, v7, 0x2

    .line 2669
    .local v7, "guess":I
    int-to-float v8, v1

    mul-int/lit8 v9, v7, 0x2

    aget v9, p5, v9

    add-float/2addr v8, v9

    .line 2670
    .local v8, "pos":F
    if-nez p10, :cond_48

    iget v9, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v9, v8, v9

    if-gtz v9, :cond_50

    :cond_48
    if-eqz p10, :cond_52

    iget v9, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v9, v8, v9

    if-gez v9, :cond_52

    .line 2671
    :cond_50
    move v6, v7

    goto :goto_53

    .line 2673
    :cond_52
    move v5, v7

    .line 2675
    .end local v8    # "pos":F
    :goto_53
    goto :goto_32

    .line 2679
    .end local v7    # "guess":I
    :cond_54
    if-eqz p10, :cond_58

    move v7, v6

    goto :goto_59

    :cond_58
    move v7, v5

    :goto_59
    move v5, v7

    .line 2686
    .end local v6    # "high":I
    .local v5, "lastCharOffset":I
    :goto_5a
    add-int v6, p3, v5

    add-int/2addr v6, v3

    .line 2687
    invoke-virtual {v2, v6}, Landroid/text/SegmentFinder;->previousStartBoundary(I)I

    move-result v6

    .line 2688
    .local v6, "segmentStartOffset":I
    if-ne v6, v4, :cond_64

    .line 2691
    return v4

    .line 2693
    :cond_64
    invoke-virtual {v2, v6}, Landroid/text/SegmentFinder;->nextEndBoundary(I)I

    move-result v7

    .line 2694
    .local v7, "segmentEndOffset":I
    add-int v8, p3, p6

    if-gt v7, v8, :cond_6d

    .line 2697
    return v4

    .line 2701
    :cond_6d
    add-int v8, p3, p6

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 2702
    add-int v8, p3, p7

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 2704
    new-instance v8, Landroid/graphics/RectF;

    move/from16 v9, p1

    int-to-float v10, v9

    move/from16 v11, p2

    int-to-float v12, v11

    const/4 v13, 0x0

    invoke-direct {v8, v13, v10, v13, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2707
    .local v8, "segmentBounds":Landroid/graphics/RectF;
    :goto_85
    int-to-float v10, v1

    sub-int v12, v7, p3

    sub-int/2addr v12, v3

    mul-int/lit8 v12, v12, 0x2

    .line 2708
    xor-int/lit8 v13, p10, 0x1

    add-int/2addr v12, v13

    aget v12, p5, v12

    add-float/2addr v10, v12

    .line 2709
    .local v10, "segmentEnd":F
    if-nez p10, :cond_99

    iget v12, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v12, v10, v12

    if-ltz v12, :cond_a1

    :cond_99
    if-eqz p10, :cond_a2

    iget v12, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v12, v10, v12

    if-lez v12, :cond_a2

    .line 2712
    :cond_a1
    return v4

    .line 2715
    :cond_a2
    int-to-float v12, v1

    sub-int v13, v6, p3

    mul-int/lit8 v13, v13, 0x2

    .line 2716
    add-int v13, v13, p10

    aget v13, p5, v13

    add-float/2addr v12, v13

    .line 2717
    .local v12, "segmentStart":F
    if-eqz p10, :cond_b0

    move v13, v10

    goto :goto_b1

    :cond_b0
    move v13, v12

    :goto_b1
    iput v13, v8, Landroid/graphics/RectF;->left:F

    .line 2718
    if-eqz p10, :cond_b7

    move v13, v12

    goto :goto_b8

    :cond_b7
    move v13, v10

    :goto_b8
    iput v13, v8, Landroid/graphics/RectF;->right:F

    .line 2719
    move-object/from16 v13, p12

    invoke-interface {v13, v8, p0}, Landroid/text/Layout$TextInclusionStrategy;->isSegmentInside(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v14

    if-eqz v14, :cond_c3

    .line 2720
    return v7

    .line 2723
    :cond_c3
    invoke-virtual {v2, v7}, Landroid/text/SegmentFinder;->previousEndBoundary(I)I

    move-result v7

    .line 2724
    if-eq v7, v4, :cond_d9

    add-int v14, p3, p6

    if-gt v7, v14, :cond_ce

    goto :goto_d9

    .line 2729
    :cond_ce
    invoke-virtual {v2, v7}, Landroid/text/SegmentFinder;->previousStartBoundary(I)I

    move-result v6

    .line 2732
    add-int v14, p3, p6

    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 2733
    .end local v10    # "segmentEnd":F
    .end local v12    # "segmentStart":F
    goto :goto_85

    .line 2727
    .restart local v10    # "segmentEnd":F
    .restart local v12    # "segmentStart":F
    :cond_d9
    :goto_d9
    return v4

    .line 2652
    .end local v5    # "lastCharOffset":I
    .end local v6    # "segmentStartOffset":I
    .end local v7    # "segmentEndOffset":I
    .end local v8    # "segmentBounds":Landroid/graphics/RectF;
    .end local v10    # "segmentEnd":F
    .end local v12    # "segmentStart":F
    :cond_da
    move/from16 v9, p1

    move/from16 v11, p2

    move-object/from16 v13, p12

    .line 2654
    :goto_e0
    return v4
.end method

.method private greylist-max-o getHorizontal(IZ)F
    .registers 4
    .param p1, "offset"    # I
    .param p2, "primary"    # Z

    .line 1660
    if-eqz p2, :cond_7

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    goto :goto_b

    :cond_7
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getSecondaryHorizontal(I)F

    move-result v0

    :goto_b
    return v0
.end method

.method private greylist-max-o getHorizontal(IZIZ)F
    .registers 26
    .param p1, "offset"    # I
    .param p2, "trailing"    # Z
    .param p3, "line"    # I
    .param p4, "clamped"    # Z

    .line 1670
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v14

    .line 1671
    .local v14, "start":I
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v15

    .line 1672
    .local v15, "end":I
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v16

    .line 1673
    .local v16, "dir":I
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v17

    .line 1674
    .local v17, "hasTab":Z
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v18

    .line 1676
    .local v18, "directions":Landroid/text/Layout$Directions;
    const/4 v2, 0x0

    .line 1677
    .local v2, "tabStops":Landroid/text/Layout$TabStops;
    if-eqz v17, :cond_3b

    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    instance-of v3, v3, Landroid/text/Spanned;

    if-eqz v3, :cond_3b

    .line 1680
    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v3, Landroid/text/Spanned;

    const-class v4, Landroid/text/style/TabStopSpan;

    invoke-static {v3, v14, v15, v4}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/text/style/TabStopSpan;

    .line 1681
    .local v3, "tabs":[Landroid/text/style/TabStopSpan;
    array-length v4, v3

    if-lez v4, :cond_3b

    .line 1682
    new-instance v4, Landroid/text/Layout$TabStops;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v4, v5, v3}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v2, v4

    move-object/from16 v19, v2

    goto :goto_3d

    .line 1686
    .end local v3    # "tabs":[Landroid/text/style/TabStopSpan;
    :cond_3b
    move-object/from16 v19, v2

    .end local v2    # "tabStops":Landroid/text/Layout$TabStops;
    .local v19, "tabStops":Landroid/text/Layout$TabStops;
    :goto_3d
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v20

    .line 1687
    .local v20, "tl":Landroid/text/TextLine;
    iget-object v3, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    iget-object v4, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 1688
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v11

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v5

    add-int v12, v2, v5

    .line 1689
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v13

    .line 1687
    move-object/from16 v2, v20

    move v5, v14

    move v6, v15

    move/from16 v7, v16

    move-object/from16 v8, v18

    move/from16 v9, v17

    move-object/from16 v10, v19

    invoke-virtual/range {v2 .. v13}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 1690
    sub-int v3, p1, v14

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move/from16 v4, p2

    invoke-virtual/range {v2 .. v7}, Landroid/text/TextLine;->measure(IZLandroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;Landroid/text/TextLine$LineInfo;)F

    move-result v2

    .line 1691
    .local v2, "wid":F
    invoke-static/range {v20 .. v20}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 1693
    if-eqz p4, :cond_80

    iget v3, v0, Landroid/text/Layout;->mWidth:I

    int-to-float v3, v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_80

    .line 1694
    iget v3, v0, Landroid/text/Layout;->mWidth:I

    int-to-float v2, v3

    .line 1696
    :cond_80
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v3

    .line 1697
    .local v3, "left":I
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v4

    .line 1699
    .local v4, "right":I
    invoke-direct {v0, v1, v3, v4}, Landroid/text/Layout;->getLineStartPos(III)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    return v5
.end method

.method private greylist-max-o getHorizontal(IZZ)F
    .registers 6
    .param p1, "offset"    # I
    .param p2, "trailing"    # Z
    .param p3, "clamped"    # Z

    .line 1664
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 1666
    .local v0, "line":I
    invoke-direct {p0, p1, p2, v0, p3}, Landroid/text/Layout;->getHorizontal(IZIZ)F

    move-result v1

    return v1
.end method

.method private greylist-max-o getJustifyWidth(I)F
    .registers 18
    .param p1, "lineNum"    # I

    .line 688
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 690
    .local v2, "paraAlign":Landroid/text/Layout$Alignment;
    const/4 v3, 0x0

    .line 691
    .local v3, "left":I
    iget v4, v0, Landroid/text/Layout;->mWidth:I

    .line 693
    .local v4, "right":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v5

    .line 695
    .local v5, "dir":I
    sget-object v6, Landroid/text/Layout;->NO_PARA_SPANS:[Landroid/text/style/ParagraphStyle;

    .line 696
    .local v6, "spans":[Landroid/text/style/ParagraphStyle;
    iget-boolean v7, v0, Landroid/text/Layout;->mSpannedText:Z

    const/4 v8, 0x1

    if-eqz v7, :cond_a0

    .line 697
    iget-object v7, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v7, Landroid/text/Spanned;

    .line 698
    .local v7, "sp":Landroid/text/Spanned;
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v9

    .line 700
    .local v9, "start":I
    if-eqz v9, :cond_2d

    iget-object v10, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    add-int/lit8 v11, v9, -0x1

    invoke-interface {v10, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    const/16 v11, 0xa

    if-ne v10, v11, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v10, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    move v10, v8

    .line 702
    .local v10, "isFirstParaLine":Z
    :goto_2e
    if-eqz v10, :cond_5b

    .line 703
    iget-object v11, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    const-class v12, Landroid/text/style/ParagraphStyle;

    invoke-interface {v7, v9, v11, v12}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v11

    .line 705
    .local v11, "spanEnd":I
    const-class v12, Landroid/text/style/ParagraphStyle;

    invoke-static {v7, v9, v11, v12}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v12

    move-object v6, v12

    check-cast v6, [Landroid/text/style/ParagraphStyle;

    .line 707
    array-length v12, v6

    sub-int/2addr v12, v8

    .local v12, "n":I
    :goto_47
    if-ltz v12, :cond_5b

    .line 708
    aget-object v13, v6, v12

    instance-of v13, v13, Landroid/text/style/AlignmentSpan;

    if-eqz v13, :cond_58

    .line 709
    aget-object v13, v6, v12

    check-cast v13, Landroid/text/style/AlignmentSpan;

    invoke-interface {v13}, Landroid/text/style/AlignmentSpan;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object v2

    .line 710
    goto :goto_5b

    .line 707
    :cond_58
    add-int/lit8 v12, v12, -0x1

    goto :goto_47

    .line 715
    .end local v11    # "spanEnd":I
    .end local v12    # "n":I
    :cond_5b
    :goto_5b
    array-length v11, v6

    .line 716
    .local v11, "length":I
    move v12, v10

    .line 717
    .local v12, "useFirstLineMargin":Z
    const/4 v13, 0x0

    .local v13, "n":I
    :goto_5e
    if-ge v13, v11, :cond_82

    .line 718
    aget-object v14, v6, v13

    instance-of v14, v14, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v14, :cond_7e

    .line 719
    aget-object v14, v6, v13

    check-cast v14, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    invoke-interface {v14}, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v14

    .line 720
    .local v14, "count":I
    aget-object v15, v6, v13

    invoke-interface {v7, v15}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v15

    invoke-virtual {v0, v15}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v15

    .line 721
    .local v15, "startLine":I
    add-int v8, v15, v14

    if-ge v1, v8, :cond_7e

    .line 722
    const/4 v12, 0x1

    .line 723
    goto :goto_82

    .line 717
    .end local v14    # "count":I
    .end local v15    # "startLine":I
    :cond_7e
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x1

    goto :goto_5e

    .line 727
    .end local v13    # "n":I
    :cond_82
    :goto_82
    const/4 v8, 0x0

    .local v8, "n":I
    :goto_83
    if-ge v8, v11, :cond_a0

    .line 728
    aget-object v13, v6, v8

    instance-of v13, v13, Landroid/text/style/LeadingMarginSpan;

    if-eqz v13, :cond_9d

    .line 729
    aget-object v13, v6, v8

    check-cast v13, Landroid/text/style/LeadingMarginSpan;

    .line 730
    .local v13, "margin":Landroid/text/style/LeadingMarginSpan;
    const/4 v14, -0x1

    if-ne v5, v14, :cond_98

    .line 731
    invoke-interface {v13, v12}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v14

    sub-int/2addr v4, v14

    goto :goto_9d

    .line 733
    :cond_98
    invoke-interface {v13, v12}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v14

    add-int/2addr v3, v14

    .line 727
    .end local v13    # "margin":Landroid/text/style/LeadingMarginSpan;
    :cond_9d
    :goto_9d
    add-int/lit8 v8, v8, 0x1

    goto :goto_83

    .line 740
    .end local v7    # "sp":Landroid/text/Spanned;
    .end local v8    # "n":I
    .end local v9    # "start":I
    .end local v10    # "isFirstParaLine":Z
    .end local v11    # "length":I
    .end local v12    # "useFirstLineMargin":Z
    :cond_a0
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    if-ne v2, v7, :cond_ad

    .line 741
    const/4 v7, 0x1

    if-ne v5, v7, :cond_aa

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_ac

    :cond_aa
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    .local v7, "align":Landroid/text/Layout$Alignment;
    :goto_ac
    goto :goto_bb

    .line 742
    .end local v7    # "align":Landroid/text/Layout$Alignment;
    :cond_ad
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    if-ne v2, v7, :cond_ba

    .line 743
    const/4 v7, 0x1

    if-ne v5, v7, :cond_b7

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_b9

    :cond_b7
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .restart local v7    # "align":Landroid/text/Layout$Alignment;
    :goto_b9
    goto :goto_bb

    .line 745
    .end local v7    # "align":Landroid/text/Layout$Alignment;
    :cond_ba
    move-object v7, v2

    .line 749
    .restart local v7    # "align":Landroid/text/Layout$Alignment;
    :goto_bb
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    if-ne v7, v8, :cond_d1

    .line 750
    const/4 v8, 0x1

    if-ne v5, v8, :cond_c9

    .line 751
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    .local v8, "indentWidth":I
    goto :goto_ed

    .line 753
    .end local v8    # "indentWidth":I
    :cond_c9
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    neg-int v8, v8

    .restart local v8    # "indentWidth":I
    goto :goto_ed

    .line 755
    .end local v8    # "indentWidth":I
    :cond_d1
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    if-ne v7, v8, :cond_e7

    .line 756
    const/4 v8, 0x1

    if-ne v5, v8, :cond_e0

    .line 757
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    neg-int v8, v8

    .restart local v8    # "indentWidth":I
    goto :goto_ed

    .line 759
    .end local v8    # "indentWidth":I
    :cond_e0
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    .restart local v8    # "indentWidth":I
    goto :goto_ed

    .line 762
    .end local v8    # "indentWidth":I
    :cond_e7
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    .line 765
    .restart local v8    # "indentWidth":I
    :goto_ed
    sub-int v9, v4, v3

    sub-int/2addr v9, v8

    int-to-float v9, v9

    return v9
.end method

.method private greylist-max-o getLineExtent(ILandroid/text/Layout$TabStops;Z)F
    .registers 24
    .param p1, "line"    # I
    .param p2, "tabStops"    # Landroid/text/Layout$TabStops;
    .param p3, "full"    # Z

    .line 2122
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v13

    .line 2123
    .local v13, "start":I
    if-eqz p3, :cond_d

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v1

    goto :goto_11

    :cond_d
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineVisibleEnd(I)I

    move-result v1

    :goto_11
    move v5, v1

    .line 2124
    .local v5, "end":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v14

    .line 2125
    .local v14, "hasTabs":Z
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v15

    .line 2126
    .local v15, "directions":Landroid/text/Layout$Directions;
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v16

    .line 2128
    .local v16, "dir":I
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v12

    .line 2129
    .local v12, "tl":Landroid/text/TextLine;
    iget-object v11, v0, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 2130
    .local v11, "paint":Landroid/text/TextPaint;
    iget-object v1, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 2131
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getStartHyphenEdit(I)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->setStartHyphenEdit(I)V

    .line 2132
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEndHyphenEdit(I)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->setEndHyphenEdit(I)V

    .line 2133
    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2134
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v10

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v2

    add-int v17, v1, v2

    .line 2135
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v18

    .line 2133
    move-object v1, v12

    move-object v2, v11

    move v4, v13

    move/from16 v6, v16

    move-object v7, v15

    move v8, v14

    move-object/from16 v9, p2

    move-object/from16 v19, v11

    .end local v11    # "paint":Landroid/text/TextPaint;
    .local v19, "paint":Landroid/text/TextPaint;
    move/from16 v11, v17

    move/from16 v17, v13

    move-object v13, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .local v13, "tl":Landroid/text/TextLine;
    .local v17, "start":I
    move/from16 v12, v18

    invoke-virtual/range {v1 .. v12}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 2136
    invoke-direct/range {p0 .. p1}, Landroid/text/Layout;->isJustificationRequired(I)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 2137
    iget v1, v0, Landroid/text/Layout;->mJustificationMode:I

    invoke-direct/range {p0 .. p1}, Landroid/text/Layout;->getJustifyWidth(I)F

    move-result v2

    invoke-virtual {v13, v1, v2}, Landroid/text/TextLine;->justify(IF)V

    .line 2139
    :cond_6f
    iget-boolean v1, v0, Landroid/text/Layout;->mUseBoundsForWidth:Z

    const/4 v2, 0x0

    invoke-virtual {v13, v2, v2, v1, v2}, Landroid/text/TextLine;->metrics(Landroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;ZLandroid/text/TextLine$LineInfo;)F

    move-result v1

    .line 2140
    .local v1, "width":F
    invoke-static {v13}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 2141
    return v1
.end method

.method private greylist-max-o getLineExtent(IZ)F
    .registers 25
    .param p1, "line"    # I
    .param p2, "full"    # Z

    .line 2020
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v13

    .line 2021
    .local v13, "start":I
    if-eqz p2, :cond_d

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v1

    goto :goto_11

    :cond_d
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineVisibleEnd(I)I

    move-result v1

    :goto_11
    move v14, v1

    .line 2023
    .local v14, "end":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v15

    .line 2024
    .local v15, "hasTabs":Z
    const/4 v1, 0x0

    .line 2025
    .local v1, "tabStops":Landroid/text/Layout$TabStops;
    if-eqz v15, :cond_39

    iget-object v2, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    instance-of v2, v2, Landroid/text/Spanned;

    if-eqz v2, :cond_39

    .line 2028
    iget-object v2, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/TabStopSpan;

    invoke-static {v2, v13, v14, v3}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/TabStopSpan;

    .line 2029
    .local v2, "tabs":[Landroid/text/style/TabStopSpan;
    array-length v3, v2

    if-lez v3, :cond_39

    .line 2030
    new-instance v3, Landroid/text/Layout$TabStops;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v3, v4, v2}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v1, v3

    move-object/from16 v16, v1

    goto :goto_3b

    .line 2033
    .end local v2    # "tabs":[Landroid/text/style/TabStopSpan;
    :cond_39
    move-object/from16 v16, v1

    .end local v1    # "tabStops":Landroid/text/Layout$TabStops;
    .local v16, "tabStops":Landroid/text/Layout$TabStops;
    :goto_3b
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v17

    .line 2035
    .local v17, "directions":Landroid/text/Layout$Directions;
    if-nez v17, :cond_43

    .line 2036
    const/4 v1, 0x0

    return v1

    .line 2038
    :cond_43
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v18

    .line 2040
    .local v18, "dir":I
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v12

    .line 2041
    .local v12, "tl":Landroid/text/TextLine;
    iget-object v11, v0, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 2042
    .local v11, "paint":Landroid/text/TextPaint;
    iget-object v1, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 2043
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getStartHyphenEdit(I)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->setStartHyphenEdit(I)V

    .line 2044
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEndHyphenEdit(I)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/text/TextPaint;->setEndHyphenEdit(I)V

    .line 2045
    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2046
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v10

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v2

    add-int v19, v1, v2

    .line 2047
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v20

    .line 2045
    move-object v1, v12

    move-object v2, v11

    move v4, v13

    move v5, v14

    move/from16 v6, v18

    move-object/from16 v7, v17

    move v8, v15

    move-object/from16 v9, v16

    move-object/from16 v21, v11

    .end local v11    # "paint":Landroid/text/TextPaint;
    .local v21, "paint":Landroid/text/TextPaint;
    move/from16 v11, v19

    move/from16 v19, v13

    move-object v13, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .local v13, "tl":Landroid/text/TextLine;
    .local v19, "start":I
    move/from16 v12, v20

    invoke-virtual/range {v1 .. v12}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 2048
    invoke-direct/range {p0 .. p1}, Landroid/text/Layout;->isJustificationRequired(I)Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 2049
    iget v1, v0, Landroid/text/Layout;->mJustificationMode:I

    invoke-direct/range {p0 .. p1}, Landroid/text/Layout;->getJustifyWidth(I)F

    move-result v2

    invoke-virtual {v13, v1, v2}, Landroid/text/TextLine;->justify(IF)V

    .line 2051
    :cond_9a
    iget-boolean v1, v0, Landroid/text/Layout;->mUseBoundsForWidth:Z

    const/4 v2, 0x0

    invoke-virtual {v13, v2, v2, v1, v2}, Landroid/text/TextLine;->metrics(Landroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;ZLandroid/text/TextLine$LineInfo;)F

    move-result v1

    .line 2052
    .local v1, "width":F
    invoke-static {v13}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 2053
    return v1
.end method

.method private greylist-max-o getLineHorizontals(IZZ)[F
    .registers 25
    .param p1, "line"    # I
    .param p2, "clamped"    # Z
    .param p3, "primary"    # Z

    .line 1711
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v13

    .line 1712
    .local v13, "start":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v14

    .line 1713
    .local v14, "end":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v15

    .line 1714
    .local v15, "dir":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v16

    .line 1715
    .local v16, "hasTab":Z
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v17

    .line 1717
    .local v17, "directions":Landroid/text/Layout$Directions;
    const/4 v1, 0x0

    .line 1718
    .local v1, "tabStops":Landroid/text/Layout$TabStops;
    if-eqz v16, :cond_39

    iget-object v2, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    instance-of v2, v2, Landroid/text/Spanned;

    if-eqz v2, :cond_39

    .line 1721
    iget-object v2, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/TabStopSpan;

    invoke-static {v2, v13, v14, v3}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/TabStopSpan;

    .line 1722
    .local v2, "tabs":[Landroid/text/style/TabStopSpan;
    array-length v3, v2

    if-lez v3, :cond_39

    .line 1723
    new-instance v3, Landroid/text/Layout$TabStops;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v3, v4, v2}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v1, v3

    move-object/from16 v18, v1

    goto :goto_3b

    .line 1727
    .end local v2    # "tabs":[Landroid/text/style/TabStopSpan;
    :cond_39
    move-object/from16 v18, v1

    .end local v1    # "tabStops":Landroid/text/Layout$TabStops;
    .local v18, "tabStops":Landroid/text/Layout$TabStops;
    :goto_3b
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v12

    .line 1728
    .local v12, "tl":Landroid/text/TextLine;
    iget-object v2, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    iget-object v3, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 1729
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v10

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v4

    add-int v11, v1, v4

    .line 1730
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v19

    .line 1728
    move-object v1, v12

    move v4, v13

    move v5, v14

    move v6, v15

    move-object/from16 v7, v17

    move/from16 v8, v16

    move-object/from16 v9, v18

    move/from16 v20, v15

    move-object v15, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .local v15, "tl":Landroid/text/TextLine;
    .local v20, "dir":I
    move/from16 v12, v19

    invoke-virtual/range {v1 .. v12}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 1731
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->primaryIsTrailingPreviousAllLineOffsets(I)[Z

    move-result-object v1

    .line 1732
    .local v1, "trailings":[Z
    if-nez p3, :cond_7a

    .line 1733
    const/4 v2, 0x0

    .local v2, "offset":I
    :goto_6e
    array-length v3, v1

    if-ge v2, v3, :cond_7a

    .line 1734
    aget-boolean v3, v1, v2

    xor-int/lit8 v3, v3, 0x1

    aput-boolean v3, v1, v2

    .line 1733
    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    .line 1737
    .end local v2    # "offset":I
    :cond_7a
    const/4 v2, 0x0

    invoke-virtual {v15, v1, v2}, Landroid/text/TextLine;->measureAllOffsets([ZLandroid/graphics/Paint$FontMetricsInt;)[F

    move-result-object v2

    .line 1738
    .local v2, "wid":[F
    invoke-static {v15}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 1740
    if-eqz p2, :cond_99

    .line 1741
    const/4 v3, 0x0

    .local v3, "offset":I
    :goto_85
    array-length v4, v2

    if-ge v3, v4, :cond_99

    .line 1742
    aget v4, v2, v3

    iget v5, v0, Landroid/text/Layout;->mWidth:I

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_96

    .line 1743
    iget v4, v0, Landroid/text/Layout;->mWidth:I

    int-to-float v4, v4

    aput v4, v2, v3

    .line 1741
    :cond_96
    add-int/lit8 v3, v3, 0x1

    goto :goto_85

    .line 1747
    .end local v3    # "offset":I
    :cond_99
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v3

    .line 1748
    .local v3, "left":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v4

    .line 1750
    .local v4, "right":I
    move/from16 v5, p1

    invoke-direct {v0, v5, v3, v4}, Landroid/text/Layout;->getLineStartPos(III)I

    move-result v6

    .line 1751
    .local v6, "lineStartPos":I
    sub-int v7, v14, v13

    add-int/lit8 v7, v7, 0x1

    new-array v7, v7, [F

    .line 1752
    .local v7, "horizontal":[F
    const/4 v8, 0x0

    .local v8, "offset":I
    :goto_ae
    array-length v9, v7

    if-ge v8, v9, :cond_ba

    .line 1753
    int-to-float v9, v6

    aget v10, v2, v8

    add-float/2addr v9, v10

    aput v9, v7, v8

    .line 1752
    add-int/lit8 v8, v8, 0x1

    goto :goto_ae

    .line 1755
    .end local v8    # "offset":I
    :cond_ba
    return-object v7
.end method

.method private greylist-max-o getLineStartPos(III)I
    .registers 14
    .param p1, "line"    # I
    .param p2, "left"    # I
    .param p3, "right"    # I

    .line 1157
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v0

    .line 1158
    .local v0, "align":Landroid/text/Layout$Alignment;
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v1

    .line 1160
    .local v1, "dir":I
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_16

    .line 1161
    if-ne v1, v3, :cond_12

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_14

    :cond_12
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    :goto_14
    move-object v0, v2

    goto :goto_22

    .line 1162
    :cond_16
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    if-ne v0, v2, :cond_22

    .line 1163
    if-ne v1, v3, :cond_1f

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_21

    :cond_1f
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    :goto_21
    move-object v0, v2

    .line 1167
    :cond_22
    :goto_22
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    if-ne v0, v2, :cond_38

    .line 1168
    if-ne v1, v3, :cond_30

    .line 1169
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1, v2}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v2

    add-int/2addr v2, p2

    .local v2, "x":I
    goto :goto_99

    .line 1171
    .end local v2    # "x":I
    :cond_30
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1, v2}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v2

    add-int/2addr v2, p3

    .restart local v2    # "x":I
    goto :goto_99

    .line 1174
    .end local v2    # "x":I
    :cond_38
    const/4 v2, 0x0

    .line 1175
    .local v2, "tabStops":Landroid/text/Layout$TabStops;
    iget-boolean v4, p0, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v4, :cond_68

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 1176
    iget-object v4, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Spanned;

    .line 1177
    .local v4, "spanned":Landroid/text/Spanned;
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v5

    .line 1178
    .local v5, "start":I
    invoke-interface {v4}, Landroid/text/Spanned;->length()I

    move-result v6

    const-class v7, Landroid/text/style/TabStopSpan;

    invoke-interface {v4, v5, v6, v7}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v6

    .line 1180
    .local v6, "spanEnd":I
    const-class v7, Landroid/text/style/TabStopSpan;

    invoke-static {v4, v5, v6, v7}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/text/style/TabStopSpan;

    .line 1182
    .local v7, "tabSpans":[Landroid/text/style/TabStopSpan;
    array-length v8, v7

    if-lez v8, :cond_68

    .line 1183
    new-instance v8, Landroid/text/Layout$TabStops;

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {v8, v9, v7}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v2, v8

    .line 1186
    .end local v4    # "spanned":Landroid/text/Spanned;
    .end local v5    # "start":I
    .end local v6    # "spanEnd":I
    .end local v7    # "tabSpans":[Landroid/text/style/TabStopSpan;
    :cond_68
    const/4 v4, 0x0

    invoke-direct {p0, p1, v2, v4}, Landroid/text/Layout;->getLineExtent(ILandroid/text/Layout$TabStops;Z)F

    move-result v4

    float-to-int v4, v4

    .line 1187
    .local v4, "max":I
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    if-ne v0, v5, :cond_8a

    .line 1188
    if-ne v1, v3, :cond_7f

    .line 1189
    sub-int v3, p3, v4

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1, v5}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v5

    add-int/2addr v3, v5

    move v2, v3

    .local v3, "x":I
    goto :goto_99

    .line 1192
    .end local v3    # "x":I
    :cond_7f
    sub-int v3, p2, v4

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1, v5}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v5

    add-int/2addr v3, v5

    move v2, v3

    .restart local v3    # "x":I
    goto :goto_99

    .line 1195
    .end local v3    # "x":I
    :cond_8a
    and-int/lit8 v4, v4, -0x2

    .line 1196
    add-int v5, p2, p3

    sub-int/2addr v5, v4

    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {p0, p1, v6}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v6

    add-int/2addr v6, v3

    shr-int v3, v5, v6

    move v2, v3

    .line 1199
    .end local v4    # "max":I
    .local v2, "x":I
    :goto_99
    return v2
.end method

.method private blacklist getLineVisibleEnd(IIIZ)I
    .registers 8
    .param p1, "line"    # I
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "trailingSpaceAtLastLineIsVisible"    # Z

    .line 2754
    iget-object v0, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2759
    .local v0, "text":Ljava/lang/CharSequence;
    if-eqz p4, :cond_d

    .line 2760
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_d

    .line 2761
    return p3

    .line 2765
    :cond_d
    :goto_d
    if-le p3, p2, :cond_26

    .line 2766
    add-int/lit8 v1, p3, -0x1

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 2768
    .local v1, "ch":C
    const/16 v2, 0xa

    if-ne v1, v2, :cond_1c

    .line 2769
    add-int/lit8 v2, p3, -0x1

    return v2

    .line 2772
    :cond_1c
    invoke-static {v1}, Landroid/text/TextLine;->isLineEndSpace(C)Z

    move-result v2

    if-nez v2, :cond_23

    .line 2773
    goto :goto_26

    .line 2765
    :cond_23
    add-int/lit8 p3, p3, -0x1

    goto :goto_d

    .line 2778
    .end local v1    # "ch":C
    :cond_26
    :goto_26
    return p3
.end method

.method private greylist-max-o getOffsetAtStartOf(I)I
    .registers 9
    .param p1, "offset"    # I

    .line 2895
    if-nez p1, :cond_4

    .line 2896
    const/4 v0, 0x0

    return v0

    .line 2898
    :cond_4
    iget-object v0, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2899
    .local v0, "text":Ljava/lang/CharSequence;
    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 2901
    .local v1, "c":C
    const v2, 0xdc00

    if-lt v1, v2, :cond_26

    const v2, 0xdfff

    if-gt v1, v2, :cond_26

    .line 2902
    add-int/lit8 v2, p1, -0x1

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 2904
    .local v2, "c1":C
    const v3, 0xd800

    if-lt v2, v3, :cond_26

    const v3, 0xdbff

    if-gt v2, v3, :cond_26

    .line 2905
    add-int/lit8 p1, p1, -0x1

    .line 2908
    .end local v2    # "c1":C
    :cond_26
    iget-boolean v2, p0, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v2, :cond_53

    .line 2909
    move-object v2, v0

    check-cast v2, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/ReplacementSpan;

    invoke-interface {v2, p1, p1, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/ReplacementSpan;

    .line 2912
    .local v2, "spans":[Landroid/text/style/ReplacementSpan;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_36
    array-length v4, v2

    if-ge v3, v4, :cond_53

    .line 2913
    move-object v4, v0

    check-cast v4, Landroid/text/Spanned;

    aget-object v5, v2, v3

    invoke-interface {v4, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    .line 2914
    .local v4, "start":I
    move-object v5, v0

    check-cast v5, Landroid/text/Spanned;

    aget-object v6, v2, v3

    invoke-interface {v5, v6}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    .line 2916
    .local v5, "end":I
    if-ge v4, p1, :cond_50

    if-le v5, p1, :cond_50

    .line 2917
    move p1, v4

    .line 2912
    .end local v4    # "start":I
    .end local v5    # "end":I
    :cond_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    .line 2921
    .end local v2    # "spans":[Landroid/text/style/ReplacementSpan;
    .end local v3    # "i":I
    :cond_53
    return p1
.end method

.method private greylist-max-o getOffsetToLeftRightOf(IZ)I
    .registers 25
    .param p1, "caret"    # I
    .param p2, "toLeft"    # Z

    .line 2839
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    .line 2840
    .local v3, "line":I
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 2841
    .local v4, "lineStart":I
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    .line 2842
    .local v5, "lineEnd":I
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v6

    .line 2844
    .local v6, "lineDir":I
    const/4 v7, 0x0

    .line 2845
    .local v7, "lineChanged":Z
    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v6, v8, :cond_1e

    move v8, v10

    goto :goto_1f

    :cond_1e
    move v8, v9

    :goto_1f
    if-ne v2, v8, :cond_22

    move v9, v10

    :cond_22
    move v8, v9

    .line 2847
    .local v8, "advance":Z
    if-eqz v8, :cond_33

    .line 2848
    if-ne v1, v5, :cond_3c

    .line 2849
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getLineCount()I

    move-result v9

    sub-int/2addr v9, v10

    if-ge v3, v9, :cond_32

    .line 2850
    const/4 v7, 0x1

    .line 2851
    add-int/lit8 v3, v3, 0x1

    goto :goto_3c

    .line 2853
    :cond_32
    return v1

    .line 2857
    :cond_33
    if-ne v1, v4, :cond_3c

    .line 2858
    if-lez v3, :cond_3b

    .line 2859
    const/4 v7, 0x1

    .line 2860
    add-int/lit8 v3, v3, -0x1

    goto :goto_3c

    .line 2862
    :cond_3b
    return v1

    .line 2867
    :cond_3c
    :goto_3c
    if-eqz v7, :cond_50

    .line 2868
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 2869
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    .line 2870
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v9

    .line 2871
    .local v9, "newDir":I
    if-eq v9, v6, :cond_50

    .line 2875
    xor-int/lit8 v10, v2, 0x1

    move v2, v10

    .line 2876
    .end local p2    # "toLeft":Z
    .local v2, "toLeft":Z
    move v6, v9

    .line 2880
    .end local v9    # "newDir":I
    :cond_50
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v21

    .line 2882
    .local v21, "directions":Landroid/text/Layout$Directions;
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v15

    .line 2884
    .local v15, "tl":Landroid/text/TextLine;
    iget-object v10, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    iget-object v11, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2885
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v18

    invoke-virtual {v0, v3}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v9

    invoke-virtual {v0, v3}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v12

    add-int v19, v9, v12

    .line 2886
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v20

    .line 2884
    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v9, v15

    move v12, v4

    move v13, v5

    move v14, v6

    move-object v0, v15

    .end local v15    # "tl":Landroid/text/TextLine;
    .local v0, "tl":Landroid/text/TextLine;
    move-object/from16 v15, v21

    invoke-virtual/range {v9 .. v20}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 2887
    sub-int v9, v1, v4

    invoke-virtual {v0, v9, v2}, Landroid/text/TextLine;->getOffsetToLeftRightOf(IZ)I

    move-result v9

    add-int/2addr v9, v4

    .line 2888
    .end local p1    # "caret":I
    .local v9, "caret":I
    invoke-static {v0}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 2889
    return v9
.end method

.method private greylist-max-o getParagraphLeadingMargin(I)I
    .registers 16
    .param p1, "line"    # I

    .line 3186
    iget-boolean v0, p0, Landroid/text/Layout;->mSpannedText:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 3187
    return v1

    .line 3189
    :cond_6
    iget-object v0, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spanned;

    .line 3191
    .local v0, "spanned":Landroid/text/Spanned;
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v2

    .line 3192
    .local v2, "lineStart":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v3

    .line 3193
    .local v3, "lineEnd":I
    const-class v4, Landroid/text/style/LeadingMarginSpan;

    invoke-interface {v0, v2, v3, v4}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v4

    .line 3195
    .local v4, "spanEnd":I
    const-class v5, Landroid/text/style/LeadingMarginSpan;

    invoke-static {v0, v2, v4, v5}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/text/style/LeadingMarginSpan;

    .line 3197
    .local v5, "spans":[Landroid/text/style/LeadingMarginSpan;
    array-length v6, v5

    if-nez v6, :cond_24

    .line 3198
    return v1

    .line 3201
    :cond_24
    const/4 v6, 0x0

    .line 3203
    .local v6, "margin":I
    const/4 v7, 0x1

    if-eqz v2, :cond_35

    add-int/lit8 v8, v2, -0x1

    invoke-interface {v0, v8}, Landroid/text/Spanned;->charAt(I)C

    move-result v8

    const/16 v9, 0xa

    if-ne v8, v9, :cond_33

    goto :goto_35

    :cond_33
    move v8, v1

    goto :goto_36

    :cond_35
    :goto_35
    move v8, v7

    .line 3204
    .local v8, "useFirstLineMargin":Z
    :goto_36
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_37
    array-length v10, v5

    if-ge v9, v10, :cond_5d

    .line 3205
    aget-object v10, v5, v9

    instance-of v10, v10, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v10, :cond_5a

    .line 3206
    aget-object v10, v5, v9

    invoke-interface {v0, v10}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v10

    .line 3207
    .local v10, "spStart":I
    invoke-virtual {p0, v10}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v11

    .line 3208
    .local v11, "spanLine":I
    aget-object v12, v5, v9

    check-cast v12, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    invoke-interface {v12}, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v12

    .line 3210
    .local v12, "count":I
    add-int v13, v11, v12

    if-ge p1, v13, :cond_58

    move v13, v7

    goto :goto_59

    :cond_58
    move v13, v1

    :goto_59
    or-int/2addr v8, v13

    .line 3204
    .end local v10    # "spStart":I
    .end local v11    # "spanLine":I
    .end local v12    # "count":I
    :cond_5a
    add-int/lit8 v9, v9, 0x1

    goto :goto_37

    .line 3213
    .end local v9    # "i":I
    :cond_5d
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5e
    array-length v7, v5

    if-ge v1, v7, :cond_6b

    .line 3214
    aget-object v7, v5, v1

    .line 3215
    .local v7, "span":Landroid/text/style/LeadingMarginSpan;
    invoke-interface {v7, v8}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v9

    add-int/2addr v6, v9

    .line 3213
    .end local v7    # "span":Landroid/text/style/LeadingMarginSpan;
    add-int/lit8 v1, v1, 0x1

    goto :goto_5e

    .line 3218
    .end local v1    # "i":I
    :cond_6b
    return v6
.end method

.method static greylist-max-o getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;
    .registers 6
    .param p0, "text"    # Landroid/text/Spanned;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/text/Spanned;",
            "II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 3407
    .local p3, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    if-ne p1, p2, :cond_9

    if-lez p1, :cond_9

    .line 3408
    invoke-static {p3}, Lcom/android/internal/util/ArrayUtils;->emptyArray(Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 3411
    :cond_9
    instance-of v0, p0, Landroid/text/SpannableStringBuilder;

    if-eqz v0, :cond_16

    .line 3412
    move-object v0, p0

    check-cast v0, Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;Z)[Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 3414
    :cond_16
    invoke-interface {p0, p1, p2, p3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getStartOffsetForAreaWithinRun(Landroid/graphics/RectF;IIII[FIIFFZLandroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)I
    .registers 28
    .param p0, "area"    # Landroid/graphics/RectF;
    .param p1, "lineTop"    # I
    .param p2, "lineBottom"    # I
    .param p3, "lineStartOffset"    # I
    .param p4, "lineStartPos"    # I
    .param p5, "horizontalBounds"    # [F
    .param p6, "runStartOffset"    # I
    .param p7, "runEndOffset"    # I
    .param p8, "runLeft"    # F
    .param p9, "runRight"    # F
    .param p10, "isRtl"    # Z
    .param p11, "segmentFinder"    # Landroid/text/SegmentFinder;
    .param p12, "inclusionStrategy"    # Landroid/text/Layout$TextInclusionStrategy;

    .line 2535
    move-object v0, p0

    move/from16 v1, p4

    move-object/from16 v2, p11

    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v3, p9, v3

    const/4 v4, -0x1

    if-ltz v3, :cond_d9

    iget v3, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v3, p8, v3

    if-lez v3, :cond_1a

    move/from16 v9, p1

    move/from16 v11, p2

    move-object/from16 v13, p12

    goto/16 :goto_df

    .line 2543
    :cond_1a
    const/4 v3, 0x1

    if-nez p10, :cond_23

    iget v5, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v5, v5, p8

    if-lez v5, :cond_2b

    :cond_23
    if-eqz p10, :cond_2e

    iget v5, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v5, v5, p9

    if-ltz v5, :cond_2e

    .line 2544
    :cond_2b
    move/from16 v5, p6

    .local v5, "firstCharOffset":I
    goto :goto_5a

    .line 2546
    .end local v5    # "firstCharOffset":I
    :cond_2e
    move/from16 v5, p6

    .line 2547
    .local v5, "low":I
    move/from16 v6, p7

    .line 2549
    .local v6, "high":I
    :goto_32
    sub-int v7, v6, v5

    if-le v7, v3, :cond_54

    .line 2550
    add-int v7, v6, v5

    div-int/lit8 v7, v7, 0x2

    .line 2552
    .local v7, "guess":I
    int-to-float v8, v1

    mul-int/lit8 v9, v7, 0x2

    aget v9, p5, v9

    add-float/2addr v8, v9

    .line 2553
    .local v8, "pos":F
    if-nez p10, :cond_48

    iget v9, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v9, v8, v9

    if-gtz v9, :cond_50

    :cond_48
    if-eqz p10, :cond_52

    iget v9, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v9, v8, v9

    if-gez v9, :cond_52

    .line 2554
    :cond_50
    move v6, v7

    goto :goto_53

    .line 2556
    :cond_52
    move v5, v7

    .line 2558
    .end local v8    # "pos":F
    :goto_53
    goto :goto_32

    .line 2562
    .end local v7    # "guess":I
    :cond_54
    if-eqz p10, :cond_58

    move v7, v6

    goto :goto_59

    :cond_58
    move v7, v5

    :goto_59
    move v5, v7

    .line 2568
    .end local v6    # "high":I
    .local v5, "firstCharOffset":I
    :goto_5a
    add-int v6, p3, v5

    .line 2569
    invoke-virtual {v2, v6}, Landroid/text/SegmentFinder;->nextEndBoundary(I)I

    move-result v6

    .line 2570
    .local v6, "segmentEndOffset":I
    if-ne v6, v4, :cond_63

    .line 2573
    return v4

    .line 2575
    :cond_63
    invoke-virtual {v2, v6}, Landroid/text/SegmentFinder;->previousStartBoundary(I)I

    move-result v7

    .line 2576
    .local v7, "segmentStartOffset":I
    add-int v8, p3, p7

    if-lt v7, v8, :cond_6c

    .line 2579
    return v4

    .line 2583
    :cond_6c
    add-int v8, p3, p6

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 2584
    add-int v8, p3, p7

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2586
    new-instance v8, Landroid/graphics/RectF;

    move/from16 v9, p1

    int-to-float v10, v9

    move/from16 v11, p2

    int-to-float v12, v11

    const/4 v13, 0x0

    invoke-direct {v8, v13, v10, v13, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2589
    .local v8, "segmentBounds":Landroid/graphics/RectF;
    :goto_84
    int-to-float v10, v1

    sub-int v12, v7, p3

    mul-int/lit8 v12, v12, 0x2

    .line 2590
    add-int v12, v12, p10

    aget v12, p5, v12

    add-float/2addr v10, v12

    .line 2591
    .local v10, "segmentStart":F
    if-nez p10, :cond_96

    iget v12, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v12, v10, v12

    if-gtz v12, :cond_9e

    :cond_96
    if-eqz p10, :cond_9f

    iget v12, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v12, v10, v12

    if-gez v12, :cond_9f

    .line 2594
    :cond_9e
    return v4

    .line 2597
    :cond_9f
    int-to-float v12, v1

    sub-int v13, v6, p3

    sub-int/2addr v13, v3

    mul-int/lit8 v13, v13, 0x2

    .line 2598
    xor-int/lit8 v14, p10, 0x1

    add-int/2addr v13, v14

    aget v13, p5, v13

    add-float/2addr v12, v13

    .line 2599
    .local v12, "segmentEnd":F
    if-eqz p10, :cond_af

    move v13, v12

    goto :goto_b0

    :cond_af
    move v13, v10

    :goto_b0
    iput v13, v8, Landroid/graphics/RectF;->left:F

    .line 2600
    if-eqz p10, :cond_b6

    move v13, v10

    goto :goto_b7

    :cond_b6
    move v13, v12

    :goto_b7
    iput v13, v8, Landroid/graphics/RectF;->right:F

    .line 2601
    move-object/from16 v13, p12

    invoke-interface {v13, v8, p0}, Landroid/text/Layout$TextInclusionStrategy;->isSegmentInside(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v14

    if-eqz v14, :cond_c2

    .line 2602
    return v7

    .line 2605
    :cond_c2
    invoke-virtual {v2, v7}, Landroid/text/SegmentFinder;->nextStartBoundary(I)I

    move-result v7

    .line 2606
    if-eq v7, v4, :cond_d8

    add-int v14, p3, p7

    if-lt v7, v14, :cond_cd

    goto :goto_d8

    .line 2611
    :cond_cd
    invoke-virtual {v2, v7}, Landroid/text/SegmentFinder;->nextEndBoundary(I)I

    move-result v6

    .line 2614
    add-int v14, p3, p7

    invoke-static {v6, v14}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2615
    .end local v10    # "segmentStart":F
    .end local v12    # "segmentEnd":F
    goto :goto_84

    .line 2609
    .restart local v10    # "segmentStart":F
    .restart local v12    # "segmentEnd":F
    :cond_d8
    :goto_d8
    return v4

    .line 2535
    .end local v5    # "firstCharOffset":I
    .end local v6    # "segmentEndOffset":I
    .end local v7    # "segmentStartOffset":I
    .end local v8    # "segmentBounds":Landroid/graphics/RectF;
    .end local v10    # "segmentStart":F
    .end local v12    # "segmentEnd":F
    :cond_d9
    move/from16 v9, p1

    move/from16 v11, p2

    move-object/from16 v13, p12

    .line 2537
    :goto_df
    return v4
.end method

.method private blacklist getStartOrEndOffsetForAreaWithinLine(ILandroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;Z)I
    .registers 36
    .param p1, "line"    # I
    .param p2, "area"    # Landroid/graphics/RectF;
    .param p3, "segmentFinder"    # Landroid/text/SegmentFinder;
    .param p4, "inclusionStrategy"    # Landroid/text/Layout$TextInclusionStrategy;
    .param p5, "getStart"    # Z

    .line 2447
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineTop(I)I

    move-result v15

    .line 2448
    .local v15, "lineTop":I
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v16

    .line 2450
    .local v16, "lineBottom":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v14

    .line 2451
    .local v14, "lineStartOffset":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v13

    .line 2452
    .local v13, "lineEndOffset":I
    const/16 v17, -0x1

    if-ne v14, v13, :cond_1a

    .line 2453
    return v17

    .line 2456
    :cond_1a
    sub-int v3, v13, v14

    mul-int/lit8 v3, v3, 0x2

    new-array v12, v3, [F

    .line 2457
    .local v12, "horizontalBounds":[F
    invoke-direct {v0, v1, v12}, Landroid/text/Layout;->fillHorizontalBoundsForLine(I[F)V

    .line 2459
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v3

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v4

    invoke-direct {v0, v1, v3, v4}, Landroid/text/Layout;->getLineStartPos(III)I

    move-result v11

    .line 2462
    .local v11, "lineStartPos":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v10

    .line 2463
    .local v10, "directions":Landroid/text/Layout$Directions;
    const/16 v18, 0x1

    if-eqz p5, :cond_38

    goto :goto_3e

    :cond_38
    invoke-virtual {v10}, Landroid/text/Layout$Directions;->getRunCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_3e
    move v9, v2

    .line 2464
    .local v9, "runIndex":I
    :goto_3f
    if-eqz p5, :cond_47

    invoke-virtual {v10}, Landroid/text/Layout$Directions;->getRunCount()I

    move-result v2

    if-lt v9, v2, :cond_4b

    :cond_47
    if-nez p5, :cond_ef

    if-ltz v9, :cond_ef

    .line 2466
    :cond_4b
    invoke-virtual {v10, v9}, Landroid/text/Layout$Directions;->getRunStart(I)I

    move-result v19

    .line 2467
    .local v19, "runStartOffset":I
    nop

    .line 2468
    invoke-virtual {v10, v9}, Landroid/text/Layout$Directions;->getRunLength(I)I

    move-result v2

    add-int v2, v19, v2

    sub-int v3, v13, v14

    .line 2467
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 2470
    .local v20, "runEndOffset":I
    invoke-virtual {v10, v9}, Landroid/text/Layout$Directions;->isRunRtl(I)Z

    move-result v21

    .line 2471
    .local v21, "isRtl":Z
    int-to-float v2, v11

    .line 2472
    if-eqz v21, :cond_6a

    .line 2473
    add-int/lit8 v3, v20, -0x1

    mul-int/lit8 v3, v3, 0x2

    aget v3, v12, v3

    goto :goto_6e

    .line 2474
    :cond_6a
    mul-int/lit8 v3, v19, 0x2

    aget v3, v12, v3

    :goto_6e
    add-float v22, v2, v3

    .line 2475
    .local v22, "runLeft":F
    int-to-float v2, v11

    .line 2476
    if-eqz v21, :cond_7a

    .line 2477
    mul-int/lit8 v3, v19, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v3, v12, v3

    goto :goto_82

    .line 2478
    :cond_7a
    add-int/lit8 v3, v20, -0x1

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v3, v12, v3

    :goto_82
    add-float v23, v2, v3

    .line 2481
    .local v23, "runRight":F
    if-eqz p5, :cond_ad

    .line 2482
    move-object/from16 v2, p2

    move v3, v15

    move/from16 v4, v16

    move v5, v14

    move v6, v11

    move-object v7, v12

    move/from16 v8, v19

    move/from16 v24, v9

    .end local v9    # "runIndex":I
    .local v24, "runIndex":I
    move/from16 v9, v20

    move-object/from16 v25, v10

    .end local v10    # "directions":Landroid/text/Layout$Directions;
    .local v25, "directions":Landroid/text/Layout$Directions;
    move/from16 v10, v22

    move/from16 v26, v11

    .end local v11    # "lineStartPos":I
    .local v26, "lineStartPos":I
    move/from16 v11, v23

    move-object/from16 v27, v12

    .end local v12    # "horizontalBounds":[F
    .local v27, "horizontalBounds":[F
    move/from16 v12, v21

    move/from16 v28, v13

    .end local v13    # "lineEndOffset":I
    .local v28, "lineEndOffset":I
    move-object/from16 v13, p3

    move/from16 v29, v14

    .end local v14    # "lineStartOffset":I
    .local v29, "lineStartOffset":I
    move-object/from16 v14, p4

    invoke-static/range {v2 .. v14}, Landroid/text/Layout;->getStartOffsetForAreaWithinRun(Landroid/graphics/RectF;IIII[FIIFFZLandroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)I

    move-result v2

    goto :goto_d6

    .line 2487
    .end local v24    # "runIndex":I
    .end local v25    # "directions":Landroid/text/Layout$Directions;
    .end local v26    # "lineStartPos":I
    .end local v27    # "horizontalBounds":[F
    .end local v28    # "lineEndOffset":I
    .end local v29    # "lineStartOffset":I
    .restart local v9    # "runIndex":I
    .restart local v10    # "directions":Landroid/text/Layout$Directions;
    .restart local v11    # "lineStartPos":I
    .restart local v12    # "horizontalBounds":[F
    .restart local v13    # "lineEndOffset":I
    .restart local v14    # "lineStartOffset":I
    :cond_ad
    move/from16 v24, v9

    move-object/from16 v25, v10

    move/from16 v26, v11

    move-object/from16 v27, v12

    move/from16 v28, v13

    move/from16 v29, v14

    .end local v9    # "runIndex":I
    .end local v10    # "directions":Landroid/text/Layout$Directions;
    .end local v11    # "lineStartPos":I
    .end local v12    # "horizontalBounds":[F
    .end local v13    # "lineEndOffset":I
    .end local v14    # "lineStartOffset":I
    .restart local v24    # "runIndex":I
    .restart local v25    # "directions":Landroid/text/Layout$Directions;
    .restart local v26    # "lineStartPos":I
    .restart local v27    # "horizontalBounds":[F
    .restart local v28    # "lineEndOffset":I
    .restart local v29    # "lineStartOffset":I
    move-object/from16 v2, p2

    move v3, v15

    move/from16 v4, v16

    move/from16 v5, v29

    move/from16 v6, v26

    move-object/from16 v7, v27

    move/from16 v8, v19

    move/from16 v9, v20

    move/from16 v10, v22

    move/from16 v11, v23

    move/from16 v12, v21

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    invoke-static/range {v2 .. v14}, Landroid/text/Layout;->getEndOffsetForAreaWithinRun(Landroid/graphics/RectF;IIII[FIIFFZLandroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)I

    move-result v2

    :goto_d6
    nop

    .line 2492
    .local v2, "result":I
    if-ltz v2, :cond_da

    .line 2493
    return v2

    .line 2496
    :cond_da
    if-eqz p5, :cond_df

    move/from16 v3, v18

    goto :goto_e1

    :cond_df
    move/from16 v3, v17

    :goto_e1
    add-int v9, v24, v3

    .line 2497
    .end local v2    # "result":I
    .end local v19    # "runStartOffset":I
    .end local v20    # "runEndOffset":I
    .end local v21    # "isRtl":Z
    .end local v22    # "runLeft":F
    .end local v23    # "runRight":F
    .end local v24    # "runIndex":I
    .restart local v9    # "runIndex":I
    move-object/from16 v10, v25

    move/from16 v11, v26

    move-object/from16 v12, v27

    move/from16 v13, v28

    move/from16 v14, v29

    goto/16 :goto_3f

    .line 2464
    .end local v25    # "directions":Landroid/text/Layout$Directions;
    .end local v26    # "lineStartPos":I
    .end local v27    # "horizontalBounds":[F
    .end local v28    # "lineEndOffset":I
    .end local v29    # "lineStartOffset":I
    .restart local v10    # "directions":Landroid/text/Layout$Directions;
    .restart local v11    # "lineStartPos":I
    .restart local v12    # "horizontalBounds":[F
    .restart local v13    # "lineEndOffset":I
    .restart local v14    # "lineStartOffset":I
    :cond_ef
    move/from16 v24, v9

    move-object/from16 v25, v10

    move/from16 v26, v11

    move-object/from16 v27, v12

    move/from16 v28, v13

    move/from16 v29, v14

    .line 2498
    .end local v9    # "runIndex":I
    .end local v10    # "directions":Landroid/text/Layout$Directions;
    .end local v11    # "lineStartPos":I
    .end local v12    # "horizontalBounds":[F
    .end local v13    # "lineEndOffset":I
    .end local v14    # "lineStartOffset":I
    .restart local v24    # "runIndex":I
    .restart local v25    # "directions":Landroid/text/Layout$Directions;
    .restart local v26    # "lineStartPos":I
    .restart local v27    # "horizontalBounds":[F
    .restart local v28    # "lineEndOffset":I
    .restart local v29    # "lineStartOffset":I
    return v17
.end method

.method private blacklist initSpanColors()V
    .registers 2

    .line 407
    iget-boolean v0, p0, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v0, :cond_1c

    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->highContrastTextSmallTextRect()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 408
    iget-object v0, p0, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    if-nez v0, :cond_16

    .line 409
    new-instance v0, Landroid/text/SpanColors;

    invoke-direct {v0}, Landroid/text/SpanColors;-><init>()V

    iput-object v0, p0, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    goto :goto_1f

    .line 411
    :cond_16
    iget-object v0, p0, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    invoke-virtual {v0}, Landroid/text/SpanColors;->recycle()V

    goto :goto_1f

    .line 414
    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/text/Layout;->mSpanColors:Landroid/text/SpanColors;

    .line 416
    :goto_1f
    return-void
.end method

.method private blacklist isHighContrastTextDark(I)Z
    .registers 9
    .param p1, "color"    # I

    .line 671
    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->highContrastTextLuminance()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_19

    .line 672
    const/4 v0, 0x3

    new-array v0, v0, [D

    .line 673
    .local v0, "lab":[D
    invoke-static {p1, v0}, Lcom/android/internal/graphics/ColorUtils;->colorToLAB(I[D)V

    .line 674
    aget-wide v3, v0, v2

    const-wide/high16 v5, 0x4049000000000000L    # 50.0

    cmpg-double v3, v3, v5

    if-gez v3, :cond_17

    goto :goto_18

    :cond_17
    move v1, v2

    :goto_18
    return v1

    .line 676
    .end local v0    # "lab":[D
    :cond_19
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    add-int/2addr v0, v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    add-int/2addr v0, v3

    .line 677
    .local v0, "channelSum":I
    const/16 v3, 0x180

    if-ge v0, v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v1, v2

    :goto_2d
    return v1
.end method

.method private greylist-max-o isJustificationRequired(I)Z
    .registers 6
    .param p1, "lineNum"    # I

    .line 682
    iget v0, p0, Landroid/text/Layout;->mJustificationMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 683
    :cond_6
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v0

    .line 684
    .local v0, "lineEnd":I
    iget-object v2, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v0, v2, :cond_1f

    iget-object v2, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    add-int/lit8 v3, v0, -0x1

    invoke-interface {v2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1
.end method

.method static synthetic blacklist lambda$fillCharacterBounds$2(II[FIIFFFF)V
    .registers 11
    .param p0, "boundsStart"    # I
    .param p1, "start"    # I
    .param p2, "bounds"    # [F
    .param p3, "index"    # I
    .param p4, "lineNum"    # I
    .param p5, "left"    # F
    .param p6, "lineTop"    # F
    .param p7, "right"    # F
    .param p8, "lineBottom"    # F

    .line 1834
    sub-int v0, p3, p1

    mul-int/lit8 v0, v0, 0x4

    add-int/2addr v0, p0

    .line 1835
    .local v0, "boundsIndex":I
    aput p5, p2, v0

    .line 1836
    add-int/lit8 v1, v0, 0x1

    aput p6, p2, v1

    .line 1837
    add-int/lit8 v1, v0, 0x2

    aput p7, p2, v1

    .line 1838
    add-int/lit8 v1, v0, 0x3

    aput p8, p2, v1

    .line 1839
    return-void
.end method

.method static synthetic blacklist lambda$getSelectionPath$3(Landroid/graphics/Path;FFFFI)V
    .registers 12
    .param p0, "dest"    # Landroid/graphics/Path;
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F
    .param p5, "textSelectionLayout"    # I

    .line 3061
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method static synthetic blacklist lambda$static$0(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .registers 4
    .param p0, "segmentBounds"    # Landroid/graphics/RectF;
    .param p1, "area"    # Landroid/graphics/RectF;

    .line 216
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$static$1(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .registers 3
    .param p0, "segmentBounds"    # Landroid/graphics/RectF;
    .param p1, "area"    # Landroid/graphics/RectF;

    .line 224
    invoke-virtual {p1, p0}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    move-result v0

    return v0
.end method

.method private static blacklist measurePara(Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Z)F
    .registers 30
    .param p0, "paint"    # Landroid/text/TextPaint;
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "textDir"    # Landroid/text/TextDirectionHeuristic;
    .param p5, "useBoundsForWidth"    # Z

    .line 3223
    move-object/from16 v13, p1

    move/from16 v14, p2

    move/from16 v15, p3

    const/4 v1, 0x0

    .line 3224
    .local v1, "mt":Landroid/text/MeasuredParagraph;
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v12

    .line 3226
    .local v12, "tl":Landroid/text/TextLine;
    move-object/from16 v11, p4

    :try_start_d
    invoke-static {v13, v14, v15, v11, v1}, Landroid/text/MeasuredParagraph;->buildForBidi(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/MeasuredParagraph;)Landroid/text/MeasuredParagraph;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_f4

    move-object v10, v0

    .line 3227
    .end local v1    # "mt":Landroid/text/MeasuredParagraph;
    .local v10, "mt":Landroid/text/MeasuredParagraph;
    :try_start_12
    invoke-virtual {v10}, Landroid/text/MeasuredParagraph;->getChars()[C

    move-result-object v0

    .line 3228
    .local v0, "chars":[C
    array-length v1, v0

    move v9, v1

    .line 3229
    .local v9, "len":I
    const/4 v1, 0x0

    invoke-virtual {v10, v1, v9}, Landroid/text/MeasuredParagraph;->getDirections(II)Landroid/text/Layout$Directions;

    move-result-object v7

    .line 3230
    .local v7, "directions":Landroid/text/Layout$Directions;
    invoke-virtual {v10}, Landroid/text/MeasuredParagraph;->getParagraphDir()I

    move-result v6

    .line 3231
    .local v6, "dir":I
    const/4 v2, 0x0

    .line 3232
    .local v2, "hasTabs":Z
    const/4 v3, 0x0

    .line 3234
    .local v3, "tabStops":Landroid/text/Layout$TabStops;
    const/4 v4, 0x0

    .line 3235
    .local v4, "margin":I
    instance-of v5, v13, Landroid/text/Spanned;
    :try_end_26
    .catchall {:try_start_12 .. :try_end_26} :catchall_eb

    if-eqz v5, :cond_5d

    .line 3236
    :try_start_28
    move-object v5, v13

    check-cast v5, Landroid/text/Spanned;

    .line 3237
    .local v5, "spanned":Landroid/text/Spanned;
    const-class v8, Landroid/text/style/LeadingMarginSpan;

    invoke-static {v5, v14, v15, v8}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroid/text/style/LeadingMarginSpan;

    .line 3239
    .local v8, "spans":[Landroid/text/style/LeadingMarginSpan;
    array-length v1, v8

    move/from16 v16, v4

    const/4 v4, 0x0

    .end local v4    # "margin":I
    .local v16, "margin":I
    :goto_37
    if-ge v4, v1, :cond_51

    aget-object v17, v8, v4

    move-object/from16 v18, v17

    .line 3240
    .local v18, "lms":Landroid/text/style/LeadingMarginSpan;
    move/from16 v17, v1

    const/4 v1, 0x1

    move/from16 v19, v2

    move-object/from16 v2, v18

    .end local v18    # "lms":Landroid/text/style/LeadingMarginSpan;
    .local v2, "lms":Landroid/text/style/LeadingMarginSpan;
    .local v19, "hasTabs":Z
    invoke-interface {v2, v1}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v1

    add-int v16, v16, v1

    .line 3239
    .end local v2    # "lms":Landroid/text/style/LeadingMarginSpan;
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, v17

    move/from16 v2, v19

    goto :goto_37

    .end local v19    # "hasTabs":Z
    .local v2, "hasTabs":Z
    :cond_51
    move/from16 v19, v2

    .end local v2    # "hasTabs":Z
    .restart local v19    # "hasTabs":Z
    move/from16 v8, v16

    goto :goto_60

    .line 3264
    .end local v0    # "chars":[C
    .end local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v5    # "spanned":Landroid/text/Spanned;
    .end local v6    # "dir":I
    .end local v7    # "directions":Landroid/text/Layout$Directions;
    .end local v8    # "spans":[Landroid/text/style/LeadingMarginSpan;
    .end local v9    # "len":I
    .end local v16    # "margin":I
    .end local v19    # "hasTabs":Z
    :catchall_56
    move-exception v0

    move/from16 v2, p5

    move-object v1, v10

    move-object v13, v12

    goto/16 :goto_f8

    .line 3235
    .restart local v0    # "chars":[C
    .restart local v2    # "hasTabs":Z
    .restart local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v4    # "margin":I
    .restart local v6    # "dir":I
    .restart local v7    # "directions":Landroid/text/Layout$Directions;
    .restart local v9    # "len":I
    :cond_5d
    move/from16 v19, v2

    .end local v2    # "hasTabs":Z
    .restart local v19    # "hasTabs":Z
    move v8, v4

    .line 3243
    .end local v4    # "margin":I
    .local v8, "margin":I
    :goto_60
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_61
    if-ge v1, v9, :cond_a4

    .line 3244
    aget-char v2, v0, v1

    const/16 v4, 0x9

    if-ne v2, v4, :cond_9d

    .line 3245
    const/4 v2, 0x1

    .line 3246
    .end local v19    # "hasTabs":Z
    .restart local v2    # "hasTabs":Z
    instance-of v4, v13, Landroid/text/Spanned;

    if-eqz v4, :cond_96

    .line 3247
    move-object v4, v13

    check-cast v4, Landroid/text/Spanned;

    .line 3248
    .local v4, "spanned":Landroid/text/Spanned;
    const-class v5, Landroid/text/style/TabStopSpan;

    invoke-interface {v4, v14, v15, v5}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v5

    .line 3250
    .local v5, "spanEnd":I
    move-object/from16 v16, v0

    .end local v0    # "chars":[C
    .local v16, "chars":[C
    const-class v0, Landroid/text/style/TabStopSpan;

    invoke-static {v4, v14, v5, v0}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/TabStopSpan;

    .line 3252
    .local v0, "spans":[Landroid/text/style/TabStopSpan;
    move/from16 v17, v2

    .end local v2    # "hasTabs":Z
    .local v17, "hasTabs":Z
    array-length v2, v0

    if-lez v2, :cond_91

    .line 3253
    new-instance v2, Landroid/text/Layout$TabStops;

    move-object/from16 v18, v3

    .end local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .local v18, "tabStops":Landroid/text/Layout$TabStops;
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v2, v3, v0}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V
    :try_end_8f
    .catchall {:try_start_28 .. :try_end_8f} :catchall_56

    move-object v3, v2

    .end local v18    # "tabStops":Landroid/text/Layout$TabStops;
    .local v2, "tabStops":Landroid/text/Layout$TabStops;
    goto :goto_93

    .line 3252
    .end local v2    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v3    # "tabStops":Landroid/text/Layout$TabStops;
    :cond_91
    move-object/from16 v18, v3

    .line 3255
    .end local v0    # "spans":[Landroid/text/style/TabStopSpan;
    .end local v4    # "spanned":Landroid/text/Spanned;
    .end local v5    # "spanEnd":I
    :goto_93
    move-object/from16 v18, v3

    goto :goto_aa

    .line 3246
    .end local v16    # "chars":[C
    .end local v17    # "hasTabs":Z
    .local v0, "chars":[C
    .local v2, "hasTabs":Z
    :cond_96
    move-object/from16 v16, v0

    move/from16 v17, v2

    move-object/from16 v18, v3

    .end local v0    # "chars":[C
    .end local v2    # "hasTabs":Z
    .end local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v16    # "chars":[C
    .restart local v17    # "hasTabs":Z
    .restart local v18    # "tabStops":Landroid/text/Layout$TabStops;
    goto :goto_aa

    .line 3243
    .end local v16    # "chars":[C
    .end local v17    # "hasTabs":Z
    .end local v18    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v0    # "chars":[C
    .restart local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v19    # "hasTabs":Z
    :cond_9d
    move-object/from16 v16, v0

    move-object/from16 v18, v3

    .end local v0    # "chars":[C
    .end local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v16    # "chars":[C
    .restart local v18    # "tabStops":Landroid/text/Layout$TabStops;
    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    .end local v16    # "chars":[C
    .end local v18    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v0    # "chars":[C
    .restart local v3    # "tabStops":Landroid/text/Layout$TabStops;
    :cond_a4
    move-object/from16 v16, v0

    move-object/from16 v18, v3

    .end local v0    # "chars":[C
    .end local v3    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v16    # "chars":[C
    .restart local v18    # "tabStops":Landroid/text/Layout$TabStops;
    move/from16 v17, v19

    .line 3259
    .end local v1    # "i":I
    .end local v19    # "hasTabs":Z
    .restart local v17    # "hasTabs":Z
    :goto_aa
    const/4 v0, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v1, v12

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v21, v8

    .end local v8    # "margin":I
    .local v21, "margin":I
    move/from16 v8, v17

    move/from16 v22, v9

    .end local v9    # "len":I
    .local v22, "len":I
    move-object/from16 v9, v18

    move-object/from16 v23, v10

    .end local v10    # "mt":Landroid/text/MeasuredParagraph;
    .local v23, "mt":Landroid/text/MeasuredParagraph;
    move/from16 v10, v20

    move v11, v0

    move-object v13, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .local v13, "tl":Landroid/text/TextLine;
    move/from16 v12, v19

    :try_start_c8
    invoke-virtual/range {v1 .. v12}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_e5

    .line 3262
    move/from16 v4, v21

    .end local v21    # "margin":I
    .local v4, "margin":I
    int-to-float v0, v4

    const/4 v1, 0x0

    move/from16 v2, p5

    :try_start_d1
    invoke-virtual {v13, v1, v1, v2, v1}, Landroid/text/TextLine;->metrics(Landroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;ZLandroid/text/TextLine$LineInfo;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1
    :try_end_d9
    .catchall {:try_start_d1 .. :try_end_d9} :catchall_e3

    add-float/2addr v0, v1

    .line 3264
    invoke-static {v13}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 3265
    if-eqz v23, :cond_e2

    .line 3266
    invoke-virtual/range {v23 .. v23}, Landroid/text/MeasuredParagraph;->recycle()V

    .line 3262
    :cond_e2
    return v0

    .line 3264
    .end local v4    # "margin":I
    .end local v6    # "dir":I
    .end local v7    # "directions":Landroid/text/Layout$Directions;
    .end local v16    # "chars":[C
    .end local v17    # "hasTabs":Z
    .end local v18    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v22    # "len":I
    :catchall_e3
    move-exception v0

    goto :goto_e8

    :catchall_e5
    move-exception v0

    move/from16 v2, p5

    :goto_e8
    move-object/from16 v1, v23

    goto :goto_f8

    .end local v13    # "tl":Landroid/text/TextLine;
    .end local v23    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v10    # "mt":Landroid/text/MeasuredParagraph;
    .restart local v12    # "tl":Landroid/text/TextLine;
    :catchall_eb
    move-exception v0

    move/from16 v2, p5

    move-object/from16 v23, v10

    move-object v13, v12

    move-object/from16 v1, v23

    .end local v10    # "mt":Landroid/text/MeasuredParagraph;
    .end local v12    # "tl":Landroid/text/TextLine;
    .restart local v13    # "tl":Landroid/text/TextLine;
    .restart local v23    # "mt":Landroid/text/MeasuredParagraph;
    goto :goto_f8

    .end local v13    # "tl":Landroid/text/TextLine;
    .end local v23    # "mt":Landroid/text/MeasuredParagraph;
    .local v1, "mt":Landroid/text/MeasuredParagraph;
    .restart local v12    # "tl":Landroid/text/TextLine;
    :catchall_f4
    move-exception v0

    move/from16 v2, p5

    move-object v13, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .restart local v13    # "tl":Landroid/text/TextLine;
    :goto_f8
    invoke-static {v13}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 3265
    if-eqz v1, :cond_100

    .line 3266
    invoke-virtual {v1}, Landroid/text/MeasuredParagraph;->recycle()V

    .line 3268
    :cond_100
    throw v0
.end method

.method static greylist-max-o nextTab(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F
    .registers 10
    .param p0, "text"    # Ljava/lang/CharSequence;
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "h"    # F
    .param p4, "tabs"    # [Ljava/lang/Object;

    .line 3350
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 3351
    .local v0, "nh":F
    const/4 v1, 0x0

    .line 3353
    .local v1, "alltabs":Z
    instance-of v2, p0, Landroid/text/Spanned;

    if-eqz v2, :cond_3f

    .line 3354
    if-nez p4, :cond_14

    .line 3355
    move-object v2, p0

    check-cast v2, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/TabStopSpan;

    invoke-static {v2, p1, p2, v3}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p4

    .line 3356
    const/4 v1, 0x1

    .line 3359
    :cond_14
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    array-length v3, p4

    if-ge v2, v3, :cond_37

    .line 3360
    if-nez v1, :cond_21

    .line 3361
    aget-object v3, p4, v2

    instance-of v3, v3, Landroid/text/style/TabStopSpan;

    if-nez v3, :cond_21

    .line 3362
    goto :goto_34

    .line 3365
    :cond_21
    aget-object v3, p4, v2

    check-cast v3, Landroid/text/style/TabStopSpan;

    invoke-interface {v3}, Landroid/text/style/TabStopSpan;->getTabStop()I

    move-result v3

    .line 3367
    .local v3, "where":I
    int-to-float v4, v3

    cmpg-float v4, v4, v0

    if-gez v4, :cond_34

    int-to-float v4, v3

    cmpl-float v4, v4, p3

    if-lez v4, :cond_34

    .line 3368
    int-to-float v0, v3

    .line 3359
    .end local v3    # "where":I
    :cond_34
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 3371
    .end local v2    # "i":I
    :cond_37
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_3f

    .line 3372
    return v0

    .line 3375
    :cond_3f
    const/high16 v2, 0x41a00000    # 20.0f

    add-float v3, p3, v2

    div-float/2addr v3, v2

    float-to-int v3, v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    return v3
.end method

.method private static blacklist setToHighlightPaint(Landroid/graphics/Paint;Landroid/graphics/BlendMode;Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .registers 4
    .param p0, "p"    # Landroid/graphics/Paint;
    .param p1, "blendMode"    # Landroid/graphics/BlendMode;
    .param p2, "outPaint"    # Landroid/graphics/Paint;

    .line 538
    if-nez p0, :cond_4

    const/4 v0, 0x0

    return-object v0

    .line 539
    :cond_4
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    .line 540
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 542
    const/16 v0, -0x100

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 543
    return-object p2
.end method

.method private static blacklist shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z
    .registers 2
    .param p0, "canvas"    # Landroid/graphics/Canvas;

    .line 534
    invoke-static {}, Lcom/android/graphics/hwui/flags/Flags;->highContrastTextSmallTextRect()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/graphics/Canvas;->isHighContrastTextEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method


# virtual methods
.method public whitelist computeDrawingBoundingBox()Landroid/graphics/RectF;
    .registers 30

    .line 1252
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1253
    .local v1, "left":F
    const/4 v2, 0x0

    .line 1254
    .local v2, "right":F
    const/4 v3, 0x0

    .line 1255
    .local v3, "top":F
    const/4 v4, 0x0

    .line 1256
    .local v4, "bottom":F
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v15

    .line 1257
    .local v15, "tl":Landroid/text/TextLine;
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    move-object v14, v5

    .line 1258
    .local v14, "rectF":Landroid/graphics/RectF;
    const/4 v5, 0x0

    move v13, v5

    .local v13, "line":I
    :goto_12
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getLineCount()I

    move-result v5

    if-ge v13, v5, :cond_109

    .line 1259
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getLineStart(I)I

    move-result v12

    .line 1260
    .local v12, "start":I
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getLineVisibleEnd(I)I

    move-result v11

    .line 1262
    .local v11, "end":I
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v17

    .line 1263
    .local v17, "hasTabs":Z
    const/4 v5, 0x0

    .line 1264
    .local v5, "tabStops":Landroid/text/Layout$TabStops;
    if-eqz v17, :cond_47

    iget-object v6, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    instance-of v6, v6, Landroid/text/Spanned;

    if-eqz v6, :cond_47

    .line 1267
    iget-object v6, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v6, Landroid/text/Spanned;

    const-class v7, Landroid/text/style/TabStopSpan;

    invoke-static {v6, v12, v11, v7}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/text/style/TabStopSpan;

    .line 1269
    .local v6, "tabs":[Landroid/text/style/TabStopSpan;
    array-length v7, v6

    if-lez v7, :cond_47

    .line 1270
    new-instance v7, Landroid/text/Layout$TabStops;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v7, v8, v6}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v5, v7

    move-object/from16 v18, v5

    goto :goto_49

    .line 1273
    .end local v6    # "tabs":[Landroid/text/style/TabStopSpan;
    :cond_47
    move-object/from16 v18, v5

    .end local v5    # "tabStops":Landroid/text/Layout$TabStops;
    .local v18, "tabStops":Landroid/text/Layout$TabStops;
    :goto_49
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v19

    .line 1275
    .local v19, "directions":Landroid/text/Layout$Directions;
    if-nez v19, :cond_57

    .line 1276
    move v9, v2

    move v10, v3

    move v11, v4

    move v4, v13

    move-object v3, v14

    move-object v2, v15

    goto/16 :goto_100

    .line 1278
    :cond_57
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v20

    .line 1280
    .local v20, "dir":I
    iget-object v10, v0, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 1281
    .local v10, "paint":Landroid/text/TextPaint;
    iget-object v5, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v10, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 1282
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getStartHyphenEdit(I)I

    move-result v5

    invoke-virtual {v10, v5}, Landroid/text/TextPaint;->setStartHyphenEdit(I)V

    .line 1283
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getEndHyphenEdit(I)I

    move-result v5

    invoke-virtual {v10, v5}, Landroid/text/TextPaint;->setEndHyphenEdit(I)V

    .line 1284
    iget-object v7, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 1285
    invoke-virtual {v0, v13}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v16

    invoke-virtual {v0, v13}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v5

    invoke-virtual {v0, v13}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v6

    add-int v21, v5, v6

    .line 1286
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v22

    .line 1284
    move-object v5, v15

    move-object v6, v10

    move v8, v12

    move v9, v11

    move-object/from16 v23, v10

    .end local v10    # "paint":Landroid/text/TextPaint;
    .local v23, "paint":Landroid/text/TextPaint;
    move/from16 v10, v20

    move/from16 v24, v11

    .end local v11    # "end":I
    .local v24, "end":I
    move-object/from16 v11, v19

    move/from16 v25, v12

    .end local v12    # "start":I
    .local v25, "start":I
    move/from16 v12, v17

    move/from16 v26, v4

    move v4, v13

    .end local v13    # "line":I
    .local v4, "line":I
    .local v26, "bottom":F
    move-object/from16 v13, v18

    move/from16 v27, v3

    move-object v3, v14

    .end local v14    # "rectF":Landroid/graphics/RectF;
    .local v3, "rectF":Landroid/graphics/RectF;
    .local v27, "top":F
    move/from16 v14, v16

    move/from16 v28, v2

    move-object v2, v15

    .end local v15    # "tl":Landroid/text/TextLine;
    .local v2, "tl":Landroid/text/TextLine;
    .local v28, "right":F
    move/from16 v15, v21

    move/from16 v16, v22

    invoke-virtual/range {v5 .. v16}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 1287
    invoke-direct {v0, v4}, Landroid/text/Layout;->isJustificationRequired(I)Z

    move-result v5

    if-eqz v5, :cond_b7

    .line 1288
    iget v5, v0, Landroid/text/Layout;->mJustificationMode:I

    invoke-direct {v0, v4}, Landroid/text/Layout;->getJustifyWidth(I)F

    move-result v6

    invoke-virtual {v2, v5, v6}, Landroid/text/TextLine;->justify(IF)V

    .line 1290
    :cond_b7
    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v3, v5, v6}, Landroid/text/TextLine;->metrics(Landroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;ZLandroid/text/TextLine$LineInfo;)F

    .line 1292
    iget v5, v3, Landroid/graphics/RectF;->left:F

    .line 1293
    .local v5, "lineLeft":F
    iget v6, v3, Landroid/graphics/RectF;->right:F

    .line 1294
    .local v6, "lineRight":F
    iget v7, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v4}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v7, v8

    .line 1295
    .local v7, "lineTop":F
    iget v8, v3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v4}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v8, v9

    .line 1296
    .local v8, "lineBottom":F
    invoke-virtual {v0, v4}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_e3

    .line 1297
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getWidth()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v5, v9

    .line 1298
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getWidth()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v6, v9

    .line 1301
    :cond_e3
    if-nez v4, :cond_ea

    .line 1302
    move v1, v5

    .line 1303
    move v9, v6

    .line 1304
    .end local v28    # "right":F
    .local v9, "right":F
    move v10, v7

    .line 1305
    .end local v27    # "top":F
    .local v10, "top":F
    move v11, v8

    .end local v26    # "bottom":F
    .local v11, "bottom":F
    goto :goto_100

    .line 1307
    .end local v9    # "right":F
    .end local v10    # "top":F
    .end local v11    # "bottom":F
    .restart local v26    # "bottom":F
    .restart local v27    # "top":F
    .restart local v28    # "right":F
    :cond_ea
    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1308
    move/from16 v9, v28

    .end local v28    # "right":F
    .restart local v9    # "right":F
    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1309
    move/from16 v10, v27

    .end local v27    # "top":F
    .restart local v10    # "top":F
    invoke-static {v10, v7}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 1310
    move/from16 v11, v26

    .end local v26    # "bottom":F
    .restart local v11    # "bottom":F
    invoke-static {v11, v8}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 1258
    .end local v5    # "lineLeft":F
    .end local v6    # "lineRight":F
    .end local v7    # "lineTop":F
    .end local v8    # "lineBottom":F
    .end local v17    # "hasTabs":Z
    .end local v18    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v19    # "directions":Landroid/text/Layout$Directions;
    .end local v20    # "dir":I
    .end local v23    # "paint":Landroid/text/TextPaint;
    .end local v24    # "end":I
    .end local v25    # "start":I
    :goto_100
    add-int/lit8 v13, v4, 0x1

    move-object v15, v2

    move-object v14, v3

    move v2, v9

    move v3, v10

    move v4, v11

    .end local v4    # "line":I
    .restart local v13    # "line":I
    goto/16 :goto_12

    .end local v9    # "right":F
    .end local v10    # "top":F
    .end local v11    # "bottom":F
    .local v2, "right":F
    .local v3, "top":F
    .local v4, "bottom":F
    .restart local v14    # "rectF":Landroid/graphics/RectF;
    .restart local v15    # "tl":Landroid/text/TextLine;
    :cond_109
    move v9, v2

    move v10, v3

    move v11, v4

    move-object v2, v15

    .line 1313
    .end local v3    # "top":F
    .end local v4    # "bottom":F
    .end local v13    # "line":I
    .end local v15    # "tl":Landroid/text/TextLine;
    .local v2, "tl":Landroid/text/TextLine;
    .restart local v9    # "right":F
    .restart local v10    # "top":F
    .restart local v11    # "bottom":F
    invoke-static {v2}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 1314
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v1, v10, v9, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v4
.end method

.method public whitelist draw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 446
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/graphics/Path;

    move-object v1, v0

    check-cast v1, Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v0, v1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V

    .line 447
    return-void
.end method

.method public whitelist draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V
    .registers 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "selectionHighlight"    # Landroid/graphics/Path;
    .param p3, "selectionHighlightPaint"    # Landroid/graphics/Paint;
    .param p4, "cursorOffsetVertical"    # I

    .line 464
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-virtual/range {v0 .. v6}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;I)V

    .line 465
    return-void
.end method

.method public whitelist draw(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;I)V
    .registers 24
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p4, "selectionPath"    # Landroid/graphics/Path;
    .param p5, "selectionPaint"    # Landroid/graphics/Paint;
    .param p6, "cursorOffsetVertical"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "Landroid/graphics/Path;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;",
            "Landroid/graphics/Path;",
            "Landroid/graphics/Paint;",
            "I)V"
        }
    .end annotation

    .line 496
    .local p2, "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .local p3, "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const/4 v0, 0x0

    .line 497
    .local v0, "leftShift":F
    iget-boolean v1, v9, Landroid/text/Layout;->mUseBoundsForWidth:Z

    const/4 v11, 0x0

    if-eqz v1, :cond_20

    iget-boolean v1, v9, Landroid/text/Layout;->mShiftDrawingOffsetForStartOverhang:Z

    if-eqz v1, :cond_20

    .line 498
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->computeDrawingBoundingBox()Landroid/graphics/RectF;

    move-result-object v1

    .line 499
    .local v1, "drawingRect":Landroid/graphics/RectF;
    iget v2, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v2, v2, v11

    if-gez v2, :cond_20

    .line 500
    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v0, v2

    .line 501
    invoke-virtual {v10, v0, v11}, Landroid/graphics/Canvas;->translate(FF)V

    move v12, v0

    goto :goto_21

    .line 504
    .end local v1    # "drawingRect":Landroid/graphics/RectF;
    :cond_20
    move v12, v0

    .end local v0    # "leftShift":F
    .local v12, "leftShift":F
    :goto_21
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineRangeForDraw(Landroid/graphics/Canvas;)J

    move-result-wide v13

    .line 505
    .local v13, "lineRange":J
    invoke-static {v13, v14}, Landroid/text/TextUtils;->unpackRangeStartFromLong(J)I

    move-result v15

    .line 506
    .local v15, "firstLine":I
    invoke-static {v13, v14}, Landroid/text/TextUtils;->unpackRangeEndFromLong(J)I

    move-result v8

    .line 507
    .local v8, "lastLine":I
    if-gez v8, :cond_30

    return-void

    .line 509
    :cond_30
    invoke-static/range {p1 .. p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 510
    invoke-virtual {v9, v10, v15, v8}, Landroid/text/Layout;->drawBackground(Landroid/graphics/Canvas;II)V

    move/from16 v16, v8

    goto :goto_50

    .line 512
    :cond_3c
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move v7, v15

    move/from16 v16, v8

    .end local v8    # "lastLine":I
    .local v16, "lastLine":I
    invoke-virtual/range {v0 .. v8}, Landroid/text/Layout;->drawWithoutText(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;III)V

    .line 516
    :goto_50
    move/from16 v8, v16

    .end local v16    # "lastLine":I
    .restart local v8    # "lastLine":I
    invoke-virtual {v9, v10, v15, v8}, Landroid/text/Layout;->drawText(Landroid/graphics/Canvas;II)V

    .line 521
    invoke-static/range {p1 .. p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 522
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move v7, v15

    move/from16 v16, v8

    .end local v8    # "lastLine":I
    .restart local v16    # "lastLine":I
    invoke-virtual/range {v0 .. v8}, Landroid/text/Layout;->drawHighlights(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;III)V

    goto :goto_72

    .line 521
    .end local v16    # "lastLine":I
    .restart local v8    # "lastLine":I
    :cond_70
    move/from16 v16, v8

    .line 526
    .end local v8    # "lastLine":I
    .restart local v16    # "lastLine":I
    :goto_72
    cmpl-float v0, v12, v11

    if-eqz v0, :cond_7a

    .line 529
    neg-float v0, v12

    invoke-virtual {v10, v0, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 531
    :cond_7a
    return-void
.end method

.method public whitelist drawBackground(Landroid/graphics/Canvas;)V
    .registers 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 578
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineRangeForDraw(Landroid/graphics/Canvas;)J

    move-result-wide v0

    .line 579
    .local v0, "lineRange":J
    invoke-static {v0, v1}, Landroid/text/TextUtils;->unpackRangeStartFromLong(J)I

    move-result v2

    .line 580
    .local v2, "firstLine":I
    invoke-static {v0, v1}, Landroid/text/TextUtils;->unpackRangeEndFromLong(J)I

    move-result v3

    .line 581
    .local v3, "lastLine":I
    if-gez v3, :cond_f

    return-void

    .line 582
    :cond_f
    invoke-virtual {p0, p1, v2, v3}, Landroid/text/Layout;->drawBackground(Landroid/graphics/Canvas;II)V

    .line 583
    return-void
.end method

.method public greylist-max-r drawBackground(Landroid/graphics/Canvas;II)V
    .registers 34
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "firstLine"    # I
    .param p3, "lastLine"    # I

    .line 947
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct/range {p0 .. p3}, Landroid/text/Layout;->drawHighContrastBackground(Landroid/graphics/Canvas;II)V

    .line 953
    iget-boolean v2, v0, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v2, :cond_10e

    .line 954
    iget-object v2, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    if-nez v2, :cond_18

    .line 955
    new-instance v2, Landroid/text/SpanSet;

    const-class v3, Landroid/text/style/LineBackgroundSpan;

    invoke-direct {v2, v3}, Landroid/text/SpanSet;-><init>(Ljava/lang/Class;)V

    iput-object v2, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    .line 958
    :cond_18
    iget-object v2, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spanned;

    .line 959
    .local v2, "buffer":Landroid/text/Spanned;
    invoke-interface {v2}, Landroid/text/Spanned;->length()I

    move-result v15

    .line 960
    .local v15, "textLength":I
    iget-object v3, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4, v15}, Landroid/text/SpanSet;->init(Landroid/text/Spanned;II)V

    .line 962
    iget-object v3, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    iget v3, v3, Landroid/text/SpanSet;->numberOfSpans:I

    if-lez v3, :cond_109

    .line 963
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineTop(I)I

    move-result v3

    .line 964
    .local v3, "previousLineBottom":I
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 965
    .local v4, "previousLineEnd":I
    sget-object v5, Landroid/text/Layout;->NO_PARA_SPANS:[Landroid/text/style/ParagraphStyle;

    .line 966
    .local v5, "spans":[Landroid/text/style/ParagraphStyle;
    const/4 v6, 0x0

    .line 967
    .local v6, "spansLength":I
    iget-object v14, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    .line 968
    .local v14, "paint":Landroid/text/TextPaint;
    const/4 v7, 0x0

    .line 969
    .local v7, "spanEnd":I
    iget v13, v0, Landroid/text/Layout;->mWidth:I

    .line 970
    .local v13, "width":I
    move/from16 v8, p2

    move v12, v8

    .local v12, "i":I
    :goto_3f
    move/from16 v11, p3

    if-gt v12, v11, :cond_103

    .line 971
    move v10, v4

    .line 972
    .local v10, "start":I
    add-int/lit8 v8, v12, 0x1

    invoke-virtual {v0, v8}, Landroid/text/Layout;->getLineStart(I)I

    move-result v9

    .line 973
    .local v9, "end":I
    move/from16 v16, v9

    .line 975
    .end local v4    # "previousLineEnd":I
    .local v16, "previousLineEnd":I
    move v8, v3

    .line 976
    .local v8, "ltop":I
    add-int/lit8 v4, v12, 0x1

    invoke-virtual {v0, v4}, Landroid/text/Layout;->getLineTop(I)I

    move-result v17

    .line 977
    .local v17, "lbottom":I
    move/from16 v18, v17

    .line 978
    .end local v3    # "previousLineBottom":I
    .local v18, "previousLineBottom":I
    invoke-virtual {v0, v12}, Landroid/text/Layout;->getLineDescent(I)I

    move-result v3

    sub-int v19, v17, v3

    .line 980
    .local v19, "lbaseline":I
    if-lt v9, v7, :cond_a1

    .line 983
    iget-object v3, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    invoke-virtual {v3, v10, v15}, Landroid/text/SpanSet;->getNextTransition(II)I

    move-result v3

    .line 985
    .end local v7    # "spanEnd":I
    .local v3, "spanEnd":I
    const/4 v4, 0x0

    .line 987
    .end local v6    # "spansLength":I
    .local v4, "spansLength":I
    if-ne v10, v9, :cond_6f

    if-nez v10, :cond_69

    goto :goto_6f

    :cond_69
    move/from16 v21, v3

    move v7, v4

    move-object/from16 v20, v5

    goto :goto_a6

    .line 990
    :cond_6f
    :goto_6f
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_70
    iget-object v7, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    iget v7, v7, Landroid/text/SpanSet;->numberOfSpans:I

    if-ge v6, v7, :cond_9b

    .line 993
    iget-object v7, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    iget-object v7, v7, Landroid/text/SpanSet;->spanStarts:[I

    aget v7, v7, v6

    if-ge v7, v9, :cond_98

    iget-object v7, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    iget-object v7, v7, Landroid/text/SpanSet;->spanEnds:[I

    aget v7, v7, v6

    if-gt v7, v10, :cond_87

    .line 994
    goto :goto_98

    .line 995
    :cond_87
    iget-object v7, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    iget-object v7, v7, Landroid/text/SpanSet;->spans:[Ljava/lang/Object;

    check-cast v7, [Landroid/text/style/LineBackgroundSpan;

    aget-object v7, v7, v6

    invoke-static {v5, v4, v7}, Lcom/android/internal/util/GrowingArrayUtils;->append([Ljava/lang/Object;ILjava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    move-object v5, v7

    check-cast v5, [Landroid/text/style/ParagraphStyle;

    .line 997
    add-int/lit8 v4, v4, 0x1

    .line 990
    :cond_98
    :goto_98
    add-int/lit8 v6, v6, 0x1

    goto :goto_70

    :cond_9b
    move/from16 v21, v3

    move v7, v4

    move-object/from16 v20, v5

    goto :goto_a6

    .line 980
    .end local v3    # "spanEnd":I
    .end local v4    # "spansLength":I
    .local v6, "spansLength":I
    .restart local v7    # "spanEnd":I
    :cond_a1
    move-object/from16 v20, v5

    move/from16 v21, v7

    move v7, v6

    .line 1002
    .end local v5    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v6    # "spansLength":I
    .local v7, "spansLength":I
    .local v20, "spans":[Landroid/text/style/ParagraphStyle;
    .local v21, "spanEnd":I
    :goto_a6
    const/4 v3, 0x0

    move v6, v3

    .local v6, "n":I
    :goto_a8
    if-ge v6, v7, :cond_e7

    .line 1003
    aget-object v3, v20, v6

    move-object/from16 v22, v3

    check-cast v22, Landroid/text/style/LineBackgroundSpan;

    .line 1004
    .local v22, "lineBackgroundSpan":Landroid/text/style/LineBackgroundSpan;
    const/16 v23, 0x0

    move-object/from16 v3, v22

    move-object/from16 v4, p1

    move-object v5, v14

    move/from16 v24, v6

    .end local v6    # "n":I
    .local v24, "n":I
    move/from16 v6, v23

    move/from16 v23, v7

    .end local v7    # "spansLength":I
    .local v23, "spansLength":I
    move v7, v13

    move/from16 v25, v9

    .end local v9    # "end":I
    .local v25, "end":I
    move/from16 v9, v19

    move/from16 v26, v10

    .end local v10    # "start":I
    .local v26, "start":I
    move/from16 v10, v17

    move-object v11, v2

    move/from16 v27, v12

    .end local v12    # "i":I
    .local v27, "i":I
    move/from16 v12, v26

    move/from16 v28, v13

    .end local v13    # "width":I
    .local v28, "width":I
    move/from16 v13, v25

    move-object/from16 v29, v14

    .end local v14    # "paint":Landroid/text/TextPaint;
    .local v29, "paint":Landroid/text/TextPaint;
    move/from16 v14, v27

    invoke-interface/range {v3 .. v14}, Landroid/text/style/LineBackgroundSpan;->drawBackground(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V

    .line 1002
    .end local v22    # "lineBackgroundSpan":Landroid/text/style/LineBackgroundSpan;
    add-int/lit8 v6, v24, 0x1

    move/from16 v11, p3

    move/from16 v7, v23

    move/from16 v9, v25

    move/from16 v10, v26

    move/from16 v12, v27

    move/from16 v13, v28

    move-object/from16 v14, v29

    .end local v24    # "n":I
    .restart local v6    # "n":I
    goto :goto_a8

    .end local v23    # "spansLength":I
    .end local v25    # "end":I
    .end local v26    # "start":I
    .end local v27    # "i":I
    .end local v28    # "width":I
    .end local v29    # "paint":Landroid/text/TextPaint;
    .restart local v7    # "spansLength":I
    .restart local v9    # "end":I
    .restart local v10    # "start":I
    .restart local v12    # "i":I
    .restart local v13    # "width":I
    .restart local v14    # "paint":Landroid/text/TextPaint;
    :cond_e7
    move/from16 v24, v6

    move/from16 v23, v7

    move/from16 v25, v9

    move/from16 v26, v10

    move/from16 v27, v12

    move/from16 v28, v13

    move-object/from16 v29, v14

    .line 970
    .end local v6    # "n":I
    .end local v7    # "spansLength":I
    .end local v8    # "ltop":I
    .end local v9    # "end":I
    .end local v10    # "start":I
    .end local v12    # "i":I
    .end local v13    # "width":I
    .end local v14    # "paint":Landroid/text/TextPaint;
    .end local v17    # "lbottom":I
    .end local v19    # "lbaseline":I
    .restart local v23    # "spansLength":I
    .restart local v27    # "i":I
    .restart local v28    # "width":I
    .restart local v29    # "paint":Landroid/text/TextPaint;
    add-int/lit8 v12, v27, 0x1

    move/from16 v4, v16

    move/from16 v3, v18

    move-object/from16 v5, v20

    move/from16 v7, v21

    move/from16 v6, v23

    .end local v27    # "i":I
    .restart local v12    # "i":I
    goto/16 :goto_3f

    .end local v16    # "previousLineEnd":I
    .end local v18    # "previousLineBottom":I
    .end local v20    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v21    # "spanEnd":I
    .end local v23    # "spansLength":I
    .end local v28    # "width":I
    .end local v29    # "paint":Landroid/text/TextPaint;
    .local v3, "previousLineBottom":I
    .local v4, "previousLineEnd":I
    .restart local v5    # "spans":[Landroid/text/style/ParagraphStyle;
    .local v6, "spansLength":I
    .local v7, "spanEnd":I
    .restart local v13    # "width":I
    .restart local v14    # "paint":Landroid/text/TextPaint;
    :cond_103
    move/from16 v27, v12

    move/from16 v28, v13

    move-object/from16 v29, v14

    .line 1010
    .end local v3    # "previousLineBottom":I
    .end local v4    # "previousLineEnd":I
    .end local v5    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v6    # "spansLength":I
    .end local v7    # "spanEnd":I
    .end local v12    # "i":I
    .end local v13    # "width":I
    .end local v14    # "paint":Landroid/text/TextPaint;
    :cond_109
    iget-object v3, v0, Landroid/text/Layout;->mLineBackgroundSpans:Landroid/text/SpanSet;

    invoke-virtual {v3}, Landroid/text/SpanSet;->recycle()V

    .line 1012
    .end local v2    # "buffer":Landroid/text/Spanned;
    .end local v15    # "textLength":I
    :cond_10e
    return-void
.end method

.method public blacklist drawHighlights(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;III)V
    .registers 15
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p4, "selectionPath"    # Landroid/graphics/Path;
    .param p5, "selectionPaint"    # Landroid/graphics/Paint;
    .param p6, "cursorOffsetVertical"    # I
    .param p7, "firstLine"    # I
    .param p8, "lastLine"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "Landroid/graphics/Path;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;",
            "Landroid/graphics/Path;",
            "Landroid/graphics/Paint;",
            "III)V"
        }
    .end annotation

    .line 614
    .local p2, "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .local p3, "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    if-nez p2, :cond_5

    if-nez p3, :cond_5

    .line 615
    return-void

    .line 617
    :cond_5
    const/4 v0, 0x0

    if-eqz p6, :cond_c

    int-to-float v1, p6

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 619
    :cond_c
    :try_start_c
    invoke-direct {p0, p1}, Landroid/text/Layout;->determineHighContrastHighlightBlendMode(Landroid/graphics/Canvas;)Landroid/graphics/BlendMode;

    move-result-object v1

    .line 620
    .local v1, "blendMode":Landroid/graphics/BlendMode;
    if-eqz p2, :cond_57

    .line 621
    if-eqz p3, :cond_4e

    .line 625
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v2, v3, :cond_46

    .line 630
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1f
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_57

    .line 631
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Path;

    .line 632
    .local v3, "highlight":Landroid/graphics/Path;
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Paint;

    .line 633
    .local v4, "highlightPaint":Landroid/graphics/Paint;
    invoke-static {p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v5

    if-eqz v5, :cond_3e

    .line 634
    iget-object v5, p0, Landroid/text/Layout;->mWorkPlainPaint:Landroid/graphics/Paint;

    invoke-static {v4, v1, v5}, Landroid/text/Layout;->setToHighlightPaint(Landroid/graphics/Paint;Landroid/graphics/BlendMode;Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v5

    move-object v4, v5

    .line 638
    :cond_3e
    if-eqz v3, :cond_43

    .line 639
    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 630
    .end local v3    # "highlight":Landroid/graphics/Path;
    .end local v4    # "highlightPaint":Landroid/graphics/Paint;
    :cond_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 626
    .end local v2    # "i":I
    :cond_46
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "The highlight path size is different from the size of highlight paints"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/text/Layout;
    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .end local p2    # "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .end local p3    # "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    .end local p4    # "selectionPath":Landroid/graphics/Path;
    .end local p5    # "selectionPaint":Landroid/graphics/Paint;
    .end local p6    # "cursorOffsetVertical":I
    .end local p7    # "firstLine":I
    .end local p8    # "lastLine":I
    throw v2

    .line 622
    .restart local p0    # "this":Landroid/text/Layout;
    .restart local p1    # "canvas":Landroid/graphics/Canvas;
    .restart local p2    # "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .restart local p3    # "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    .restart local p4    # "selectionPath":Landroid/graphics/Path;
    .restart local p5    # "selectionPaint":Landroid/graphics/Paint;
    .restart local p6    # "cursorOffsetVertical":I
    .restart local p7    # "firstLine":I
    .restart local p8    # "lastLine":I
    :cond_4e
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v3, "if highlight is specified, highlightPaint must be specified."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/text/Layout;
    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .end local p2    # "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .end local p3    # "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    .end local p4    # "selectionPath":Landroid/graphics/Path;
    .end local p5    # "selectionPaint":Landroid/graphics/Paint;
    .end local p6    # "cursorOffsetVertical":I
    .end local p7    # "firstLine":I
    .end local p8    # "lastLine":I
    throw v2

    .line 644
    .restart local p0    # "this":Landroid/text/Layout;
    .restart local p1    # "canvas":Landroid/graphics/Canvas;
    .restart local p2    # "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .restart local p3    # "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    .restart local p4    # "selectionPath":Landroid/graphics/Path;
    .restart local p5    # "selectionPaint":Landroid/graphics/Paint;
    .restart local p6    # "cursorOffsetVertical":I
    .restart local p7    # "firstLine":I
    .restart local p8    # "lastLine":I
    :cond_57
    if-eqz p4, :cond_69

    .line 645
    invoke-static {p1}, Landroid/text/Layout;->shouldDrawHighlightsOnTop(Landroid/graphics/Canvas;)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 646
    iget-object v2, p0, Landroid/text/Layout;->mWorkPlainPaint:Landroid/graphics/Paint;

    invoke-static {p5, v1, v2}, Landroid/text/Layout;->setToHighlightPaint(Landroid/graphics/Paint;Landroid/graphics/BlendMode;Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v2

    move-object p5, v2

    .line 649
    :cond_66
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    :try_end_69
    .catchall {:try_start_c .. :try_end_69} :catchall_71

    .line 652
    .end local v1    # "blendMode":Landroid/graphics/BlendMode;
    :cond_69
    if-eqz p6, :cond_70

    neg-int v1, p6

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 654
    :cond_70
    return-void

    .line 652
    :catchall_71
    move-exception v1

    if-eqz p6, :cond_79

    neg-int v2, p6

    int-to-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 653
    :cond_79
    throw v1
.end method

.method public whitelist drawText(Landroid/graphics/Canvas;)V
    .registers 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 558
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineRangeForDraw(Landroid/graphics/Canvas;)J

    move-result-wide v0

    .line 559
    .local v0, "lineRange":J
    invoke-static {v0, v1}, Landroid/text/TextUtils;->unpackRangeStartFromLong(J)I

    move-result v2

    .line 560
    .local v2, "firstLine":I
    invoke-static {v0, v1}, Landroid/text/TextUtils;->unpackRangeEndFromLong(J)I

    move-result v3

    .line 561
    .local v3, "lastLine":I
    if-gez v3, :cond_f

    return-void

    .line 562
    :cond_f
    invoke-virtual {p0, p1, v2, v3}, Landroid/text/Layout;->drawText(Landroid/graphics/Canvas;II)V

    .line 563
    return-void
.end method

.method public greylist-max-r drawText(Landroid/graphics/Canvas;II)V
    .registers 49
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "firstLine"    # I
    .param p3, "lastLine"    # I

    .line 773
    move-object/from16 v15, p0

    move/from16 v14, p2

    invoke-virtual {v15, v14}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    .line 774
    .local v0, "previousLineBottom":I
    invoke-virtual {v15, v14}, Landroid/text/Layout;->getLineStart(I)I

    move-result v1

    .line 775
    .local v1, "previousLineEnd":I
    sget-object v2, Landroid/text/Layout;->NO_PARA_SPANS:[Landroid/text/style/ParagraphStyle;

    .line 776
    .local v2, "spans":[Landroid/text/style/ParagraphStyle;
    const/4 v3, 0x0

    .line 777
    .local v3, "spanEnd":I
    iget-object v13, v15, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 778
    .local v13, "paint":Landroid/text/TextPaint;
    iget-object v4, v15, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v13, v4}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 779
    iget-object v12, v15, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 781
    .local v12, "buf":Ljava/lang/CharSequence;
    iget-object v4, v15, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 782
    .local v4, "paraAlign":Landroid/text/Layout$Alignment;
    const/4 v5, 0x0

    .line 783
    .local v5, "tabStops":Landroid/text/Layout$TabStops;
    const/4 v6, 0x0

    .line 785
    .local v6, "tabStopsIsInitialized":Z
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v11

    .line 789
    .local v11, "tl":Landroid/text/TextLine;
    move/from16 v7, p2

    move-object v10, v5

    move v9, v7

    .end local v5    # "tabStops":Landroid/text/Layout$TabStops;
    .local v9, "lineNum":I
    .local v10, "tabStops":Landroid/text/Layout$TabStops;
    :goto_24
    move/from16 v8, p3

    if-gt v9, v8, :cond_390

    .line 790
    move v7, v1

    .line 791
    .local v7, "start":I
    add-int/lit8 v5, v9, 0x1

    invoke-virtual {v15, v5}, Landroid/text/Layout;->getLineStart(I)I

    move-result v1

    .line 792
    invoke-direct {v15, v9}, Landroid/text/Layout;->isJustificationRequired(I)Z

    move-result v20

    .line 793
    .local v20, "justify":Z
    const/4 v5, 0x1

    invoke-direct {v15, v9, v7, v1, v5}, Landroid/text/Layout;->getLineVisibleEnd(IIIZ)I

    move-result v21

    .line 795
    .local v21, "end":I
    invoke-virtual {v15, v9}, Landroid/text/Layout;->getStartHyphenEdit(I)I

    move-result v5

    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->setStartHyphenEdit(I)V

    .line 796
    invoke-virtual {v15, v9}, Landroid/text/Layout;->getEndHyphenEdit(I)I

    move-result v5

    invoke-virtual {v13, v5}, Landroid/text/TextPaint;->setEndHyphenEdit(I)V

    .line 798
    move-object/from16 v17, v11

    const/4 v11, 0x1

    .end local v11    # "tl":Landroid/text/TextLine;
    .local v17, "tl":Landroid/text/TextLine;
    move v5, v0

    .line 799
    .local v5, "ltop":I
    add-int/lit8 v11, v9, 0x1

    invoke-virtual {v15, v11}, Landroid/text/Layout;->getLineTop(I)I

    move-result v22

    .line 800
    .local v22, "lbottom":I
    move/from16 v23, v22

    .line 801
    .end local v0    # "previousLineBottom":I
    .local v23, "previousLineBottom":I
    invoke-virtual {v15, v9}, Landroid/text/Layout;->getLineDescent(I)I

    move-result v0

    sub-int v11, v22, v0

    .line 803
    .local v11, "lbaseline":I
    invoke-virtual {v15, v9}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 804
    .local v0, "dir":I
    const/16 v18, 0x0

    .line 805
    .local v18, "left":I
    move/from16 v19, v1

    .end local v1    # "previousLineEnd":I
    .local v19, "previousLineEnd":I
    iget v1, v15, Landroid/text/Layout;->mWidth:I

    .line 807
    .local v1, "right":I
    move/from16 v24, v1

    .end local v1    # "right":I
    .local v24, "right":I
    iget-boolean v1, v15, Landroid/text/Layout;->mSpannedText:Z

    move/from16 v25, v5

    .end local v5    # "ltop":I
    .local v25, "ltop":I
    if-eqz v1, :cond_228

    .line 808
    move-object v1, v12

    check-cast v1, Landroid/text/Spanned;

    .line 809
    .local v1, "sp":Landroid/text/Spanned;
    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v5

    .line 810
    .local v5, "textLength":I
    if-eqz v7, :cond_84

    move-object/from16 v27, v2

    .end local v2    # "spans":[Landroid/text/style/ParagraphStyle;
    .local v27, "spans":[Landroid/text/style/ParagraphStyle;
    add-int/lit8 v2, v7, -0x1

    invoke-interface {v12, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    move-object/from16 v28, v4

    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .local v28, "paraAlign":Landroid/text/Layout$Alignment;
    const/16 v4, 0xa

    if-ne v2, v4, :cond_82

    goto :goto_88

    :cond_82
    const/4 v2, 0x0

    goto :goto_89

    .end local v27    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v2    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    :cond_84
    move-object/from16 v27, v2

    move-object/from16 v28, v4

    .end local v2    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v27    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    :goto_88
    const/4 v2, 0x1

    :goto_89
    move/from16 v29, v2

    .line 822
    .local v29, "isFirstParaLine":Z
    if-lt v7, v3, :cond_cd

    if-eq v9, v14, :cond_95

    if-eqz v29, :cond_92

    goto :goto_95

    :cond_92
    const/16 v16, 0x1

    goto :goto_cf

    .line 823
    :cond_95
    :goto_95
    const-class v2, Landroid/text/style/ParagraphStyle;

    invoke-interface {v1, v7, v5, v2}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v3

    .line 825
    const-class v2, Landroid/text/style/ParagraphStyle;

    invoke-static {v1, v7, v3, v2}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/ParagraphStyle;

    .line 827
    .end local v27    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v2    # "spans":[Landroid/text/style/ParagraphStyle;
    iget-object v4, v15, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 828
    .end local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    move/from16 v30, v3

    .end local v3    # "spanEnd":I
    .local v30, "spanEnd":I
    array-length v3, v2

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    .local v3, "n":I
    :goto_ac
    if-ltz v3, :cond_c4

    .line 829
    move-object/from16 v27, v4

    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .local v27, "paraAlign":Landroid/text/Layout$Alignment;
    aget-object v4, v2, v3

    instance-of v4, v4, Landroid/text/style/AlignmentSpan;

    if-eqz v4, :cond_bf

    .line 830
    aget-object v4, v2, v3

    check-cast v4, Landroid/text/style/AlignmentSpan;

    invoke-interface {v4}, Landroid/text/style/AlignmentSpan;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object v4

    .line 831
    .end local v27    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    goto :goto_c6

    .line 828
    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v27    # "paraAlign":Landroid/text/Layout$Alignment;
    :cond_bf
    add-int/lit8 v3, v3, -0x1

    move-object/from16 v4, v27

    goto :goto_ac

    .end local v27    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    :cond_c4
    move-object/from16 v27, v4

    .line 835
    .end local v3    # "n":I
    :goto_c6
    const/4 v3, 0x0

    move-object v6, v2

    move/from16 v27, v3

    move-object/from16 v28, v4

    .end local v6    # "tabStopsIsInitialized":Z
    .local v3, "tabStopsIsInitialized":Z
    goto :goto_d7

    .line 822
    .end local v2    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .end local v30    # "spanEnd":I
    .local v3, "spanEnd":I
    .restart local v6    # "tabStopsIsInitialized":Z
    .local v27, "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    :cond_cd
    const/16 v16, 0x1

    .line 840
    :goto_cf
    move/from16 v30, v3

    move-object/from16 v44, v27

    move/from16 v27, v6

    move-object/from16 v6, v44

    .end local v3    # "spanEnd":I
    .local v6, "spans":[Landroid/text/style/ParagraphStyle;
    .local v27, "tabStopsIsInitialized":Z
    .restart local v30    # "spanEnd":I
    :goto_d7
    array-length v4, v6

    .line 841
    .local v4, "length":I
    move/from16 v2, v29

    .line 842
    .local v2, "useFirstLineMargin":Z
    const/4 v3, 0x0

    .local v3, "n":I
    :goto_db
    if-ge v3, v4, :cond_10f

    .line 843
    move/from16 v31, v2

    .end local v2    # "useFirstLineMargin":Z
    .local v31, "useFirstLineMargin":Z
    aget-object v2, v6, v3

    instance-of v2, v2, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v2, :cond_102

    .line 844
    aget-object v2, v6, v3

    check-cast v2, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    invoke-interface {v2}, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v2

    .line 845
    .local v2, "count":I
    move/from16 v32, v5

    .end local v5    # "textLength":I
    .local v32, "textLength":I
    aget-object v5, v6, v3

    invoke-interface {v1, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v15, v5}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v5

    .line 848
    .local v5, "startLine":I
    move-object/from16 v33, v1

    .end local v1    # "sp":Landroid/text/Spanned;
    .local v33, "sp":Landroid/text/Spanned;
    add-int v1, v5, v2

    if-ge v9, v1, :cond_106

    .line 849
    const/4 v1, 0x1

    .line 850
    .end local v31    # "useFirstLineMargin":Z
    .local v1, "useFirstLineMargin":Z
    move v5, v1

    goto :goto_117

    .line 843
    .end local v2    # "count":I
    .end local v32    # "textLength":I
    .end local v33    # "sp":Landroid/text/Spanned;
    .local v1, "sp":Landroid/text/Spanned;
    .local v5, "textLength":I
    .restart local v31    # "useFirstLineMargin":Z
    :cond_102
    move-object/from16 v33, v1

    move/from16 v32, v5

    .line 842
    .end local v1    # "sp":Landroid/text/Spanned;
    .end local v5    # "textLength":I
    .restart local v32    # "textLength":I
    .restart local v33    # "sp":Landroid/text/Spanned;
    :cond_106
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v31

    move/from16 v5, v32

    move-object/from16 v1, v33

    goto :goto_db

    .end local v31    # "useFirstLineMargin":Z
    .end local v32    # "textLength":I
    .end local v33    # "sp":Landroid/text/Spanned;
    .restart local v1    # "sp":Landroid/text/Spanned;
    .local v2, "useFirstLineMargin":Z
    .restart local v5    # "textLength":I
    :cond_10f
    move-object/from16 v33, v1

    move/from16 v31, v2

    move/from16 v32, v5

    .end local v1    # "sp":Landroid/text/Spanned;
    .end local v2    # "useFirstLineMargin":Z
    .end local v5    # "textLength":I
    .restart local v31    # "useFirstLineMargin":Z
    .restart local v32    # "textLength":I
    .restart local v33    # "sp":Landroid/text/Spanned;
    move/from16 v5, v31

    .line 854
    .end local v3    # "n":I
    .end local v31    # "useFirstLineMargin":Z
    .local v5, "useFirstLineMargin":Z
    :goto_117
    const/4 v1, 0x0

    move v3, v1

    move/from16 v31, v18

    .end local v18    # "left":I
    .restart local v3    # "n":I
    .local v31, "left":I
    :goto_11b
    if-ge v3, v4, :cond_1fe

    .line 855
    aget-object v1, v6, v3

    instance-of v1, v1, Landroid/text/style/LeadingMarginSpan;

    if-eqz v1, :cond_1b4

    .line 856
    aget-object v1, v6, v3

    move-object v2, v1

    check-cast v2, Landroid/text/style/LeadingMarginSpan;

    .line 857
    .local v2, "margin":Landroid/text/style/LeadingMarginSpan;
    const/4 v1, -0x1

    if-ne v0, v1, :cond_16e

    .line 858
    move v1, v0

    .end local v0    # "dir":I
    .local v1, "dir":I
    move-object v0, v2

    move/from16 v34, v1

    move-object/from16 v44, v33

    move/from16 v33, v19

    move-object/from16 v19, v44

    .end local v1    # "dir":I
    .local v19, "sp":Landroid/text/Spanned;
    .local v33, "previousLineEnd":I
    .local v34, "dir":I
    move-object/from16 v1, p1

    move-object v15, v2

    .end local v2    # "margin":Landroid/text/style/LeadingMarginSpan;
    .local v15, "margin":Landroid/text/style/LeadingMarginSpan;
    move-object v2, v13

    move/from16 v35, v3

    .end local v3    # "n":I
    .local v35, "n":I
    move/from16 v3, v24

    move/from16 v36, v4

    .end local v4    # "length":I
    .local v36, "length":I
    move/from16 v4, v34

    move-object/from16 v37, v6

    .end local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .local v37, "spans":[Landroid/text/style/ParagraphStyle;
    move v6, v11

    move/from16 v38, v7

    .end local v7    # "start":I
    .local v38, "start":I
    move/from16 v7, v22

    move-object v8, v12

    move/from16 v39, v9

    .end local v9    # "lineNum":I
    .local v39, "lineNum":I
    move/from16 v9, v38

    move-object/from16 v40, v10

    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .local v40, "tabStops":Landroid/text/Layout$TabStops;
    move/from16 v10, v21

    move/from16 v42, v11

    move-object/from16 v41, v17

    .end local v11    # "lbaseline":I
    .end local v17    # "tl":Landroid/text/TextLine;
    .local v41, "tl":Landroid/text/TextLine;
    .local v42, "lbaseline":I
    move/from16 v11, v29

    move-object/from16 v43, v12

    .end local v12    # "buf":Ljava/lang/CharSequence;
    .local v43, "buf":Ljava/lang/CharSequence;
    move-object/from16 v12, p0

    move v14, v5

    move/from16 v5, v25

    move/from16 v25, v32

    .end local v32    # "textLength":I
    .local v5, "ltop":I
    .local v14, "useFirstLineMargin":Z
    .local v25, "textLength":I
    invoke-interface/range {v0 .. v12}, Landroid/text/style/LeadingMarginSpan;->drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V

    .line 861
    invoke-interface {v15, v14}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v0

    sub-int v24, v24, v0

    move-object/from16 v4, p0

    move v1, v14

    goto/16 :goto_1d5

    .line 863
    .end local v14    # "useFirstLineMargin":Z
    .end local v15    # "margin":Landroid/text/style/LeadingMarginSpan;
    .end local v34    # "dir":I
    .end local v35    # "n":I
    .end local v36    # "length":I
    .end local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v38    # "start":I
    .end local v39    # "lineNum":I
    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v41    # "tl":Landroid/text/TextLine;
    .end local v42    # "lbaseline":I
    .end local v43    # "buf":Ljava/lang/CharSequence;
    .restart local v0    # "dir":I
    .restart local v2    # "margin":Landroid/text/style/LeadingMarginSpan;
    .restart local v3    # "n":I
    .restart local v4    # "length":I
    .local v5, "useFirstLineMargin":Z
    .restart local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v7    # "start":I
    .restart local v9    # "lineNum":I
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v11    # "lbaseline":I
    .restart local v12    # "buf":Ljava/lang/CharSequence;
    .restart local v17    # "tl":Landroid/text/TextLine;
    .local v19, "previousLineEnd":I
    .local v25, "ltop":I
    .restart local v32    # "textLength":I
    .local v33, "sp":Landroid/text/Spanned;
    :cond_16e
    move/from16 v34, v0

    move-object v15, v2

    move/from16 v35, v3

    move/from16 v36, v4

    move v14, v5

    move-object/from16 v37, v6

    move/from16 v38, v7

    move/from16 v39, v9

    move-object/from16 v40, v10

    move/from16 v42, v11

    move-object/from16 v43, v12

    move-object/from16 v41, v17

    move/from16 v5, v25

    move/from16 v25, v32

    move-object/from16 v44, v33

    move/from16 v33, v19

    move-object/from16 v19, v44

    .end local v0    # "dir":I
    .end local v2    # "margin":Landroid/text/style/LeadingMarginSpan;
    .end local v3    # "n":I
    .end local v4    # "length":I
    .end local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v7    # "start":I
    .end local v9    # "lineNum":I
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v11    # "lbaseline":I
    .end local v12    # "buf":Ljava/lang/CharSequence;
    .end local v17    # "tl":Landroid/text/TextLine;
    .end local v32    # "textLength":I
    .local v5, "ltop":I
    .restart local v14    # "useFirstLineMargin":Z
    .restart local v15    # "margin":Landroid/text/style/LeadingMarginSpan;
    .local v19, "sp":Landroid/text/Spanned;
    .local v25, "textLength":I
    .local v33, "previousLineEnd":I
    .restart local v34    # "dir":I
    .restart local v35    # "n":I
    .restart local v36    # "length":I
    .restart local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v38    # "start":I
    .restart local v39    # "lineNum":I
    .restart local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v41    # "tl":Landroid/text/TextLine;
    .restart local v42    # "lbaseline":I
    .restart local v43    # "buf":Ljava/lang/CharSequence;
    move-object v6, v15

    move-object/from16 v7, p1

    move-object v8, v13

    move/from16 v9, v31

    move/from16 v10, v34

    move v11, v5

    move/from16 v12, v42

    move-object v2, v13

    .end local v13    # "paint":Landroid/text/TextPaint;
    .local v2, "paint":Landroid/text/TextPaint;
    move/from16 v13, v22

    move v1, v14

    .end local v14    # "useFirstLineMargin":Z
    .local v1, "useFirstLineMargin":Z
    move-object/from16 v14, v43

    move-object/from16 v4, p0

    move-object v0, v15

    .end local v15    # "margin":Landroid/text/style/LeadingMarginSpan;
    .local v0, "margin":Landroid/text/style/LeadingMarginSpan;
    move/from16 v15, v38

    move/from16 v16, v21

    move/from16 v17, v29

    move-object/from16 v18, p0

    invoke-interface/range {v6 .. v18}, Landroid/text/style/LeadingMarginSpan;->drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V

    .line 866
    invoke-interface {v0, v1}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v3

    add-int v31, v31, v3

    goto :goto_1d5

    .line 855
    .end local v1    # "useFirstLineMargin":Z
    .end local v2    # "paint":Landroid/text/TextPaint;
    .end local v34    # "dir":I
    .end local v35    # "n":I
    .end local v36    # "length":I
    .end local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v38    # "start":I
    .end local v39    # "lineNum":I
    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v41    # "tl":Landroid/text/TextLine;
    .end local v42    # "lbaseline":I
    .end local v43    # "buf":Ljava/lang/CharSequence;
    .local v0, "dir":I
    .restart local v3    # "n":I
    .restart local v4    # "length":I
    .local v5, "useFirstLineMargin":Z
    .restart local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v7    # "start":I
    .restart local v9    # "lineNum":I
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v11    # "lbaseline":I
    .restart local v12    # "buf":Ljava/lang/CharSequence;
    .restart local v13    # "paint":Landroid/text/TextPaint;
    .restart local v17    # "tl":Landroid/text/TextLine;
    .local v19, "previousLineEnd":I
    .local v25, "ltop":I
    .restart local v32    # "textLength":I
    .local v33, "sp":Landroid/text/Spanned;
    :cond_1b4
    move/from16 v34, v0

    move/from16 v35, v3

    move/from16 v36, v4

    move v1, v5

    move-object/from16 v37, v6

    move/from16 v38, v7

    move/from16 v39, v9

    move-object/from16 v40, v10

    move/from16 v42, v11

    move-object/from16 v43, v12

    move-object v2, v13

    move-object v4, v15

    move-object/from16 v41, v17

    move/from16 v5, v25

    move/from16 v25, v32

    move-object/from16 v44, v33

    move/from16 v33, v19

    move-object/from16 v19, v44

    .line 854
    .end local v0    # "dir":I
    .end local v3    # "n":I
    .end local v4    # "length":I
    .end local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v7    # "start":I
    .end local v9    # "lineNum":I
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v11    # "lbaseline":I
    .end local v12    # "buf":Ljava/lang/CharSequence;
    .end local v13    # "paint":Landroid/text/TextPaint;
    .end local v17    # "tl":Landroid/text/TextLine;
    .end local v32    # "textLength":I
    .restart local v1    # "useFirstLineMargin":Z
    .restart local v2    # "paint":Landroid/text/TextPaint;
    .local v5, "ltop":I
    .local v19, "sp":Landroid/text/Spanned;
    .local v25, "textLength":I
    .local v33, "previousLineEnd":I
    .restart local v34    # "dir":I
    .restart local v35    # "n":I
    .restart local v36    # "length":I
    .restart local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v38    # "start":I
    .restart local v39    # "lineNum":I
    .restart local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v41    # "tl":Landroid/text/TextLine;
    .restart local v42    # "lbaseline":I
    .restart local v43    # "buf":Ljava/lang/CharSequence;
    :goto_1d5
    add-int/lit8 v3, v35, 0x1

    move/from16 v14, p2

    move/from16 v8, p3

    move-object v13, v2

    move-object v15, v4

    move/from16 v32, v25

    move/from16 v0, v34

    move/from16 v4, v36

    move-object/from16 v6, v37

    move/from16 v7, v38

    move/from16 v9, v39

    move-object/from16 v10, v40

    move-object/from16 v17, v41

    move/from16 v11, v42

    move-object/from16 v12, v43

    const/16 v16, 0x1

    move/from16 v25, v5

    move v5, v1

    move/from16 v44, v33

    move-object/from16 v33, v19

    move/from16 v19, v44

    .end local v35    # "n":I
    .restart local v3    # "n":I
    goto/16 :goto_11b

    .end local v1    # "useFirstLineMargin":Z
    .end local v2    # "paint":Landroid/text/TextPaint;
    .end local v34    # "dir":I
    .end local v36    # "length":I
    .end local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v38    # "start":I
    .end local v39    # "lineNum":I
    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v41    # "tl":Landroid/text/TextLine;
    .end local v42    # "lbaseline":I
    .end local v43    # "buf":Ljava/lang/CharSequence;
    .restart local v0    # "dir":I
    .restart local v4    # "length":I
    .local v5, "useFirstLineMargin":Z
    .restart local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v7    # "start":I
    .restart local v9    # "lineNum":I
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v11    # "lbaseline":I
    .restart local v12    # "buf":Ljava/lang/CharSequence;
    .restart local v13    # "paint":Landroid/text/TextPaint;
    .restart local v17    # "tl":Landroid/text/TextLine;
    .local v19, "previousLineEnd":I
    .local v25, "ltop":I
    .restart local v32    # "textLength":I
    .local v33, "sp":Landroid/text/Spanned;
    :cond_1fe
    move/from16 v34, v0

    move/from16 v35, v3

    move/from16 v36, v4

    move v1, v5

    move-object/from16 v37, v6

    move/from16 v38, v7

    move/from16 v39, v9

    move-object/from16 v40, v10

    move/from16 v42, v11

    move-object/from16 v43, v12

    move-object v2, v13

    move-object v4, v15

    move-object/from16 v41, v17

    move/from16 v5, v25

    move/from16 v25, v32

    move-object/from16 v44, v33

    move/from16 v33, v19

    move-object/from16 v19, v44

    .end local v0    # "dir":I
    .end local v3    # "n":I
    .end local v4    # "length":I
    .end local v6    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v7    # "start":I
    .end local v9    # "lineNum":I
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v11    # "lbaseline":I
    .end local v12    # "buf":Ljava/lang/CharSequence;
    .end local v13    # "paint":Landroid/text/TextPaint;
    .end local v17    # "tl":Landroid/text/TextLine;
    .end local v32    # "textLength":I
    .restart local v1    # "useFirstLineMargin":Z
    .restart local v2    # "paint":Landroid/text/TextPaint;
    .local v5, "ltop":I
    .local v19, "sp":Landroid/text/Spanned;
    .local v25, "textLength":I
    .local v33, "previousLineEnd":I
    .restart local v34    # "dir":I
    .restart local v35    # "n":I
    .restart local v36    # "length":I
    .restart local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v38    # "start":I
    .restart local v39    # "lineNum":I
    .restart local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v41    # "tl":Landroid/text/TextLine;
    .restart local v42    # "lbaseline":I
    .restart local v43    # "buf":Ljava/lang/CharSequence;
    move/from16 v1, v24

    move/from16 v6, v27

    move/from16 v3, v30

    move-object/from16 v0, v37

    goto :goto_246

    .line 807
    .end local v1    # "useFirstLineMargin":Z
    .end local v5    # "ltop":I
    .end local v27    # "tabStopsIsInitialized":Z
    .end local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    .end local v29    # "isFirstParaLine":Z
    .end local v30    # "spanEnd":I
    .end local v31    # "left":I
    .end local v33    # "previousLineEnd":I
    .end local v34    # "dir":I
    .end local v35    # "n":I
    .end local v36    # "length":I
    .end local v37    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v38    # "start":I
    .end local v39    # "lineNum":I
    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v41    # "tl":Landroid/text/TextLine;
    .end local v42    # "lbaseline":I
    .end local v43    # "buf":Ljava/lang/CharSequence;
    .restart local v0    # "dir":I
    .local v2, "spans":[Landroid/text/style/ParagraphStyle;
    .local v3, "spanEnd":I
    .local v4, "paraAlign":Landroid/text/Layout$Alignment;
    .local v6, "tabStopsIsInitialized":Z
    .restart local v7    # "start":I
    .restart local v9    # "lineNum":I
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v11    # "lbaseline":I
    .restart local v12    # "buf":Ljava/lang/CharSequence;
    .restart local v13    # "paint":Landroid/text/TextPaint;
    .restart local v17    # "tl":Landroid/text/TextLine;
    .restart local v18    # "left":I
    .local v19, "previousLineEnd":I
    .local v25, "ltop":I
    :cond_228
    move/from16 v34, v0

    move-object/from16 v27, v2

    move-object/from16 v28, v4

    move/from16 v38, v7

    move/from16 v39, v9

    move-object/from16 v40, v10

    move/from16 v42, v11

    move-object/from16 v43, v12

    move-object v2, v13

    move-object v4, v15

    move-object/from16 v41, v17

    move/from16 v33, v19

    move/from16 v5, v25

    .end local v0    # "dir":I
    .end local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .end local v7    # "start":I
    .end local v9    # "lineNum":I
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v11    # "lbaseline":I
    .end local v12    # "buf":Ljava/lang/CharSequence;
    .end local v13    # "paint":Landroid/text/TextPaint;
    .end local v17    # "tl":Landroid/text/TextLine;
    .end local v19    # "previousLineEnd":I
    .end local v25    # "ltop":I
    .local v2, "paint":Landroid/text/TextPaint;
    .restart local v5    # "ltop":I
    .local v27, "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    .restart local v33    # "previousLineEnd":I
    .restart local v34    # "dir":I
    .restart local v38    # "start":I
    .restart local v39    # "lineNum":I
    .restart local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v41    # "tl":Landroid/text/TextLine;
    .restart local v42    # "lbaseline":I
    .restart local v43    # "buf":Ljava/lang/CharSequence;
    move/from16 v31, v18

    move/from16 v1, v24

    move-object/from16 v0, v27

    .line 872
    .end local v18    # "left":I
    .end local v24    # "right":I
    .end local v27    # "spans":[Landroid/text/style/ParagraphStyle;
    .local v0, "spans":[Landroid/text/style/ParagraphStyle;
    .local v1, "right":I
    .restart local v31    # "left":I
    :goto_246
    move/from16 v15, v39

    .end local v39    # "lineNum":I
    .local v15, "lineNum":I
    invoke-virtual {v4, v15}, Landroid/text/Layout;->getLineContainsTab(I)Z

    move-result v24

    .line 874
    .local v24, "hasTab":Z
    if-eqz v24, :cond_266

    if-nez v6, :cond_266

    .line 875
    const/high16 v7, 0x41a00000    # 20.0f

    move-object/from16 v8, v40

    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .local v8, "tabStops":Landroid/text/Layout$TabStops;
    if-nez v8, :cond_25d

    .line 876
    new-instance v9, Landroid/text/Layout$TabStops;

    invoke-direct {v9, v7, v0}, Landroid/text/Layout$TabStops;-><init>(F[Ljava/lang/Object;)V

    move-object v10, v9

    .end local v8    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    goto :goto_261

    .line 878
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v8    # "tabStops":Landroid/text/Layout$TabStops;
    :cond_25d
    invoke-virtual {v8, v7, v0}, Landroid/text/Layout$TabStops;->reset(F[Ljava/lang/Object;)V

    move-object v10, v8

    .line 880
    .end local v8    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v10    # "tabStops":Landroid/text/Layout$TabStops;
    :goto_261
    const/4 v6, 0x1

    move/from16 v25, v6

    move-object v14, v10

    goto :goto_26b

    .line 874
    .end local v10    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v40    # "tabStops":Landroid/text/Layout$TabStops;
    :cond_266
    move-object/from16 v8, v40

    .line 884
    .end local v40    # "tabStops":Landroid/text/Layout$TabStops;
    .restart local v8    # "tabStops":Landroid/text/Layout$TabStops;
    move/from16 v25, v6

    move-object v14, v8

    .end local v6    # "tabStopsIsInitialized":Z
    .end local v8    # "tabStops":Landroid/text/Layout$TabStops;
    .local v14, "tabStops":Landroid/text/Layout$TabStops;
    .local v25, "tabStopsIsInitialized":Z
    :goto_26b
    move-object/from16 v6, v28

    .line 885
    .local v6, "align":Landroid/text/Layout$Alignment;
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    if-ne v6, v7, :cond_27e

    .line 886
    move/from16 v13, v34

    const/4 v7, 0x1

    .end local v34    # "dir":I
    .local v13, "dir":I
    if-ne v13, v7, :cond_279

    .line 887
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_27b

    :cond_279
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    :goto_27b
    move-object v6, v8

    move-object v12, v6

    goto :goto_290

    .line 888
    .end local v13    # "dir":I
    .restart local v34    # "dir":I
    :cond_27e
    move/from16 v13, v34

    const/4 v7, 0x1

    .end local v34    # "dir":I
    .restart local v13    # "dir":I
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    if-ne v6, v8, :cond_28f

    .line 889
    if-ne v13, v7, :cond_28a

    .line 890
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_28c

    :cond_28a
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    :goto_28c
    move-object v6, v8

    move-object v12, v6

    goto :goto_290

    .line 888
    :cond_28f
    move-object v12, v6

    .line 895
    .end local v6    # "align":Landroid/text/Layout$Alignment;
    .local v12, "align":Landroid/text/Layout$Alignment;
    :goto_290
    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    if-ne v12, v6, :cond_2af

    .line 896
    if-ne v13, v7, :cond_2a2

    .line 897
    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {v4, v15, v6}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v6

    .line 898
    .local v6, "indentWidth":I
    add-int v7, v31, v6

    move/from16 v26, v6

    move v11, v7

    .local v7, "x":I
    goto :goto_2e7

    .line 900
    .end local v6    # "indentWidth":I
    .end local v7    # "x":I
    :cond_2a2
    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {v4, v15, v6}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v6

    neg-int v6, v6

    .line 901
    .restart local v6    # "indentWidth":I
    sub-int v7, v1, v6

    move/from16 v26, v6

    move v11, v7

    .restart local v7    # "x":I
    goto :goto_2e7

    .line 904
    .end local v6    # "indentWidth":I
    .end local v7    # "x":I
    :cond_2af
    const/4 v6, 0x0

    invoke-direct {v4, v15, v14, v6}, Landroid/text/Layout;->getLineExtent(ILandroid/text/Layout$TabStops;Z)F

    move-result v6

    float-to-int v6, v6

    .line 905
    .local v6, "max":I
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    if-ne v12, v8, :cond_2d6

    .line 906
    if-ne v13, v7, :cond_2c9

    .line 907
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    invoke-virtual {v4, v15, v7}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v7

    neg-int v7, v7

    .line 908
    .local v7, "indentWidth":I
    sub-int v8, v1, v6

    sub-int/2addr v8, v7

    move/from16 v26, v7

    move v11, v8

    .local v8, "x":I
    goto :goto_2e7

    .line 910
    .end local v7    # "indentWidth":I
    .end local v8    # "x":I
    :cond_2c9
    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    invoke-virtual {v4, v15, v7}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v7

    .line 911
    .restart local v7    # "indentWidth":I
    sub-int v8, v31, v6

    add-int/2addr v8, v7

    move/from16 v26, v7

    move v11, v8

    .restart local v8    # "x":I
    goto :goto_2e7

    .line 914
    .end local v7    # "indentWidth":I
    .end local v8    # "x":I
    :cond_2d6
    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v4, v15, v8}, Landroid/text/Layout;->getIndentAdjust(ILandroid/text/Layout$Alignment;)I

    move-result v8

    .line 915
    .local v8, "indentWidth":I
    and-int/lit8 v6, v6, -0x2

    .line 916
    add-int v9, v1, v31

    sub-int/2addr v9, v6

    shr-int/lit8 v7, v9, 0x1

    add-int/2addr v7, v8

    move v11, v7

    move/from16 v26, v8

    .line 920
    .end local v6    # "max":I
    .end local v8    # "indentWidth":I
    .local v11, "x":I
    .local v26, "indentWidth":I
    :goto_2e7
    invoke-virtual {v4, v15}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v10

    .line 921
    .local v10, "directions":Landroid/text/Layout$Directions;
    sget-object v6, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    if-ne v10, v6, :cond_31f

    iget-boolean v6, v4, Landroid/text/Layout;->mSpannedText:Z

    if-nez v6, :cond_31f

    if-nez v24, :cond_31f

    if-nez v20, :cond_31f

    .line 923
    int-to-float v9, v11

    move/from16 v8, v42

    .end local v42    # "lbaseline":I
    .local v8, "lbaseline":I
    int-to-float v7, v8

    move-object/from16 v6, p1

    move/from16 v16, v7

    move-object/from16 v7, v43

    move/from16 v27, v8

    .end local v8    # "lbaseline":I
    .local v27, "lbaseline":I
    move/from16 v8, v38

    move/from16 v17, v9

    move/from16 v9, v21

    move-object/from16 v29, v10

    .end local v10    # "directions":Landroid/text/Layout$Directions;
    .local v29, "directions":Landroid/text/Layout$Directions;
    move/from16 v10, v17

    move-object/from16 v30, v0

    move v0, v11

    .end local v11    # "x":I
    .local v0, "x":I
    .local v30, "spans":[Landroid/text/style/ParagraphStyle;
    move/from16 v11, v16

    move-object/from16 v32, v12

    .end local v12    # "align":Landroid/text/Layout$Alignment;
    .local v32, "align":Landroid/text/Layout$Alignment;
    move-object v12, v2

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    move-object/from16 v35, v14

    move/from16 v36, v15

    move-object/from16 v9, v41

    goto :goto_378

    .line 921
    .end local v27    # "lbaseline":I
    .end local v29    # "directions":Landroid/text/Layout$Directions;
    .end local v30    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v32    # "align":Landroid/text/Layout$Alignment;
    .local v0, "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v10    # "directions":Landroid/text/Layout$Directions;
    .restart local v11    # "x":I
    .restart local v12    # "align":Landroid/text/Layout$Alignment;
    .restart local v42    # "lbaseline":I
    :cond_31f
    move-object/from16 v30, v0

    move-object/from16 v29, v10

    move v0, v11

    move-object/from16 v32, v12

    move/from16 v27, v42

    .line 925
    .end local v10    # "directions":Landroid/text/Layout$Directions;
    .end local v11    # "x":I
    .end local v12    # "align":Landroid/text/Layout$Alignment;
    .end local v42    # "lbaseline":I
    .local v0, "x":I
    .restart local v27    # "lbaseline":I
    .restart local v29    # "directions":Landroid/text/Layout$Directions;
    .restart local v30    # "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v32    # "align":Landroid/text/Layout$Alignment;
    nop

    .line 926
    invoke-virtual {v4, v15}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v16

    .line 927
    invoke-virtual {v4, v15}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v6

    invoke-virtual {v4, v15}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v7

    add-int v17, v6, v7

    .line 928
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v18

    .line 925
    move-object/from16 v6, v41

    move-object v7, v2

    move-object/from16 v8, v43

    move/from16 v9, v38

    move/from16 v10, v21

    move v11, v13

    move-object/from16 v12, v29

    move/from16 v34, v13

    .end local v13    # "dir":I
    .restart local v34    # "dir":I
    move/from16 v13, v24

    move-object/from16 v35, v14

    .end local v14    # "tabStops":Landroid/text/Layout$TabStops;
    .local v35, "tabStops":Landroid/text/Layout$TabStops;
    move/from16 v36, v15

    .end local v15    # "lineNum":I
    .local v36, "lineNum":I
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    invoke-virtual/range {v6 .. v17}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 929
    if-eqz v20, :cond_367

    .line 930
    iget v6, v4, Landroid/text/Layout;->mJustificationMode:I

    sub-int v7, v1, v31

    sub-int v7, v7, v26

    int-to-float v7, v7

    move-object/from16 v9, v41

    .end local v41    # "tl":Landroid/text/TextLine;
    .local v9, "tl":Landroid/text/TextLine;
    invoke-virtual {v9, v6, v7}, Landroid/text/TextLine;->justify(IF)V

    goto :goto_369

    .line 929
    .end local v9    # "tl":Landroid/text/TextLine;
    .restart local v41    # "tl":Landroid/text/TextLine;
    :cond_367
    move-object/from16 v9, v41

    .line 932
    .end local v41    # "tl":Landroid/text/TextLine;
    .restart local v9    # "tl":Landroid/text/TextLine;
    :goto_369
    int-to-float v6, v0

    move-object v14, v9

    move-object/from16 v15, p1

    move/from16 v16, v6

    move/from16 v17, v5

    move/from16 v18, v27

    move/from16 v19, v22

    invoke-virtual/range {v14 .. v19}, Landroid/text/TextLine;->draw(Landroid/graphics/Canvas;FIII)V

    .line 789
    .end local v0    # "x":I
    .end local v1    # "right":I
    .end local v5    # "ltop":I
    .end local v20    # "justify":Z
    .end local v21    # "end":I
    .end local v22    # "lbottom":I
    .end local v24    # "hasTab":Z
    .end local v26    # "indentWidth":I
    .end local v27    # "lbaseline":I
    .end local v29    # "directions":Landroid/text/Layout$Directions;
    .end local v31    # "left":I
    .end local v32    # "align":Landroid/text/Layout$Alignment;
    .end local v34    # "dir":I
    .end local v38    # "start":I
    :goto_378
    add-int/lit8 v0, v36, 0x1

    move/from16 v14, p2

    move-object v13, v2

    move-object v15, v4

    move-object v11, v9

    move/from16 v6, v25

    move-object/from16 v4, v28

    move-object/from16 v2, v30

    move/from16 v1, v33

    move-object/from16 v10, v35

    move-object/from16 v12, v43

    move v9, v0

    move/from16 v0, v23

    .end local v36    # "lineNum":I
    .local v0, "lineNum":I
    goto/16 :goto_24

    .end local v23    # "previousLineBottom":I
    .end local v25    # "tabStopsIsInitialized":Z
    .end local v28    # "paraAlign":Landroid/text/Layout$Alignment;
    .end local v30    # "spans":[Landroid/text/style/ParagraphStyle;
    .end local v33    # "previousLineEnd":I
    .end local v35    # "tabStops":Landroid/text/Layout$TabStops;
    .end local v43    # "buf":Ljava/lang/CharSequence;
    .local v0, "previousLineBottom":I
    .local v1, "previousLineEnd":I
    .local v2, "spans":[Landroid/text/style/ParagraphStyle;
    .restart local v4    # "paraAlign":Landroid/text/Layout$Alignment;
    .local v6, "tabStopsIsInitialized":Z
    .local v9, "lineNum":I
    .local v10, "tabStops":Landroid/text/Layout$TabStops;
    .local v11, "tl":Landroid/text/TextLine;
    .local v12, "buf":Ljava/lang/CharSequence;
    .local v13, "paint":Landroid/text/TextPaint;
    :cond_390
    move/from16 v36, v9

    move-object v9, v11

    .line 936
    .end local v11    # "tl":Landroid/text/TextLine;
    .local v9, "tl":Landroid/text/TextLine;
    invoke-static {v9}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 937
    return-void
.end method

.method public blacklist drawWithoutText(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;III)V
    .registers 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p4, "selectionPath"    # Landroid/graphics/Path;
    .param p5, "selectionPaint"    # Landroid/graphics/Paint;
    .param p6, "cursorOffsetVertical"    # I
    .param p7, "firstLine"    # I
    .param p8, "lastLine"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "Landroid/graphics/Path;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;",
            "Landroid/graphics/Path;",
            "Landroid/graphics/Paint;",
            "III)V"
        }
    .end annotation

    .line 597
    .local p2, "highlightPaths":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Path;>;"
    .local p3, "highlightPaints":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Paint;>;"
    invoke-virtual {p0, p1, p7, p8}, Landroid/text/Layout;->drawBackground(Landroid/graphics/Canvas;II)V

    .line 598
    invoke-virtual/range {p0 .. p8}, Landroid/text/Layout;->drawHighlights(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;III)V

    .line 600
    return-void
.end method

.method public whitelist fillCharacterBounds(II[FI)V
    .registers 14
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "bounds"    # [F
    .param p4, "boundsStart"    # I

    .line 1809
    if-ltz p1, :cond_5e

    if-lt p2, p1, :cond_5e

    iget-object v0, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt p2, v0, :cond_5e

    .line 1814
    if-eqz p3, :cond_56

    .line 1818
    sub-int v0, p2, p1

    mul-int/lit8 v0, v0, 0x4

    .line 1819
    .local v0, "neededLength":I
    array-length v1, p3

    sub-int/2addr v1, p4

    if-gt v0, v1, :cond_31

    .line 1825
    if-ne p1, p2, :cond_19

    .line 1826
    return-void

    .line 1829
    :cond_19
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v1

    .line 1830
    .local v1, "startLine":I
    add-int/lit8 v2, p2, -0x1

    invoke-virtual {p0, v2}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v8

    .line 1832
    .local v8, "endLine":I
    new-instance v7, Landroid/text/Layout$$ExternalSyntheticLambda4;

    invoke-direct {v7, p4, p1, p3}, Landroid/text/Layout$$ExternalSyntheticLambda4;-><init>(II[F)V

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, v1

    move v6, v8

    invoke-direct/range {v2 .. v7}, Landroid/text/Layout;->forEachCharacterBounds(IIIILandroid/text/Layout$CharacterBoundsListener;)V

    .line 1840
    return-void

    .line 1820
    .end local v1    # "startLine":I
    .end local v8    # "endLine":I
    :cond_31
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bounds doesn\'t have enough space to store the result, needed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " had: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p3

    sub-int/2addr v3, p4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1815
    .end local v0    # "neededLength":I
    :cond_56
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bounds can\'t be null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1810
    :cond_5e
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "given range: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is out of the text range: 0, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 1811
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist getAlignment()Landroid/text/Layout$Alignment;
    .registers 2

    .line 4314
    iget-object v0, p0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    return-object v0
.end method

.method public abstract whitelist getBottomPadding()I
.end method

.method public final whitelist getBreakStrategy()I
    .registers 2

    .line 4472
    iget v0, p0, Landroid/text/Layout;->mBreakStrategy:I

    return v0
.end method

.method public whitelist getCursorPath(ILandroid/graphics/Path;Ljava/lang/CharSequence;)V
    .registers 20
    .param p1, "point"    # I
    .param p2, "dest"    # Landroid/graphics/Path;
    .param p3, "editingBuffer"    # Ljava/lang/CharSequence;

    .line 2950
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Path;->reset()V

    .line 2952
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    .line 2953
    .local v3, "line":I
    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineTop(I)I

    move-result v4

    .line 2954
    .local v4, "top":I
    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v5

    .line 2956
    .local v5, "bottom":I
    invoke-virtual {v0, v3}, Landroid/text/Layout;->shouldClampCursor(I)Z

    move-result v6

    .line 2957
    .local v6, "clamped":Z
    move/from16 v7, p1

    invoke-virtual {v0, v7, v6}, Landroid/text/Layout;->getPrimaryHorizontal(IZ)F

    move-result v8

    const/high16 v9, 0x3f000000    # 0.5f

    sub-float/2addr v8, v9

    .line 2959
    .local v8, "h1":F
    const/4 v10, 0x1

    invoke-static {v2, v10}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result v11

    .line 2960
    const/16 v12, 0x800

    invoke-static {v2, v12}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result v12

    or-int/2addr v11, v12

    .line 2961
    .local v11, "caps":I
    const/4 v12, 0x2

    invoke-static {v2, v12}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result v13

    .line 2962
    .local v13, "fn":I
    const/4 v14, 0x0

    .line 2964
    .local v14, "dist":I
    if-nez v11, :cond_39

    if-eqz v13, :cond_43

    .line 2965
    :cond_39
    sub-int v15, v5, v4

    shr-int/lit8 v14, v15, 0x2

    .line 2967
    if-eqz v13, :cond_40

    .line 2968
    add-int/2addr v4, v14

    .line 2969
    :cond_40
    if-eqz v11, :cond_43

    .line 2970
    sub-int/2addr v5, v14

    .line 2973
    :cond_43
    cmpg-float v15, v8, v9

    if-gez v15, :cond_49

    .line 2974
    const/high16 v8, 0x3f000000    # 0.5f

    .line 2976
    :cond_49
    int-to-float v15, v4

    invoke-virtual {v1, v8, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2977
    int-to-float v15, v5

    invoke-virtual {v1, v8, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2979
    if-ne v11, v12, :cond_6d

    .line 2980
    int-to-float v15, v5

    invoke-virtual {v1, v8, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2981
    int-to-float v15, v14

    sub-float v15, v8, v15

    add-int v12, v5, v14

    int-to-float v12, v12

    invoke-virtual {v1, v15, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2982
    int-to-float v12, v5

    invoke-virtual {v1, v8, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2983
    int-to-float v12, v14

    add-float/2addr v12, v8

    add-int v15, v5, v14

    int-to-float v15, v15

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_9b

    .line 2984
    :cond_6d
    if-ne v11, v10, :cond_9b

    .line 2985
    int-to-float v12, v5

    invoke-virtual {v1, v8, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2986
    int-to-float v12, v14

    sub-float v12, v8, v12

    add-int v15, v5, v14

    int-to-float v15, v15

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2988
    int-to-float v12, v14

    sub-float v12, v8, v12

    add-int v15, v5, v14

    int-to-float v15, v15

    sub-float/2addr v15, v9

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2989
    int-to-float v12, v14

    add-float/2addr v12, v8

    add-int v15, v5, v14

    int-to-float v15, v15

    sub-float/2addr v15, v9

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2991
    int-to-float v12, v14

    add-float/2addr v12, v8

    add-int v15, v5, v14

    int-to-float v15, v15

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2992
    int-to-float v12, v5

    invoke-virtual {v1, v8, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2995
    :cond_9b
    :goto_9b
    const/4 v12, 0x2

    if-ne v13, v12, :cond_b8

    .line 2996
    int-to-float v9, v4

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2997
    int-to-float v9, v14

    sub-float v9, v8, v9

    sub-int v10, v4, v14

    int-to-float v10, v10

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2998
    int-to-float v9, v4

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2999
    int-to-float v9, v14

    add-float/2addr v9, v8

    sub-int v10, v4, v14

    int-to-float v10, v10

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_e6

    .line 3000
    :cond_b8
    if-ne v13, v10, :cond_e6

    .line 3001
    int-to-float v10, v4

    invoke-virtual {v1, v8, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3002
    int-to-float v10, v14

    sub-float v10, v8, v10

    sub-int v12, v4, v14

    int-to-float v12, v12

    invoke-virtual {v1, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3004
    int-to-float v10, v14

    sub-float v10, v8, v10

    sub-int v12, v4, v14

    int-to-float v12, v12

    add-float/2addr v12, v9

    invoke-virtual {v1, v10, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3005
    int-to-float v10, v14

    add-float/2addr v10, v8

    sub-int v12, v4, v14

    int-to-float v12, v12

    add-float/2addr v12, v9

    invoke-virtual {v1, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3007
    int-to-float v9, v14

    add-float/2addr v9, v8

    sub-int v10, v4, v14

    int-to-float v10, v10

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3008
    int-to-float v9, v4

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3010
    :cond_e6
    :goto_e6
    return-void
.end method

.method public abstract whitelist getEllipsisCount(I)I
.end method

.method public abstract whitelist getEllipsisStart(I)I
.end method

.method public final whitelist getEllipsize()Landroid/text/TextUtils$TruncateAt;
    .registers 2

    .line 4443
    iget-object v0, p0, Landroid/text/Layout;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    return-object v0
.end method

.method public whitelist getEllipsizedWidth()I
    .registers 2

    .line 4424
    iget v0, p0, Landroid/text/Layout;->mEllipsizedWidth:I

    return v0
.end method

.method public blacklist getEndHyphenEdit(I)I
    .registers 3
    .param p1, "line"    # I

    .line 1404
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getHeight()I
    .registers 2

    .line 1219
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    return v0
.end method

.method public greylist-max-o getHeight(Z)I
    .registers 3
    .param p1, "cap"    # Z

    .line 1230
    invoke-virtual {p0}, Landroid/text/Layout;->getHeight()I

    move-result v0

    return v0
.end method

.method public final whitelist getHyphenationFrequency()I
    .registers 2

    .line 4485
    iget v0, p0, Landroid/text/Layout;->mHyphenationFrequency:I

    return v0
.end method

.method public greylist-max-o getIndentAdjust(ILandroid/text/Layout$Alignment;)I
    .registers 4
    .param p1, "line"    # I
    .param p2, "alignment"    # Landroid/text/Layout$Alignment;

    .line 1413
    const/4 v0, 0x0

    return v0
.end method

.method public final whitelist getJustificationMode()I
    .registers 2

    .line 4540
    iget v0, p0, Landroid/text/Layout;->mJustificationMode:I

    return v0
.end method

.method public final whitelist getLeftIndents()[I
    .registers 5

    .line 4501
    iget-object v0, p0, Landroid/text/Layout;->mLeftIndents:[I

    if-nez v0, :cond_6

    .line 4502
    const/4 v0, 0x0

    return-object v0

    .line 4504
    :cond_6
    iget-object v0, p0, Landroid/text/Layout;->mLeftIndents:[I

    array-length v0, v0

    new-array v0, v0, [I

    .line 4505
    .local v0, "newArray":[I
    iget-object v1, p0, Landroid/text/Layout;->mLeftIndents:[I

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4506
    return-object v0
.end method

.method public final whitelist getLineAscent(I)I
    .registers 5
    .param p1, "line"    # I

    .line 2816
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getLineTop(I)I

    move-result v1

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineDescent(I)I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method public final whitelist getLineBaseline(I)I
    .registers 4
    .param p1, "line"    # I

    .line 2807
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineDescent(I)I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public final whitelist getLineBottom(I)I
    .registers 3
    .param p1, "line"    # I

    .line 2785
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v0

    return v0
.end method

.method public whitelist getLineBottom(IZ)I
    .registers 5
    .param p1, "line"    # I
    .param p2, "includeLineSpacing"    # Z

    .line 2795
    if-eqz p2, :cond_9

    .line 2796
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    return v0

    .line 2798
    :cond_9
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineExtra(I)I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public whitelist getLineBounds(ILandroid/graphics/Rect;)I
    .registers 4
    .param p1, "line"    # I
    .param p2, "bounds"    # Landroid/graphics/Rect;

    .line 1326
    if-eqz p2, :cond_17

    .line 1327
    const/4 v0, 0x0

    iput v0, p2, Landroid/graphics/Rect;->left:I

    .line 1328
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    iput v0, p2, Landroid/graphics/Rect;->top:I

    .line 1329
    iget v0, p0, Landroid/text/Layout;->mWidth:I

    iput v0, p2, Landroid/graphics/Rect;->right:I

    .line 1330
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    iput v0, p2, Landroid/graphics/Rect;->bottom:I

    .line 1332
    :cond_17
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v0

    return v0
.end method

.method public whitelist getLineBreakConfig()Landroid/graphics/text/LineBreakConfig;
    .registers 2

    .line 4554
    iget-object v0, p0, Landroid/text/Layout;->mLineBreakConfig:Landroid/graphics/text/LineBreakConfig;

    return-object v0
.end method

.method public abstract whitelist getLineContainsTab(I)Z
.end method

.method public abstract whitelist getLineCount()I
.end method

.method public abstract whitelist getLineDescent(I)I
.end method

.method public abstract whitelist getLineDirections(I)Landroid/text/Layout$Directions;
.end method

.method public final whitelist getLineEnd(I)I
    .registers 3
    .param p1, "line"    # I

    .line 2740
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v0

    return v0
.end method

.method public greylist-max-o getLineExtra(I)I
    .registers 3
    .param p1, "line"    # I

    .line 2827
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getLineForOffset(I)I
    .registers 6
    .param p1, "offset"    # I

    .line 2174
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result v0

    .local v0, "high":I
    const/4 v1, -0x1

    .line 2176
    .local v1, "low":I
    :goto_5
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_18

    .line 2177
    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    .line 2179
    .local v2, "guess":I
    invoke-virtual {p0, v2}, Landroid/text/Layout;->getLineStart(I)I

    move-result v3

    if-le v3, p1, :cond_16

    .line 2180
    move v0, v2

    goto :goto_5

    .line 2182
    :cond_16
    move v1, v2

    goto :goto_5

    .line 2185
    .end local v2    # "guess":I
    :cond_18
    if-gez v1, :cond_1c

    .line 2186
    const/4 v2, 0x0

    return v2

    .line 2188
    :cond_1c
    return v1
.end method

.method public whitelist getLineForVertical(I)I
    .registers 6
    .param p1, "vertical"    # I

    .line 2151
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result v0

    .local v0, "high":I
    const/4 v1, -0x1

    .line 2153
    .local v1, "low":I
    :goto_5
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_18

    .line 2154
    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    .line 2156
    .local v2, "guess":I
    invoke-virtual {p0, v2}, Landroid/text/Layout;->getLineTop(I)I

    move-result v3

    if-le v3, p1, :cond_16

    .line 2157
    move v0, v2

    goto :goto_5

    .line 2159
    :cond_16
    move v1, v2

    goto :goto_5

    .line 2162
    .end local v2    # "guess":I
    :cond_18
    if-gez v1, :cond_1c

    .line 2163
    const/4 v2, 0x0

    return v2

    .line 2165
    :cond_1c
    return v1
.end method

.method public whitelist getLineLeft(I)F
    .registers 10
    .param p1, "line"    # I

    .line 1894
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 1895
    .local v0, "dir":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v1

    .line 1899
    .local v1, "align":Landroid/text/Layout$Alignment;
    if-nez v1, :cond_c

    .line 1900
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 1907
    :cond_c
    invoke-virtual {v1}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result v2

    const/4 v3, -0x1

    packed-switch v2, :pswitch_data_58

    .line 1923
    :pswitch_14
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    .local v2, "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1920
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_17
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    .line 1921
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1917
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_1a
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 1918
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1914
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_1d
    if-ne v0, v3, :cond_22

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    goto :goto_24

    :cond_22
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    .line 1915
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :goto_24
    goto :goto_2d

    .line 1910
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_25
    if-ne v0, v3, :cond_2a

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    goto :goto_2c

    :cond_2a
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    .line 1911
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :goto_2c
    nop

    .line 1929
    :goto_2d
    invoke-virtual {v2}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result v3

    packed-switch v3, :pswitch_data_66

    .line 1940
    :pswitch_34
    const/4 v3, 0x0

    return v3

    .line 1938
    :pswitch_36
    iget v3, p0, Landroid/text/Layout;->mWidth:I

    int-to-float v3, v3

    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineMax(I)F

    move-result v4

    sub-float/2addr v3, v4

    return v3

    .line 1931
    :pswitch_3f
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphLeft(I)I

    move-result v3

    .line 1932
    .local v3, "left":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineMax(I)F

    move-result v4

    .line 1936
    .local v4, "max":F
    int-to-float v5, v3

    iget v6, p0, Landroid/text/Layout;->mWidth:I

    int-to-float v6, v6

    sub-float/2addr v6, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-float v5, v5

    return v5

    nop

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_25
        :pswitch_1d
        :pswitch_1a
        :pswitch_14
        :pswitch_17
    .end packed-switch

    :pswitch_data_66
    .packed-switch 0x2
        :pswitch_3f
        :pswitch_34
        :pswitch_36
    .end packed-switch
.end method

.method public whitelist getLineLetterSpacingUnitCount(IZ)I
    .registers 25
    .param p1, "line"    # I
    .param p2, "includeTrailingWhitespace"    # Z

    .line 2081
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v14

    .line 2082
    .local v14, "start":I
    const/4 v15, 0x0

    if-eqz p2, :cond_11

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v2

    move v6, v2

    goto :goto_20

    .line 2083
    :cond_11
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v2

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3}, Landroid/text/Layout;->getLineStart(I)I

    move-result v3

    invoke-direct {v0, v1, v2, v3, v15}, Landroid/text/Layout;->getLineVisibleEnd(IIIZ)I

    move-result v2

    move v6, v2

    :goto_20
    nop

    .line 2088
    .local v6, "end":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v16

    .line 2090
    .local v16, "directions":Landroid/text/Layout$Directions;
    if-nez v16, :cond_28

    .line 2091
    return v15

    .line 2093
    :cond_28
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v17

    .line 2095
    .local v17, "dir":I
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v13

    .line 2096
    .local v13, "tl":Landroid/text/TextLine;
    iget-object v12, v0, Landroid/text/Layout;->mWorkPaint:Landroid/text/TextPaint;

    .line 2097
    .local v12, "paint":Landroid/text/TextPaint;
    iget-object v2, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v12, v2}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 2098
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getStartHyphenEdit(I)I

    move-result v2

    invoke-virtual {v12, v2}, Landroid/text/TextPaint;->setStartHyphenEdit(I)V

    .line 2099
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEndHyphenEdit(I)I

    move-result v2

    invoke-virtual {v12, v2}, Landroid/text/TextPaint;->setEndHyphenEdit(I)V

    .line 2100
    iget-object v4, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 2102
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v11

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v2

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v3

    add-int v18, v2, v3

    .line 2103
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v19

    .line 2100
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v2, v13

    move-object v3, v12

    move v5, v14

    move/from16 v7, v17

    move-object/from16 v8, v16

    move-object/from16 v20, v12

    .end local v12    # "paint":Landroid/text/TextPaint;
    .local v20, "paint":Landroid/text/TextPaint;
    move/from16 v12, v18

    move-object/from16 v21, v13

    .end local v13    # "tl":Landroid/text/TextLine;
    .local v21, "tl":Landroid/text/TextLine;
    move/from16 v13, v19

    invoke-virtual/range {v2 .. v13}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 2104
    iget-object v2, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    if-nez v2, :cond_78

    .line 2105
    new-instance v2, Landroid/text/TextLine$LineInfo;

    invoke-direct {v2}, Landroid/text/TextLine$LineInfo;-><init>()V

    iput-object v2, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    .line 2107
    :cond_78
    iget-object v2, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    invoke-virtual {v2, v15}, Landroid/text/TextLine$LineInfo;->setClusterCount(I)V

    .line 2108
    iget-boolean v2, v0, Landroid/text/Layout;->mUseBoundsForWidth:Z

    iget-object v3, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    const/4 v4, 0x0

    move-object/from16 v5, v21

    .end local v21    # "tl":Landroid/text/TextLine;
    .local v5, "tl":Landroid/text/TextLine;
    invoke-virtual {v5, v4, v4, v2, v3}, Landroid/text/TextLine;->metrics(Landroid/graphics/Paint$FontMetricsInt;Landroid/graphics/RectF;ZLandroid/text/TextLine$LineInfo;)F

    .line 2109
    invoke-static {v5}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 2110
    iget-object v2, v0, Landroid/text/Layout;->mLineInfo:Landroid/text/TextLine$LineInfo;

    invoke-virtual {v2}, Landroid/text/TextLine$LineInfo;->getClusterCount()I

    move-result v2

    return v2
.end method

.method public whitelist getLineMax(I)F
    .registers 5
    .param p1, "line"    # I

    .line 1997
    invoke-direct {p0, p1}, Landroid/text/Layout;->getParagraphLeadingMargin(I)I

    move-result v0

    int-to-float v0, v0

    .line 1998
    .local v0, "margin":F
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Landroid/text/Layout;->getLineExtent(IZ)F

    move-result v1

    .line 1999
    .local v1, "signedExtent":F
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_11

    move v2, v1

    goto :goto_12

    :cond_11
    neg-float v2, v1

    :goto_12
    add-float/2addr v2, v0

    return v2
.end method

.method public greylist-max-r getLineRangeForDraw(Landroid/graphics/Canvas;)J
    .registers 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 1129
    sget-object v0, Landroid/text/Layout;->sTempRect:Landroid/graphics/Rect;

    monitor-enter v0

    .line 1130
    :try_start_3
    sget-object v1, Landroid/text/Layout;->sTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_13

    .line 1132
    invoke-static {v3, v2}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    .line 1135
    :cond_13
    sget-object v1, Landroid/text/Layout;->sTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 1136
    .local v1, "dtop":I
    sget-object v4, Landroid/text/Layout;->sTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 1137
    .local v4, "dbottom":I
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_40

    .line 1139
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1140
    .local v0, "top":I
    invoke-virtual {p0}, Landroid/text/Layout;->getLineCount()I

    move-result v5

    invoke-virtual {p0, v5}, Landroid/text/Layout;->getLineTop(I)I

    move-result v5

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1142
    .local v5, "bottom":I
    if-lt v0, v5, :cond_33

    invoke-static {v3, v2}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v2

    return-wide v2

    .line 1143
    :cond_33
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v2

    invoke-virtual {p0, v5}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v3

    invoke-static {v2, v3}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v2

    return-wide v2

    .line 1137
    .end local v0    # "top":I
    .end local v1    # "dtop":I
    .end local v4    # "dbottom":I
    .end local v5    # "bottom":I
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw v1
.end method

.method public whitelist getLineRight(I)F
    .registers 10
    .param p1, "line"    # I

    .line 1949
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 1950
    .local v0, "dir":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v1

    .line 1954
    .local v1, "align":Landroid/text/Layout$Alignment;
    if-nez v1, :cond_c

    .line 1955
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 1959
    :cond_c
    invoke-virtual {v1}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result v2

    const/4 v3, -0x1

    packed-switch v2, :pswitch_data_56

    .line 1975
    :pswitch_14
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    .local v2, "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1972
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_17
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    .line 1973
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1969
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_1a
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 1970
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    goto :goto_2d

    .line 1966
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_1d
    if-ne v0, v3, :cond_22

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    goto :goto_24

    :cond_22
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    .line 1967
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :goto_24
    goto :goto_2d

    .line 1962
    .end local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :pswitch_25
    if-ne v0, v3, :cond_2a

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_RIGHT:Landroid/text/Layout$Alignment;

    goto :goto_2c

    :cond_2a
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_LEFT:Landroid/text/Layout$Alignment;

    .line 1963
    .restart local v2    # "resultAlign":Landroid/text/Layout$Alignment;
    :goto_2c
    nop

    .line 1978
    :goto_2d
    invoke-virtual {v2}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result v3

    packed-switch v3, :pswitch_data_64

    .line 1988
    :pswitch_34
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineMax(I)F

    move-result v3

    return v3

    .line 1986
    :pswitch_39
    iget v3, p0, Landroid/text/Layout;->mWidth:I

    int-to-float v3, v3

    return v3

    .line 1980
    :pswitch_3d
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphRight(I)I

    move-result v3

    .line 1981
    .local v3, "right":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineMax(I)F

    move-result v4

    .line 1984
    .local v4, "max":F
    int-to-float v5, v3

    iget v6, p0, Landroid/text/Layout;->mWidth:I

    int-to-float v6, v6

    sub-float/2addr v6, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v5, v5

    return v5

    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_25
        :pswitch_1d
        :pswitch_1a
        :pswitch_14
        :pswitch_17
    .end packed-switch

    :pswitch_data_64
    .packed-switch 0x2
        :pswitch_3d
        :pswitch_34
        :pswitch_39
    .end packed-switch
.end method

.method public final whitelist getLineSpacingAmount()F
    .registers 2

    .line 4381
    iget v0, p0, Landroid/text/Layout;->mSpacingAdd:F

    return v0
.end method

.method public final whitelist getLineSpacingMultiplier()F
    .registers 2

    .line 4354
    iget v0, p0, Landroid/text/Layout;->mSpacingMult:F

    return v0
.end method

.method public abstract whitelist getLineStart(I)I
.end method

.method public abstract whitelist getLineTop(I)I
.end method

.method public whitelist getLineVisibleEnd(I)I
    .registers 5
    .param p1, "line"    # I

    .line 2748
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/text/Layout;->getLineVisibleEnd(IIIZ)I

    move-result v0

    return v0
.end method

.method public whitelist getLineWidth(I)F
    .registers 5
    .param p1, "line"    # I

    .line 2007
    invoke-direct {p0, p1}, Landroid/text/Layout;->getParagraphLeadingMargin(I)I

    move-result v0

    int-to-float v0, v0

    .line 2008
    .local v0, "margin":F
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Landroid/text/Layout;->getLineExtent(IZ)F

    move-result v1

    .line 2009
    .local v1, "signedExtent":F
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_11

    move v2, v1

    goto :goto_12

    :cond_11
    neg-float v2, v1

    :goto_12
    add-float/2addr v2, v0

    return v2
.end method

.method public final whitelist getMaxLines()I
    .registers 2

    .line 4459
    iget v0, p0, Landroid/text/Layout;->mMaxLines:I

    return v0
.end method

.method public whitelist getMinimumFontMetrics()Landroid/graphics/Paint$FontMetrics;
    .registers 2

    .line 4600
    iget-object v0, p0, Landroid/text/Layout;->mMinimumFontMetrics:Landroid/graphics/Paint$FontMetrics;

    return-object v0
.end method

.method public whitelist getOffsetForHorizontal(IF)I
    .registers 4
    .param p1, "line"    # I
    .param p2, "horiz"    # F

    .line 2197
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/text/Layout;->getOffsetForHorizontal(IFZ)I

    move-result v0

    return v0
.end method

.method public greylist-max-o getOffsetForHorizontal(IFZ)I
    .registers 25
    .param p1, "line"    # I
    .param p2, "horiz"    # F
    .param p3, "primary"    # Z

    .line 2212
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v14

    .line 2213
    .local v14, "lineEndOffset":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v15

    .line 2215
    .local v15, "lineStartOffset":I
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v13

    .line 2217
    .local v13, "dirs":Landroid/text/Layout$Directions;
    invoke-static {}, Landroid/text/TextLine;->obtain()Landroid/text/TextLine;

    move-result-object v12

    .line 2219
    .local v12, "tl":Landroid/text/TextLine;
    iget-object v3, v0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    iget-object v4, v0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v7

    .line 2221
    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v11

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisStart(I)I

    move-result v2

    invoke-virtual/range {p0 .. p1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v5

    add-int v16, v2, v5

    .line 2222
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->isFallbackLineSpacingEnabled()Z

    move-result v17

    .line 2219
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v2, v12

    move v5, v15

    move v6, v14

    move-object v8, v13

    move-object/from16 v18, v12

    .end local v12    # "tl":Landroid/text/TextLine;
    .local v18, "tl":Landroid/text/TextLine;
    move/from16 v12, v16

    move-object/from16 v19, v13

    .end local v13    # "dirs":Landroid/text/Layout$Directions;
    .local v19, "dirs":Landroid/text/Layout$Directions;
    move/from16 v13, v17

    invoke-virtual/range {v2 .. v13}, Landroid/text/TextLine;->set(Landroid/text/TextPaint;Ljava/lang/CharSequence;IIILandroid/text/Layout$Directions;ZLandroid/text/Layout$TabStops;IIZ)V

    .line 2223
    new-instance v2, Landroid/text/Layout$HorizontalMeasurementProvider;

    move/from16 v3, p3

    invoke-direct {v2, v0, v1, v3}, Landroid/text/Layout$HorizontalMeasurementProvider;-><init>(Landroid/text/Layout;IZ)V

    .line 2227
    .local v2, "horizontal":Landroid/text/Layout$HorizontalMeasurementProvider;
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getLineCount()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v1, v4, :cond_52

    .line 2228
    move v4, v14

    move-object/from16 v7, v18

    .local v4, "max":I
    goto :goto_62

    .line 2230
    .end local v4    # "max":I
    :cond_52
    sub-int v4, v14, v15

    add-int/lit8 v6, v14, -0x1

    .line 2231
    invoke-virtual {v0, v6}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v6

    .line 2230
    xor-int/2addr v6, v5

    move-object/from16 v7, v18

    .end local v18    # "tl":Landroid/text/TextLine;
    .local v7, "tl":Landroid/text/TextLine;
    invoke-virtual {v7, v4, v6}, Landroid/text/TextLine;->getOffsetToLeftRightOf(IZ)I

    move-result v4

    add-int/2addr v4, v15

    .line 2233
    .restart local v4    # "max":I
    :goto_62
    move v6, v15

    .line 2234
    .local v6, "best":I
    invoke-virtual {v2, v15}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v8

    sub-float v8, v8, p2

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    .line 2236
    .local v8, "bestdist":F
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_6e
    move-object/from16 v10, v19

    .end local v19    # "dirs":Landroid/text/Layout$Directions;
    .local v10, "dirs":Landroid/text/Layout$Directions;
    iget-object v11, v10, Landroid/text/Layout$Directions;->mDirections:[I

    array-length v11, v11

    if-ge v9, v11, :cond_144

    .line 2237
    iget-object v11, v10, Landroid/text/Layout$Directions;->mDirections:[I

    aget v11, v11, v9

    add-int/2addr v11, v15

    .line 2238
    .local v11, "here":I
    iget-object v12, v10, Landroid/text/Layout$Directions;->mDirections:[I

    add-int/lit8 v13, v9, 0x1

    aget v12, v12, v13

    const v13, 0x3ffffff

    and-int/2addr v12, v13

    add-int/2addr v12, v11

    .line 2239
    .local v12, "there":I
    iget-object v13, v10, Landroid/text/Layout$Directions;->mDirections:[I

    add-int/lit8 v16, v9, 0x1

    aget v13, v13, v16

    const/high16 v16, 0x4000000

    and-int v13, v13, v16

    const/16 v16, 0x0

    if-eqz v13, :cond_95

    move v13, v5

    goto :goto_97

    :cond_95
    move/from16 v13, v16

    .line 2240
    .local v13, "isRtl":Z
    :goto_97
    if-eqz v13, :cond_9c

    const/16 v17, -0x1

    goto :goto_9e

    :cond_9c
    move/from16 v17, v5

    :goto_9e
    move/from16 v18, v17

    .line 2242
    .local v18, "swap":I
    if-le v12, v4, :cond_a3

    .line 2243
    move v12, v4

    .line 2244
    :cond_a3
    add-int/lit8 v17, v12, -0x1

    add-int/lit8 v17, v17, 0x1

    .local v17, "high":I
    add-int/lit8 v19, v11, 0x1

    add-int/lit8 v19, v19, -0x1

    move/from16 v5, v19

    .line 2246
    .local v5, "low":I
    :goto_ad
    sub-int v1, v17, v5

    const/4 v3, 0x1

    if-le v1, v3, :cond_db

    .line 2247
    add-int v1, v17, v5

    div-int/lit8 v1, v1, 0x2

    .line 2248
    .local v1, "guess":I
    invoke-direct {v0, v1}, Landroid/text/Layout;->getOffsetAtStartOf(I)I

    move-result v3

    .line 2250
    .local v3, "adguess":I
    invoke-virtual {v2, v3}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v20

    move/from16 v0, v18

    move/from16 v18, v3

    .end local v3    # "adguess":I
    .local v0, "swap":I
    .local v18, "adguess":I
    int-to-float v3, v0

    mul-float v20, v20, v3

    int-to-float v3, v0

    mul-float v3, v3, p2

    cmpl-float v3, v20, v3

    if-ltz v3, :cond_d0

    .line 2251
    move v3, v1

    move/from16 v17, v3

    .end local v17    # "high":I
    .local v3, "high":I
    goto :goto_d2

    .line 2253
    .end local v3    # "high":I
    .restart local v17    # "high":I
    :cond_d0
    move v3, v1

    move v5, v3

    .line 2255
    .end local v18    # "adguess":I
    :goto_d2
    move/from16 v1, p1

    move/from16 v3, p3

    move/from16 v18, v0

    move-object/from16 v0, p0

    goto :goto_ad

    .line 2257
    .end local v0    # "swap":I
    .end local v1    # "guess":I
    .local v18, "swap":I
    :cond_db
    move/from16 v0, v18

    .end local v18    # "swap":I
    .restart local v0    # "swap":I
    add-int/lit8 v1, v11, 0x1

    if-ge v5, v1, :cond_e3

    .line 2258
    add-int/lit8 v5, v11, 0x1

    .line 2260
    :cond_e3
    if-ge v5, v12, :cond_123

    .line 2261
    sub-int v1, v5, v15

    invoke-virtual {v7, v1, v13}, Landroid/text/TextLine;->getOffsetToLeftRightOf(IZ)I

    move-result v1

    add-int/2addr v1, v15

    .line 2262
    .local v1, "aft":I
    sub-int v3, v1, v15

    move/from16 v18, v0

    if-nez v13, :cond_f4

    const/4 v0, 0x1

    goto :goto_f6

    :cond_f4
    move/from16 v0, v16

    .end local v0    # "swap":I
    .restart local v18    # "swap":I
    :goto_f6
    invoke-virtual {v7, v3, v0}, Landroid/text/TextLine;->getOffsetToLeftRightOf(IZ)I

    move-result v0

    add-int v5, v0, v15

    .line 2263
    if-lt v5, v11, :cond_125

    if-ge v5, v12, :cond_125

    .line 2264
    invoke-virtual {v2, v5}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v0

    sub-float v0, v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 2265
    .local v0, "dist":F
    if-ge v1, v12, :cond_11c

    .line 2266
    invoke-virtual {v2, v1}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v3

    sub-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 2268
    .local v3, "other":F
    cmpg-float v16, v3, v0

    if-gez v16, :cond_11c

    .line 2269
    move v0, v3

    .line 2270
    move v5, v1

    .line 2274
    .end local v3    # "other":F
    :cond_11c
    cmpg-float v3, v0, v8

    if-gez v3, :cond_125

    .line 2275
    move v8, v0

    .line 2276
    move v6, v5

    goto :goto_125

    .line 2260
    .end local v1    # "aft":I
    .end local v18    # "swap":I
    .local v0, "swap":I
    :cond_123
    move/from16 v18, v0

    .line 2281
    .end local v0    # "swap":I
    .restart local v18    # "swap":I
    :cond_125
    :goto_125
    invoke-virtual {v2, v11}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v0

    sub-float v0, v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 2283
    .local v0, "dist":F
    cmpg-float v1, v0, v8

    if-gez v1, :cond_137

    .line 2284
    move v1, v0

    .line 2285
    .end local v8    # "bestdist":F
    .local v1, "bestdist":F
    move v3, v11

    move v8, v1

    move v6, v3

    .line 2236
    .end local v0    # "dist":F
    .end local v1    # "bestdist":F
    .end local v5    # "low":I
    .end local v11    # "here":I
    .end local v12    # "there":I
    .end local v13    # "isRtl":Z
    .end local v17    # "high":I
    .end local v18    # "swap":I
    .restart local v8    # "bestdist":F
    :cond_137
    add-int/lit8 v9, v9, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v3, p3

    move-object/from16 v19, v10

    const/4 v5, 0x1

    goto/16 :goto_6e

    .line 2289
    .end local v9    # "i":I
    :cond_144
    invoke-virtual {v2, v4}, Landroid/text/Layout$HorizontalMeasurementProvider;->get(I)F

    move-result v0

    sub-float v0, v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 2291
    .restart local v0    # "dist":F
    cmpg-float v1, v0, v8

    if-gtz v1, :cond_153

    .line 2292
    move v6, v4

    .line 2295
    :cond_153
    invoke-static {v7}, Landroid/text/TextLine;->recycle(Landroid/text/TextLine;)Landroid/text/TextLine;

    .line 2296
    return v6
.end method

.method public whitelist getOffsetToLeftOf(I)I
    .registers 3
    .param p1, "offset"    # I

    .line 2831
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/text/Layout;->getOffsetToLeftRightOf(IZ)I

    move-result v0

    return v0
.end method

.method public whitelist getOffsetToRightOf(I)I
    .registers 3
    .param p1, "offset"    # I

    .line 2835
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/text/Layout;->getOffsetToLeftRightOf(IZ)I

    move-result v0

    return v0
.end method

.method public final whitelist getPaint()Landroid/text/TextPaint;
    .registers 2

    .line 4289
    iget-object v0, p0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    return-object v0
.end method

.method public final whitelist getParagraphAlignment(I)Landroid/text/Layout$Alignment;
    .registers 7
    .param p1, "line"    # I

    .line 3138
    iget-object v0, p0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 3140
    .local v0, "align":Landroid/text/Layout$Alignment;
    iget-boolean v1, p0, Landroid/text/Layout;->mSpannedText:Z

    if-eqz v1, :cond_25

    .line 3141
    iget-object v1, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spanned;

    .line 3142
    .local v1, "sp":Landroid/text/Spanned;
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v2

    .line 3143
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v3

    const-class v4, Landroid/text/style/AlignmentSpan;

    .line 3142
    invoke-static {v1, v2, v3, v4}, Landroid/text/Layout;->getParagraphSpans(Landroid/text/Spanned;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/AlignmentSpan;

    .line 3146
    .local v2, "spans":[Landroid/text/style/AlignmentSpan;
    array-length v3, v2

    .line 3147
    .local v3, "spanLength":I
    if-lez v3, :cond_25

    .line 3148
    add-int/lit8 v4, v3, -0x1

    aget-object v4, v2, v4

    invoke-interface {v4}, Landroid/text/style/AlignmentSpan;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object v0

    .line 3152
    .end local v1    # "sp":Landroid/text/Spanned;
    .end local v2    # "spans":[Landroid/text/style/AlignmentSpan;
    .end local v3    # "spanLength":I
    :cond_25
    return-object v0
.end method

.method public abstract whitelist getParagraphDirection(I)I
.end method

.method public final whitelist getParagraphLeft(I)I
    .registers 5
    .param p1, "line"    # I

    .line 3159
    const/4 v0, 0x0

    .line 3160
    .local v0, "left":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v1

    .line 3161
    .local v1, "dir":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_12

    iget-boolean v2, p0, Landroid/text/Layout;->mSpannedText:Z

    if-nez v2, :cond_d

    goto :goto_12

    .line 3164
    :cond_d
    invoke-direct {p0, p1}, Landroid/text/Layout;->getParagraphLeadingMargin(I)I

    move-result v2

    return v2

    .line 3162
    :cond_12
    :goto_12
    return v0
.end method

.method public final whitelist getParagraphRight(I)I
    .registers 5
    .param p1, "line"    # I

    .line 3171
    iget v0, p0, Landroid/text/Layout;->mWidth:I

    .line 3172
    .local v0, "right":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v1

    .line 3173
    .local v1, "dir":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_15

    iget-boolean v2, p0, Landroid/text/Layout;->mSpannedText:Z

    if-nez v2, :cond_e

    goto :goto_15

    .line 3176
    :cond_e
    invoke-direct {p0, p1}, Landroid/text/Layout;->getParagraphLeadingMargin(I)I

    move-result v2

    sub-int v2, v0, v2

    return v2

    .line 3174
    :cond_15
    :goto_15
    return v0
.end method

.method public whitelist getPrimaryHorizontal(I)F
    .registers 3
    .param p1, "offset"    # I

    .line 1625
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/text/Layout;->getPrimaryHorizontal(IZ)F

    move-result v0

    return v0
.end method

.method public greylist-max-r getPrimaryHorizontal(IZ)F
    .registers 5
    .param p1, "offset"    # I
    .param p2, "clamped"    # Z

    .line 1635
    invoke-virtual {p0, p1}, Landroid/text/Layout;->primaryIsTrailingPrevious(I)Z

    move-result v0

    .line 1636
    .local v0, "trailing":Z
    invoke-direct {p0, p1, v0, p2}, Landroid/text/Layout;->getHorizontal(IZZ)F

    move-result v1

    return v1
.end method

.method public whitelist getRangeForRect(Landroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)[I
    .registers 20
    .param p1, "area"    # Landroid/graphics/RectF;
    .param p2, "segmentFinder"    # Landroid/text/SegmentFinder;
    .param p3, "inclusionStrategy"    # Landroid/text/Layout$TextInclusionStrategy;

    .line 2368
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    iget v0, v7, Landroid/graphics/RectF;->top:F

    float-to-int v0, v0

    invoke-virtual {v6, v0}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v0

    .line 2369
    .local v0, "startLine":I
    iget v1, v7, Landroid/graphics/RectF;->top:F

    const/4 v2, 0x0

    invoke-virtual {v6, v0, v2}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    const/4 v9, 0x0

    if-lez v1, :cond_25

    .line 2370
    add-int/lit8 v0, v0, 0x1

    .line 2371
    invoke-virtual/range {p0 .. p0}, Landroid/text/Layout;->getLineCount()I

    move-result v1

    if-lt v0, v1, :cond_23

    .line 2373
    return-object v9

    .line 2371
    :cond_23
    move v10, v0

    goto :goto_26

    .line 2369
    :cond_25
    move v10, v0

    .line 2378
    .end local v0    # "startLine":I
    .local v10, "startLine":I
    :goto_26
    iget v0, v7, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    invoke-virtual {v6, v0}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v11

    .line 2379
    .local v11, "endLine":I
    if-nez v11, :cond_3b

    iget v0, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v2}, Landroid/text/Layout;->getLineTop(I)I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3b

    .line 2381
    return-object v9

    .line 2383
    :cond_3b
    if-ge v11, v10, :cond_3e

    .line 2385
    return-object v9

    .line 2388
    :cond_3e
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move v1, v10

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout;->getStartOrEndOffsetForAreaWithinLine(ILandroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;Z)I

    move-result v0

    move v12, v10

    move v10, v0

    .line 2392
    .local v10, "start":I
    .local v12, "startLine":I
    :goto_4e
    const/4 v13, -0x1

    if-ne v10, v13, :cond_64

    if-ge v12, v11, :cond_64

    .line 2393
    add-int/lit8 v12, v12, 0x1

    .line 2394
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move v1, v12

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout;->getStartOrEndOffsetForAreaWithinLine(ILandroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;Z)I

    move-result v10

    goto :goto_4e

    .line 2397
    :cond_64
    if-ne v10, v13, :cond_67

    .line 2399
    return-object v9

    .line 2402
    :cond_67
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v1, v11

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout;->getStartOrEndOffsetForAreaWithinLine(ILandroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;Z)I

    move-result v0

    move v15, v11

    move v11, v0

    move v0, v15

    .line 2406
    .local v0, "endLine":I
    .local v11, "end":I
    :goto_78
    if-ne v11, v13, :cond_8e

    if-ge v12, v0, :cond_8e

    .line 2407
    add-int/lit8 v14, v0, -0x1

    .line 2408
    .end local v0    # "endLine":I
    .local v14, "endLine":I
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v1, v14

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/text/Layout;->getStartOrEndOffsetForAreaWithinLine(ILandroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;Z)I

    move-result v11

    move v0, v14

    goto :goto_78

    .line 2411
    .end local v14    # "endLine":I
    .restart local v0    # "endLine":I
    :cond_8e
    if-ne v11, v13, :cond_91

    .line 2413
    return-object v9

    .line 2420
    :cond_91
    add-int/lit8 v1, v10, 0x1

    invoke-virtual {v8, v1}, Landroid/text/SegmentFinder;->previousStartBoundary(I)I

    move-result v1

    .line 2421
    .end local v10    # "start":I
    .local v1, "start":I
    add-int/lit8 v2, v11, -0x1

    invoke-virtual {v8, v2}, Landroid/text/SegmentFinder;->nextEndBoundary(I)I

    move-result v2

    .line 2423
    .end local v11    # "end":I
    .local v2, "end":I
    filled-new-array {v1, v2}, [I

    move-result-object v3

    return-object v3
.end method

.method public final whitelist getRightIndents()[I
    .registers 5

    .line 4522
    iget-object v0, p0, Landroid/text/Layout;->mRightIndents:[I

    if-nez v0, :cond_6

    .line 4523
    const/4 v0, 0x0

    return-object v0

    .line 4525
    :cond_6
    iget-object v0, p0, Landroid/text/Layout;->mRightIndents:[I

    array-length v0, v0

    new-array v0, v0, [I

    .line 4526
    .local v0, "newArray":[I
    iget-object v1, p0, Landroid/text/Layout;->mRightIndents:[I

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4527
    return-object v0
.end method

.method public greylist-max-o getRunRange(I)J
    .registers 12
    .param p1, "offset"    # I

    .line 1484
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 1485
    .local v0, "line":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v1

    .line 1486
    .local v1, "dirs":Landroid/text/Layout$Directions;
    sget-object v2, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_3d

    sget-object v2, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    if-ne v1, v2, :cond_12

    goto :goto_3d

    .line 1489
    :cond_12
    iget-object v2, v1, Landroid/text/Layout$Directions;->mDirections:[I

    .line 1490
    .local v2, "runs":[I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 1491
    .local v4, "lineStart":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_19
    array-length v6, v2

    if-ge v5, v6, :cond_34

    .line 1492
    aget v6, v2, v5

    add-int/2addr v6, v4

    .line 1493
    .local v6, "start":I
    add-int/lit8 v7, v5, 0x1

    aget v7, v2, v7

    const v8, 0x3ffffff

    and-int/2addr v7, v8

    add-int/2addr v7, v6

    .line 1494
    .local v7, "limit":I
    if-lt p1, v6, :cond_31

    if-ge p1, v7, :cond_31

    .line 1495
    invoke-static {v6, v7}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v8

    return-wide v8

    .line 1491
    .end local v6    # "start":I
    .end local v7    # "limit":I
    :cond_31
    add-int/lit8 v5, v5, 0x2

    goto :goto_19

    .line 1499
    .end local v5    # "i":I
    :cond_34
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    invoke-static {v3, v5}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v5

    return-wide v5

    .line 1487
    .end local v2    # "runs":[I
    .end local v4    # "lineStart":I
    :cond_3d
    :goto_3d
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v2

    invoke-static {v3, v2}, Landroid/text/TextUtils;->packRangeInLong(II)J

    move-result-wide v2

    return-wide v2
.end method

.method public whitelist getSecondaryHorizontal(I)F
    .registers 3
    .param p1, "offset"    # I

    .line 1645
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/text/Layout;->getSecondaryHorizontal(IZ)F

    move-result v0

    return v0
.end method

.method public greylist-max-r getSecondaryHorizontal(IZ)F
    .registers 5
    .param p1, "offset"    # I
    .param p2, "clamped"    # Z

    .line 1655
    invoke-virtual {p0, p1}, Landroid/text/Layout;->primaryIsTrailingPrevious(I)Z

    move-result v0

    .line 1656
    .local v0, "trailing":Z
    xor-int/lit8 v1, v0, 0x1

    invoke-direct {p0, p1, v1, p2}, Landroid/text/Layout;->getHorizontal(IZZ)F

    move-result v1

    return v1
.end method

.method public final greylist-max-o getSelection(IILandroid/text/Layout$SelectionRectangleConsumer;)V
    .registers 26
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "consumer"    # Landroid/text/Layout$SelectionRectangleConsumer;

    .line 3076
    move-object/from16 v7, p0

    move/from16 v0, p1

    move/from16 v1, p2

    if-ne v0, v1, :cond_9

    .line 3077
    return-void

    .line 3080
    :cond_9
    if-ge v1, v0, :cond_13

    .line 3081
    move/from16 v2, p2

    .line 3082
    .local v2, "temp":I
    move/from16 v1, p1

    .line 3083
    .end local p2    # "end":I
    .local v1, "end":I
    move v0, v2

    move v8, v0

    move v9, v1

    .end local p1    # "start":I
    .local v0, "start":I
    goto :goto_15

    .line 3080
    .end local v0    # "start":I
    .end local v1    # "end":I
    .end local v2    # "temp":I
    .restart local p1    # "start":I
    .restart local p2    # "end":I
    :cond_13
    move v8, v0

    move v9, v1

    .line 3086
    .end local p1    # "start":I
    .end local p2    # "end":I
    .local v8, "start":I
    .local v9, "end":I
    :goto_15
    invoke-virtual {v7, v8}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v10

    .line 3087
    .local v10, "startline":I
    invoke-virtual {v7, v9}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v11

    .line 3089
    .local v11, "endline":I
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineTop(I)I

    move-result v12

    .line 3090
    .local v12, "top":I
    const/4 v13, 0x0

    invoke-virtual {v7, v11, v13}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v14

    .line 3092
    .local v14, "bottom":I
    if-ne v10, v11, :cond_36

    .line 3093
    move-object/from16 v0, p0

    move v1, v10

    move v2, v8

    move v3, v9

    move v4, v12

    move v5, v14

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Landroid/text/Layout;->addSelection(IIIIILandroid/text/Layout$SelectionRectangleConsumer;)V

    goto/16 :goto_e7

    .line 3095
    :cond_36
    iget v0, v7, Landroid/text/Layout;->mWidth:I

    int-to-float v15, v0

    .line 3097
    .local v15, "width":F
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v3

    .line 3098
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v5

    .line 3097
    move-object/from16 v0, p0

    move v1, v10

    move v2, v8

    move v4, v12

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Landroid/text/Layout;->addSelection(IIIIILandroid/text/Layout$SelectionRectangleConsumer;)V

    .line 3100
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    const/4 v6, -0x1

    if-ne v0, v6, :cond_6b

    .line 3101
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v17

    int-to-float v0, v12

    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v1

    int-to-float v1, v1

    const/16 v21, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, p3

    move/from16 v18, v0

    move/from16 v20, v1

    invoke-interface/range {v16 .. v21}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    move v13, v6

    goto :goto_7e

    .line 3104
    :cond_6b
    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineRight(I)F

    move-result v2

    int-to-float v3, v12

    invoke-virtual {v7, v10}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v0

    int-to-float v5, v0

    const/4 v0, 0x1

    move-object/from16 v1, p3

    move v4, v15

    move v13, v6

    move v6, v0

    invoke-interface/range {v1 .. v6}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    .line 3108
    :goto_7e
    add-int/lit8 v0, v10, 0x1

    .local v0, "i":I
    :goto_80
    if-ge v0, v11, :cond_a8

    .line 3109
    invoke-virtual {v7, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v12

    .line 3110
    invoke-virtual {v7, v0}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v14

    .line 3111
    invoke-virtual {v7, v0}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v1

    if-ne v1, v13, :cond_9b

    .line 3112
    int-to-float v3, v12

    int-to-float v5, v14

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object/from16 v1, p3

    move v4, v15

    invoke-interface/range {v1 .. v6}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    goto :goto_a5

    .line 3114
    :cond_9b
    int-to-float v3, v12

    int-to-float v5, v14

    const/4 v6, 0x1

    const/4 v2, 0x0

    move-object/from16 v1, p3

    move v4, v15

    invoke-interface/range {v1 .. v6}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    .line 3108
    :goto_a5
    add-int/lit8 v0, v0, 0x1

    goto :goto_80

    .line 3118
    .end local v0    # "i":I
    :cond_a8
    invoke-virtual {v7, v11}, Landroid/text/Layout;->getLineTop(I)I

    move-result v12

    .line 3119
    const/4 v0, 0x0

    invoke-virtual {v7, v11, v0}, Landroid/text/Layout;->getLineBottom(IZ)I

    move-result v14

    .line 3121
    invoke-virtual {v7, v11}, Landroid/text/Layout;->getLineStart(I)I

    move-result v2

    move-object/from16 v0, p0

    move v1, v11

    move v3, v9

    move v4, v12

    move v5, v14

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Landroid/text/Layout;->addSelection(IIIIILandroid/text/Layout$SelectionRectangleConsumer;)V

    .line 3123
    invoke-virtual {v7, v11}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    if-ne v0, v13, :cond_d4

    .line 3124
    int-to-float v3, v12

    invoke-virtual {v7, v11}, Landroid/text/Layout;->getLineRight(I)F

    move-result v4

    int-to-float v5, v14

    const/4 v6, 0x0

    move-object/from16 v1, p3

    move v2, v15

    invoke-interface/range {v1 .. v6}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    goto :goto_e7

    .line 3127
    :cond_d4
    int-to-float v0, v12

    invoke-virtual {v7, v11}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v19

    int-to-float v1, v14

    const/16 v21, 0x1

    const/16 v17, 0x0

    move-object/from16 v16, p3

    move/from16 v18, v0

    move/from16 v20, v1

    invoke-interface/range {v16 .. v21}, Landroid/text/Layout$SelectionRectangleConsumer;->accept(FFFFI)V

    .line 3131
    .end local v15    # "width":F
    :goto_e7
    return-void
.end method

.method public whitelist getSelectionPath(IILandroid/graphics/Path;)V
    .registers 5
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "dest"    # Landroid/graphics/Path;

    .line 3059
    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 3060
    new-instance v0, Landroid/text/Layout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Landroid/text/Layout$$ExternalSyntheticLambda0;-><init>(Landroid/graphics/Path;)V

    invoke-virtual {p0, p1, p2, v0}, Landroid/text/Layout;->getSelection(IILandroid/text/Layout$SelectionRectangleConsumer;)V

    .line 3062
    return-void
.end method

.method public whitelist getShiftDrawingOffsetForStartOverhang()Z
    .registers 2

    .line 4582
    iget-boolean v0, p0, Landroid/text/Layout;->mShiftDrawingOffsetForStartOverhang:Z

    return v0
.end method

.method public final whitelist getSpacingAdd()F
    .registers 2

    .line 4368
    invoke-virtual {p0}, Landroid/text/Layout;->getLineSpacingAmount()F

    move-result v0

    return v0
.end method

.method public final whitelist getSpacingMultiplier()F
    .registers 2

    .line 4341
    invoke-virtual {p0}, Landroid/text/Layout;->getLineSpacingMultiplier()F

    move-result v0

    return v0
.end method

.method public blacklist getStartHyphenEdit(I)I
    .registers 3
    .param p1, "line"    # I

    .line 1395
    const/4 v0, 0x0

    return v0
.end method

.method public final whitelist getText()Ljava/lang/CharSequence;
    .registers 2

    .line 4274
    iget-object v0, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final whitelist getTextDirectionHeuristic()Landroid/text/TextDirectionHeuristic;
    .registers 2

    .line 4327
    iget-object v0, p0, Landroid/text/Layout;->mTextDir:Landroid/text/TextDirectionHeuristic;

    return-object v0
.end method

.method public abstract whitelist getTopPadding()I
.end method

.method public whitelist getUseBoundsForWidth()Z
    .registers 2

    .line 4568
    iget-boolean v0, p0, Landroid/text/Layout;->mUseBoundsForWidth:Z

    return v0
.end method

.method public final whitelist getWidth()I
    .registers 2

    .line 4301
    iget v0, p0, Landroid/text/Layout;->mWidth:I

    return v0
.end method

.method public final whitelist increaseWidthTo(I)V
    .registers 4
    .param p1, "wid"    # I

    .line 1208
    iget v0, p0, Landroid/text/Layout;->mWidth:I

    if-lt p1, v0, :cond_7

    .line 1212
    iput p1, p0, Landroid/text/Layout;->mWidth:I

    .line 1213
    return-void

    .line 1209
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "attempted to reduce Layout width"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist isFallbackLineSpacingEnabled()Z
    .registers 2

    .line 4406
    iget-boolean v0, p0, Landroid/text/Layout;->mFallbackLineSpacing:Z

    return v0
.end method

.method public final whitelist isFontPaddingIncluded()Z
    .registers 2

    .line 4393
    iget-boolean v0, p0, Landroid/text/Layout;->mIncludePad:Z

    return v0
.end method

.method public greylist isLevelBoundary(I)Z
    .registers 12
    .param p1, "offset"    # I

    .line 1425
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 1426
    .local v0, "line":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v1

    .line 1427
    .local v1, "dirs":Landroid/text/Layout$Directions;
    sget-object v2, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4c

    sget-object v2, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    if-ne v1, v2, :cond_12

    goto :goto_4c

    .line 1431
    :cond_12
    iget-object v2, v1, Landroid/text/Layout$Directions;->mDirections:[I

    .line 1432
    .local v2, "runs":[I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v4

    .line 1433
    .local v4, "lineStart":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v5

    .line 1434
    .local v5, "lineEnd":I
    const/4 v6, 0x1

    if-eq p1, v4, :cond_30

    if-ne p1, v5, :cond_22

    goto :goto_30

    .line 1440
    :cond_22
    sub-int/2addr p1, v4

    .line 1441
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_24
    array-length v8, v2

    if-ge v7, v8, :cond_2f

    .line 1442
    aget v8, v2, v7

    if-ne p1, v8, :cond_2c

    .line 1443
    return v6

    .line 1441
    :cond_2c
    add-int/lit8 v7, v7, 0x2

    goto :goto_24

    .line 1446
    .end local v7    # "i":I
    :cond_2f
    return v3

    .line 1435
    :cond_30
    :goto_30
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v7

    if-ne v7, v6, :cond_38

    move v7, v3

    goto :goto_39

    :cond_38
    move v7, v6

    .line 1436
    .local v7, "paraLevel":I
    :goto_39
    if-ne p1, v4, :cond_3d

    move v8, v3

    goto :goto_40

    :cond_3d
    array-length v8, v2

    add-int/lit8 v8, v8, -0x2

    .line 1437
    .local v8, "runIndex":I
    :goto_40
    add-int/lit8 v9, v8, 0x1

    aget v9, v2, v9

    ushr-int/lit8 v9, v9, 0x1a

    and-int/lit8 v9, v9, 0x3f

    if-eq v9, v7, :cond_4b

    move v3, v6

    :cond_4b
    return v3

    .line 1428
    .end local v2    # "runs":[I
    .end local v4    # "lineStart":I
    .end local v5    # "lineEnd":I
    .end local v7    # "paraLevel":I
    .end local v8    # "runIndex":I
    :cond_4c
    :goto_4c
    return v3
.end method

.method public whitelist isRtlCharAt(I)Z
    .registers 13
    .param p1, "offset"    # I

    .line 1455
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 1456
    .local v0, "line":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v1

    .line 1457
    .local v1, "dirs":Landroid/text/Layout$Directions;
    sget-object v2, Landroid/text/Layout;->DIRS_ALL_LEFT_TO_RIGHT:Landroid/text/Layout$Directions;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_e

    .line 1458
    return v3

    .line 1460
    :cond_e
    sget-object v2, Landroid/text/Layout;->DIRS_ALL_RIGHT_TO_LEFT:Landroid/text/Layout$Directions;

    const/4 v4, 0x1

    if-ne v1, v2, :cond_14

    .line 1461
    return v4

    .line 1463
    :cond_14
    iget-object v2, v1, Landroid/text/Layout$Directions;->mDirections:[I

    .line 1464
    .local v2, "runs":[I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v5

    .line 1465
    .local v5, "lineStart":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1b
    array-length v7, v2

    if-ge v6, v7, :cond_3f

    .line 1466
    aget v7, v2, v6

    add-int/2addr v7, v5

    .line 1467
    .local v7, "start":I
    add-int/lit8 v8, v6, 0x1

    aget v8, v2, v8

    const v9, 0x3ffffff

    and-int/2addr v8, v9

    add-int/2addr v8, v7

    .line 1468
    .local v8, "limit":I
    if-lt p1, v7, :cond_3c

    if-ge p1, v8, :cond_3c

    .line 1469
    add-int/lit8 v9, v6, 0x1

    aget v9, v2, v9

    ushr-int/lit8 v9, v9, 0x1a

    and-int/lit8 v9, v9, 0x3f

    .line 1470
    .local v9, "level":I
    and-int/lit8 v10, v9, 0x1

    if-eqz v10, :cond_3b

    move v3, v4

    :cond_3b
    return v3

    .line 1465
    .end local v7    # "start":I
    .end local v8    # "limit":I
    .end local v9    # "level":I
    :cond_3c
    add-int/lit8 v6, v6, 0x2

    goto :goto_1b

    .line 1474
    .end local v6    # "i":I
    :cond_3f
    return v3
.end method

.method protected final whitelist isSpanned()Z
    .registers 2

    .line 3379
    iget-boolean v0, p0, Landroid/text/Layout;->mSpannedText:Z

    return v0
.end method

.method public greylist-max-o primaryIsTrailingPrevious(I)Z
    .registers 14
    .param p1, "offset"    # I

    .line 1531
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 1532
    .local v0, "line":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v1

    .line 1533
    .local v1, "lineStart":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v2

    .line 1534
    .local v2, "lineEnd":I
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v3

    iget-object v3, v3, Landroid/text/Layout$Directions;->mDirections:[I

    .line 1536
    .local v3, "runs":[I
    const/4 v4, -0x1

    .line 1537
    .local v4, "levelAt":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_14
    array-length v6, v3

    const v7, 0x3ffffff

    const/4 v8, 0x0

    if-ge v5, v6, :cond_3a

    .line 1538
    aget v6, v3, v5

    add-int/2addr v6, v1

    .line 1539
    .local v6, "start":I
    add-int/lit8 v9, v5, 0x1

    aget v9, v3, v9

    and-int/2addr v9, v7

    add-int/2addr v9, v6

    .line 1540
    .local v9, "limit":I
    if-le v9, v2, :cond_27

    .line 1541
    move v9, v2

    .line 1543
    :cond_27
    if-lt p1, v6, :cond_37

    if-ge p1, v9, :cond_37

    .line 1544
    if-le p1, v6, :cond_2e

    .line 1546
    return v8

    .line 1548
    :cond_2e
    add-int/lit8 v10, v5, 0x1

    aget v10, v3, v10

    ushr-int/lit8 v10, v10, 0x1a

    and-int/lit8 v4, v10, 0x3f

    .line 1549
    goto :goto_3a

    .line 1537
    .end local v6    # "start":I
    .end local v9    # "limit":I
    :cond_37
    add-int/lit8 v5, v5, 0x2

    goto :goto_14

    .line 1552
    .end local v5    # "i":I
    :cond_3a
    :goto_3a
    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ne v4, v5, :cond_48

    .line 1554
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v5

    if-ne v5, v6, :cond_46

    move v5, v8

    goto :goto_47

    :cond_46
    move v5, v6

    :goto_47
    move v4, v5

    .line 1558
    :cond_48
    const/4 v5, -0x1

    .line 1559
    .local v5, "levelBefore":I
    if-ne p1, v1, :cond_56

    .line 1560
    invoke-virtual {p0, v0}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v7

    if-ne v7, v6, :cond_53

    move v7, v8

    goto :goto_54

    :cond_53
    move v7, v6

    :goto_54
    move v5, v7

    goto :goto_78

    .line 1562
    :cond_56
    add-int/lit8 p1, p1, -0x1

    .line 1563
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_59
    array-length v10, v3

    if-ge v9, v10, :cond_78

    .line 1564
    aget v10, v3, v9

    add-int/2addr v10, v1

    .line 1565
    .local v10, "start":I
    add-int/lit8 v11, v9, 0x1

    aget v11, v3, v11

    and-int/2addr v11, v7

    add-int/2addr v11, v10

    .line 1566
    .local v11, "limit":I
    if-le v11, v2, :cond_68

    .line 1567
    move v11, v2

    .line 1569
    :cond_68
    if-lt p1, v10, :cond_75

    if-ge p1, v11, :cond_75

    .line 1570
    add-int/lit8 v7, v9, 0x1

    aget v7, v3, v7

    ushr-int/lit8 v7, v7, 0x1a

    and-int/lit8 v5, v7, 0x3f

    .line 1571
    goto :goto_78

    .line 1563
    .end local v10    # "start":I
    .end local v11    # "limit":I
    :cond_75
    add-int/lit8 v9, v9, 0x2

    goto :goto_59

    .line 1576
    .end local v9    # "i":I
    :cond_78
    :goto_78
    if-ge v5, v4, :cond_7b

    move v8, v6

    :cond_7b
    return v8
.end method

.method public greylist-max-o primaryIsTrailingPreviousAllLineOffsets(I)[Z
    .registers 14
    .param p1, "line"    # I

    .line 1588
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineStart(I)I

    move-result v0

    .line 1589
    .local v0, "lineStart":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v1

    .line 1590
    .local v1, "lineEnd":I
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getLineDirections(I)Landroid/text/Layout$Directions;

    move-result-object v2

    iget-object v2, v2, Landroid/text/Layout$Directions;->mDirections:[I

    .line 1592
    .local v2, "runs":[I
    sub-int v3, v1, v0

    const/4 v4, 0x1

    add-int/2addr v3, v4

    new-array v3, v3, [Z

    .line 1594
    .local v3, "trailing":[Z
    sub-int v5, v1, v0

    add-int/2addr v5, v4

    new-array v5, v5, [B

    .line 1595
    .local v5, "level":[B
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1a
    array-length v7, v2

    if-ge v6, v7, :cond_40

    .line 1596
    aget v7, v2, v6

    add-int/2addr v7, v0

    .line 1597
    .local v7, "start":I
    add-int/lit8 v8, v6, 0x1

    aget v8, v2, v8

    const v9, 0x3ffffff

    and-int/2addr v8, v9

    add-int/2addr v8, v7

    .line 1598
    .local v8, "limit":I
    if-le v8, v1, :cond_2c

    .line 1599
    move v8, v1

    .line 1601
    :cond_2c
    if-ne v8, v7, :cond_2f

    .line 1602
    goto :goto_3d

    .line 1604
    :cond_2f
    sub-int v9, v8, v0

    sub-int/2addr v9, v4

    add-int/lit8 v10, v6, 0x1

    aget v10, v2, v10

    ushr-int/lit8 v10, v10, 0x1a

    and-int/lit8 v10, v10, 0x3f

    int-to-byte v10, v10

    aput-byte v10, v5, v9

    .line 1595
    .end local v7    # "start":I
    .end local v8    # "limit":I
    :goto_3d
    add-int/lit8 v6, v6, 0x2

    goto :goto_1a

    .line 1608
    .end local v6    # "i":I
    :cond_40
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_41
    array-length v7, v2

    if-ge v6, v7, :cond_6c

    .line 1609
    aget v7, v2, v6

    add-int/2addr v7, v0

    .line 1610
    .restart local v7    # "start":I
    add-int/lit8 v8, v6, 0x1

    aget v8, v2, v8

    ushr-int/lit8 v8, v8, 0x1a

    and-int/lit8 v8, v8, 0x3f

    int-to-byte v8, v8

    .line 1611
    .local v8, "currentLevel":B
    sub-int v9, v7, v0

    const/4 v10, 0x0

    if-ne v7, v0, :cond_5f

    .line 1612
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v11

    if-ne v11, v4, :cond_5d

    move v11, v10

    goto :goto_64

    :cond_5d
    move v11, v4

    goto :goto_64

    .line 1613
    :cond_5f
    sub-int v11, v7, v0

    sub-int/2addr v11, v4

    aget-byte v11, v5, v11

    :goto_64
    if-le v8, v11, :cond_67

    move v10, v4

    :cond_67
    aput-boolean v10, v3, v9

    .line 1608
    .end local v7    # "start":I
    .end local v8    # "currentLevel":B
    add-int/lit8 v6, v6, 0x2

    goto :goto_41

    .line 1616
    .end local v6    # "i":I
    :cond_6c
    return-object v3
.end method

.method greylist-max-o replaceWith(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FF)V
    .registers 10
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "paint"    # Landroid/text/TextPaint;
    .param p3, "width"    # I
    .param p4, "align"    # Landroid/text/Layout$Alignment;
    .param p5, "spacingmult"    # F
    .param p6, "spacingadd"    # F

    .line 424
    if-ltz p3, :cond_16

    .line 428
    iput-object p1, p0, Landroid/text/Layout;->mText:Ljava/lang/CharSequence;

    .line 429
    iput-object p2, p0, Landroid/text/Layout;->mPaint:Landroid/text/TextPaint;

    .line 430
    iput p3, p0, Landroid/text/Layout;->mWidth:I

    .line 431
    iput-object p4, p0, Landroid/text/Layout;->mAlignment:Landroid/text/Layout$Alignment;

    .line 432
    iput p5, p0, Landroid/text/Layout;->mSpacingMult:F

    .line 433
    iput p6, p0, Landroid/text/Layout;->mSpacingAdd:F

    .line 434
    instance-of v0, p1, Landroid/text/Spanned;

    iput-boolean v0, p0, Landroid/text/Layout;->mSpannedText:Z

    .line 435
    invoke-direct {p0}, Landroid/text/Layout;->initSpanColors()V

    .line 436
    return-void

    .line 425
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Layout: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " < 0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-r shouldClampCursor(I)Z
    .registers 5
    .param p1, "line"    # I

    .line 2932
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_18

    .line 2938
    return v1

    .line 2934
    :sswitch_e
    return v2

    .line 2936
    :sswitch_f
    invoke-virtual {p0, p1}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v0

    if-lez v0, :cond_16

    move v1, v2

    :cond_16
    return v1

    nop

    :sswitch_data_18
    .sparse-switch
        0x0 -> :sswitch_f
        0x3 -> :sswitch_e
    .end sparse-switch
.end method
