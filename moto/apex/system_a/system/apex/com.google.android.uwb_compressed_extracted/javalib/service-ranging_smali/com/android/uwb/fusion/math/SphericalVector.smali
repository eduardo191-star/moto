.class public Lcom/android/uwb/fusion/math/SphericalVector;
.super Ljava/lang/Object;
.source "SphericalVector.java"


# instance fields
.field public final azimuth:F

.field public final distance:F

.field public final elevation:F


# direct methods
.method private constructor <init>(FFF)V
    .registers 6

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-static {p2}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p2

    .line 67
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3fc90fdb

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1d

    const v1, 0x40490fdb    # (float)Math.PI

    sub-float v0, v1, v0

    .line 71
    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    mul-float/2addr p2, v0

    add-float/2addr p1, v1

    .line 80
    :cond_1d
    invoke-static {p1}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p1

    .line 82
    iput p3, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 83
    iput p1, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    .line 84
    iput p2, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    return-void
.end method

.method synthetic constructor <init>(FFFLcom/android/uwb/fusion/math/SphericalVector$1;)V
    .registers 5

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-void
.end method

.method public static fromAoAVector(Lcom/android/uwb/fusion/math/AoaVector;)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 8

    .line 156
    iget v0, p0, Lcom/android/uwb/fusion/math/AoaVector;->azimuth:F

    .line 157
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3fc90fdb

    cmpl-float v1, v1, v2

    if-lez v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    const v2, 0x40490fdb    # (float)Math.PI

    if-eqz v1, :cond_17

    sub-float v0, v2, v0

    :cond_17
    float-to-double v3, v0

    .line 161
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    .line 162
    iget v0, p0, Lcom/android/uwb/fusion/math/AoaVector;->elevation:F

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v3, v3

    mul-double/2addr v5, v5

    sub-double/2addr v3, v5

    const-wide/16 v5, 0x0

    .line 163
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    iget v0, p0, Lcom/android/uwb/fusion/math/AoaVector;->elevation:F

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    div-double/2addr v3, v5

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    .line 164
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->acos(D)D

    move-result-wide v3

    iget v0, p0, Lcom/android/uwb/fusion/math/AoaVector;->azimuth:F

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    float-to-double v5, v0

    mul-double/2addr v3, v5

    .line 168
    iget v0, p0, Lcom/android/uwb/fusion/math/AoaVector;->elevation:F

    if-eqz v1, :cond_5e

    .line 166
    new-instance v1, Lcom/android/uwb/fusion/math/SphericalVector;

    double-to-float v3, v3

    sub-float/2addr v2, v3

    iget p0, p0, Lcom/android/uwb/fusion/math/AoaVector;->distance:F

    invoke-direct {v1, v2, v0, p0}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-object v1

    .line 168
    :cond_5e
    new-instance v1, Lcom/android/uwb/fusion/math/SphericalVector;

    double-to-float v2, v3

    iget p0, p0, Lcom/android/uwb/fusion/math/AoaVector;->distance:F

    invoke-direct {v1, v2, v0, p0}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-object v1
.end method

.method public static fromCartesian(FFF)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 8

    mul-float v0, p0, p0

    mul-float v1, p1, p1

    add-float/2addr v0, v1

    mul-float v1, p2, p2

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 140
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_19

    .line 142
    new-instance p0, Lcom/android/uwb/fusion/math/SphericalVector;

    invoke-direct {p0, v1, v1, v1}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-object p0

    :cond_19
    float-to-double v1, p0

    neg-float p0, p2

    float-to-double v3, p0

    .line 144
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    double-to-float p0, v1

    div-float/2addr p1, v0

    const/high16 p2, -0x40800000    # -1.0f

    .line 145
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->asin(D)D

    move-result-wide p1

    double-to-float p1, p1

    .line 146
    new-instance p2, Lcom/android/uwb/fusion/math/SphericalVector;

    invoke-direct {p2, p0, p1, v0}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-object p2
.end method

.method public static fromCartesian(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 3

    .line 125
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget v0, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    iget v1, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    invoke-static {v0, v1, p0}, Lcom/android/uwb/fusion/math/SphericalVector;->fromCartesian(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    return-object p0
.end method

.method public static fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 4

    .line 97
    new-instance v0, Lcom/android/uwb/fusion/math/SphericalVector;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFF)V

    return-object v0
.end method


# virtual methods
.method public toAnnotated()Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 3

    .line 222
    new-instance v0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, v1, v1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    return-object v0
.end method

.method public toAnnotated(ZZZ)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 5

    .line 235
    new-instance v0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    return-object v0
.end method

.method public toCartesian()Lcom/android/uwb/fusion/math/Vector3;
    .registers 8

    .line 189
    iget v0, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 190
    iget v1, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    iget v2, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    mul-float/2addr v1, v0

    .line 191
    iget v0, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    iget v2, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v0, v2

    .line 192
    iget v2, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    iget v3, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    iget v5, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v2, v3

    .line 193
    iget p0, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v3, 0x3fc90fdb

    cmpg-float p0, p0, v3

    if-gtz p0, :cond_44

    neg-float v2, v2

    .line 196
    :cond_44
    new-instance p0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {p0, v1, v0, v2}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 207
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iget v1, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v1, v1

    .line 209
    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iget v2, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v2, v2

    .line 210
    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget p0, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 211
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 206
    const-string v1, "[\u29a1% 6.1f,\u29a8% 5.1f,\u2920%5.2f]"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
