.class public Landroid/window/SnapshotDrawerUtils$SnapshotSurface;
.super Ljava/lang/Object;
.source "SnapshotDrawerUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/window/SnapshotDrawerUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SnapshotSurface"
.end annotation


# instance fields
.field private final blacklist mFrame:Landroid/graphics/Rect;

.field private final blacklist mRootSurface:Landroid/view/SurfaceControl;

.field private blacklist mSizeMismatch:Z

.field private final blacklist mSnapshot:Landroid/window/TaskSnapshot;

.field private final blacklist mSnapshotH:I

.field private final blacklist mSnapshotW:I

.field private blacklist mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

.field private final blacklist mSystemBarInsets:Landroid/graphics/Rect;

.field private final blacklist mTitle:Ljava/lang/CharSequence;

.field private final blacklist mTransaction:Landroid/view/SurfaceControl$Transaction;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mdrawSnapshot(Landroid/window/SnapshotDrawerUtils$SnapshotSurface;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->drawSnapshot(Z)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/SurfaceControl;Landroid/window/TaskSnapshot;Ljava/lang/CharSequence;)V
    .registers 6
    .param p1, "rootSurface"    # Landroid/view/SurfaceControl;
    .param p2, "snapshot"    # Landroid/window/TaskSnapshot;
    .param p3, "title"    # Ljava/lang/CharSequence;

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 120
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    .line 121
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarInsets:Landroid/graphics/Rect;

    .line 128
    iput-object p1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    .line 129
    iput-object p2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    .line 130
    iput-object p3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTitle:Ljava/lang/CharSequence;

    .line 131
    invoke-virtual {p2}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 132
    .local v0, "hwBuffer":Landroid/hardware/HardwareBuffer;
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v1

    iput v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    .line 133
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v1

    iput v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    .line 134
    return-void
.end method

.method private blacklist drawSizeMatchSnapshot()V
    .registers 4

    .line 183
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    iget-object v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v2}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setBuffer(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    iget-object v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    .line 184
    invoke-virtual {v2}, Landroid/window/TaskSnapshot;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setColorSpace(Landroid/view/SurfaceControl;Landroid/graphics/ColorSpace;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 186
    return-void
.end method

.method private blacklist drawSizeMismatchSnapshot()V
    .registers 16

    .line 189
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v0}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 190
    .local v0, "buffer":Landroid/hardware/HardwareBuffer;
    new-instance v1, Landroid/view/SurfaceSession;

    invoke-direct {v1}, Landroid/view/SurfaceSession;-><init>()V

    .line 194
    .local v1, "session":Landroid/view/SurfaceSession;
    iget-object v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    iget v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    iget v4, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    invoke-static {v2, v3, v4}, Landroid/window/SnapshotDrawerUtils;->-$$Nest$smisAspectRatioMatch(Landroid/graphics/Rect;II)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_20

    .line 195
    invoke-static {}, Lcom/android/window/flags/Flags;->drawSnapshotAspectRatioMatch()Z

    move-result v2

    if-nez v2, :cond_20

    move v2, v3

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    .line 198
    .local v2, "aspectRatioMismatch":Z
    :goto_21
    new-instance v4, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v4, v1}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " - task-snapshot-surface"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 199
    invoke-virtual {v4, v5}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v4

    .line 200
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Builder;->setBLASTLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v4

    .line 201
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getFormat()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/SurfaceControl$Builder;->setFormat(I)Landroid/view/SurfaceControl$Builder;

    move-result-object v4

    iget-object v5, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    .line 202
    invoke-virtual {v4, v5}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v4

    .line 203
    const-string v5, "TaskSnapshotWindow.drawSizeMismatchSnapshot"

    invoke-virtual {v4, v5}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v4

    .line 204
    invoke-virtual {v4}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v4

    .line 207
    .local v4, "childSurfaceControl":Landroid/view/SurfaceControl;
    iget-object v5, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v5}, Landroid/window/TaskSnapshot;->getLetterboxInsets()Landroid/graphics/Rect;

    move-result-object v5

    .line 208
    .local v5, "letterboxInsets":Landroid/graphics/Rect;
    iget v6, v5, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    .line 209
    .local v6, "offsetX":F
    iget v7, v5, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    .line 212
    .local v7, "offsetY":F
    iget-object v8, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v8, v4}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 213
    if-eqz v2, :cond_bd

    .line 214
    const/4 v8, 0x0

    .line 215
    .local v8, "crop":Landroid/graphics/Rect;
    iget v9, v5, Landroid/graphics/Rect;->left:I

    if-nez v9, :cond_7f

    iget v9, v5, Landroid/graphics/Rect;->top:I

    if-nez v9, :cond_7f

    iget v9, v5, Landroid/graphics/Rect;->right:I

    if-nez v9, :cond_7f

    iget v9, v5, Landroid/graphics/Rect;->bottom:I

    if-eqz v9, :cond_8b

    .line 218
    :cond_7f
    invoke-virtual {p0, v5}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->calculateSnapshotCrop(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v8

    .line 220
    iget-object v9, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-static {v9, v8}, Landroid/window/SnapshotDrawerUtils;->-$$Nest$smisAspectRatioMatch(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v9

    xor-int/2addr v9, v3

    move v2, v9

    .line 223
    :cond_8b
    if-eqz v2, :cond_9d

    .line 225
    iget-object v9, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v9}, Landroid/window/TaskSnapshot;->getContentInsets()Landroid/graphics/Rect;

    move-result-object v9

    .line 226
    .local v9, "contentInsets":Landroid/graphics/Rect;
    invoke-virtual {p0, v9}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->calculateSnapshotCrop(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v8

    .line 227
    iget v10, v9, Landroid/graphics/Rect;->left:I

    int-to-float v6, v10

    .line 228
    iget v10, v9, Landroid/graphics/Rect;->top:I

    int-to-float v7, v10

    .line 231
    .end local v9    # "contentInsets":Landroid/graphics/Rect;
    :cond_9d
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v9

    if-ltz v9, :cond_b4

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-gez v9, :cond_aa

    goto :goto_b4

    .line 236
    :cond_aa
    invoke-virtual {p0, v8}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->calculateSnapshotFrame(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v9

    .line 237
    .local v9, "frame":Landroid/graphics/Rect;
    iget-object v10, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v10, v4, v8}, Landroid/view/SurfaceControl$Transaction;->setCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    .line 240
    .end local v8    # "crop":Landroid/graphics/Rect;
    goto :goto_be

    .line 232
    .end local v9    # "frame":Landroid/graphics/Rect;
    .restart local v8    # "crop":Landroid/graphics/Rect;
    :cond_b4
    :goto_b4
    iget-object v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->clear()V

    .line 233
    invoke-virtual {v4}, Landroid/view/SurfaceControl;->release()V

    .line 234
    return-void

    .line 241
    .end local v8    # "crop":Landroid/graphics/Rect;
    :cond_bd
    const/4 v9, 0x0

    .line 245
    .restart local v9    # "frame":Landroid/graphics/Rect;
    :goto_be
    const/4 v8, 0x0

    cmpl-float v10, v6, v8

    if-nez v10, :cond_c7

    cmpl-float v8, v7, v8

    if-eqz v8, :cond_f2

    .line 246
    :cond_c7
    iget-object v8, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    neg-float v10, v6

    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    .line 247
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v10, v11

    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v11}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v11

    iget v11, v11, Landroid/graphics/Point;->x:I

    int-to-float v11, v11

    div-float/2addr v10, v11

    neg-float v11, v7

    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    .line 248
    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v11, v12

    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v12}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v12

    iget v12, v12, Landroid/graphics/Point;->y:I

    int-to-float v12, v12

    div-float/2addr v11, v12

    .line 246
    invoke-virtual {v8, v4, v10, v11}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 251
    :cond_f2
    iget-object v8, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v8

    int-to-float v8, v8

    iget v10, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    int-to-float v10, v10

    div-float/2addr v8, v10

    .line 252
    .local v8, "scaleX":F
    iget-object v10, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v10

    int-to-float v10, v10

    iget v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    int-to-float v11, v11

    div-float/2addr v10, v11

    .line 253
    .local v10, "scaleY":F
    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v11, v4, v8, v10}, Landroid/view/SurfaceControl$Transaction;->setScale(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 254
    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v12}, Landroid/window/TaskSnapshot;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v12

    invoke-virtual {v11, v4, v12}, Landroid/view/SurfaceControl$Transaction;->setColorSpace(Landroid/view/SurfaceControl;Landroid/graphics/ColorSpace;)Landroid/view/SurfaceControl$Transaction;

    .line 255
    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v12}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v12

    invoke-virtual {v11, v4, v12}, Landroid/view/SurfaceControl$Transaction;->setBuffer(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;)Landroid/view/SurfaceControl$Transaction;

    .line 257
    if-eqz v2, :cond_175

    .line 258
    iget-object v11, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v11

    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v12

    const/16 v13, 0x920

    invoke-static {v11, v12, v3, v13}, Landroid/graphics/GraphicBuffer;->create(IIII)Landroid/graphics/GraphicBuffer;

    move-result-object v3

    .line 262
    .local v3, "background":Landroid/graphics/GraphicBuffer;
    if-eqz v3, :cond_13e

    invoke-virtual {v3}, Landroid/graphics/GraphicBuffer;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v11

    goto :goto_13f

    :cond_13e
    const/4 v11, 0x0

    .line 263
    .local v11, "c":Landroid/graphics/Canvas;
    :goto_13f
    if-nez v11, :cond_164

    .line 264
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Unable to draw snapshot: failed to allocate graphic buffer for "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "SnapshotDrawerUtils"

    invoke-static {v13, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v12}, Landroid/view/SurfaceControl$Transaction;->clear()V

    .line 267
    invoke-virtual {v4}, Landroid/view/SurfaceControl;->release()V

    .line 268
    return-void

    .line 270
    :cond_164
    invoke-virtual {p0, v11, v9}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->drawBackgroundAndBars(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 271
    invoke-virtual {v3, v11}, Landroid/graphics/GraphicBuffer;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 272
    iget-object v12, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v13, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    .line 273
    invoke-static {v3}, Landroid/hardware/HardwareBuffer;->createFromGraphicBuffer(Landroid/graphics/GraphicBuffer;)Landroid/hardware/HardwareBuffer;

    move-result-object v14

    .line 272
    invoke-virtual {v12, v13, v14}, Landroid/view/SurfaceControl$Transaction;->setBuffer(Landroid/view/SurfaceControl;Landroid/hardware/HardwareBuffer;)Landroid/view/SurfaceControl$Transaction;

    .line 275
    .end local v3    # "background":Landroid/graphics/GraphicBuffer;
    .end local v11    # "c":Landroid/graphics/Canvas;
    :cond_175
    iget-object v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 276
    invoke-virtual {v4}, Landroid/view/SurfaceControl;->release()V

    .line 277
    return-void
.end method

.method private blacklist drawSnapshot(Z)V
    .registers 4
    .param p1, "releaseAfterDraw"    # Z

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Drawing snapshot surface sizeMismatch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSizeMismatch:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SnapshotDrawerUtils"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-boolean v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSizeMismatch:Z

    if-eqz v0, :cond_22

    .line 168
    invoke-direct {p0}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->drawSizeMismatchSnapshot()V

    goto :goto_25

    .line 170
    :cond_22
    invoke-direct {p0}, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->drawSizeMatchSnapshot()V

    .line 174
    :goto_25
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v0}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 175
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v0}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->close()V

    .line 177
    :cond_36
    if-eqz p1, :cond_3d

    .line 178
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mRootSurface:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->release()V

    .line 180
    :cond_3d
    return-void
.end method


# virtual methods
.method public blacklist calculateSnapshotCrop(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .registers 10
    .param p1, "insets"    # Landroid/graphics/Rect;

    .line 286
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 287
    .local v0, "rect":Landroid/graphics/Rect;
    iget v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    iget v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 289
    iget v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    int-to-float v1, v1

    iget-object v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v2}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 290
    .local v1, "scaleX":F
    iget v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    int-to-float v2, v2

    iget-object v4, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v4}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    .line 294
    .local v2, "scaleY":F
    iget-object v4, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    if-nez v4, :cond_2f

    const/4 v4, 0x1

    goto :goto_30

    :cond_2f
    move v4, v3

    .line 295
    .local v4, "isTop":Z
    :goto_30
    iget v5, p1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    float-to-int v5, v5

    .line 296
    if-eqz v4, :cond_38

    goto :goto_3d

    :cond_38
    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    :goto_3d
    iget v6, p1, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    mul-float/2addr v6, v1

    float-to-int v6, v6

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    mul-float/2addr v7, v2

    float-to-int v7, v7

    .line 295
    invoke-virtual {v0, v5, v3, v6, v7}, Landroid/graphics/Rect;->inset(IIII)V

    .line 299
    return-object v0
.end method

.method public blacklist calculateSnapshotFrame(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .registers 8
    .param p1, "crop"    # Landroid/graphics/Rect;

    .line 309
    iget v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    int-to-float v0, v0

    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v1}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 310
    .local v0, "scaleX":F
    iget v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    int-to-float v1, v1

    iget-object v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v2}, Landroid/window/TaskSnapshot;->getTaskSize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 313
    .local v1, "scaleY":F
    new-instance v2, Landroid/graphics/Rect;

    .line 314
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v0

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 315
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    add-float/2addr v5, v4

    float-to-int v4, v5

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 319
    .local v2, "frame":Landroid/graphics/Rect;
    iget-object v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarInsets:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Rect;->offset(II)V

    .line 320
    return-object v2
.end method

.method public blacklist drawBackgroundAndBars(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .registers 13
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "frame"    # Landroid/graphics/Rect;

    .line 328
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    invoke-virtual {v0}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->getStatusBarColorViewHeight()I

    move-result v0

    .line 329
    .local v0, "statusBarHeight":I
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    iget v2, p2, Landroid/graphics/Rect;->right:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_12

    move v1, v3

    goto :goto_13

    :cond_12
    move v1, v4

    .line 330
    .local v1, "fillHorizontally":Z
    :goto_13
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    iget v5, p2, Landroid/graphics/Rect;->bottom:I

    if-le v2, v5, :cond_1c

    goto :goto_1d

    :cond_1c
    move v3, v4

    :goto_1d
    move v2, v3

    .line 331
    .local v2, "fillVertically":Z
    if-eqz v1, :cond_4d

    .line 332
    iget v3, p2, Landroid/graphics/Rect;->right:I

    int-to-float v5, v3

    iget-object v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    invoke-static {v3}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->-$$Nest$fgetmStatusBarColor(Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;)I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/16 v4, 0xff

    if-ne v3, v4, :cond_33

    .line 333
    int-to-float v3, v0

    goto :goto_34

    :cond_33
    const/4 v3, 0x0

    :goto_34
    move v6, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    int-to-float v7, v3

    if-eqz v2, :cond_3f

    .line 334
    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    goto :goto_43

    :cond_3f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    :goto_43
    int-to-float v3, v3

    move v8, v3

    invoke-static {}, Landroid/window/SnapshotDrawerUtils;->-$$Nest$sfgetsBackgroundPaint()Landroid/graphics/Paint;

    move-result-object v9

    .line 332
    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 336
    :cond_4d
    if-eqz v2, :cond_65

    .line 337
    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    int-to-float v7, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    int-to-float v8, v3

    invoke-static {}, Landroid/window/SnapshotDrawerUtils;->-$$Nest$sfgetsBackgroundPaint()Landroid/graphics/Paint;

    move-result-object v9

    const/4 v5, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 339
    :cond_65
    iget-object v3, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    invoke-virtual {v3, p1, p2}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->drawDecors(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 340
    return-void
.end method

.method public blacklist drawNavigationBarBackground(Landroid/graphics/Canvas;)V
    .registers 3
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 356
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    invoke-virtual {v0, p1}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->drawNavigationBarBackground(Landroid/graphics/Canvas;)V

    .line 357
    return-void
.end method

.method public blacklist drawStatusBarBackground(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "alreadyDrawnFrame"    # Landroid/graphics/Rect;

    .line 347
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    .line 348
    invoke-virtual {v1}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->getStatusBarColorViewHeight()I

    move-result v1

    .line 347
    invoke-virtual {v0, p1, p2, v1}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->drawStatusBarBackground(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V

    .line 349
    return-void
.end method

.method public blacklist initiateSystemBarPainter(IIILandroid/app/ActivityManager$TaskDescription;I)V
    .registers 14
    .param p1, "windowFlags"    # I
    .param p2, "windowPrivateFlags"    # I
    .param p3, "appearance"    # I
    .param p4, "taskDescription"    # Landroid/app/ActivityManager$TaskDescription;
    .param p5, "requestedVisibleTypes"    # I

    .line 143
    new-instance v7, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;-><init>(IIILandroid/app/ActivityManager$TaskDescription;FI)V

    iput-object v7, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    .line 145
    invoke-virtual {p4}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColor()I

    move-result v0

    .line 146
    .local v0, "backgroundColor":I
    invoke-static {}, Landroid/window/SnapshotDrawerUtils;->-$$Nest$sfgetsBackgroundPaint()Landroid/graphics/Paint;

    move-result-object v1

    if-eqz v0, :cond_1b

    move v2, v0

    goto :goto_1c

    :cond_1b
    const/4 v2, -0x1

    :goto_1c
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    return-void
.end method

.method public blacklist setFrames(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "frame"    # Landroid/graphics/Rect;
    .param p2, "systemBarInsets"    # Landroid/graphics/Rect;

    .line 154
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 155
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarInsets:Landroid/graphics/Rect;

    invoke-virtual {v0, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 156
    iget-object v0, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshot:Landroid/window/TaskSnapshot;

    invoke-virtual {v0}, Landroid/window/TaskSnapshot;->getLetterboxInsets()Landroid/graphics/Rect;

    move-result-object v0

    .line 157
    .local v0, "letterboxInsets":Landroid/graphics/Rect;
    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotW:I

    if-ne v1, v2, :cond_2f

    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSnapshotH:I

    if-ne v1, v2, :cond_2f

    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-nez v1, :cond_2f

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-eqz v1, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v1, 0x0

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    :goto_30
    iput-boolean v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSizeMismatch:Z

    .line 159
    iget-object v1, p0, Landroid/window/SnapshotDrawerUtils$SnapshotSurface;->mSystemBarBackgroundPainter:Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    invoke-virtual {v1, p2}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->setInsets(Landroid/graphics/Rect;)V

    .line 160
    return-void
.end method
