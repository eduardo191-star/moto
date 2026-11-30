.class Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;
.super Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/Easing;
.source "CubicEasing.java"


# static fields
.field private static final blacklist ACCELERATE:[F

.field private static final blacklist ANTICIPATE:[F

.field private static final blacklist DECELERATE:[F

.field private static final blacklist D_ERROR:F = 1.0E-4f

.field private static final blacklist ERROR:F = 0.01f

.field private static final blacklist LINEAR:[F

.field private static final blacklist OVERSHOOT:[F

.field private static final blacklist STANDARD:[F


# instance fields
.field blacklist mType:F

.field blacklist mX1:F

.field blacklist mX2:F

.field blacklist mY1:F

.field blacklist mY2:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 25
    const/4 v0, 0x4

    new-array v1, v0, [F

    fill-array-data v1, :array_2c

    sput-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->STANDARD:[F

    .line 26
    new-array v1, v0, [F

    fill-array-data v1, :array_38

    sput-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->ACCELERATE:[F

    .line 27
    new-array v1, v0, [F

    fill-array-data v1, :array_44

    sput-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->DECELERATE:[F

    .line 28
    new-array v1, v0, [F

    fill-array-data v1, :array_50

    sput-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->LINEAR:[F

    .line 29
    new-array v1, v0, [F

    fill-array-data v1, :array_5c

    sput-object v1, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->ANTICIPATE:[F

    .line 30
    new-array v0, v0, [F

    fill-array-data v0, :array_68

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->OVERSHOOT:[F

    return-void

    :array_2c
    .array-data 4
        0x3ecccccd    # 0.4f
        0x0
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data

    :array_38
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3d4ccccd    # 0.05f
        0x3f4ccccd    # 0.8f
        0x3f333333    # 0.7f
    .end array-data

    :array_44
    .array-data 4
        0x0
        0x0
        0x3e4ccccd    # 0.2f
        0x3f733333    # 0.95f
    .end array-data

    :array_50
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data

    :array_5c
    .array-data 4
        0x3eb851ec    # 0.36f
        0x0
        0x3f28f5c3    # 0.66f
        -0x40f0a3d7    # -0.56f
    .end array-data

    :array_68
    .array-data 4
        0x3eae147b    # 0.34f
        0x3fc7ae14    # 1.56f
        0x3f23d70a    # 0.64f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor blacklist <init>(FFFF)V
    .registers 6
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 37
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/Easing;-><init>()V

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mType:F

    .line 20
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    .line 21
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    .line 22
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    .line 23
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    .line 38
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup(FFFF)V

    .line 39
    return-void
.end method

.method constructor blacklist <init>(I)V
    .registers 3
    .param p1, "type"    # I

    .line 32
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/Easing;-><init>()V

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mType:F

    .line 20
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    .line 21
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    .line 22
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    .line 23
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    .line 33
    int-to-float v0, p1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mType:F

    .line 34
    invoke-virtual {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->config(I)V

    .line 35
    return-void
.end method

.method private blacklist getDiffX(F)F
    .registers 9
    .param p1, "t"    # F

    .line 96
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p1

    .line 97
    .local v1, "t1":F
    const/high16 v2, 0x40400000    # 3.0f

    mul-float v3, v1, v2

    mul-float/2addr v3, v1

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v1

    mul-float/2addr v4, p1

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    sub-float/2addr v5, v6

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float/2addr v2, p1

    mul-float/2addr v2, p1

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    sub-float/2addr v0, v4

    mul-float/2addr v2, v0

    add-float/2addr v3, v2

    return v3
.end method

.method private blacklist getDiffY(F)F
    .registers 9
    .param p1, "t"    # F

    .line 101
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p1

    .line 102
    .local v1, "t1":F
    const/high16 v2, 0x40400000    # 3.0f

    mul-float v3, v1, v2

    mul-float/2addr v3, v1

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v1

    mul-float/2addr v4, p1

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    sub-float/2addr v5, v6

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float/2addr v2, p1

    mul-float/2addr v2, p1

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    sub-float/2addr v0, v4

    mul-float/2addr v2, v0

    add-float/2addr v3, v2

    return v3
.end method

.method private blacklist getX(F)F
    .registers 8
    .param p1, "t"    # F

    .line 78
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 80
    .local v0, "t1":F
    const/high16 v1, 0x40400000    # 3.0f

    mul-float v2, v0, v1

    mul-float/2addr v2, v0

    mul-float/2addr v2, p1

    .line 81
    .local v2, "f1":F
    mul-float/2addr v1, v0

    mul-float/2addr v1, p1

    mul-float/2addr v1, p1

    .line 82
    .local v1, "f2":F
    mul-float v3, p1, p1

    mul-float/2addr v3, p1

    .line 83
    .local v3, "f3":F
    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    mul-float/2addr v4, v2

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    add-float/2addr v4, v3

    return v4
.end method

.method private blacklist getY(F)F
    .registers 8
    .param p1, "t"    # F

    .line 87
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    .line 89
    .local v0, "t1":F
    const/high16 v1, 0x40400000    # 3.0f

    mul-float v2, v0, v1

    mul-float/2addr v2, v0

    mul-float/2addr v2, p1

    .line 90
    .local v2, "f1":F
    mul-float/2addr v1, v0

    mul-float/2addr v1, p1

    mul-float/2addr v1, p1

    .line 91
    .local v1, "f2":F
    mul-float v3, p1, p1

    mul-float/2addr v3, p1

    .line 92
    .local v3, "f3":F
    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    mul-float/2addr v4, v2

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    add-float/2addr v4, v3

    return v4
.end method


# virtual methods
.method public blacklist config(I)V
    .registers 3
    .param p1, "type"    # I

    .line 43
    packed-switch p1, :pswitch_data_2c

    goto :goto_28

    .line 60
    :pswitch_4
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->OVERSHOOT:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    goto :goto_28

    .line 57
    :pswitch_a
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->ANTICIPATE:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    .line 58
    goto :goto_28

    .line 54
    :pswitch_10
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->LINEAR:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    .line 55
    goto :goto_28

    .line 51
    :pswitch_16
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->DECELERATE:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    .line 52
    goto :goto_28

    .line 48
    :pswitch_1c
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->ACCELERATE:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    .line 49
    goto :goto_28

    .line 45
    :pswitch_22
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->STANDARD:[F

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup([F)V

    .line 46
    nop

    .line 63
    :goto_28
    int-to-float v0, p1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mType:F

    .line 64
    return-void

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_22
        :pswitch_1c
        :pswitch_16
        :pswitch_10
        :pswitch_a
        :pswitch_4
    .end packed-switch
.end method

.method public blacklist get(F)F
    .registers 10
    .param p1, "x"    # F

    .line 131
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    .line 132
    return v0

    .line 134
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_d

    .line 135
    return v0

    .line 137
    :cond_d
    const/high16 v0, 0x3f000000    # 0.5f

    .line 138
    .local v0, "t":F
    const/high16 v1, 0x3f000000    # 0.5f

    .line 139
    .local v1, "range":F
    :goto_11
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_27

    .line 140
    invoke-direct {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v2

    .line 141
    .local v2, "tx":F
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    .line 142
    cmpg-float v3, v2, p1

    if-gez v3, :cond_25

    .line 143
    add-float/2addr v0, v1

    goto :goto_26

    .line 145
    :cond_25
    sub-float/2addr v0, v1

    .line 147
    .end local v2    # "tx":F
    :goto_26
    goto :goto_11

    .line 148
    :cond_27
    sub-float v2, v0, v1

    invoke-direct {p0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v2

    .line 149
    .local v2, "x1":F
    add-float v3, v0, v1

    invoke-direct {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v3

    .line 150
    .local v3, "x2":F
    sub-float v4, v0, v1

    invoke-direct {p0, v4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getY(F)F

    move-result v4

    .line 151
    .local v4, "y1":F
    add-float v5, v0, v1

    invoke-direct {p0, v5}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getY(F)F

    move-result v5

    .line 152
    .local v5, "y2":F
    sub-float v6, v5, v4

    sub-float v7, p1, v2

    mul-float/2addr v6, v7

    sub-float v7, v3, v2

    div-float/2addr v6, v7

    add-float/2addr v6, v4

    return v6
.end method

.method public blacklist getDiff(F)F
    .registers 10
    .param p1, "x"    # F

    .line 109
    const/high16 v0, 0x3f000000    # 0.5f

    .line 110
    .local v0, "t":F
    const/high16 v1, 0x3f000000    # 0.5f

    .line 111
    .local v1, "range":F
    :goto_4
    const v2, 0x38d1b717    # 1.0E-4f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_1c

    .line 112
    invoke-direct {p0, v0}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v2

    .line 113
    .local v2, "tx":F
    float-to-double v3, v1

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    double-to-float v1, v3

    .line 114
    cmpg-float v3, v2, p1

    if-gez v3, :cond_1a

    .line 115
    add-float/2addr v0, v1

    goto :goto_1b

    .line 117
    :cond_1a
    sub-float/2addr v0, v1

    .line 119
    .end local v2    # "tx":F
    :goto_1b
    goto :goto_4

    .line 120
    :cond_1c
    sub-float v2, v0, v1

    invoke-direct {p0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v2

    .line 121
    .local v2, "x1":F
    add-float v3, v0, v1

    invoke-direct {p0, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getX(F)F

    move-result v3

    .line 122
    .local v3, "x2":F
    sub-float v4, v0, v1

    invoke-direct {p0, v4}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getY(F)F

    move-result v4

    .line 123
    .local v4, "y1":F
    add-float v5, v0, v1

    invoke-direct {p0, v5}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->getY(F)F

    move-result v5

    .line 124
    .local v5, "y2":F
    sub-float v6, v5, v4

    sub-float v7, v3, v2

    div-float/2addr v6, v7

    return v6
.end method

.method blacklist setup(FFFF)V
    .registers 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 71
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX1:F

    .line 72
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY1:F

    .line 73
    iput p3, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mX2:F

    .line 74
    iput p4, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->mY2:F

    .line 75
    return-void
.end method

.method blacklist setup([F)V
    .registers 6
    .param p1, "values"    # [F

    .line 67
    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget v1, p1, v1

    const/4 v2, 0x2

    aget v2, p1, v2

    const/4 v3, 0x3

    aget v3, p1, v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/CubicEasing;->setup(FFFF)V

    .line 68
    return-void
.end method
