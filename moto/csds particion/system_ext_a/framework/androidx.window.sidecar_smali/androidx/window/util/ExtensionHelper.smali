.class public final Landroidx/window/util/ExtensionHelper;
.super Ljava/lang/Object;
.source "ExtensionHelper.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    return-void
.end method

.method private static getWindowBounds(Landroid/content/Context;)Landroid/graphics/Rect;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 108
    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public static isZero(Landroid/graphics/Rect;)Z
    .registers 2
    .param p0, "rect"    # Landroid/graphics/Rect;

    .line 115
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static rotateRectToDisplayRotation(IILandroid/graphics/Rect;)V
    .registers 5
    .param p0, "displayId"    # I
    .param p1, "rotation"    # I
    .param p2, "inOutRect"    # Landroid/graphics/Rect;

    .line 55
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v0

    .line 56
    .local v0, "dmGlobal":Landroid/hardware/display/DisplayManagerGlobal;
    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManagerGlobal;->getDisplayInfo(I)Landroid/view/DisplayInfo;

    move-result-object v1

    .line 58
    .local v1, "displayInfo":Landroid/view/DisplayInfo;
    invoke-static {v1, p1, p2}, Landroidx/window/util/ExtensionHelper;->rotateRectToDisplayRotation(Landroid/view/DisplayInfo;ILandroid/graphics/Rect;)V

    .line 59
    return-void
.end method

.method static rotateRectToDisplayRotation(Landroid/view/DisplayInfo;ILandroid/graphics/Rect;)V
    .registers 7
    .param p0, "displayInfo"    # Landroid/view/DisplayInfo;
    .param p1, "rotation"    # I
    .param p2, "inOutRect"    # Landroid/graphics/Rect;

    .line 71
    iget v0, p0, Landroid/view/DisplayInfo;->rotation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_d

    iget v0, p0, Landroid/view/DisplayInfo;->rotation:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_c

    goto :goto_d

    :cond_c
    move v2, v1

    :cond_d
    :goto_d
    move v0, v2

    .line 74
    .local v0, "isSideRotation":Z
    if-eqz v0, :cond_13

    iget v2, p0, Landroid/view/DisplayInfo;->logicalHeight:I

    goto :goto_15

    :cond_13
    iget v2, p0, Landroid/view/DisplayInfo;->logicalWidth:I

    .line 76
    .local v2, "baseDisplayWidth":I
    :goto_15
    if-eqz v0, :cond_1a

    iget v3, p0, Landroid/view/DisplayInfo;->logicalWidth:I

    goto :goto_1c

    :cond_1a
    iget v3, p0, Landroid/view/DisplayInfo;->logicalHeight:I

    .line 78
    .local v3, "baseDisplayHeight":I
    :goto_1c
    invoke-virtual {p2, v1, v1, v2, v3}, Landroid/graphics/Rect;->intersect(IIII)Z

    .line 80
    invoke-static {p2, v2, v3, p1}, Landroid/util/RotationUtils;->rotateBounds(Landroid/graphics/Rect;III)V

    .line 81
    return-void
.end method

.method public static transformToWindowSpaceRect(Landroid/app/WindowConfiguration;Landroid/graphics/Rect;)V
    .registers 3
    .param p0, "windowConfiguration"    # Landroid/app/WindowConfiguration;
    .param p1, "inOutRect"    # Landroid/graphics/Rect;

    .line 92
    invoke-virtual {p0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/window/util/ExtensionHelper;->transformToWindowSpaceRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 93
    return-void
.end method

.method public static transformToWindowSpaceRect(Landroid/content/Context;Landroid/graphics/Rect;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "inOutRect"    # Landroid/graphics/Rect;

    .line 86
    invoke-static {p0}, Landroidx/window/util/ExtensionHelper;->getWindowBounds(Landroid/content/Context;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/window/util/ExtensionHelper;->transformToWindowSpaceRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 87
    return-void
.end method

.method private static transformToWindowSpaceRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 4
    .param p0, "bounds"    # Landroid/graphics/Rect;
    .param p1, "inOutRect"    # Landroid/graphics/Rect;

    .line 96
    invoke-virtual {p1, p0}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 97
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 98
    return-void

    .line 100
    :cond_a
    iget v0, p0, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    iget v1, p0, Landroid/graphics/Rect;->top:I

    neg-int v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 101
    return-void
.end method
