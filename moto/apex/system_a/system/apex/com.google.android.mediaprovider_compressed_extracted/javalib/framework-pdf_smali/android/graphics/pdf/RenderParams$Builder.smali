.class public final Landroid/graphics/pdf/RenderParams$Builder;
.super Ljava/lang/Object;
.source "RenderParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/graphics/pdf/RenderParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mRenderFlags:I

.field private blacklist mRenderFormContentMode:I

.field private final blacklist mRenderMode:I


# direct methods
.method public constructor whitelist <init>(I)V
    .registers 3
    .param p1, "renderMode"    # I

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    const/4 v0, 0x3

    iput v0, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFormContentMode:I

    .line 202
    iput p1, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderMode:I

    .line 203
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/graphics/pdf/RenderParams;
    .registers 6

    .line 286
    new-instance v0, Landroid/graphics/pdf/RenderParams;

    iget v1, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderMode:I

    iget v2, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFlags:I

    iget v3, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFormContentMode:I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/pdf/RenderParams;-><init>(IIILandroid/graphics/pdf/RenderParams-IA;)V

    return-object v0
.end method

.method public whitelist setRenderFlags(I)Landroid/graphics/pdf/RenderParams$Builder;
    .registers 3
    .param p1, "renderFlags"    # I

    .line 216
    invoke-static {}, Landroid/graphics/pdf/RenderParams;->-$$Nest$smgetRenderMask()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/graphics/pdf/RenderParams$Builder;->setRenderFlags(II)Landroid/graphics/pdf/RenderParams$Builder;

    .line 217
    return-object p0
.end method

.method public whitelist setRenderFlags(II)Landroid/graphics/pdf/RenderParams$Builder;
    .registers 5
    .param p1, "renderFlags"    # I
    .param p2, "mask"    # I

    .line 249
    invoke-static {}, Landroid/graphics/pdf/RenderParams;->-$$Nest$smgetRenderMask()I

    move-result v0

    and-int/2addr p2, v0

    .line 252
    and-int/2addr p1, p2

    .line 255
    iget v0, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFlags:I

    not-int v1, p2

    and-int/2addr v0, v1

    or-int/2addr v0, p1

    iput v0, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFlags:I

    .line 256
    return-object p0
.end method

.method public whitelist setRenderFormContentMode(I)Landroid/graphics/pdf/RenderParams$Builder;
    .registers 2
    .param p1, "renderFormContentMode"    # I

    .line 275
    iput p1, p0, Landroid/graphics/pdf/RenderParams$Builder;->mRenderFormContentMode:I

    .line 276
    return-object p0
.end method
