.class public final Landroid/graphics/pdf/component/FreeTextAnnotation;
.super Landroid/graphics/pdf/component/PdfAnnotation;
.source "FreeTextAnnotation.java"


# instance fields
.field private blacklist mBackgroundColor:I

.field private blacklist mBounds:Landroid/graphics/RectF;

.field private blacklist mTextColor:I

.field private blacklist mTextContent:Ljava/lang/String;


# direct methods
.method public constructor whitelist <init>(Landroid/graphics/RectF;Ljava/lang/String;)V
    .registers 4
    .param p1, "bounds"    # Landroid/graphics/RectF;
    .param p2, "textContent"    # Ljava/lang/String;

    .line 58
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/graphics/pdf/component/PdfAnnotation;-><init>(I)V

    .line 59
    const-string v0, "Bounds should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 60
    const-string v0, "Text content should not be null"

    invoke-static {p2, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 61
    iput-object p1, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBounds:Landroid/graphics/RectF;

    .line 62
    iput-object p2, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextContent:Ljava/lang/String;

    .line 63
    const/high16 v0, -0x1000000

    iput v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextColor:I

    .line 64
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBackgroundColor:I

    .line 65
    return-void
.end method


# virtual methods
.method public whitelist getBackgroundColor()I
    .registers 2

    .line 141
    iget v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBackgroundColor:I

    return v0
.end method

.method public whitelist getBounds()Landroid/graphics/RectF;
    .registers 2

    .line 83
    iget-object v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBounds:Landroid/graphics/RectF;

    return-object v0
.end method

.method public whitelist getTextColor()I
    .registers 2

    .line 123
    iget v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextColor:I

    return v0
.end method

.method public whitelist getTextContent()Ljava/lang/String;
    .registers 2

    .line 102
    iget-object v0, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextContent:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist setBackgroundColor(I)V
    .registers 2
    .param p1, "color"    # I

    .line 132
    iput p1, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBackgroundColor:I

    .line 133
    return-void
.end method

.method public whitelist setBounds(Landroid/graphics/RectF;)V
    .registers 3
    .param p1, "bounds"    # Landroid/graphics/RectF;

    .line 73
    const-string v0, "Bounds should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 74
    iput-object p1, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mBounds:Landroid/graphics/RectF;

    .line 75
    return-void
.end method

.method public whitelist setTextColor(I)V
    .registers 2
    .param p1, "color"    # I

    .line 114
    iput p1, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextColor:I

    .line 115
    return-void
.end method

.method public whitelist setTextContent(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .line 92
    const-string v0, "Text should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 93
    iput-object p1, p0, Landroid/graphics/pdf/component/FreeTextAnnotation;->mTextContent:Ljava/lang/String;

    .line 94
    return-void
.end method
