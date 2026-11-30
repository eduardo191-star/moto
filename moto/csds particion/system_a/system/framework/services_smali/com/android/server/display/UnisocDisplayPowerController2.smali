.class public Lcom/android/server/display/UnisocDisplayPowerController2;
.super Ljava/lang/Object;
.source "UnisocDisplayPowerController2.java"


# static fields
.field private static mBrightnessFallSpeed:[F

.field private static mBrightnessForFall:[F

.field private static mBrightnessForRise:[F

.field private static mBrightnessRiseSpeed:[F

.field public static mBrightnessToFallSpeed:Landroid/util/Spline;

.field public static mBrightnessToRiseSpeed:Landroid/util/Spline;


# instance fields
.field private mIsIncreasing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 34
    const/16 v0, 0x37

    new-array v1, v0, [F

    fill-array-data v1, :array_2e

    .line 40
    .local v1, "fArr":[F
    sput-object v1, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessForRise:[F

    .line 41
    new-array v0, v0, [F

    fill-array-data v0, :array_a0

    .line 47
    .local v0, "fArr2":[F
    sput-object v0, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessRiseSpeed:[F

    .line 48
    invoke-static {v1, v0}, Landroid/util/Spline;->createSpline([F[F)Landroid/util/Spline;

    move-result-object v2

    sput-object v2, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessToRiseSpeed:Landroid/util/Spline;

    .line 49
    const/16 v2, 0x15

    new-array v3, v2, [F

    fill-array-data v3, :array_112

    .line 55
    .local v3, "fArr3":[F
    sput-object v3, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessForFall:[F

    .line 56
    new-array v2, v2, [F

    fill-array-data v2, :array_140

    .line 79
    .local v2, "fArr4":[F
    sput-object v2, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessFallSpeed:[F

    .line 80
    invoke-static {v3, v2}, Landroid/util/Spline;->createSpline([F[F)Landroid/util/Spline;

    move-result-object v4

    sput-object v4, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessToFallSpeed:Landroid/util/Spline;

    .line 81
    .end local v0    # "fArr2":[F
    .end local v1    # "fArr":[F
    .end local v2    # "fArr4":[F
    .end local v3    # "fArr3":[F
    return-void

    nop

    :array_2e
    .array-data 4
        0x0
        0x3a03126f    # 5.0E-4f
        0x3aa2877f    # 0.00124f
        0x3b397785    # 0.00283f
        0x3b9aaa3b    # 0.00472f
        0x3c5a9004    # 0.01334f
        0x3c91bc56    # 0.01779f
        0x3cb40f67    # 0.02198f
        0x3cddebd9    # 0.02709f
        0x3d060568    # 0.03272f
        0x3d1ad42c    # 0.0378f
        0x3d2df506    # 0.04247f
        0x3d5b37ca    # 0.05352f
        0x3d780347    # 0.06055f
        0x3d8b8280    # 0.06812f
        0x3d9b866e    # 0.07594f
        0x3dabd902    # 0.08391f
        0x3dbcddd7    # 0.09222f
        0x3dd0fa59    # 0.10204f
        0x3de18698    # 0.11012f
        0x3df19a41    # 0.11797f
        0x3e01e258    # 0.12684f
        0x3e0aea74    # 0.13566f
        0x3e139970    # 0.14414f
        0x3e1c62a2    # 0.15272f
        0x3e25436c    # 0.16139f
        0x3e2e392e    # 0.17014f
        0x3e37bf1f    # 0.17944f
        0x3e4209ab    # 0.18949f
        0x3e4d234f    # 0.20033f
        0x3e5b4cc2    # 0.21416f
        0x3e6a6224    # 0.22889f
        0x3e805e5f    # 0.25072f
        0x3e8a6ca0    # 0.27036f
        0x3e947d80
        0x3ea1815a    # 0.31544f
        0x3eaf1e8e
        0x3ebf2cf9
        0x3ed0d307
        0x3ee32618    # 0.44365f
        0x3ef797cc    # 0.48358f
        0x3f081062    # 0.5315f
        0x3f1a1c04
        0x3f294ee4
        0x3f3b6502    # 0.73201f
        0x3f4363b2
        0x3f4bb98c    # 0.7958f
        0x3f597050    # 0.84937f
        0x3f6a0afa
        0x3f799b91    # 0.97503f
        0x3f7d460b
        0x3f7eadd6
        0x3f7f6018
        0x3f7fb54a    # 0.99886f
        0x3f800000    # 1.0f
    .end array-data

    :array_a0
    .array-data 4
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3db9ffd6    # 0.09082f
        0x3dc00a7c    # 0.09377f
        0x3dc3f91e    # 0.09569f
        0x3dcc49ba    # 0.09975f
        0x3dcc49ba    # 0.09975f
        0x3dc6ad2e    # 0.09701f
        0x3dc0d6f5    # 0.09416f
        0x3dd9d884    # 0.10637f
        0x3dd8c7e3    # 0.10585f
        0x3dd0678c    # 0.10176f
        0x3dd2e72e    # 0.10298f
        0x3dd5182b    # 0.10405f
        0x3dd6ffc1    # 0.10498f
        0x3de4894c    # 0.11159f
        0x3df71c97    # 0.12066f
        0x3e052bd4    # 0.13005f
        0x3e29eecc    # 0.16595f
        0x3e34ee39    # 0.17669f
        0x3e5945b7    # 0.21218f
        0x3e5945b7    # 0.21218f
        0x3e5967cb    # 0.21231f
        0x3e65f30e    # 0.22456f
        0x3e688f86    # 0.22711f
        0x3e747842    # 0.23874f
        0x3e7800a8    # 0.24219f
        0x3e887d2c
        0x3e900150
        0x3e952008    # 0.29126f
        0x3e905a71
        0x3e8a2489    # 0.26981f
        0x3e82c12b    # 0.25538f
        0x3e76b8fa    # 0.24094f
        0x3e614f8b    # 0.22003f
        0x3e57a249    # 0.21058f
        0x3e432767    # 0.19058f
        0x3e34d163    # 0.17658f
        0x3dd4562e    # 0.10368f
        0x3dc461fa    # 0.09589f
        0x3dc840e1    # 0.09778f
        0x3db88b97    # 0.09011f
        0x3db88b97    # 0.09011f
        0x3db88b97    # 0.09011f
    .end array-data

    :array_112
    .array-data 4
        0x0
        0x3d4cf6be    # 0.05004f
        0x3dcfbfc6    # 0.10144f
        0x3e1edfa4    # 0.15515f
        0x3e4ea20a    # 0.20179f
        0x3e8227d0    # 0.25421f
        0x3e9cf180    # 0.30653f
        0x3eb486ad    # 0.35259f
        0x3ed079e6
        0x3eead81b    # 0.45868f
        0x3f0128e1
        0x3f0fcb92    # 0.5617f
        0x3f19ccb8
        0x3f251a22    # 0.64493f
        0x3f36963e
        0x3f451783
        0x3f4d7492
        0x3f5dfce3    # 0.86714f
        0x3f68e2c1    # 0.90971f
        0x3f736ae8    # 0.95085f
        0x3f800000    # 1.0f
    .end array-data

    :array_140
    .array-data 4
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3cb43958    # 0.022f
        0x3cd4fdf4    # 0.026f
        0x3cf5c28f    # 0.03f
        0x3d03126f    # 0.032f
        0x3d1fbe77    # 0.039f
        0x3d23d70a    # 0.04f
        0x3d27ef9e    # 0.041f
        0x3d2c0831    # 0.042f
        0x3d3020c5    # 0.043f
        0x3d343958    # 0.044f
        0x3d343958    # 0.044f
        0x3d343958    # 0.044f
        0x3d343958    # 0.044f
        0x3d4ccccd    # 0.05f
        0x3d50e560    # 0.051f
        0x3d656042    # 0.056f
        0x3d7df3b6    # 0.062f
        0x3d8f5c29    # 0.07f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/UnisocDisplayPowerController2;->mIsIncreasing:Z

    .line 94
    return-void
.end method


# virtual methods
.method public brightChangeSpeedSpline(FFFFF)F
    .registers 9
    .param p1, "f"    # F
    .param p2, "f2"    # F
    .param p3, "f3"    # F
    .param p4, "f4"    # F
    .param p5, "f5"    # F

    .line 18
    sub-float v0, p4, p3

    sub-float v1, p2, p1

    div-float/2addr v0, v1

    .line 19
    .local v0, "f6":F
    mul-float v1, v0, p5

    mul-float v2, p1, v0

    sub-float v2, p3, v2

    add-float/2addr v1, v2

    return v1
.end method

.method public colorFadeOffAnimationDurationMillis()I
    .registers 2

    .line 23
    const/16 v0, 0x190

    return v0
.end method

.method public colorFadeOnAnimationDurationMillis()I
    .registers 2

    .line 27
    const/16 v0, 0xfa

    return v0
.end method

.method public decreaseNitsSpeend(F)F
    .registers 15
    .param p1, "f"    # F

    .line 117
    const/high16 v0, 0x43fa0000    # 500.0f

    const/16 v1, 0x9

    new-array v2, v1, [F

    fill-array-data v2, :array_3a

    .line 118
    .local v2, "fArr":[F
    const v3, 0x42fe91c4

    new-array v1, v1, [F

    fill-array-data v1, :array_50

    .line 119
    .local v1, "fArr2":[F
    cmpg-float v0, p1, v0

    if-gez v0, :cond_39

    .line 120
    const/4 v0, 0x0

    .line 121
    .local v0, "f2":F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    const/4 v4, 0x7

    if-gt v3, v4, :cond_37

    .line 122
    aget v4, v2, v3

    .line 123
    .local v4, "f3":F
    cmpl-float v5, p1, v4

    if-ltz v5, :cond_34

    .line 124
    add-int/lit8 v11, v3, 0x1

    .line 125
    .local v11, "i2":I
    aget v12, v2, v11

    .line 126
    .local v12, "f4":F
    cmpg-float v5, p1, v12

    if-gez v5, :cond_34

    .line 127
    aget v8, v1, v3

    aget v9, v1, v11

    move-object v5, p0

    move v6, v4

    move v7, v12

    move v10, p1

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/display/UnisocDisplayPowerController2;->brightChangeSpeedSpline(FFFFF)F

    move-result v0

    .line 121
    .end local v4    # "f3":F
    .end local v11    # "i2":I
    .end local v12    # "f4":F
    :cond_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_37
    nop

    .line 131
    .end local v3    # "i":I
    return v0

    .line 133
    .end local v0    # "f2":F
    :cond_39
    return v3

    :array_3a
    .array-data 4
        0x40000000    # 2.0f
        0x41200000    # 10.0f
        0x41c80000    # 25.0f
        0x42140000    # 37.0f
        0x42600000    # 56.0f
        0x42a80000    # 84.0f
        0x43170000    # 151.0f
        0x43db8000    # 439.0f
        0x43fa0000    # 500.0f
    .end array-data

    :array_50
    .array-data 4
        0x40800000    # 4.0f
        0x40800000    # 4.0f
        0x40918794    # 4.5478f
        0x4094b368
        0x40ea9518    # 7.3307f
        0x4113cac1    # 9.237f
        0x41bc5c29    # 23.545f
        0x42bda3b0
        0x42fe91c4
    .end array-data
.end method

.method public increaseNitsSpeend(F)F
    .registers 15
    .param p1, "f"    # F

    .line 97
    const/high16 v0, 0x43fa0000    # 500.0f

    const/4 v1, 0x7

    new-array v2, v1, [F

    fill-array-data v2, :array_3a

    .line 98
    .local v2, "fArr":[F
    const v3, 0x43bbebd0

    new-array v1, v1, [F

    fill-array-data v1, :array_4c

    .line 99
    .local v1, "fArr2":[F
    cmpg-float v0, p1, v0

    if-gez v0, :cond_38

    .line 100
    const/4 v0, 0x0

    .line 101
    .local v0, "f2":F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_16
    const/4 v4, 0x4

    if-gt v3, v4, :cond_36

    .line 102
    aget v4, v2, v3

    .line 103
    .local v4, "f3":F
    cmpl-float v5, p1, v4

    if-ltz v5, :cond_33

    .line 104
    add-int/lit8 v11, v3, 0x1

    .line 105
    .local v11, "i2":I
    aget v12, v2, v11

    .line 106
    .local v12, "f4":F
    cmpg-float v5, p1, v12

    if-gez v5, :cond_33

    .line 107
    aget v8, v1, v3

    aget v9, v1, v11

    move-object v5, p0

    move v6, v4

    move v7, v12

    move v10, p1

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/display/UnisocDisplayPowerController2;->brightChangeSpeedSpline(FFFFF)F

    move-result v0

    .line 101
    .end local v4    # "f3":F
    .end local v11    # "i2":I
    .end local v12    # "f4":F
    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_36
    nop

    .line 111
    .end local v3    # "i":I
    return v0

    .line 113
    .end local v0    # "f2":F
    :cond_38
    return v3

    nop

    :array_3a
    .array-data 4
        0x40000000    # 2.0f
        0x4019999a    # 2.4f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x43220000    # 162.0f
        0x43980000    # 304.0f
        0x43fa0000    # 500.0f
    .end array-data

    :array_4c
    .array-data 4
        0x3f80c49c    # 1.006f
        0x40ecc7a4
        0x41a31bda
        0x424a6445
        0x42d9dd8b
        0x43700c30
        0x43bbebd0
    .end array-data
.end method

.method public refreshRate(FZ)F
    .registers 5
    .param p1, "f"    # F
    .param p2, "z"    # Z

    .line 84
    invoke-static {p1}, Lcom/android/internal/display/BrightnessUtils;->convertGammaToLinear(F)F

    move-result v0

    .line 85
    .local v0, "convertGammaToLinear":F
    iput-boolean p2, p0, Lcom/android/server/display/UnisocDisplayPowerController2;->mIsIncreasing:Z

    .line 86
    if-eqz p2, :cond_f

    .line 87
    sget-object v1, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessToRiseSpeed:Landroid/util/Spline;

    invoke-virtual {v1, v0}, Landroid/util/Spline;->interpolate(F)F

    move-result v1

    return v1

    .line 89
    :cond_f
    sget-object v1, Lcom/android/server/display/UnisocDisplayPowerController2;->mBrightnessToFallSpeed:Landroid/util/Spline;

    invoke-virtual {v1, v0}, Landroid/util/Spline;->interpolate(F)F

    move-result v1

    return v1
.end method

.method public startScreenOnOffObserving()V
    .registers 1

    .line 31
    return-void
.end method
