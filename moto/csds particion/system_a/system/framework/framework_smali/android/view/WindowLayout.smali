.class public Landroid/view/WindowLayout;
.super Ljava/lang/Object;
.source "WindowLayout.java"


# static fields
.field private static final blacklist DEBUG:Z = false

.field static final blacklist MAX_X:I = 0x186a0

.field static final blacklist MAX_Y:I = 0x186a0

.field static final blacklist MIN_X:I = -0x186a0

.field static final blacklist MIN_Y:I = -0x186a0

.field private static final blacklist TAG:Ljava/lang/String;

.field public static final blacklist UNSPECIFIED_LENGTH:I = -0x1


# instance fields
.field private final blacklist mTempDisplayCutoutSafeExceptMaybeBarsRect:Landroid/graphics/Rect;

.field private final blacklist mTempRect:Landroid/graphics/Rect;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 51
    const-class v0, Landroid/view/WindowLayout;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/view/WindowLayout;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/view/WindowLayout;->mTempDisplayCutoutSafeExceptMaybeBarsRect:Landroid/graphics/Rect;

    .line 63
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/view/WindowLayout;->mTempRect:Landroid/graphics/Rect;

    return-void
.end method

.method public static blacklist computeSurfaceSize(Landroid/view/WindowManager$LayoutParams;Landroid/graphics/Rect;IILandroid/graphics/Rect;ZLandroid/graphics/Point;)V
    .registers 12
    .param p0, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p1, "maxBounds"    # Landroid/graphics/Rect;
    .param p2, "requestedWidth"    # I
    .param p3, "requestedHeight"    # I
    .param p4, "winFrame"    # Landroid/graphics/Rect;
    .param p5, "dragResizing"    # Z
    .param p6, "outSurfaceSize"    # Landroid/graphics/Point;

    .line 306
    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_9

    .line 308
    move v0, p2

    .line 309
    .local v0, "width":I
    move v1, p3

    .local v1, "height":I
    goto :goto_1c

    .line 314
    .end local v0    # "width":I
    .end local v1    # "height":I
    :cond_9
    if-eqz p5, :cond_14

    .line 317
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 318
    .restart local v0    # "width":I
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .restart local v1    # "height":I
    goto :goto_1c

    .line 320
    .end local v0    # "width":I
    .end local v1    # "height":I
    :cond_14
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 321
    .restart local v0    # "width":I
    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 327
    .restart local v1    # "height":I
    :goto_1c
    const/4 v2, 0x1

    if-ge v0, v2, :cond_20

    .line 328
    const/4 v0, 0x1

    .line 330
    :cond_20
    if-ge v1, v2, :cond_23

    .line 331
    const/4 v1, 0x1

    .line 335
    :cond_23
    iget-object v2, p0, Landroid/view/WindowManager$LayoutParams;->surfaceInsets:Landroid/graphics/Rect;

    .line 336
    .local v2, "surfaceInsets":Landroid/graphics/Rect;
    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v4, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v4

    add-int/2addr v0, v3

    .line 337
    iget v3, v2, Landroid/graphics/Rect;->top:I

    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v4

    add-int/2addr v1, v3

    .line 339
    invoke-virtual {p6, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 340
    return-void
.end method

.method public static blacklist extendFrameByCutout(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 5
    .param p0, "displayCutoutSafe"    # Landroid/graphics/Rect;
    .param p1, "displayFrame"    # Landroid/graphics/Rect;
    .param p2, "inOutFrame"    # Landroid/graphics/Rect;
    .param p3, "tempRect"    # Landroid/graphics/Rect;

    .line 288
    invoke-virtual {p0, p2}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 289
    return-void

    .line 291
    :cond_7
    invoke-virtual {p3, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 294
    const/4 v0, 0x0

    invoke-static {v0, p0, p3}, Landroid/view/Gravity;->applyDisplay(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 296
    invoke-virtual {p3, p1}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 297
    invoke-virtual {p2, p3}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 299
    :cond_17
    return-void
.end method


# virtual methods
.method public blacklist computeFrames(Landroid/view/WindowManager$LayoutParams;Landroid/view/InsetsState;Landroid/graphics/Rect;Landroid/graphics/Rect;IIIIFLandroid/window/ClientWindowFrames;)V
    .registers 53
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

    .line 69
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p10

    iget v6, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 70
    .local v6, "type":I
    iget v7, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 71
    .local v7, "fl":I
    iget v8, v1, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 72
    .local v8, "pfl":I
    and-int/lit16 v9, v7, 0x100

    const/16 v12, 0x100

    if-ne v9, v12, :cond_1a

    const/4 v9, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v9, 0x0

    .line 73
    .local v9, "layoutInScreen":Z
    :goto_1b
    iget-object v12, v5, Landroid/window/ClientWindowFrames;->attachedFrame:Landroid/graphics/Rect;

    .line 74
    .local v12, "attachedWindowFrame":Landroid/graphics/Rect;
    iget-object v13, v5, Landroid/window/ClientWindowFrames;->displayFrame:Landroid/graphics/Rect;

    .line 75
    .local v13, "outDisplayFrame":Landroid/graphics/Rect;
    iget-object v15, v5, Landroid/window/ClientWindowFrames;->parentFrame:Landroid/graphics/Rect;

    .line 76
    .local v15, "outParentFrame":Landroid/graphics/Rect;
    iget-object v14, v5, Landroid/window/ClientWindowFrames;->frame:Landroid/graphics/Rect;

    .line 79
    .local v14, "outFrame":Landroid/graphics/Rect;
    invoke-virtual/range {p1 .. p1}, Landroid/view/WindowManager$LayoutParams;->getFitInsetsTypes()I

    move-result v11

    .line 80
    invoke-virtual/range {p1 .. p1}, Landroid/view/WindowManager$LayoutParams;->isFitInsetsIgnoringVisibility()Z

    move-result v10

    .line 79
    invoke-virtual {v2, v4, v11, v10}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;IZ)Landroid/graphics/Insets;

    move-result-object v10

    .line 81
    .local v10, "insets":Landroid/graphics/Insets;
    invoke-virtual/range {p1 .. p1}, Landroid/view/WindowManager$LayoutParams;->getFitInsetsSides()I

    move-result v11

    .line 82
    .local v11, "sides":I
    and-int/lit8 v18, v11, 0x1

    if-eqz v18, :cond_3c

    move/from16 v21, v7

    .end local v7    # "fl":I
    .local v21, "fl":I
    iget v7, v10, Landroid/graphics/Insets;->left:I

    goto :goto_3f

    .end local v21    # "fl":I
    .restart local v7    # "fl":I
    :cond_3c
    move/from16 v21, v7

    .end local v7    # "fl":I
    .restart local v21    # "fl":I
    const/4 v7, 0x0

    .line 83
    .local v7, "left":I
    :goto_3f
    and-int/lit8 v18, v11, 0x2

    if-eqz v18, :cond_48

    move-object/from16 v18, v14

    .end local v14    # "outFrame":Landroid/graphics/Rect;
    .local v18, "outFrame":Landroid/graphics/Rect;
    iget v14, v10, Landroid/graphics/Insets;->top:I

    goto :goto_4b

    .end local v18    # "outFrame":Landroid/graphics/Rect;
    .restart local v14    # "outFrame":Landroid/graphics/Rect;
    :cond_48
    move-object/from16 v18, v14

    .end local v14    # "outFrame":Landroid/graphics/Rect;
    .restart local v18    # "outFrame":Landroid/graphics/Rect;
    const/4 v14, 0x0

    :goto_4b
    move/from16 v22, v14

    .line 84
    .local v22, "top":I
    and-int/lit8 v14, v11, 0x4

    if-eqz v14, :cond_54

    iget v14, v10, Landroid/graphics/Insets;->right:I

    goto :goto_55

    :cond_54
    const/4 v14, 0x0

    :goto_55
    move/from16 v23, v14

    .line 85
    .local v23, "right":I
    and-int/lit8 v14, v11, 0x8

    if-eqz v14, :cond_5e

    iget v14, v10, Landroid/graphics/Insets;->bottom:I

    goto :goto_5f

    :cond_5e
    const/4 v14, 0x0

    :goto_5f
    move/from16 v24, v14

    .line 86
    .local v24, "bottom":I
    iget v14, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v14, v7

    move/from16 v25, v7

    .end local v7    # "left":I
    .local v25, "left":I
    iget v7, v4, Landroid/graphics/Rect;->top:I

    add-int v7, v7, v22

    move-object/from16 v26, v10

    .end local v10    # "insets":Landroid/graphics/Insets;
    .local v26, "insets":Landroid/graphics/Insets;
    iget v10, v4, Landroid/graphics/Rect;->right:I

    sub-int v10, v10, v23

    move/from16 v27, v11

    .end local v11    # "sides":I
    .local v27, "sides":I
    iget v11, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v11, v11, v24

    invoke-virtual {v13, v14, v7, v10, v11}, Landroid/graphics/Rect;->set(IIII)V

    .line 89
    if-nez v12, :cond_94

    .line 90
    invoke-virtual {v15, v13}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 91
    const/high16 v7, 0x40000000    # 2.0f

    and-int/2addr v7, v8

    if-eqz v7, :cond_9c

    .line 92
    sget v7, Landroid/view/InsetsSource;->ID_IME:I

    invoke-virtual {v2, v7}, Landroid/view/InsetsState;->peekSource(I)Landroid/view/InsetsSource;

    move-result-object v7

    .line 93
    .local v7, "source":Landroid/view/InsetsSource;
    if-eqz v7, :cond_93

    .line 94
    const/4 v10, 0x0

    invoke-virtual {v7, v15, v10}, Landroid/view/InsetsSource;->calculateInsets(Landroid/graphics/Rect;Z)Landroid/graphics/Insets;

    move-result-object v11

    invoke-virtual {v15, v11}, Landroid/graphics/Rect;->inset(Landroid/graphics/Insets;)V

    .line 97
    .end local v7    # "source":Landroid/view/InsetsSource;
    :cond_93
    goto :goto_9c

    .line 99
    :cond_94
    if-nez v9, :cond_98

    move-object v7, v12

    goto :goto_99

    :cond_98
    move-object v7, v13

    :goto_99
    invoke-virtual {v15, v7}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 103
    :cond_9c
    :goto_9c
    iget v7, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 104
    .local v7, "cutoutMode":I
    invoke-virtual/range {p2 .. p2}, Landroid/view/InsetsState;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v10

    .line 105
    .local v10, "cutout":Landroid/view/DisplayCutout;
    iget-object v11, v0, Landroid/view/WindowLayout;->mTempDisplayCutoutSafeExceptMaybeBarsRect:Landroid/graphics/Rect;

    .line 106
    .local v11, "displayCutoutSafeExceptMaybeBars":Landroid/graphics/Rect;
    invoke-virtual {v11, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 107
    const/4 v14, 0x0

    iput-boolean v14, v5, Landroid/window/ClientWindowFrames;->isParentFrameClippedByDisplayCutout:Z

    .line 108
    const/4 v14, 0x3

    if-eq v7, v14, :cond_192

    invoke-virtual {v10}, Landroid/view/DisplayCutout;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_192

    .line 111
    invoke-virtual/range {p2 .. p2}, Landroid/view/InsetsState;->getDisplayFrame()Landroid/graphics/Rect;

    move-result-object v14

    .line 112
    .local v14, "displayFrame":Landroid/graphics/Rect;
    const/4 v4, 0x1

    if-ne v7, v4, :cond_dc

    .line 113
    invoke-virtual {v14}, Landroid/graphics/Rect;->width()I

    move-result v4

    move/from16 v28, v8

    .end local v8    # "pfl":I
    .local v28, "pfl":I
    invoke-virtual {v14}, Landroid/graphics/Rect;->height()I

    move-result v8

    if-ge v4, v8, :cond_d1

    .line 114
    const v4, -0x186a0

    iput v4, v11, Landroid/graphics/Rect;->top:I

    .line 115
    const v8, 0x186a0

    iput v8, v11, Landroid/graphics/Rect;->bottom:I

    goto :goto_de

    .line 117
    :cond_d1
    const v4, -0x186a0

    const v8, 0x186a0

    iput v4, v11, Landroid/graphics/Rect;->left:I

    .line 118
    iput v8, v11, Landroid/graphics/Rect;->right:I

    goto :goto_de

    .line 112
    .end local v28    # "pfl":I
    .restart local v8    # "pfl":I
    :cond_dc
    move/from16 v28, v8

    .line 121
    .end local v8    # "pfl":I
    .restart local v28    # "pfl":I
    :goto_de
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v8, 0x10000

    and-int/2addr v4, v8

    if-eqz v4, :cond_e7

    const/4 v4, 0x1

    goto :goto_e8

    :cond_e7
    const/4 v4, 0x0

    .line 122
    .local v4, "layoutInsetDecor":Z
    :goto_e8
    if-eqz v9, :cond_143

    if-eqz v4, :cond_143

    if-eqz v7, :cond_f7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_f2

    goto :goto_f7

    :cond_f2
    move/from16 v29, v4

    move/from16 v30, v7

    goto :goto_147

    .line 125
    :cond_f7
    :goto_f7
    nop

    .line 126
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v8

    .line 125
    move/from16 v29, v4

    move/from16 v4, p8

    .end local v4    # "layoutInsetDecor":Z
    .local v29, "layoutInsetDecor":Z
    invoke-virtual {v2, v14, v8, v4}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;II)Landroid/graphics/Insets;

    move-result-object v8

    .line 127
    .local v8, "systemBarsInsets":Landroid/graphics/Insets;
    iget v4, v8, Landroid/graphics/Insets;->left:I

    move/from16 v30, v7

    .end local v7    # "cutoutMode":I
    .local v30, "cutoutMode":I
    invoke-virtual {v10}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v7

    if-lt v4, v7, :cond_114

    .line 128
    const v4, -0x186a0

    iput v4, v11, Landroid/graphics/Rect;->left:I

    goto :goto_117

    .line 127
    :cond_114
    const v4, -0x186a0

    .line 130
    :goto_117
    iget v7, v8, Landroid/graphics/Insets;->top:I

    invoke-virtual {v10}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v4

    if-lt v7, v4, :cond_124

    .line 131
    const v4, -0x186a0

    iput v4, v11, Landroid/graphics/Rect;->top:I

    .line 133
    :cond_124
    iget v4, v8, Landroid/graphics/Insets;->right:I

    invoke-virtual {v10}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v7

    if-lt v4, v7, :cond_132

    .line 134
    const v4, 0x186a0

    iput v4, v11, Landroid/graphics/Rect;->right:I

    goto :goto_135

    .line 133
    :cond_132
    const v4, 0x186a0

    .line 136
    :goto_135
    iget v7, v8, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v10}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v4

    if-lt v7, v4, :cond_147

    .line 137
    const v4, 0x186a0

    iput v4, v11, Landroid/graphics/Rect;->bottom:I

    goto :goto_147

    .line 122
    .end local v8    # "systemBarsInsets":Landroid/graphics/Insets;
    .end local v29    # "layoutInsetDecor":Z
    .end local v30    # "cutoutMode":I
    .restart local v4    # "layoutInsetDecor":Z
    .restart local v7    # "cutoutMode":I
    :cond_143
    move/from16 v29, v4

    move/from16 v30, v7

    .line 140
    .end local v4    # "layoutInsetDecor":Z
    .end local v7    # "cutoutMode":I
    .restart local v29    # "layoutInsetDecor":Z
    .restart local v30    # "cutoutMode":I
    :cond_147
    :goto_147
    const/16 v4, 0x7db

    if-ne v6, v4, :cond_161

    iget v4, v11, Landroid/graphics/Rect;->bottom:I

    const v7, 0x186a0

    if-eq v4, v7, :cond_161

    .line 142
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v4

    const/4 v8, 0x1

    invoke-virtual {v2, v14, v4, v8}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;IZ)Landroid/graphics/Insets;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Insets;->bottom:I

    if-lez v4, :cond_161

    .line 144
    iput v7, v11, Landroid/graphics/Rect;->bottom:I

    .line 146
    :cond_161
    if-eqz v12, :cond_167

    if-nez v9, :cond_167

    const/4 v4, 0x1

    goto :goto_168

    :cond_167
    const/4 v4, 0x0

    .line 150
    .local v4, "attachedInParent":Z
    :goto_168
    invoke-virtual/range {p1 .. p1}, Landroid/view/WindowManager$LayoutParams;->isFullscreen()Z

    move-result v7

    if-nez v7, :cond_175

    if-eqz v9, :cond_175

    const/4 v7, 0x1

    if-eq v6, v7, :cond_175

    const/4 v7, 0x1

    goto :goto_176

    :cond_175
    const/4 v7, 0x0

    .line 158
    .local v7, "floatingInScreenWindow":Z
    :goto_176
    if-nez v4, :cond_18e

    if-nez v7, :cond_18e

    .line 159
    iget-object v8, v0, Landroid/view/WindowLayout;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v15}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 160
    invoke-virtual {v15, v11}, Landroid/graphics/Rect;->intersectUnchecked(Landroid/graphics/Rect;)V

    .line 161
    iget-object v8, v0, Landroid/view/WindowLayout;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v15}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/16 v16, 0x1

    xor-int/lit8 v8, v8, 0x1

    iput-boolean v8, v5, Landroid/window/ClientWindowFrames;->isParentFrameClippedByDisplayCutout:Z

    .line 163
    :cond_18e
    invoke-virtual {v13, v11}, Landroid/graphics/Rect;->intersectUnchecked(Landroid/graphics/Rect;)V

    goto :goto_196

    .line 108
    .end local v4    # "attachedInParent":Z
    .end local v14    # "displayFrame":Landroid/graphics/Rect;
    .end local v28    # "pfl":I
    .end local v29    # "layoutInsetDecor":Z
    .end local v30    # "cutoutMode":I
    .local v7, "cutoutMode":I
    .local v8, "pfl":I
    :cond_192
    move/from16 v30, v7

    move/from16 v28, v8

    .line 166
    .end local v7    # "cutoutMode":I
    .end local v8    # "pfl":I
    .restart local v28    # "pfl":I
    .restart local v30    # "cutoutMode":I
    :goto_196
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v4, v4, 0x200

    if-eqz v4, :cond_19e

    const/4 v4, 0x1

    goto :goto_19f

    :cond_19e
    const/4 v4, 0x0

    .line 167
    .local v4, "noLimits":Z
    :goto_19f
    invoke-static/range {p5 .. p5}, Landroid/app/WindowConfiguration;->inMultiWindowMode(I)Z

    move-result v7

    .line 171
    .local v7, "inMultiWindowMode":Z
    if-eqz v4, :cond_1b9

    const/16 v8, 0x7da

    if-eq v6, v8, :cond_1b9

    if-nez v7, :cond_1b9

    .line 172
    const v8, -0x186a0

    iput v8, v13, Landroid/graphics/Rect;->left:I

    .line 173
    iput v8, v13, Landroid/graphics/Rect;->top:I

    .line 174
    const v8, 0x186a0

    iput v8, v13, Landroid/graphics/Rect;->right:I

    .line 175
    iput v8, v13, Landroid/graphics/Rect;->bottom:I

    .line 178
    :cond_1b9
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v8, p9, v8

    if-eqz v8, :cond_1c1

    const/4 v8, 0x1

    goto :goto_1c2

    :cond_1c1
    const/4 v8, 0x0

    .line 179
    .local v8, "hasCompatScale":Z
    :goto_1c2
    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v14

    .line 180
    .local v14, "pw":I
    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 181
    .local v2, "ph":I
    iget v5, v1, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    and-int/lit16 v5, v5, 0x1000

    if-eqz v5, :cond_1d2

    const/4 v5, 0x1

    goto :goto_1d3

    :cond_1d2
    const/4 v5, 0x0

    .line 183
    .local v5, "extendedByCutout":Z
    :goto_1d3
    move/from16 v19, p6

    .line 184
    .local v19, "rw":I
    move/from16 v20, p7

    .line 193
    .local v20, "rh":I
    move/from16 v29, v6

    .end local v6    # "type":I
    .local v29, "type":I
    const/4 v6, -0x1

    move/from16 v31, v9

    move/from16 v9, v19

    .end local v19    # "rw":I
    .local v9, "rw":I
    .local v31, "layoutInScreen":Z
    if-eq v9, v6, :cond_1e5

    if-eqz v5, :cond_1e3

    goto :goto_1e5

    :cond_1e3
    move v6, v9

    goto :goto_1ed

    .line 194
    :cond_1e5
    :goto_1e5
    iget v6, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ltz v6, :cond_1ec

    iget v6, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_1ed

    :cond_1ec
    move v6, v14

    .line 196
    .end local v9    # "rw":I
    .local v6, "rw":I
    :goto_1ed
    move-object/from16 v32, v10

    move/from16 v9, v20

    const/4 v10, -0x1

    .end local v10    # "cutout":Landroid/view/DisplayCutout;
    .end local v20    # "rh":I
    .local v9, "rh":I
    .local v32, "cutout":Landroid/view/DisplayCutout;
    if-eq v9, v10, :cond_1f6

    if-eqz v5, :cond_202

    .line 197
    :cond_1f6
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ltz v10, :cond_1fd

    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_1fe

    :cond_1fd
    move v10, v2

    :goto_1fe
    move/from16 v20, v10

    move/from16 v9, v20

    .line 200
    :cond_202
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v10, v10, 0x4000

    const/high16 v20, 0x3f000000    # 0.5f

    if-eqz v10, :cond_248

    .line 201
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    if-gez v10, :cond_210

    .line 202
    move v10, v14

    .local v10, "w":I
    goto :goto_21d

    .line 203
    .end local v10    # "w":I
    :cond_210
    if-eqz v8, :cond_21b

    .line 204
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    int-to-float v10, v10

    mul-float v10, v10, p9

    add-float v10, v10, v20

    float-to-int v10, v10

    .restart local v10    # "w":I
    goto :goto_21d

    .line 206
    .end local v10    # "w":I
    :cond_21b
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 208
    .restart local v10    # "w":I
    :goto_21d
    move/from16 v19, v10

    .end local v10    # "w":I
    .local v19, "w":I
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    if-gez v10, :cond_22c

    .line 209
    move v10, v2

    move/from16 v34, v6

    move v6, v10

    move-object/from16 v33, v11

    move/from16 v10, v19

    .local v10, "h":I
    goto :goto_26e

    .line 210
    .end local v10    # "h":I
    :cond_22c
    if-eqz v8, :cond_23e

    .line 211
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    int-to-float v10, v10

    mul-float v10, v10, p9

    add-float v10, v10, v20

    float-to-int v10, v10

    move/from16 v34, v6

    move v6, v10

    move-object/from16 v33, v11

    move/from16 v10, v19

    .restart local v10    # "h":I
    goto :goto_26e

    .line 213
    .end local v10    # "h":I
    :cond_23e
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    move/from16 v34, v6

    move v6, v10

    move-object/from16 v33, v11

    move/from16 v10, v19

    .restart local v10    # "h":I
    goto :goto_26e

    .line 216
    .end local v10    # "h":I
    .end local v19    # "w":I
    :cond_248
    iget v10, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    move-object/from16 v33, v11

    const/4 v11, -0x1

    .end local v11    # "displayCutoutSafeExceptMaybeBars":Landroid/graphics/Rect;
    .local v33, "displayCutoutSafeExceptMaybeBars":Landroid/graphics/Rect;
    if-ne v10, v11, :cond_251

    .line 217
    move v10, v14

    .local v10, "w":I
    goto :goto_25b

    .line 218
    .end local v10    # "w":I
    :cond_251
    if-eqz v8, :cond_25a

    .line 219
    int-to-float v10, v6

    mul-float v10, v10, p9

    add-float v10, v10, v20

    float-to-int v10, v10

    .restart local v10    # "w":I
    goto :goto_25b

    .line 221
    .end local v10    # "w":I
    :cond_25a
    move v10, v6

    .line 223
    .restart local v10    # "w":I
    :goto_25b
    iget v11, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    move/from16 v34, v6

    const/4 v6, -0x1

    .end local v6    # "rw":I
    .local v34, "rw":I
    if-ne v11, v6, :cond_264

    .line 224
    move v6, v2

    .local v6, "h":I
    goto :goto_26e

    .line 225
    .end local v6    # "h":I
    :cond_264
    if-eqz v8, :cond_26d

    .line 226
    int-to-float v6, v9

    mul-float v6, v6, p9

    add-float v6, v6, v20

    float-to-int v6, v6

    .restart local v6    # "h":I
    goto :goto_26e

    .line 228
    .end local v6    # "h":I
    :cond_26d
    move v6, v9

    .line 232
    .restart local v6    # "h":I
    :goto_26e
    if-eqz v8, :cond_27d

    .line 233
    iget v11, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v11, v11

    mul-float v11, v11, p9

    .line 234
    .local v11, "x":F
    move/from16 v35, v8

    .end local v8    # "hasCompatScale":Z
    .local v35, "hasCompatScale":Z
    iget v8, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float v8, v8

    mul-float v8, v8, p9

    .local v8, "y":F
    goto :goto_285

    .line 236
    .end local v11    # "x":F
    .end local v35    # "hasCompatScale":Z
    .local v8, "hasCompatScale":Z
    :cond_27d
    move/from16 v35, v8

    .end local v8    # "hasCompatScale":Z
    .restart local v35    # "hasCompatScale":Z
    iget v8, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v11, v8

    .line 237
    .restart local v11    # "x":F
    iget v8, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float v8, v8

    .line 240
    .local v8, "y":F
    :goto_285
    if-eqz v7, :cond_298

    move/from16 v36, v9

    .end local v9    # "rh":I
    .local v36, "rh":I
    iget v9, v1, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    and-int/lit16 v9, v9, 0x4000

    if-nez v9, :cond_29a

    .line 244
    invoke-static {v10, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 245
    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_29a

    .line 240
    .end local v36    # "rh":I
    .restart local v9    # "rh":I
    :cond_298
    move/from16 v36, v9

    .line 255
    .end local v9    # "rh":I
    .restart local v36    # "rh":I
    :cond_29a
    :goto_29a
    if-eqz v7, :cond_2a8

    iget v9, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    move/from16 v37, v7

    const/4 v7, 0x1

    .end local v7    # "inMultiWindowMode":Z
    .local v37, "inMultiWindowMode":Z
    if-eq v9, v7, :cond_2a6

    if-nez v4, :cond_2a6

    goto :goto_2ab

    :cond_2a6
    const/4 v7, 0x0

    goto :goto_2ab

    .end local v37    # "inMultiWindowMode":Z
    .restart local v7    # "inMultiWindowMode":Z
    :cond_2a8
    move/from16 v37, v7

    const/4 v7, 0x1

    .line 259
    .local v7, "fitToDisplay":Z
    .restart local v37    # "inMultiWindowMode":Z
    :goto_2ab
    iget v9, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    move/from16 v38, v4

    .end local v4    # "noLimits":Z
    .local v38, "noLimits":Z
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    move-object/from16 v39, v12

    .end local v12    # "attachedWindowFrame":Landroid/graphics/Rect;
    .local v39, "attachedWindowFrame":Landroid/graphics/Rect;
    int-to-float v12, v14

    mul-float/2addr v4, v12

    add-float/2addr v4, v11

    float-to-int v4, v4

    iget v12, v1, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    move/from16 v40, v11

    .end local v11    # "x":F
    .local v40, "x":F
    int-to-float v11, v2

    mul-float/2addr v12, v11

    add-float/2addr v12, v8

    float-to-int v11, v12

    move/from16 v41, v14

    move-object/from16 v12, v18

    .end local v14    # "pw":I
    .end local v18    # "outFrame":Landroid/graphics/Rect;
    .local v12, "outFrame":Landroid/graphics/Rect;
    .local v41, "pw":I
    move v14, v9

    move-object v9, v15

    .end local v15    # "outParentFrame":Landroid/graphics/Rect;
    .local v9, "outParentFrame":Landroid/graphics/Rect;
    move v15, v10

    move/from16 v16, v6

    move-object/from16 v17, v9

    move/from16 v18, v4

    move/from16 v19, v11

    move-object/from16 v20, v12

    invoke-static/range {v14 .. v20}, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;IILandroid/graphics/Rect;)V

    .line 264
    if-eqz v7, :cond_2da

    .line 265
    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-static {v4, v13, v12}, Landroid/view/Gravity;->applyDisplay(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 268
    :cond_2da
    if-eqz v5, :cond_2e1

    .line 269
    iget-object v4, v0, Landroid/view/WindowLayout;->mTempRect:Landroid/graphics/Rect;

    invoke-static {v3, v13, v12, v4}, Landroid/view/WindowLayout;->extendFrameByCutout(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 284
    :cond_2e1
    return-void
.end method
