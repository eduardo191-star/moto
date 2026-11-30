.class Landroid/text/Layout$1;
.super Ljava/lang/Object;
.source "Layout.java"

# interfaces
.implements Landroid/text/Layout$CharacterBoundsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/text/Layout;->drawHighContrastBackground(Landroid/graphics/Canvas;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field blacklist mLastColor:I

.field blacklist mLastLineNum:I

.field final blacklist mLineBackground:Landroid/graphics/RectF;

.field final synthetic blacklist this$0:Landroid/text/Layout;

.field final synthetic blacklist val$bgPaint:Landroid/graphics/Paint;

.field final synthetic blacklist val$canvas:Landroid/graphics/Canvas;

.field final synthetic blacklist val$originalTextColor:I

.field final synthetic blacklist val$padding:F


# direct methods
.method constructor blacklist <init>(Landroid/text/Layout;ILandroid/graphics/Paint;FLandroid/graphics/Canvas;)V
    .registers 6
    .param p1, "this$0"    # Landroid/text/Layout;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1050
    iput-object p1, p0, Landroid/text/Layout$1;->this$0:Landroid/text/Layout;

    iput p2, p0, Landroid/text/Layout$1;->val$originalTextColor:I

    iput-object p3, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    iput p4, p0, Landroid/text/Layout$1;->val$padding:F

    iput-object p5, p0, Landroid/text/Layout$1;->val$canvas:Landroid/graphics/Canvas;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1051
    const/4 p2, -0x1

    iput p2, p0, Landroid/text/Layout$1;->mLastLineNum:I

    .line 1052
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    .line 1054
    iget p2, p0, Landroid/text/Layout$1;->val$originalTextColor:I

    iput p2, p0, Landroid/text/Layout$1;->mLastColor:I

    return-void
.end method

.method private blacklist determineContrastingBackgroundColor(I)I
    .registers 5
    .param p1, "index"    # I

    .line 1090
    iget-object v0, p0, Landroid/text/Layout$1;->this$0:Landroid/text/Layout;

    invoke-static {v0}, Landroid/text/Layout;->-$$Nest$fgetmSpannedText(Landroid/text/Layout;)Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Landroid/text/Layout$1;->this$0:Landroid/text/Layout;

    invoke-static {v0}, Landroid/text/Layout;->-$$Nest$fgetmSpanColors(Landroid/text/Layout;)Landroid/text/SpanColors;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_3e

    .line 1099
    :cond_11
    iget-object v0, p0, Landroid/text/Layout$1;->this$0:Landroid/text/Layout;

    invoke-static {v0}, Landroid/text/Layout;->-$$Nest$fgetmSpanColors(Landroid/text/Layout;)Landroid/text/SpanColors;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/SpanColors;->getColorAt(I)I

    move-result v0

    .line 1100
    .local v0, "textColor":I
    if-nez v0, :cond_1f

    .line 1101
    iget v0, p0, Landroid/text/Layout$1;->val$originalTextColor:I

    .line 1103
    :cond_1f
    iget v1, p0, Landroid/text/Layout$1;->mLastColor:I

    if-eq v0, v1, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    .line 1104
    .local v1, "hasColorChanged":Z
    :goto_26
    if-eqz v1, :cond_37

    .line 1105
    iput v0, p0, Landroid/text/Layout$1;->mLastColor:I

    .line 1107
    iget-object v2, p0, Landroid/text/Layout$1;->this$0:Landroid/text/Layout;

    invoke-static {v2, v0}, Landroid/text/Layout;->-$$Nest$misHighContrastTextDark(Landroid/text/Layout;I)Z

    move-result v2

    if-eqz v2, :cond_34

    const/4 v2, -0x1

    goto :goto_36

    :cond_34
    const/high16 v2, -0x1000000

    :goto_36
    return v2

    .line 1110
    :cond_37
    iget-object v2, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getColor()I

    move-result v2

    return v2

    .line 1092
    .end local v0    # "textColor":I
    .end local v1    # "hasColorChanged":Z
    :cond_3e
    :goto_3e
    iget-object v0, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method private blacklist drawRect()V
    .registers 4

    .line 1083
    iget-object v0, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 1084
    iget-object v0, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    iget v1, p0, Landroid/text/Layout$1;->val$padding:F

    neg-float v1, v1

    iget v2, p0, Landroid/text/Layout$1;->val$padding:F

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 1085
    iget-object v0, p0, Landroid/text/Layout$1;->val$canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    iget-object v2, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1087
    :cond_1c
    return-void
.end method


# virtual methods
.method public blacklist onCharacterBounds(IIFFFF)V
    .registers 10
    .param p1, "index"    # I
    .param p2, "lineNum"    # I
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "right"    # F
    .param p6, "bottom"    # F

    .line 1060
    invoke-direct {p0, p1}, Landroid/text/Layout$1;->determineContrastingBackgroundColor(I)I

    move-result v0

    .line 1061
    .local v0, "newBackground":I
    iget-object v1, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    if-eq v0, v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 1063
    .local v1, "hasBgColorChanged":Z
    :goto_f
    iget v2, p0, Landroid/text/Layout$1;->mLastLineNum:I

    if-ne p2, v2, :cond_1c

    if-eqz v1, :cond_16

    goto :goto_1c

    .line 1073
    :cond_16
    iget-object v2, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    invoke-virtual {v2, p3, p4, p5, p6}, Landroid/graphics/RectF;->union(FFFF)V

    goto :goto_2d

    .line 1065
    :cond_1c
    :goto_1c
    invoke-direct {p0}, Landroid/text/Layout$1;->drawRect()V

    .line 1066
    iget-object v2, p0, Landroid/text/Layout$1;->mLineBackground:Landroid/graphics/RectF;

    invoke-virtual {v2, p3, p4, p5, p6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1067
    iput p2, p0, Landroid/text/Layout$1;->mLastLineNum:I

    .line 1069
    if-eqz v1, :cond_2d

    .line 1070
    iget-object v2, p0, Landroid/text/Layout$1;->val$bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1075
    :cond_2d
    :goto_2d
    return-void
.end method

.method public blacklist onEnd()V
    .registers 1

    .line 1079
    invoke-direct {p0}, Landroid/text/Layout$1;->drawRect()V

    .line 1080
    return-void
.end method
