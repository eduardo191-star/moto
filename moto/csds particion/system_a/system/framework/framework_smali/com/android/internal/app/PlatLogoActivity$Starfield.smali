.class Lcom/android/internal/app/PlatLogoActivity$Starfield;
.super Landroid/graphics/drawable/Drawable;
.source "PlatLogoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/app/PlatLogoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Starfield"
.end annotation


# static fields
.field private static final blacklist NUM_PLANES:I = 0x2

.field private static final blacklist NUM_STARS:I = 0x22


# instance fields
.field private blacklist mBuffer:F

.field private blacklist mDt:J

.field private final blacklist mRng:Ljava/util/Random;

.field private final blacklist mSize:F

.field private final blacklist mSpace:Landroid/graphics/Rect;

.field private final blacklist mStarPaint:Landroid/graphics/Paint;

.field private final blacklist mStars:[F

.field private blacklist mVx:F

.field private blacklist mVy:F

.field private blacklist mWarp:F


# direct methods
.method constructor blacklist <init>(Ljava/util/Random;F)V
    .registers 5
    .param p1, "rng"    # Ljava/util/Random;
    .param p2, "size"    # F

    .line 419
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 398
    const/16 v0, 0x88

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    .line 400
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mDt:J

    .line 406
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    .line 407
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    .line 420
    iput-object p1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mRng:Ljava/util/Random;

    .line 421
    iput p2, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSize:F

    .line 422
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    .line 423
    iget-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 424
    iget-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 425
    return-void
.end method


# virtual methods
.method public whitelist draw(Landroid/graphics/Canvas;)V
    .registers 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 449
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-wide v2, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mDt:J

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 450
    .local v2, "dtSec":F
    iget v3, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mVx:F

    mul-float/2addr v3, v2

    iget v4, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    mul-float/2addr v3, v4

    .line 451
    .local v3, "dx":F
    iget v4, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mVy:F

    mul-float/2addr v4, v2

    iget v5, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    mul-float/2addr v4, v5

    .line 453
    .local v4, "dy":F
    iget v5, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-lez v5, :cond_22

    move v5, v8

    goto :goto_23

    :cond_22
    move v5, v7

    .line 455
    .local v5, "inWarp":Z
    :goto_23
    const/high16 v9, -0x1000000

    invoke-virtual {v1, v9}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 457
    iget-wide v9, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mDt:J

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    const/4 v10, 0x2

    if-lez v9, :cond_df

    iget-wide v11, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mDt:J

    const-wide/16 v13, 0x3e8

    cmp-long v9, v11, v13

    if-gez v9, :cond_df

    .line 458
    iget v9, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mBuffer:F

    neg-float v9, v9

    iget-object v11, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mRng:Ljava/util/Random;

    .line 459
    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v11

    iget v12, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    sub-float/2addr v12, v6

    mul-float/2addr v11, v12

    add-float/2addr v9, v11

    iget v11, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mBuffer:F

    neg-float v11, v11

    iget-object v12, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mRng:Ljava/util/Random;

    .line 460
    invoke-virtual {v12}, Ljava/util/Random;->nextFloat()F

    move-result v12

    iget v13, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    sub-float/2addr v13, v6

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    .line 458
    invoke-virtual {v1, v9, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 462
    iget-object v6, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    .line 463
    .local v6, "w":F
    iget-object v9, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    .line 464
    .local v9, "h":F
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_67
    const/16 v12, 0x22

    if-ge v11, v12, :cond_df

    .line 465
    int-to-float v12, v11

    const/high16 v13, 0x42080000    # 34.0f

    div-float/2addr v12, v13

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v12, v13

    float-to-int v12, v12

    add-int/2addr v12, v8

    .line 466
    .local v12, "plane":I
    iget-object v14, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v15, v11, 0x4

    add-int/2addr v15, v10

    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v17, v11, 0x4

    add-int/lit8 v17, v17, 0x2

    aget v8, v8, v17

    int-to-float v13, v12

    mul-float/2addr v13, v3

    add-float/2addr v8, v13

    add-float/2addr v8, v6

    rem-float/2addr v8, v6

    aput v8, v14, v15

    .line 467
    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v13, v11, 0x4

    add-int/lit8 v13, v13, 0x3

    iget-object v14, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v15, v11, 0x4

    add-int/lit8 v15, v15, 0x3

    aget v14, v14, v15

    int-to-float v15, v12

    mul-float/2addr v15, v4

    add-float/2addr v14, v15

    add-float/2addr v14, v9

    rem-float/2addr v14, v9

    aput v14, v8, v13

    .line 468
    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v13, v11, 0x4

    add-int/2addr v13, v7

    if-eqz v5, :cond_b7

    iget-object v15, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v18, v11, 0x4

    add-int/lit8 v18, v18, 0x2

    aget v15, v15, v18

    iget v7, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    mul-float/2addr v7, v3

    const/high16 v17, 0x40000000    # 2.0f

    mul-float v7, v7, v17

    int-to-float v14, v12

    mul-float/2addr v7, v14

    sub-float/2addr v15, v7

    goto :goto_b9

    :cond_b7
    const/high16 v15, -0x3d380000    # -100.0f

    :goto_b9
    aput v15, v8, v13

    .line 469
    iget-object v7, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v8, v11, 0x4

    const/4 v13, 0x1

    add-int/2addr v8, v13

    if-eqz v5, :cond_d6

    iget-object v14, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v15, v11, 0x4

    add-int/lit8 v15, v15, 0x3

    aget v14, v14, v15

    iget v15, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    mul-float/2addr v15, v4

    const/high16 v16, 0x40000000    # 2.0f

    mul-float v15, v15, v16

    int-to-float v13, v12

    mul-float/2addr v15, v13

    sub-float/2addr v14, v15

    goto :goto_d8

    :cond_d6
    const/high16 v14, -0x3d380000    # -100.0f

    :goto_d8
    aput v14, v7, v8

    .line 464
    .end local v12    # "plane":I
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    goto :goto_67

    .line 472
    .end local v6    # "w":F
    .end local v9    # "h":F
    .end local v11    # "i":I
    :cond_df
    iget-object v6, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    array-length v6, v6

    div-int/2addr v6, v10

    div-int/lit8 v6, v6, 0x4

    mul-int/lit8 v6, v6, 0x4

    .line 473
    .local v6, "slice":I
    const/4 v7, 0x0

    .local v7, "p":I
    :goto_e8
    if-ge v7, v10, :cond_10c

    .line 474
    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    iget v9, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSize:F

    add-int/lit8 v11, v7, 0x1

    int-to-float v11, v11

    mul-float/2addr v9, v11

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 475
    if-eqz v5, :cond_100

    .line 476
    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int v9, v7, v6

    iget-object v11, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v6, v11}, Landroid/graphics/Canvas;->drawLines([FIILandroid/graphics/Paint;)V

    .line 478
    :cond_100
    iget-object v8, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int v9, v7, v6

    iget-object v11, v0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v6, v11}, Landroid/graphics/Canvas;->drawPoints([FIILandroid/graphics/Paint;)V

    .line 473
    add-int/lit8 v7, v7, 0x1

    goto :goto_e8

    .line 480
    .end local v7    # "p":I
    :cond_10c
    return-void
.end method

.method public whitelist getOpacity()I
    .registers 2

    .line 494
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist getWarp()F
    .registers 2

    .line 416
    iget v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    return v0
.end method

.method public whitelist onBoundsChange(Landroid/graphics/Rect;)V
    .registers 9
    .param p1, "bounds"    # Landroid/graphics/Rect;

    .line 429
    iget-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 430
    iget v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSize:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mBuffer:F

    .line 431
    iget-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    iget v1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mBuffer:F

    float-to-int v1, v1

    neg-int v1, v1

    iget v2, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mBuffer:F

    float-to-int v2, v2

    neg-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->inset(II)V

    .line 432
    iget-object v0, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    .line 433
    .local v0, "w":F
    iget-object v1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mSpace:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    .line 434
    .local v1, "h":F
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2c
    const/16 v3, 0x22

    if-ge v2, v3, :cond_6d

    .line 435
    iget-object v3, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v4, v2, 0x4

    iget-object v5, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mRng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    mul-float/2addr v5, v0

    aput v5, v3, v4

    .line 436
    iget-object v3, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v4, v2, 0x4

    add-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mRng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    mul-float/2addr v5, v1

    aput v5, v3, v4

    .line 437
    iget-object v3, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v4, v2, 0x4

    add-int/lit8 v4, v4, 0x2

    iget-object v5, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v6, v2, 0x4

    aget v5, v5, v6

    aput v5, v3, v4

    .line 438
    iget-object v3, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v4, v2, 0x4

    add-int/lit8 v4, v4, 0x3

    iget-object v5, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mStars:[F

    mul-int/lit8 v6, v2, 0x4

    add-int/lit8 v6, v6, 0x1

    aget v5, v5, v6

    aput v5, v3, v4

    .line 434
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    .line 440
    .end local v2    # "i":I
    :cond_6d
    return-void
.end method

.method public whitelist setAlpha(I)V
    .registers 2
    .param p1, "alpha"    # I

    .line 485
    return-void
.end method

.method public whitelist setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2
    .param p1, "colorFilter"    # Landroid/graphics/ColorFilter;

    .line 490
    return-void
.end method

.method public blacklist setVelocity(FF)V
    .registers 3
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 443
    iput p1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mVx:F

    .line 444
    iput p2, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mVy:F

    .line 445
    return-void
.end method

.method public blacklist setWarp(F)V
    .registers 2
    .param p1, "warp"    # F

    .line 412
    iput p1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mWarp:F

    .line 413
    return-void
.end method

.method public blacklist update(J)V
    .registers 3
    .param p1, "dt"    # J

    .line 498
    iput-wide p1, p0, Lcom/android/internal/app/PlatLogoActivity$Starfield;->mDt:J

    .line 499
    return-void
.end method
