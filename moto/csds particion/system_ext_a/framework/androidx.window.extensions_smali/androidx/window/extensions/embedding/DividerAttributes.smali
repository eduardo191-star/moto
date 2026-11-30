.class public final Landroidx/window/extensions/embedding/DividerAttributes;
.super Ljava/lang/Object;
.source "DividerAttributes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/DividerAttributes$Builder;
    }
.end annotation


# static fields
.field public static final DIVIDER_TYPE_DRAGGABLE:I = 0x2

.field public static final DIVIDER_TYPE_FIXED:I = 0x1

.field public static final RATIO_SYSTEM_DEFAULT:F = -1.0f

.field public static final WIDTH_SYSTEM_DEFAULT:I = -0x1


# instance fields
.field private final mDividerColor:I

.field private final mDividerType:I

.field private final mIsDraggingToFullscreenAllowed:Z

.field private final mPrimaryMaxRatio:F

.field private final mPrimaryMinRatio:F

.field private final mWidthDp:I


# direct methods
.method private constructor <init>(IIFFIZ)V
    .registers 9
    .param p1, "dividerType"    # I
    .param p2, "widthDp"    # I
    .param p3, "primaryMinRatio"    # F
    .param p4, "primaryMaxRatio"    # F
    .param p5, "dividerColor"    # I
    .param p6, "isDraggingToFullscreenAllowed"    # Z

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    const/4 v0, 0x1

    const/high16 v1, -0x40800000    # -1.0f

    if-ne p1, v0, :cond_19

    cmpl-float v0, p3, v1

    if-nez v0, :cond_11

    cmpl-float v0, p4, v1

    if-nez v0, :cond_11

    goto :goto_19

    .line 141
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "primaryMinRatio and primaryMaxRatio must be RATIO_SYSTEM_DEFAULT for DIVIDER_TYPE_FIXED."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 145
    :cond_19
    :goto_19
    cmpl-float v0, p3, v1

    if-eqz v0, :cond_2e

    cmpl-float v0, p4, v1

    if-eqz v0, :cond_2e

    cmpl-float v0, p3, p4

    if-gtz v0, :cond_26

    goto :goto_2e

    .line 147
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "primaryMinRatio must be less than or equal to primaryMaxRatio"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 150
    :cond_2e
    :goto_2e
    iput p1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    .line 151
    iput p2, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    .line 152
    iput p3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    .line 153
    iput p4, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    .line 154
    iput p5, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    .line 155
    iput-boolean p6, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    .line 156
    return-void
.end method

.method synthetic constructor <init>(IIFFIZLandroidx/window/extensions/embedding/DividerAttributes$1;)V
    .registers 8
    .param p1, "x0"    # I
    .param p2, "x1"    # I
    .param p3, "x2"    # F
    .param p4, "x3"    # F
    .param p5, "x4"    # I
    .param p6, "x5"    # Z
    .param p7, "x6"    # Landroidx/window/extensions/embedding/DividerAttributes$1;

    .line 37
    invoke-direct/range {p0 .. p6}, Landroidx/window/extensions/embedding/DividerAttributes;-><init>(IIFFIZ)V

    return-void
.end method

.method static synthetic access$000(Landroidx/window/extensions/embedding/DividerAttributes;)I
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    return v0
.end method

.method static synthetic access$100(Landroidx/window/extensions/embedding/DividerAttributes;)I
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    return v0
.end method

.method static synthetic access$200(Landroidx/window/extensions/embedding/DividerAttributes;)F
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    return v0
.end method

.method static synthetic access$300(Landroidx/window/extensions/embedding/DividerAttributes;)F
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    return v0
.end method

.method static synthetic access$400(Landroidx/window/extensions/embedding/DividerAttributes;)I
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    return v0
.end method

.method static synthetic access$500(Landroidx/window/extensions/embedding/DividerAttributes;)Z
    .registers 2
    .param p0, "x0"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 37
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    return v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 235
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 236
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/DividerAttributes;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 237
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/DividerAttributes;

    .line 238
    .local v1, "other":Landroidx/window/extensions/embedding/DividerAttributes;
    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    iget v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    iget v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    if-ne v3, v4, :cond_36

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    iget v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_36

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    iget v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_36

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    iget v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    if-ne v3, v4, :cond_36

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    if-ne v3, v4, :cond_36

    goto :goto_37

    :cond_36
    move v0, v2

    :goto_37
    return v0
.end method

.method public getDividerColor()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 221
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    return v0
.end method

.method public getDividerType()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 166
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    return v0
.end method

.method public getPrimaryMaxRatio()F
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 215
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    return v0
.end method

.method public getPrimaryMinRatio()F
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 195
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    return v0
.end method

.method public getWidthDp()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 175
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    return v0
.end method

.method public hashCode()I
    .registers 6

    .line 248
    iget v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget-boolean v4, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    .line 249
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 248
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isDraggingToFullscreenAllowed()Z
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x7
    .end annotation

    .line 230
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/DividerAttributes;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "{dividerType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mWidthDp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minPrimaryRatio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMinRatio:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxPrimaryRatio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mPrimaryMaxRatio:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dividerColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mDividerColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isDraggingToFullscreenAllowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/DividerAttributes;->mIsDraggingToFullscreenAllowed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
