.class public final Landroidx/window/extensions/embedding/DividerAttributes$Builder;
.super Ljava/lang/Object;
.source "DividerAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/DividerAttributes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mDividerColor:I

.field private final mDividerType:I

.field private mIsDraggingToFullscreenAllowed:Z

.field private mPrimaryMaxRatio:F

.field private mPrimaryMinRatio:F

.field private mWidthDp:I


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "dividerType"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    const/4 v0, -0x1

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mWidthDp:I

    .line 272
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMinRatio:F

    .line 274
    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMaxRatio:F

    .line 276
    const/high16 v0, -0x1000000

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerColor:I

    .line 278
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mIsDraggingToFullscreenAllowed:Z

    .line 288
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerType:I

    .line 289
    return-void
.end method

.method public constructor <init>(Landroidx/window/extensions/embedding/DividerAttributes;)V
    .registers 3
    .param p1, "original"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    const/4 v0, -0x1

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mWidthDp:I

    .line 272
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMinRatio:F

    .line 274
    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMaxRatio:F

    .line 276
    const/high16 v0, -0x1000000

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerColor:I

    .line 278
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mIsDraggingToFullscreenAllowed:Z

    .line 299
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$000(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerType:I

    .line 301
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$100(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mWidthDp:I

    .line 302
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$200(Landroidx/window/extensions/embedding/DividerAttributes;)F

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMinRatio:F

    .line 303
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$300(Landroidx/window/extensions/embedding/DividerAttributes;)F

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMaxRatio:F

    .line 304
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$400(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerColor:I

    .line 305
    # getter for: Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z
    invoke-static {p1}, Landroidx/window/extensions/embedding/DividerAttributes;->access$500(Landroidx/window/extensions/embedding/DividerAttributes;)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mIsDraggingToFullscreenAllowed:Z

    .line 306
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/DividerAttributes;
    .registers 10
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 416
    new-instance v8, Landroidx/window/extensions/embedding/DividerAttributes;

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerType:I

    iget v2, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mWidthDp:I

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMinRatio:F

    iget v4, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMaxRatio:F

    iget v5, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerColor:I

    iget-boolean v6, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mIsDraggingToFullscreenAllowed:Z

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroidx/window/extensions/embedding/DividerAttributes;-><init>(IIFFIZLandroidx/window/extensions/embedding/DividerAttributes$1;)V

    return-object v8
.end method

.method public setDividerColor(I)Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    .registers 2
    .param p1, "dividerColor"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 392
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mDividerColor:I

    .line 393
    return-object p0
.end method

.method public setDraggingToFullscreenAllowed(Z)Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    .registers 2
    .param p1, "isDraggingToFullscreenAllowed"    # Z
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x7
    .end annotation

    .line 403
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mIsDraggingToFullscreenAllowed:Z

    .line 404
    return-object p0
.end method

.method public setPrimaryMaxRatio(F)Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    .registers 6
    .param p1, "primaryMaxRatio"    # F
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 376
    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1d

    float-to-double v0, p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_15

    float-to-double v0, p1

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-lez v0, :cond_15

    goto :goto_1d

    .line 378
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "primaryMaxRatio must be in (0.0, 1.0] or RATIO_SYSTEM_DEFAULT."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 381
    :cond_1d
    :goto_1d
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMaxRatio:F

    .line 382
    return-object p0
.end method

.method public setPrimaryMinRatio(F)Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    .registers 6
    .param p1, "primaryMinRatio"    # F
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 346
    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1d

    float-to-double v0, p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-gez v0, :cond_15

    float-to-double v0, p1

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_15

    goto :goto_1d

    .line 348
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "primaryMinRatio must be in [0.0, 1.0) or RATIO_SYSTEM_DEFAULT."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 351
    :cond_1d
    :goto_1d
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mPrimaryMinRatio:F

    .line 352
    return-object p0
.end method

.method public setWidthDp(I)Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    .registers 4
    .param p1, "widthDp"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 317
    const/4 v0, -0x1

    if-eq p1, v0, :cond_e

    if-ltz p1, :cond_6

    goto :goto_e

    .line 318
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "widthDp must be greater than or equal to 0 or WIDTH_SYSTEM_DEFAULT."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 321
    :cond_e
    :goto_e
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->mWidthDp:I

    .line 322
    return-object p0
.end method
