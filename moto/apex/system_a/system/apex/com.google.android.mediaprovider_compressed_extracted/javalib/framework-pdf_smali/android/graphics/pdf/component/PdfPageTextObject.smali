.class public final Landroid/graphics/pdf/component/PdfPageTextObject;
.super Landroid/graphics/pdf/component/PdfPageObject;
.source "PdfPageTextObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/component/PdfPageTextObject$RenderMode;
    }
.end annotation


# static fields
.field public static final whitelist RENDER_MODE_FILL:I = 0x0

.field public static final whitelist RENDER_MODE_FILL_STROKE:I = 0x2

.field public static final whitelist RENDER_MODE_STROKE:I = 0x1

.field public static final whitelist RENDER_MODE_UNKNOWN:I = -0x1


# instance fields
.field private blacklist mFillColor:I

.field private final blacklist mFont:Landroid/graphics/pdf/component/PdfPageTextObjectFont;

.field private final blacklist mFontSize:F

.field private blacklist mRenderMode:I

.field private blacklist mStrokeColor:I

.field private blacklist mStrokeWidth:F

.field private blacklist mText:Ljava/lang/String;


# direct methods
.method public constructor whitelist <init>(Ljava/lang/String;Landroid/graphics/pdf/component/PdfPageTextObjectFont;F)V
    .registers 5
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "font"    # Landroid/graphics/pdf/component/PdfPageTextObjectFont;
    .param p3, "fontSize"    # F

    .line 75
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/graphics/pdf/component/PdfPageObject;-><init>(I)V

    .line 40
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeWidth:F

    .line 76
    const-string v0, "Text should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 77
    const-string v0, "Font should not be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 78
    iput-object p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mText:Ljava/lang/String;

    .line 79
    iput-object p2, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFont:Landroid/graphics/pdf/component/PdfPageTextObjectFont;

    .line 80
    iput p3, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFontSize:F

    .line 81
    const/high16 v0, -0x1000000

    iput v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeColor:I

    .line 82
    iput v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFillColor:I

    .line 83
    invoke-static {}, Landroid/graphics/pdf/flags/Flags;->enableEditPdfPageObjects()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 84
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mRenderMode:I

    .line 86
    :cond_27
    return-void
.end method

.method private blacklist isValidRenderMode(I)Z
    .registers 4
    .param p1, "renderMode"    # I

    .line 222
    const/4 v0, 0x1

    if-eqz p1, :cond_a

    if-eq p1, v0, :cond_a

    const/4 v1, 0x2

    if-ne p1, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :cond_a
    :goto_a
    return v0
.end method


# virtual methods
.method public whitelist getFillColor()I
    .registers 2

    .line 134
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFillColor:I

    return v0
.end method

.method public whitelist getFont()Landroid/graphics/pdf/component/PdfPageTextObjectFont;
    .registers 3

    .line 124
    new-instance v0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;

    iget-object v1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFont:Landroid/graphics/pdf/component/PdfPageTextObjectFont;

    invoke-direct {v0, v1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;-><init>(Landroid/graphics/pdf/component/PdfPageTextObjectFont;)V

    return-object v0
.end method

.method public whitelist getFontSize()F
    .registers 2

    .line 114
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFontSize:F

    return v0
.end method

.method public whitelist getRenderMode()I
    .registers 2

    .line 193
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mRenderMode:I

    return v0
.end method

.method public whitelist getStrokeColor()I
    .registers 2

    .line 173
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeColor:I

    return v0
.end method

.method public whitelist getStrokeWidth()F
    .registers 2

    .line 154
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeWidth:F

    return v0
.end method

.method public whitelist getText()Ljava/lang/String;
    .registers 2

    .line 95
    iget-object v0, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist setFillColor(I)V
    .registers 2
    .param p1, "fillColor"    # I

    .line 145
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mFillColor:I

    .line 146
    return-void
.end method

.method public whitelist setRenderMode(I)V
    .registers 4
    .param p1, "renderMode"    # I

    .line 203
    invoke-direct {p0, p1}, Landroid/graphics/pdf/component/PdfPageTextObject;->isValidRenderMode(I)Z

    move-result v0

    const-string v1, "RenderMode is invalid"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 204
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mRenderMode:I

    .line 205
    return-void
.end method

.method public whitelist setStrokeColor(I)V
    .registers 2
    .param p1, "strokeColor"    # I

    .line 184
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeColor:I

    .line 185
    return-void
.end method

.method public whitelist setStrokeWidth(F)V
    .registers 2
    .param p1, "strokeWidth"    # F

    .line 163
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mStrokeWidth:F

    .line 164
    return-void
.end method

.method public whitelist setText(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 104
    const-string v0, "Text should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 105
    iput-object p1, p0, Landroid/graphics/pdf/component/PdfPageTextObject;->mText:Ljava/lang/String;

    .line 106
    return-void
.end method
