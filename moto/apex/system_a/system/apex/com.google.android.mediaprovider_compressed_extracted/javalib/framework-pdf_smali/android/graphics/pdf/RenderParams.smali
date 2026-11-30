.class public final Landroid/graphics/pdf/RenderParams;
.super Ljava/lang/Object;
.source "RenderParams.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/RenderParams$Builder;,
        Landroid/graphics/pdf/RenderParams$RenderFormContentMode;,
        Landroid/graphics/pdf/RenderParams$RenderFlags;,
        Landroid/graphics/pdf/RenderParams$RenderMode;
    }
.end annotation


# static fields
.field public static final whitelist FLAG_RENDER_FREETEXT_ANNOTATIONS:I = 0x10

.field public static final whitelist FLAG_RENDER_HIGHLIGHT_ANNOTATIONS:I = 0x4

.field public static final whitelist FLAG_RENDER_STAMP_ANNOTATIONS:I = 0x8

.field public static final whitelist FLAG_RENDER_TEXT_ANNOTATIONS:I = 0x2

.field public static final whitelist RENDER_FORM_CONTENT_DEFAULT:I = 0x3

.field public static final whitelist RENDER_FORM_CONTENT_DISABLED:I = 0x2

.field public static final whitelist RENDER_FORM_CONTENT_ENABLED:I = 0x1

.field public static final whitelist RENDER_MODE_FOR_DISPLAY:I = 0x1

.field public static final whitelist RENDER_MODE_FOR_PRINT:I = 0x2


# instance fields
.field private final blacklist mRenderFlags:I

.field private final blacklist mRenderFormContentMode:I

.field private final blacklist mRenderMode:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smgetRenderMask()I
    .registers 1

    invoke-static {}, Landroid/graphics/pdf/RenderParams;->getRenderMask()I

    move-result v0

    return v0
.end method

.method private constructor blacklist <init>(III)V
    .registers 4
    .param p1, "renderMode"    # I
    .param p2, "renderFlags"    # I
    .param p3, "renderFormContentMode"    # I

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput p1, p0, Landroid/graphics/pdf/RenderParams;->mRenderMode:I

    .line 106
    iput p2, p0, Landroid/graphics/pdf/RenderParams;->mRenderFlags:I

    .line 107
    iput p3, p0, Landroid/graphics/pdf/RenderParams;->mRenderFormContentMode:I

    .line 108
    return-void
.end method

.method synthetic constructor blacklist <init>(IIILandroid/graphics/pdf/RenderParams-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/graphics/pdf/RenderParams;-><init>(III)V

    return-void
.end method

.method private static blacklist getRenderMask()I
    .registers 2

    .line 111
    const/4 v0, 0x6

    .line 112
    .local v0, "renderMask":I
    invoke-static {}, Landroid/graphics/pdf/flags/readonly/Flags;->enableEditPdfTextAnnotations()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 113
    or-int/lit8 v0, v0, 0x10

    .line 115
    :cond_9
    invoke-static {}, Landroid/graphics/pdf/flags/readonly/Flags;->enableEditPdfStampAnnotations()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 116
    or-int/lit8 v0, v0, 0x8

    .line 118
    :cond_11
    return v0
.end method


# virtual methods
.method public blacklist getRenderAnnotations()I
    .registers 3

    .line 150
    iget v0, p0, Landroid/graphics/pdf/RenderParams;->mRenderFlags:I

    invoke-static {}, Landroid/graphics/pdf/RenderParams;->getRenderMask()I

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method

.method public whitelist getRenderFlags()I
    .registers 2

    .line 134
    iget v0, p0, Landroid/graphics/pdf/RenderParams;->mRenderFlags:I

    return v0
.end method

.method public whitelist getRenderFormContentMode()I
    .registers 2

    .line 145
    iget v0, p0, Landroid/graphics/pdf/RenderParams;->mRenderFormContentMode:I

    return v0
.end method

.method public whitelist getRenderMode()I
    .registers 2

    .line 126
    iget v0, p0, Landroid/graphics/pdf/RenderParams;->mRenderMode:I

    return v0
.end method
