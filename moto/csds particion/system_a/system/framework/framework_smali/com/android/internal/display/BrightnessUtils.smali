.class public Lcom/android/internal/display/BrightnessUtils;
.super Ljava/lang/Object;
.source "BrightnessUtils.java"


# static fields
.field private static final blacklist A:F = 1.0215f

.field private static final blacklist B:F = -8.049f

.field private static final blacklist C:F = -2.063f

.field private static final blacklist R:F = 0.1904f


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final blacklist convertGammaToLinear(F)F
    .registers 4
    .param p0, "val"    # F

    .line 51
    const v0, 0x3e42f838    # 0.1904f

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_e

    .line 52
    div-float v0, p0, v0

    invoke-static {v0}, Landroid/util/MathUtils;->sq(F)F

    move-result v0

    .local v0, "ret":F
    goto :goto_1f

    .line 54
    .end local v0    # "ret":F
    :cond_e
    const v0, -0x3ffbf7cf    # -2.063f

    sub-float v0, p0, v0

    const v1, 0x3f82c083    # 1.0215f

    div-float/2addr v0, v1

    invoke-static {v0}, Landroid/util/MathUtils;->exp(F)F

    move-result v0

    const v1, -0x3eff374c    # -8.049f

    add-float/2addr v0, v1

    .line 59
    .restart local v0    # "ret":F
    :goto_1f
    const/4 v1, 0x0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v1, v2}, Landroid/util/MathUtils;->constrain(FFF)F

    move-result v1

    .line 63
    .local v1, "normalizedRet":F
    div-float v2, v1, v2

    return v2
.end method

.method public static final blacklist convertLinearToGamma(F)F
    .registers 4
    .param p0, "val"    # F

    .line 74
    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr v0, p0

    .line 76
    .local v0, "normalizedVal":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_12

    .line 77
    invoke-static {v0}, Landroid/util/MathUtils;->sqrt(F)F

    move-result v1

    const v2, 0x3e42f838    # 0.1904f

    mul-float/2addr v1, v2

    .local v1, "ret":F
    goto :goto_23

    .line 79
    .end local v1    # "ret":F
    :cond_12
    const v1, -0x3eff374c    # -8.049f

    sub-float v1, v0, v1

    invoke-static {v1}, Landroid/util/MathUtils;->log(F)F

    move-result v1

    const v2, 0x3f82c083    # 1.0215f

    mul-float/2addr v1, v2

    const v2, -0x3ffbf7cf    # -2.063f

    add-float/2addr v1, v2

    .line 81
    .restart local v1    # "ret":F
    :goto_23
    return v1
.end method
