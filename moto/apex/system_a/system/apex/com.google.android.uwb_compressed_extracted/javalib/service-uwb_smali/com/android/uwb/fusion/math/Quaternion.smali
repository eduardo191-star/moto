.class public final Lcom/android/uwb/fusion/math/Quaternion;
.super Ljava/lang/Object;
.source "Quaternion.java"


# static fields
.field public static final IDENTITY:Lcom/android/uwb/fusion/math/Quaternion;


# instance fields
.field public final w:F

.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 57
    new-instance v0, Lcom/android/uwb/fusion/math/Quaternion;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v1, v2}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    sput-object v0, Lcom/android/uwb/fusion/math/Quaternion;->IDENTITY:Lcom/android/uwb/fusion/math/Quaternion;

    return-void
.end method

.method public constructor <init>(FFFF)V
    .registers 7

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-float v0, p1, p1

    mul-float v1, p2, p2

    add-float/2addr v0, v1

    mul-float v1, p3, p3

    add-float/2addr v0, v1

    mul-float v1, p4, p4

    add-float/2addr v0, v1

    mul-float/2addr p1, v0

    .line 83
    iput p1, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    mul-float/2addr p2, v0

    .line 84
    iput p2, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    mul-float/2addr p3, v0

    .line 85
    iput p3, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    mul-float/2addr p4, v0

    .line 86
    iput p4, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    return-void
.end method

.method public static axisAngle(Lcom/android/uwb/fusion/math/Vector3;F)Lcom/android/uwb/fusion/math/Quaternion;
    .registers 6

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    float-to-double v0, p1

    .line 93
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float p1, v2

    .line 94
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 95
    invoke-virtual {p0}, Lcom/android/uwb/fusion/math/Vector3;->normalized()Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    .line 96
    new-instance v1, Lcom/android/uwb/fusion/math/Quaternion;

    iget v2, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    mul-float/2addr v2, p1

    iget v3, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    mul-float/2addr v3, p1

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    mul-float/2addr p1, p0

    invoke-direct {v1, v2, v3, p1, v0}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    return-object v1
.end method

.method public static fromMatrix(Lcom/android/uwb/fusion/math/Matrix;)Lcom/android/uwb/fusion/math/Quaternion;
    .registers 14

    .line 130
    iget-object v0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x5

    aget v2, v0, v2

    add-float v3, v1, v2

    const/16 v4, 0xa

    aget v0, v0, v4

    add-float/2addr v3, v0

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    const/4 v5, 0x4

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/16 v8, 0x8

    const/16 v9, 0x9

    const/4 v10, 0x6

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f000000    # 0.5f

    if-ltz v4, :cond_40

    add-float/2addr v3, v11

    float-to-double v0, v3

    .line 134
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v1, v0, v12

    div-float/2addr v12, v0

    .line 137
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    aget v0, p0, v10

    aget v2, p0, v9

    sub-float/2addr v0, v2

    mul-float/2addr v0, v12

    .line 138
    aget v2, p0, v8

    aget v3, p0, v7

    sub-float/2addr v2, v3

    mul-float/2addr v2, v12

    .line 139
    aget v3, p0, v6

    aget p0, p0, v5

    sub-float/2addr v3, p0

    mul-float/2addr v3, v12

    goto/16 :goto_b4

    :cond_40
    cmpl-float v3, v1, v2

    if-lez v3, :cond_6e

    cmpl-float v3, v1, v0

    if-lez v3, :cond_6e

    add-float/2addr v1, v11

    sub-float/2addr v1, v2

    sub-float/2addr v1, v0

    float-to-double v0, v1

    .line 144
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v1, v0, v12

    div-float/2addr v12, v0

    .line 147
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    aget v0, p0, v6

    aget v2, p0, v5

    add-float/2addr v0, v2

    mul-float v2, v0, v12

    .line 148
    aget v0, p0, v8

    aget v3, p0, v7

    add-float/2addr v0, v3

    mul-float v3, v0, v12

    .line 149
    aget v0, p0, v10

    aget p0, p0, v9

    sub-float/2addr v0, p0

    mul-float p0, v0, v12

    move v0, v1

    move v1, p0

    goto :goto_b4

    :cond_6e
    cmpl-float v3, v2, v0

    if-lez v3, :cond_94

    add-float/2addr v2, v11

    sub-float/2addr v2, v1

    sub-float/2addr v2, v0

    float-to-double v0, v2

    .line 153
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v2, v0, v12

    div-float/2addr v12, v0

    .line 156
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    aget v0, p0, v6

    aget v1, p0, v5

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    .line 157
    aget v1, p0, v10

    aget v3, p0, v9

    add-float/2addr v1, v3

    mul-float v3, v1, v12

    .line 158
    aget v1, p0, v8

    aget p0, p0, v7

    :goto_91
    sub-float/2addr v1, p0

    mul-float/2addr v1, v12

    goto :goto_b4

    :cond_94
    add-float/2addr v0, v11

    sub-float/2addr v0, v1

    sub-float/2addr v0, v2

    float-to-double v0, v0

    .line 162
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v3, v0, v12

    div-float/2addr v12, v0

    .line 165
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    aget v0, p0, v8

    aget v1, p0, v7

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    .line 166
    aget v1, p0, v10

    aget v2, p0, v9

    add-float/2addr v1, v2

    mul-float v2, v1, v12

    .line 167
    aget v1, p0, v6

    aget p0, p0, v5

    goto :goto_91

    .line 170
    :goto_b4
    new-instance p0, Lcom/android/uwb/fusion/math/Quaternion;

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    return-object p0
.end method

.method public static multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;
    .registers 13

    .line 252
    iget v0, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    .line 253
    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    .line 254
    iget v2, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    .line 255
    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    .line 256
    iget v3, p1, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    .line 257
    iget v4, p1, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    .line 258
    iget v5, p1, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    .line 259
    iget p1, p1, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    .line 261
    new-instance v6, Lcom/android/uwb/fusion/math/Quaternion;

    mul-float v7, p0, v3

    mul-float v8, v0, p1

    add-float/2addr v7, v8

    mul-float v8, v1, v5

    add-float/2addr v7, v8

    mul-float v8, v2, v4

    sub-float/2addr v7, v8

    mul-float v8, p0, v4

    mul-float v9, v0, v5

    sub-float/2addr v8, v9

    mul-float v9, v1, p1

    add-float/2addr v8, v9

    mul-float v9, v2, v3

    add-float/2addr v8, v9

    mul-float v9, p0, v5

    mul-float v10, v0, v4

    add-float/2addr v9, v10

    mul-float v10, v1, v3

    sub-float/2addr v9, v10

    mul-float v10, v2, p1

    add-float/2addr v9, v10

    mul-float/2addr p0, p1

    mul-float/2addr v0, v3

    sub-float/2addr p0, v0

    mul-float/2addr v1, v4

    sub-float/2addr p0, v1

    mul-float/2addr v2, v5

    sub-float/2addr p0, v2

    invoke-direct {v6, v7, v8, v9, p0}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    return-object v6
.end method

.method public static yawPitchRoll(FFF)Lcom/android/uwb/fusion/math/Quaternion;
    .registers 6

    .line 112
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    invoke-static {v0, p0}, Lcom/android/uwb/fusion/math/Quaternion;->axisAngle(Lcom/android/uwb/fusion/math/Vector3;F)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p0

    .line 113
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {v0, v2, v1, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    invoke-static {v0, p1}, Lcom/android/uwb/fusion/math/Quaternion;->axisAngle(Lcom/android/uwb/fusion/math/Vector3;F)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p1

    .line 114
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {v0, v1, v1, v2}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    invoke-static {v0, p2}, Lcom/android/uwb/fusion/math/Quaternion;->axisAngle(Lcom/android/uwb/fusion/math/Vector3;F)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p2

    .line 115
    invoke-static {p0, p1}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public inverted()Lcom/android/uwb/fusion/math/Quaternion;
    .registers 5

    .line 214
    new-instance v0, Lcom/android/uwb/fusion/math/Quaternion;

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    neg-float v1, v1

    iget v2, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    neg-float v2, v2

    iget v3, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    neg-float v3, v3

    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    return-object v0
.end method

.method public rotateVector(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;
    .registers 11

    .line 233
    iget v0, p1, Lcom/android/uwb/fusion/math/Vector3;->x:F

    .line 234
    iget v1, p1, Lcom/android/uwb/fusion/math/Vector3;->y:F

    .line 235
    iget p1, p1, Lcom/android/uwb/fusion/math/Vector3;->z:F

    .line 237
    iget v2, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    mul-float v3, v2, p1

    iget v4, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    mul-float v5, v4, v1

    sub-float/2addr v3, v5

    iget v5, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    mul-float v6, v5, v0

    add-float/2addr v3, v6

    mul-float v6, v4, v0

    .line 238
    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    mul-float v7, p0, p1

    sub-float/2addr v6, v7

    mul-float v7, v5, v1

    add-float/2addr v6, v7

    mul-float v7, p0, v1

    mul-float v8, v2, v0

    sub-float/2addr v7, v8

    mul-float/2addr v5, p1

    add-float/2addr v7, v5

    mul-float v5, v2, v7

    mul-float v8, v4, v6

    sub-float/2addr v5, v8

    mul-float/2addr v4, v3

    mul-float/2addr v7, p0

    sub-float/2addr v4, v7

    mul-float/2addr p0, v6

    mul-float/2addr v2, v3

    sub-float/2addr p0, v2

    .line 243
    new-instance v2, Lcom/android/uwb/fusion/math/Vector3;

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v5, v3

    add-float/2addr v5, v0

    mul-float/2addr v4, v3

    add-float/2addr v4, v1

    mul-float/2addr p0, v3

    add-float/2addr p0, p1

    invoke-direct {v2, v5, v4, p0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 225
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "\u210d[% 4.2f,% 4.2f,% 4.2f,% 2.1f]"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toYawPitchRoll()Lcom/android/uwb/fusion/math/Vector3;
    .registers 13

    .line 424
    iget v0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    iget v2, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const v1, 0x3efffffe    # 0.49999994f

    cmpl-float v1, v0, v1

    const/4 v2, 0x0

    if-lez v1, :cond_2a

    .line 428
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    float-to-double v3, v1

    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    float-to-double v5, p0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    double-to-float p0, v3

    const v1, 0x3fc90fdb

    invoke-direct {v0, p0, v1, v2}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v0

    :cond_2a
    const v1, -0x41000002    # -0.49999994f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_48

    .line 433
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget v1, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    float-to-double v3, v1

    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    float-to-double v5, p0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    const-wide/high16 v5, -0x4000000000000000L    # -2.0

    mul-double/2addr v3, v5

    double-to-float p0, v3

    const v1, -0x4036f025

    invoke-direct {v0, p0, v1, v2}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v0

    :cond_48
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    float-to-double v2, v0

    .line 435
    invoke-static {v2, v3}, Ljava/lang/Math;->asin(D)D

    move-result-wide v2

    .line 436
    iget v0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    iget v4, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    mul-float/2addr v0, v4

    iget v5, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    iget v6, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    mul-float/2addr v6, v5

    add-float/2addr v0, v6

    mul-float/2addr v0, v1

    float-to-double v6, v0

    mul-float/2addr v5, v5

    mul-float/2addr v4, v4

    add-float/2addr v5, v4

    mul-float/2addr v5, v1

    float-to-double v4, v5

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double v4, v8, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    .line 437
    iget v0, p0, Lcom/android/uwb/fusion/math/Quaternion;->w:F

    iget v6, p0, Lcom/android/uwb/fusion/math/Quaternion;->z:F

    mul-float/2addr v0, v6

    iget v7, p0, Lcom/android/uwb/fusion/math/Quaternion;->x:F

    iget p0, p0, Lcom/android/uwb/fusion/math/Quaternion;->y:F

    mul-float/2addr p0, v7

    add-float/2addr v0, p0

    mul-float/2addr v0, v1

    float-to-double v10, v0

    mul-float/2addr v7, v7

    mul-float/2addr v6, v6

    add-float/2addr v7, v6

    mul-float/2addr v7, v1

    float-to-double v0, v7

    sub-double/2addr v8, v0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    .line 438
    new-instance p0, Lcom/android/uwb/fusion/math/Vector3;

    double-to-float v4, v4

    double-to-float v2, v2

    double-to-float v0, v0

    invoke-direct {p0, v4, v2, v0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object p0
.end method
