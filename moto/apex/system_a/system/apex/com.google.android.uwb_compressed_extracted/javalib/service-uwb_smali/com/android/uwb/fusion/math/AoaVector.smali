.class public final Lcom/android/uwb/fusion/math/AoaVector;
.super Ljava/lang/Object;
.source "AoaVector.java"


# static fields
.field public static logWarnings:Z = false


# instance fields
.field public final azimuth:F

.field public final distance:F

.field public final elevation:F


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(FFF)V
    .registers 10

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    invoke-static {p2}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p2

    .line 79
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3fc90fdb

    cmpl-float v2, v0, v1

    const v3, 0x40490fdb    # (float)Math.PI

    if-lez v2, :cond_1d

    sub-float v0, v3, v0

    .line 83
    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    mul-float/2addr p2, v0

    add-float/2addr p1, v3

    .line 92
    :cond_1d
    invoke-static {p1}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p1

    .line 95
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-eqz v0, :cond_35

    .line 98
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v2

    mul-float/2addr v2, v3

    sub-float/2addr v2, p1

    goto :goto_36

    :cond_35
    move v2, p1

    .line 99
    :goto_36
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v4, v1

    if-lez v1, :cond_7b

    div-float/2addr p2, v4

    if-eqz v0, :cond_51

    .line 109
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    mul-float/2addr p1, v3

    div-float/2addr v2, v4

    sub-float/2addr p1, v2

    goto :goto_52

    :cond_51
    div-float/2addr p1, v4

    .line 111
    :goto_52
    sget-boolean v0, Lcom/android/uwb/fusion/math/AoaVector;->logWarnings:Z

    if-eqz v0, :cond_7b

    .line 114
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    float-to-double v1, p1

    .line 115
    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    float-to-double v2, p2

    .line 116
    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 112
    const-string v1, "AoA value is illegal by a factor of %4.3f: \u29a1% 3.1f,\u29a8% 3.1f"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "AOA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_7b
    iput p3, p0, Lcom/android/uwb/fusion/math/AoaVector;->distance:F

    .line 122
    iput p1, p0, Lcom/android/uwb/fusion/math/AoaVector;->azimuth:F

    .line 123
    iput p2, p0, Lcom/android/uwb/fusion/math/AoaVector;->elevation:F

    return-void
.end method

.method public static fromRadians(FFF)Lcom/android/uwb/fusion/math/AoaVector;
    .registers 4

    .line 144
    new-instance v0, Lcom/android/uwb/fusion/math/AoaVector;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/uwb/fusion/math/AoaVector;-><init>(FFF)V

    return-object v0
.end method


# virtual methods
.method public toSphericalVector()Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 1

    .line 131
    invoke-static {p0}, Lcom/android/uwb/fusion/math/SphericalVector;->fromAoAVector(Lcom/android/uwb/fusion/math/AoaVector;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 251
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iget v1, p0, Lcom/android/uwb/fusion/math/AoaVector;->azimuth:F

    float-to-double v1, v1

    .line 253
    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iget v2, p0, Lcom/android/uwb/fusion/math/AoaVector;->elevation:F

    float-to-double v2, v2

    .line 254
    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget p0, p0, Lcom/android/uwb/fusion/math/AoaVector;->distance:F

    .line 255
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 250
    const-string v1, "[\u29a1% 6.1f,\u29a8% 5.1f,\u2920%5.2f]"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
