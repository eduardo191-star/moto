.class public Landroid/view/WindowlessWindowLayout;
.super Landroid/view/WindowLayout;
.source "WindowlessWindowLayout.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Landroid/view/WindowLayout;-><init>()V

    return-void
.end method

.method private static blacklist calculateLength(III)I
    .registers 4
    .param p0, "attrLength"    # I
    .param p1, "requestedLength"    # I
    .param p2, "parentLength"    # I

    .line 63
    const/4 v0, -0x1

    if-ne p0, v0, :cond_4

    .line 64
    return p2

    .line 66
    :cond_4
    const/4 v0, -0x2

    if-ne p0, v0, :cond_8

    .line 67
    return p1

    .line 69
    :cond_8
    return p0
.end method


# virtual methods
.method public blacklist computeFrames(Landroid/view/WindowManager$LayoutParams;Landroid/view/InsetsState;Landroid/graphics/Rect;Landroid/graphics/Rect;IIIIFLandroid/window/ClientWindowFrames;)V
    .registers 24
    .param p1, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p2, "state"    # Landroid/view/InsetsState;
    .param p3, "displayCutoutSafe"    # Landroid/graphics/Rect;
    .param p4, "windowBounds"    # Landroid/graphics/Rect;
    .param p5, "windowingMode"    # I
    .param p6, "requestedWidth"    # I
    .param p7, "requestedHeight"    # I
    .param p8, "requestedVisibleTypes"    # I
    .param p9, "compatScale"    # F
    .param p10, "frames"    # Landroid/window/ClientWindowFrames;

    .line 43
    move-object v0, p1

    move-object/from16 v1, p10

    iget-object v2, v1, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    if-nez v2, :cond_20

    .line 44
    iget-object v2, v1, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 45
    iget-object v2, v1, Landroid/window/ClientWindowFrames;->parentFrame:Landroid/graphics/Rect;

    iget-object v3, v1, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 46
    iget-object v2, v1, Landroid/window/ClientWindowFrames;->displayFrame:Landroid/graphics/Rect;

    iget-object v3, v1, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 47
    return-void

    .line 50
    :cond_20
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v3, v1, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    .line 51
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 50
    move/from16 v4, p7

    invoke-static {v2, v4, v3}, Landroid/view/WindowlessWindowLayout;->calculateLength(III)I

    move-result v2

    .line 52
    .local v2, "height":I
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v5, v1, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    .line 53
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    .line 52
    move/from16 v12, p6

    invoke-static {v3, v12, v5}, Landroid/view/WindowlessWindowLayout;->calculateLength(III)I

    move-result v3

    .line 54
    .local v3, "width":I
    iget v5, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v8, v1, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v6, v6

    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    add-float/2addr v6, v7

    float-to-int v9, v6

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float v6, v6

    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    add-float/2addr v6, v7

    float-to-int v10, v6

    iget-object v11, v1, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    move v6, v3

    move v7, v2

    invoke-static/range {v5 .. v11}, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;IILandroid/graphics/Rect;)V

    .line 58
    iget-object v5, v1, Landroid/window/ClientWindowFrames;->displayFrame:Landroid/graphics/Rect;

    iget-object v6, v1, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 59
    iget-object v5, v1, Landroid/window/ClientWindowFrames;->parentFrame:Landroid/graphics/Rect;

    iget-object v6, v1, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 60
    return-void
.end method
