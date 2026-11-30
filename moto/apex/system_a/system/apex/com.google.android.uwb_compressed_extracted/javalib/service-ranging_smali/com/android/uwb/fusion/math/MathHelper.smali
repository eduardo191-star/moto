.class public abstract Lcom/android/uwb/fusion/math/MathHelper;
.super Ljava/lang/Object;
.source "MathHelper.java"


# direct methods
.method public static normalizeRadians(F)F
    .registers 5

    const v0, 0x40490fdb    # (float)Math.PI

    sub-float v0, p0, v0

    const v1, 0x40c90fdb

    div-float/2addr v0, v1

    float-to-double v2, v0

    .line 72
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v0, v2

    mul-float/2addr v0, v1

    sub-float/2addr p0, v0

    return p0
.end method

.method public static rsqrt(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, p0, v0

    .line 51
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3993e6d2    # 2.821E-4f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_14

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr p0, v0

    div-float/2addr v1, p0

    return v1

    :cond_14
    float-to-double v1, p0

    .line 53
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float p0, v1

    div-float/2addr v0, p0

    return v0
.end method
