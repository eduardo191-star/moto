.class public final Landroid/graphics/pdf/component/PdfPagePathObject;
.super Landroid/graphics/pdf/component/PdfPageObject;
.source "PdfPagePathObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/component/PdfPagePathObject$RenderMode;
    }
.end annotation


# static fields
.field public static final whitelist RENDER_MODE_FILL:I = 0x0

.field public static final whitelist RENDER_MODE_FILL_STROKE:I = 0x2

.field public static final whitelist RENDER_MODE_STROKE:I = 0x1

.field public static final whitelist RENDER_MODE_UNKNOWN:I = -0x1


# instance fields
.field private blacklist mFillColor:I

.field private final blacklist mPath:Landroid/graphics/Path;

.field private blacklist mRenderMode:I

.field private blacklist mStrokeColor:I

.field private blacklist mStrokeWidth:F


# direct methods
.method public constructor whitelist <init>(Landroid/graphics/Path;)V
    .registers 3
    .param p1, "path"    # Landroid/graphics/Path;

    .line 71
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/graphics/pdf/component/PdfPageObject;-><init>(I)V

    .line 72
    const-string v0, "Path should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 73
    iput-object p1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mPath:Landroid/graphics/Path;

    .line 74
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mRenderMode:I

    .line 75
    const/high16 v0, -0x1000000

    iput v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mFillColor:I

    .line 76
    return-void
.end method

.method private blacklist isValidRenderMode(I)Z
    .registers 4
    .param p1, "renderMode"    # I

    .line 193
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

    .line 140
    iget v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mFillColor:I

    return v0
.end method

.method public whitelist getRenderMode()I
    .registers 2

    .line 164
    iget v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mRenderMode:I

    return v0
.end method

.method public whitelist getStrokeColor()I
    .registers 2

    .line 99
    iget v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mStrokeColor:I

    return v0
.end method

.method public whitelist getStrokeWidth()F
    .registers 2

    .line 121
    iget v0, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mStrokeWidth:F

    return v0
.end method

.method public whitelist setFillColor(I)V
    .registers 2
    .param p1, "fillColor"    # I

    .line 153
    iput p1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mFillColor:I

    .line 154
    return-void
.end method

.method public whitelist setRenderMode(I)V
    .registers 4
    .param p1, "renderMode"    # I

    .line 174
    invoke-direct {p0, p1}, Landroid/graphics/pdf/component/PdfPagePathObject;->isValidRenderMode(I)Z

    move-result v0

    const-string v1, "RenderMode is invalid"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 175
    iput p1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mRenderMode:I

    .line 176
    return-void
.end method

.method public whitelist setStrokeColor(I)V
    .registers 2
    .param p1, "strokeColor"    # I

    .line 112
    iput p1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mStrokeColor:I

    .line 113
    return-void
.end method

.method public whitelist setStrokeWidth(F)V
    .registers 2
    .param p1, "strokeWidth"    # F

    .line 130
    iput p1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mStrokeWidth:F

    .line 131
    return-void
.end method

.method public whitelist toPath()Landroid/graphics/Path;
    .registers 3

    .line 90
    new-instance v0, Landroid/graphics/Path;

    iget-object v1, p0, Landroid/graphics/pdf/component/PdfPagePathObject;->mPath:Landroid/graphics/Path;

    invoke-direct {v0, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    return-object v0
.end method
