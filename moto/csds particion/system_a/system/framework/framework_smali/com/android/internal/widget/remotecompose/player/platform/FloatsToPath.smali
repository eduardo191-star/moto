.class public Lcom/android/internal/widget/remotecompose/player/platform/FloatsToPath;
.super Ljava/lang/Object;
.source "FloatsToPath.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist genPath(Landroid/graphics/Path;[FFF)V
    .registers 13
    .param p0, "retPath"    # Landroid/graphics/Path;
    .param p1, "floatPath"    # [F
    .param p2, "start"    # F
    .param p3, "stop"    # F

    .line 31
    const/4 v0, 0x0

    .line 32
    .local v0, "i":I
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 33
    .local v1, "path":Landroid/graphics/Path;
    :goto_6
    array-length v2, p1

    if-ge v0, v2, :cond_b4

    .line 34
    aget v2, p1, v0

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v2

    packed-switch v2, :pswitch_data_e8

    .line 92
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " Odd command "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, p1, v0

    .line 93
    invoke-static {v4}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 92
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_6

    .line 88
    :pswitch_31
    add-int/lit8 v0, v0, 0x1

    .line 90
    goto :goto_6

    .line 83
    :pswitch_34
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 84
    add-int/lit8 v0, v0, 0x1

    .line 86
    goto :goto_6

    .line 72
    :pswitch_3a
    add-int/lit8 v0, v0, 0x3

    .line 73
    add-int/lit8 v2, v0, 0x0

    aget v3, p1, v2

    add-int/lit8 v2, v0, 0x1

    aget v4, p1, v2

    add-int/lit8 v2, v0, 0x2

    aget v5, p1, v2

    add-int/lit8 v2, v0, 0x3

    aget v6, p1, v2

    add-int/lit8 v2, v0, 0x4

    aget v7, p1, v2

    add-int/lit8 v2, v0, 0x5

    aget v8, p1, v2

    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 78
    add-int/lit8 v0, v0, 0x6

    .line 80
    goto :goto_6

    .line 60
    :pswitch_5b
    add-int/lit8 v0, v0, 0x3

    .line 61
    nop

    .line 62
    add-int/lit8 v2, v0, 0x0

    aget v3, p1, v2

    add-int/lit8 v2, v0, 0x1

    aget v4, p1, v2

    add-int/lit8 v2, v0, 0x2

    aget v5, p1, v2

    add-int/lit8 v2, v0, 0x3

    aget v6, p1, v2

    add-int/lit8 v2, v0, 0x4

    aget v7, p1, v2

    move-object v2, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Path;->conicTo(FFFFF)V

    .line 68
    add-int/lit8 v0, v0, 0x5

    .line 70
    goto :goto_6

    .line 48
    :pswitch_79
    add-int/lit8 v0, v0, 0x3

    .line 49
    add-int/lit8 v2, v0, 0x0

    aget v2, p1, v2

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    add-int/lit8 v4, v0, 0x2

    aget v4, p1, v4

    add-int/lit8 v5, v0, 0x3

    aget v5, p1, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 55
    add-int/lit8 v0, v0, 0x4

    .line 58
    goto/16 :goto_6

    .line 42
    :pswitch_92
    add-int/lit8 v0, v0, 0x3

    .line 43
    add-int/lit8 v2, v0, 0x0

    aget v2, p1, v2

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 44
    add-int/lit8 v0, v0, 0x2

    .line 46
    goto/16 :goto_6

    .line 36
    :pswitch_a3
    add-int/lit8 v0, v0, 0x1

    .line 37
    add-int/lit8 v2, v0, 0x0

    aget v2, p1, v2

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 38
    add-int/lit8 v0, v0, 0x2

    .line 40
    goto/16 :goto_6

    .line 98
    :cond_b4
    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    .line 99
    const/4 v2, 0x0

    cmpl-float v3, p2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    if-gtz v3, :cond_c7

    cmpg-float v3, p3, v4

    if-gez v3, :cond_c3

    goto :goto_c7

    .line 112
    :cond_c3
    invoke-virtual {p0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto :goto_e7

    .line 100
    :cond_c7
    :goto_c7
    cmpg-float v3, p2, p3

    if-gez v3, :cond_e7

    .line 102
    new-instance v3, Landroid/graphics/PathMeasure;

    invoke-direct {v3}, Landroid/graphics/PathMeasure;-><init>()V

    .line 103
    .local v3, "measure":Landroid/graphics/PathMeasure;
    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 104
    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v5

    .line 105
    .local v5, "len":F
    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, v5

    .line 106
    .local v2, "scaleStart":F
    invoke-static {p3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v4, v5

    .line 107
    .local v4, "scaleStop":F
    const/4 v6, 0x1

    invoke-virtual {v3, v2, v4, p0, v6}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    .line 109
    .end local v2    # "scaleStart":F
    .end local v3    # "measure":Landroid/graphics/PathMeasure;
    .end local v4    # "scaleStop":F
    .end local v5    # "len":F
    nop

    .line 114
    :cond_e7
    :goto_e7
    return-void

    :pswitch_data_e8
    .packed-switch 0xa
        :pswitch_a3
        :pswitch_92
        :pswitch_79
        :pswitch_5b
        :pswitch_3a
        :pswitch_34
        :pswitch_31
    .end packed-switch
.end method
