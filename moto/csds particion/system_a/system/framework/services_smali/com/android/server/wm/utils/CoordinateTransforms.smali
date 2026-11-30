.class public Lcom/android/server/wm/utils/CoordinateTransforms;
.super Ljava/lang/Object;
.source "CoordinateTransforms.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method public static computeRotationMatrix(IIILandroid/graphics/Matrix;)V
    .registers 6
    .param p0, "rotationDelta"    # I
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "outMatrix"    # Landroid/graphics/Matrix;

    .line 140
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_2a

    goto :goto_28

    .line 153
    :pswitch_5
    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 154
    int-to-float v1, p1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_28

    .line 149
    :pswitch_f
    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p3, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 150
    int-to-float v0, p1

    int-to-float v1, p2

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 151
    goto :goto_28

    .line 145
    :pswitch_1a
    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 146
    int-to-float v1, p2

    invoke-virtual {p3, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 147
    goto :goto_28

    .line 142
    :pswitch_24
    invoke-virtual {p3}, Landroid/graphics/Matrix;->reset()V

    .line 143
    nop

    .line 157
    :goto_28
    return-void

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_24
        :pswitch_1a
        :pswitch_f
        :pswitch_5
    .end packed-switch
.end method

.method public static transformLogicalToPhysicalCoordinates(IIILandroid/graphics/Matrix;)V
    .registers 7
    .param p0, "rotation"    # I
    .param p1, "physicalWidth"    # I
    .param p2, "physicalHeight"    # I
    .param p3, "out"    # Landroid/graphics/Matrix;

    .line 74
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_44

    .line 91
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown rotation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :pswitch_1b
    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 88
    neg-int v1, p2

    int-to-float v1, v1

    invoke-virtual {p3, v1, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 89
    goto :goto_42

    .line 83
    :pswitch_26
    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p3, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 84
    neg-int v0, p1

    int-to-float v0, v0

    neg-int v1, p2

    int-to-float v1, v1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 85
    goto :goto_42

    .line 79
    :pswitch_33
    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 80
    neg-int v1, p1

    int-to-float v1, v1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 81
    goto :goto_42

    .line 76
    :pswitch_3e
    invoke-virtual {p3}, Landroid/graphics/Matrix;->reset()V

    .line 77
    nop

    .line 93
    :goto_42
    return-void

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_3e
        :pswitch_33
        :pswitch_26
        :pswitch_1b
    .end packed-switch
.end method

.method public static transformPhysicalToLogicalCoordinates(IIILandroid/graphics/Matrix;)V
    .registers 7
    .param p0, "rotation"    # I
    .param p1, "physicalWidth"    # I
    .param p2, "physicalHeight"    # I
    .param p3, "out"    # Landroid/graphics/Matrix;

    .line 44
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_40

    .line 61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown rotation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :pswitch_1b
    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 58
    int-to-float v1, p2

    invoke-virtual {p3, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 59
    goto :goto_3e

    .line 53
    :pswitch_25
    const/high16 v0, 0x43340000    # 180.0f

    invoke-virtual {p3, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 54
    int-to-float v0, p1

    int-to-float v1, p2

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 55
    goto :goto_3e

    .line 49
    :pswitch_30
    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 50
    int-to-float v1, p1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 51
    goto :goto_3e

    .line 46
    :pswitch_3a
    invoke-virtual {p3}, Landroid/graphics/Matrix;->reset()V

    .line 47
    nop

    .line 63
    :goto_3e
    return-void

    nop

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_30
        :pswitch_25
        :pswitch_1b
    .end packed-switch
.end method

.method public static transformToRotation(IIIILandroid/graphics/Matrix;)V
    .registers 9
    .param p0, "oldRotation"    # I
    .param p1, "newRotation"    # I
    .param p2, "newWidth"    # I
    .param p3, "newHeight"    # I
    .param p4, "out"    # Landroid/graphics/Matrix;

    .line 128
    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v1, 0x3

    if-ne p1, v1, :cond_7

    :cond_6
    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 129
    .local v0, "flipped":Z
    :goto_8
    if-eqz v0, :cond_c

    move v1, p2

    goto :goto_d

    :cond_c
    move v1, p3

    .line 130
    .local v1, "h":I
    :goto_d
    if-eqz v0, :cond_11

    move v2, p3

    goto :goto_12

    :cond_11
    move v2, p2

    .line 132
    .local v2, "w":I
    :goto_12
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 133
    .local v3, "tmp":Landroid/graphics/Matrix;
    invoke-static {p0, v2, v1, p4}, Lcom/android/server/wm/utils/CoordinateTransforms;->transformLogicalToPhysicalCoordinates(IIILandroid/graphics/Matrix;)V

    .line 134
    invoke-static {p1, v2, v1, v3}, Lcom/android/server/wm/utils/CoordinateTransforms;->transformPhysicalToLogicalCoordinates(IIILandroid/graphics/Matrix;)V

    .line 135
    invoke-virtual {p4, v3}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 136
    return-void
.end method

.method public static transformToRotation(IILandroid/view/DisplayInfo;Landroid/graphics/Matrix;)V
    .registers 8
    .param p0, "oldRotation"    # I
    .param p1, "newRotation"    # I
    .param p2, "info"    # Landroid/view/DisplayInfo;
    .param p3, "out"    # Landroid/graphics/Matrix;

    .line 106
    iget v0, p2, Landroid/view/DisplayInfo;->rotation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    iget v0, p2, Landroid/view/DisplayInfo;->rotation:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_b

    :cond_a
    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    move v0, v1

    .line 107
    .local v0, "flipped":Z
    if-eqz v0, :cond_12

    iget v1, p2, Landroid/view/DisplayInfo;->logicalWidth:I

    goto :goto_14

    :cond_12
    iget v1, p2, Landroid/view/DisplayInfo;->logicalHeight:I

    .line 108
    .local v1, "h":I
    :goto_14
    if-eqz v0, :cond_19

    iget v2, p2, Landroid/view/DisplayInfo;->logicalHeight:I

    goto :goto_1b

    :cond_19
    iget v2, p2, Landroid/view/DisplayInfo;->logicalWidth:I

    .line 110
    .local v2, "w":I
    :goto_1b
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 111
    .local v3, "tmp":Landroid/graphics/Matrix;
    invoke-static {p0, v2, v1, p3}, Lcom/android/server/wm/utils/CoordinateTransforms;->transformLogicalToPhysicalCoordinates(IIILandroid/graphics/Matrix;)V

    .line 112
    invoke-static {p1, v2, v1, v3}, Lcom/android/server/wm/utils/CoordinateTransforms;->transformPhysicalToLogicalCoordinates(IIILandroid/graphics/Matrix;)V

    .line 113
    invoke-virtual {p3, v3}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 114
    return-void
.end method
