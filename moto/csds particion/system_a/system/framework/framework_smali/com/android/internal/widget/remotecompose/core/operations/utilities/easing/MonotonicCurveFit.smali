.class public Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;
.super Ljava/lang/Object;
.source "MonotonicCurveFit.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MonotonicCurveFit"


# instance fields
.field private blacklist mExtrapolate:Z

.field blacklist mSlopeTemp:[D

.field private blacklist mT:[D

.field private blacklist mTangent:[[D

.field private blacklist mY:[[D


# direct methods
.method public constructor blacklist <init>([D[[D)V
    .registers 25
    .param p1, "time"    # [D
    .param p2, "y"    # [[D

    .line 38
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mExtrapolate:Z

    .line 39
    array-length v4, v1

    .line 40
    .local v4, "n":I
    const/4 v5, 0x0

    aget-object v6, v2, v5

    array-length v6, v6

    .line 41
    .local v6, "dim":I
    new-array v7, v6, [D

    iput-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    .line 42
    add-int/lit8 v7, v4, -0x1

    const/4 v8, 0x2

    new-array v9, v8, [I

    aput v6, v9, v3

    aput v7, v9, v5

    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[D

    .line 43
    .local v7, "slope":[[D
    new-array v8, v8, [I

    aput v6, v8, v3

    aput v4, v8, v5

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[D

    .line 44
    .local v3, "tangent":[[D
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_35
    if-ge v5, v6, :cond_82

    .line 45
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_38
    add-int/lit8 v9, v4, -0x1

    if-ge v8, v9, :cond_73

    .line 46
    add-int/lit8 v9, v8, 0x1

    aget-wide v9, v1, v9

    aget-wide v11, v1, v8

    sub-double/2addr v9, v11

    .line 47
    .local v9, "dt":D
    aget-object v11, v7, v8

    add-int/lit8 v12, v8, 0x1

    aget-object v12, v2, v12

    aget-wide v12, v12, v5

    aget-object v14, v2, v8

    aget-wide v14, v14, v5

    sub-double/2addr v12, v14

    div-double/2addr v12, v9

    aput-wide v12, v11, v5

    .line 48
    if-nez v8, :cond_5e

    .line 49
    aget-object v11, v3, v8

    aget-object v12, v7, v8

    aget-wide v12, v12, v5

    aput-wide v12, v11, v5

    goto :goto_70

    .line 51
    :cond_5e
    aget-object v11, v3, v8

    add-int/lit8 v12, v8, -0x1

    aget-object v12, v7, v12

    aget-wide v12, v12, v5

    aget-object v14, v7, v8

    aget-wide v14, v14, v5

    add-double/2addr v12, v14

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v12, v14

    aput-wide v12, v11, v5

    .line 45
    .end local v9    # "dt":D
    :goto_70
    add-int/lit8 v8, v8, 0x1

    goto :goto_38

    .line 54
    .end local v8    # "i":I
    :cond_73
    add-int/lit8 v8, v4, -0x1

    aget-object v8, v3, v8

    add-int/lit8 v9, v4, -0x2

    aget-object v9, v7, v9

    aget-wide v9, v9, v5

    aput-wide v9, v8, v5

    .line 44
    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    .line 57
    .end local v5    # "j":I
    :cond_82
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_83
    add-int/lit8 v8, v4, -0x1

    if-ge v5, v8, :cond_e0

    .line 58
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_88
    if-ge v8, v6, :cond_dd

    .line 59
    aget-object v9, v7, v5

    aget-wide v9, v9, v8

    const-wide/16 v11, 0x0

    cmpl-double v9, v9, v11

    if-nez v9, :cond_9f

    .line 60
    aget-object v9, v3, v5

    aput-wide v11, v9, v8

    .line 61
    add-int/lit8 v9, v5, 0x1

    aget-object v9, v3, v9

    aput-wide v11, v9, v8

    goto :goto_da

    .line 63
    :cond_9f
    aget-object v9, v3, v5

    aget-wide v9, v9, v8

    aget-object v11, v7, v5

    aget-wide v11, v11, v8

    div-double/2addr v9, v11

    .line 64
    .local v9, "a":D
    add-int/lit8 v11, v5, 0x1

    aget-object v11, v3, v11

    aget-wide v11, v11, v8

    aget-object v13, v7, v5

    aget-wide v13, v13, v8

    div-double/2addr v11, v13

    .line 65
    .local v11, "b":D
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v13

    .line 66
    .local v13, "h":D
    const-wide/high16 v15, 0x4022000000000000L    # 9.0

    cmpl-double v15, v13, v15

    if-lez v15, :cond_da

    .line 67
    const-wide/high16 v15, 0x4008000000000000L    # 3.0

    div-double/2addr v15, v13

    .line 68
    .local v15, "t":D
    aget-object v17, v3, v5

    mul-double v18, v15, v9

    aget-object v20, v7, v5

    aget-wide v20, v20, v8

    mul-double v18, v18, v20

    aput-wide v18, v17, v8

    .line 69
    add-int/lit8 v17, v5, 0x1

    aget-object v17, v3, v17

    mul-double v18, v15, v11

    aget-object v20, v7, v5

    aget-wide v20, v20, v8

    mul-double v18, v18, v20

    aput-wide v18, v17, v8

    .line 58
    .end local v9    # "a":D
    .end local v11    # "b":D
    .end local v13    # "h":D
    .end local v15    # "t":D
    :cond_da
    :goto_da
    add-int/lit8 v8, v8, 0x1

    goto :goto_88

    .line 57
    .end local v8    # "j":I
    :cond_dd
    add-int/lit8 v5, v5, 0x1

    goto :goto_83

    .line 74
    .end local v5    # "i":I
    :cond_e0
    iput-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    .line 75
    iput-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    .line 76
    iput-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    .line 77
    return-void
.end method

.method public static blacklist buildWave(Ljava/lang/String;)Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;
    .registers 11
    .param p0, "configString"    # Ljava/lang/String;

    .line 332
    move-object v0, p0

    .line 333
    .local v0, "str":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [D

    .line 334
    .local v1, "values":[D
    const/16 v2, 0x28

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 335
    .local v2, "start":I
    const/16 v3, 0x2c

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 336
    .local v4, "off1":I
    const/4 v5, 0x0

    .line 337
    .local v5, "count":I
    :goto_18
    const/4 v6, -0x1

    if-eq v4, v6, :cond_34

    .line 338
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 339
    .local v6, "tmp":Ljava/lang/String;
    add-int/lit8 v7, v5, 0x1

    .end local v5    # "count":I
    .local v7, "count":I
    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    aput-wide v8, v1, v5

    .line 340
    add-int/lit8 v5, v4, 0x1

    move v2, v5

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 341
    .end local v6    # "tmp":Ljava/lang/String;
    move v5, v7

    goto :goto_18

    .line 342
    .end local v7    # "count":I
    .restart local v5    # "count":I
    :cond_34
    const/16 v3, 0x29

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 343
    .end local v4    # "off1":I
    .local v3, "off1":I
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 344
    .local v4, "tmp":Ljava/lang/String;
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "count":I
    .local v6, "count":I
    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    aput-wide v7, v1, v5

    .line 346
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->buildWave([D)Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;

    move-result-object v5

    return-object v5
.end method

.method private static blacklist buildWave([D)Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;
    .registers 19
    .param p0, "values"    # [D

    .line 350
    move-object/from16 v0, p0

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x3

    const/4 v2, 0x2

    sub-int/2addr v1, v2

    .line 351
    .local v1, "length":I
    array-length v3, v0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 352
    .local v3, "len":I
    int-to-double v5, v3

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    div-double v5, v7, v5

    .line 353
    .local v5, "gap":D
    new-array v2, v2, [I

    aput v4, v2, v4

    const/4 v4, 0x0

    aput v1, v2, v4

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    .line 354
    .local v2, "points":[[D
    new-array v9, v1, [D

    .line 355
    .local v9, "time":[D
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_21
    array-length v11, v0

    if-ge v10, v11, :cond_5c

    .line 356
    aget-wide v11, v0, v10

    .line 357
    .local v11, "v":D
    add-int v13, v10, v3

    aget-object v13, v2, v13

    aput-wide v11, v13, v4

    .line 358
    add-int v13, v10, v3

    int-to-double v14, v10

    mul-double/2addr v14, v5

    aput-wide v14, v9, v13

    .line 359
    if-lez v10, :cond_59

    .line 360
    mul-int/lit8 v13, v3, 0x2

    add-int/2addr v13, v10

    aget-object v13, v2, v13

    add-double v14, v11, v7

    aput-wide v14, v13, v4

    .line 361
    mul-int/lit8 v13, v3, 0x2

    add-int/2addr v13, v10

    int-to-double v14, v10

    mul-double/2addr v14, v5

    add-double/2addr v14, v7

    aput-wide v14, v9, v13

    .line 363
    add-int/lit8 v13, v10, -0x1

    aget-object v13, v2, v13

    sub-double v14, v11, v7

    sub-double/2addr v14, v5

    aput-wide v14, v13, v4

    .line 364
    add-int/lit8 v13, v10, -0x1

    int-to-double v14, v10

    mul-double/2addr v14, v5

    const-wide/high16 v16, -0x4010000000000000L    # -1.0

    add-double v14, v14, v16

    sub-double/2addr v14, v5

    aput-wide v14, v9, v13

    .line 355
    .end local v11    # "v":D
    :cond_59
    add-int/lit8 v10, v10, 0x1

    goto :goto_21

    .line 368
    .end local v10    # "i":I
    :cond_5c
    new-instance v4, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;

    invoke-direct {v4, v9, v2}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;-><init>([D[[D)V

    return-object v4
.end method

.method private static blacklist diff(DDDDDD)D
    .registers 20
    .param p0, "h"    # D
    .param p2, "x"    # D
    .param p4, "y1"    # D
    .param p6, "y2"    # D
    .param p8, "t1"    # D
    .param p10, "t2"    # D

    .line 322
    mul-double v0, p2, p2

    .line 323
    .local v0, "x2":D
    const-wide/high16 v2, -0x3fe8000000000000L    # -6.0

    mul-double/2addr v2, v0

    mul-double/2addr v2, p6

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    mul-double v6, p2, v4

    mul-double/2addr v6, p6

    add-double/2addr v2, v6

    mul-double v6, v0, v4

    mul-double/2addr v6, p4

    add-double/2addr v2, v6

    mul-double/2addr v4, p2

    mul-double/2addr v4, p4

    sub-double/2addr v2, v4

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double v6, p0, v4

    mul-double v6, v6, p10

    mul-double/2addr v6, v0

    add-double/2addr v2, v6

    mul-double/2addr v4, p0

    mul-double v4, v4, p8

    mul-double/2addr v4, v0

    add-double/2addr v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, p0

    mul-double v4, v4, p10

    mul-double/2addr v4, p2

    sub-double/2addr v2, v4

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    mul-double/2addr v4, p0

    mul-double v4, v4, p8

    mul-double/2addr v4, p2

    sub-double/2addr v2, v4

    mul-double v4, p0, p8

    add-double/2addr v2, v4

    return-wide v2
.end method

.method private static blacklist interpolate(DDDDDD)D
    .registers 24
    .param p0, "h"    # D
    .param p2, "x"    # D
    .param p4, "y1"    # D
    .param p6, "y2"    # D
    .param p8, "t1"    # D
    .param p10, "t2"    # D

    .line 311
    mul-double v0, p2, p2

    .line 312
    .local v0, "x2":D
    mul-double v2, v0, p2

    .line 313
    .local v2, "x3":D
    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    mul-double/2addr v4, v2

    mul-double v4, v4, p6

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    mul-double v8, v0, v6

    mul-double v8, v8, p6

    add-double/2addr v4, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v10, v2, v8

    mul-double v10, v10, p4

    add-double/2addr v4, v10

    mul-double/2addr v6, v0

    mul-double v6, v6, p4

    sub-double/2addr v4, v6

    add-double v4, v4, p4

    mul-double v6, p0, p10

    mul-double/2addr v6, v2

    add-double/2addr v4, v6

    mul-double v6, p0, p8

    mul-double/2addr v6, v2

    add-double/2addr v4, v6

    mul-double v6, p0, p10

    mul-double/2addr v6, v0

    sub-double/2addr v4, v6

    mul-double v6, p0, v8

    mul-double v6, v6, p8

    mul-double/2addr v6, v0

    sub-double/2addr v4, v6

    mul-double v6, p0, p8

    mul-double/2addr v6, p2

    add-double/2addr v4, v6

    return-wide v4
.end method


# virtual methods
.method public blacklist getPos(DI)D
    .registers 32
    .param p1, "t"    # D
    .param p3, "j"    # I

    .line 204
    move-object/from16 v0, p0

    move/from16 v1, p3

    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    array-length v2, v2

    .line 205
    .local v2, "n":I
    iget-boolean v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mExtrapolate:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_52

    .line 206
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v5, v3, v4

    cmpg-double v3, p1, v5

    if-gtz v3, :cond_2b

    .line 207
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v3, v3, v4

    aget-wide v5, v3, v1

    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v7, v3, v4

    sub-double v7, p1, v7

    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v3, v3, v4

    invoke-virtual {v0, v3, v4, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(DI)D

    move-result-wide v3

    mul-double/2addr v7, v3

    add-double/2addr v5, v7

    return-wide v5

    .line 209
    :cond_2b
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v2, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_74

    .line 210
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v4, v2, -0x1

    aget-object v3, v3, v4

    aget-wide v3, v3, v1

    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v6, v2, -0x1

    aget-wide v5, v5, v6

    sub-double v5, p1, v5

    iget-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v8, v2, -0x1

    aget-wide v7, v7, v8

    invoke-virtual {v0, v7, v8, v1}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(DI)D

    move-result-wide v7

    mul-double/2addr v5, v7

    add-double/2addr v3, v5

    return-wide v3

    .line 213
    :cond_52
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v5, v3, v4

    cmpg-double v3, p1, v5

    if-gtz v3, :cond_61

    .line 214
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v3, v3, v4

    aget-wide v3, v3, v1

    return-wide v3

    .line 216
    :cond_61
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v2, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_74

    .line 217
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v4, v2, -0x1

    aget-object v3, v3, v4

    aget-wide v3, v3, v1

    return-wide v3

    .line 221
    :cond_74
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_75
    add-int/lit8 v4, v2, -0x1

    if-ge v3, v4, :cond_d2

    .line 222
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpl-double v4, p1, v4

    if-nez v4, :cond_88

    .line 223
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v4, v4, v3

    aget-wide v4, v4, v1

    return-wide v4

    .line 225
    :cond_88
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    cmpg-double v4, p1, v4

    if-gez v4, :cond_cf

    .line 226
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double/2addr v4, v6

    .line 227
    .local v4, "h":D
    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double v6, p1, v6

    div-double/2addr v6, v4

    .line 228
    .local v6, "x":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v8, v8, v3

    aget-wide v20, v8, v1

    .line 229
    .local v20, "y1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v22, v8, v1

    .line 230
    .local v22, "y2":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    aget-object v8, v8, v3

    aget-wide v24, v8, v1

    .line 231
    .local v24, "t1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v26, v8, v1

    .line 232
    .local v26, "t2":D
    move-wide v8, v4

    move-wide v10, v6

    move-wide/from16 v12, v20

    move-wide/from16 v14, v22

    move-wide/from16 v16, v24

    move-wide/from16 v18, v26

    invoke-static/range {v8 .. v19}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->interpolate(DDDDDD)D

    move-result-wide v8

    return-wide v8

    .line 221
    .end local v4    # "h":D
    .end local v6    # "x":D
    .end local v20    # "y1":D
    .end local v22    # "y2":D
    .end local v24    # "t1":D
    .end local v26    # "t2":D
    :cond_cf
    add-int/lit8 v3, v3, 0x1

    goto :goto_75

    .line 236
    .end local v3    # "i":I
    :cond_d2
    const-wide/16 v3, 0x0

    return-wide v3
.end method

.method public blacklist getPos(D[D)V
    .registers 33
    .param p1, "t"    # D
    .param p3, "v"    # [D

    .line 85
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    array-length v1, v1

    .line 86
    .local v1, "n":I
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    const/4 v3, 0x0

    aget-object v2, v2, v3

    array-length v2, v2

    .line 87
    .local v2, "dim":I
    iget-boolean v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mExtrapolate:Z

    if-eqz v4, :cond_6f

    .line 88
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpg-double v4, p1, v4

    if-gtz v4, :cond_3b

    .line 89
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    invoke-virtual {v0, v4, v5, v6}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(D[D)V

    .line 90
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_21
    if-ge v4, v2, :cond_3a

    .line 91
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    iget-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v7, v7, v3

    sub-double v7, p1, v7

    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    aget-wide v9, v9, v4

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    aput-wide v5, p3, v4

    .line 90
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 93
    .end local v4    # "j":I
    :cond_3a
    return-void

    .line 95
    :cond_3b
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_a1

    .line 96
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    invoke-virtual {v0, v3, v4, v5}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(D[D)V

    .line 97
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_51
    if-ge v3, v2, :cond_6e

    .line 98
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v5, v1, -0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v3

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v7, v1, -0x1

    aget-wide v6, v6, v7

    sub-double v6, p1, v6

    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    aget-wide v8, v8, v3

    mul-double/2addr v6, v8

    add-double/2addr v4, v6

    aput-wide v4, p3, v3

    .line 97
    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    .line 100
    .end local v3    # "j":I
    :cond_6e
    return-void

    .line 103
    :cond_6f
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpg-double v4, p1, v4

    if-gtz v4, :cond_86

    .line 104
    const/4 v4, 0x0

    .restart local v4    # "j":I
    :goto_78
    if-ge v4, v2, :cond_85

    .line 105
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    aput-wide v5, p3, v4

    .line 104
    add-int/lit8 v4, v4, 0x1

    goto :goto_78

    .line 107
    .end local v4    # "j":I
    :cond_85
    return-void

    .line 109
    :cond_86
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_a1

    .line 110
    const/4 v3, 0x0

    .restart local v3    # "j":I
    :goto_91
    if-ge v3, v2, :cond_a0

    .line 111
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v5, v1, -0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v3

    aput-wide v4, p3, v3

    .line 110
    add-int/lit8 v3, v3, 0x1

    goto :goto_91

    .line 113
    .end local v3    # "j":I
    :cond_a0
    return-void

    .line 117
    :cond_a1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_a2
    add-int/lit8 v4, v1, -0x1

    if-ge v3, v4, :cond_111

    .line 118
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpl-double v4, p1, v4

    if-nez v4, :cond_bc

    .line 119
    const/4 v4, 0x0

    .restart local v4    # "j":I
    :goto_af
    if-ge v4, v2, :cond_bc

    .line 120
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    aput-wide v5, p3, v4

    .line 119
    add-int/lit8 v4, v4, 0x1

    goto :goto_af

    .line 123
    .end local v4    # "j":I
    :cond_bc
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    cmpg-double v4, p1, v4

    if-gez v4, :cond_10e

    .line 124
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double/2addr v4, v6

    .line 125
    .local v4, "h":D
    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double v6, p1, v6

    div-double/2addr v6, v4

    .line 126
    .local v6, "x":D
    const/4 v8, 0x0

    move v14, v8

    .local v14, "j":I
    :goto_da
    if-ge v14, v2, :cond_10d

    .line 127
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v8, v8, v3

    aget-wide v20, v8, v14

    .line 128
    .local v20, "y1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v22, v8, v14

    .line 129
    .local v22, "y2":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    aget-object v8, v8, v3

    aget-wide v24, v8, v14

    .line 130
    .local v24, "t1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v26, v8, v14

    .line 131
    .local v26, "t2":D
    move-wide v8, v4

    move-wide v10, v6

    move-wide/from16 v12, v20

    move/from16 v28, v14

    .end local v14    # "j":I
    .local v28, "j":I
    move-wide/from16 v14, v22

    move-wide/from16 v16, v24

    move-wide/from16 v18, v26

    invoke-static/range {v8 .. v19}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->interpolate(DDDDDD)D

    move-result-wide v8

    aput-wide v8, p3, v28

    .line 126
    .end local v20    # "y1":D
    .end local v22    # "y2":D
    .end local v24    # "t1":D
    .end local v26    # "t2":D
    add-int/lit8 v14, v28, 0x1

    .end local v28    # "j":I
    .restart local v14    # "j":I
    goto :goto_da

    .line 133
    .end local v14    # "j":I
    :cond_10d
    return-void

    .line 117
    .end local v4    # "h":D
    .end local v6    # "x":D
    :cond_10e
    add-int/lit8 v3, v3, 0x1

    goto :goto_a2

    .line 136
    .end local v3    # "i":I
    :cond_111
    return-void
.end method

.method public blacklist getPos(D[F)V
    .registers 33
    .param p1, "t"    # D
    .param p3, "v"    # [F

    .line 144
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    array-length v1, v1

    .line 145
    .local v1, "n":I
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    const/4 v3, 0x0

    aget-object v2, v2, v3

    array-length v2, v2

    .line 146
    .local v2, "dim":I
    iget-boolean v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mExtrapolate:Z

    if-eqz v4, :cond_71

    .line 147
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpg-double v4, p1, v4

    if-gtz v4, :cond_3c

    .line 148
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    invoke-virtual {v0, v4, v5, v6}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(D[D)V

    .line 149
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_21
    if-ge v4, v2, :cond_3b

    .line 150
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    iget-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v7, v7, v3

    sub-double v7, p1, v7

    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    aget-wide v9, v9, v4

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    double-to-float v5, v5

    aput v5, p3, v4

    .line 149
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 152
    .end local v4    # "j":I
    :cond_3b
    return-void

    .line 154
    :cond_3c
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_a5

    .line 155
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    invoke-virtual {v0, v3, v4, v5}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->getSlope(D[D)V

    .line 156
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_52
    if-ge v3, v2, :cond_70

    .line 157
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v5, v1, -0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v3

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v7, v1, -0x1

    aget-wide v6, v6, v7

    sub-double v6, p1, v6

    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mSlopeTemp:[D

    aget-wide v8, v8, v3

    mul-double/2addr v6, v8

    add-double/2addr v4, v6

    double-to-float v4, v4

    aput v4, p3, v3

    .line 156
    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    .line 159
    .end local v3    # "j":I
    :cond_70
    return-void

    .line 162
    :cond_71
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpg-double v4, p1, v4

    if-gtz v4, :cond_89

    .line 163
    const/4 v4, 0x0

    .restart local v4    # "j":I
    :goto_7a
    if-ge v4, v2, :cond_88

    .line 164
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    double-to-float v5, v5

    aput v5, p3, v4

    .line 163
    add-int/lit8 v4, v4, 0x1

    goto :goto_7a

    .line 166
    .end local v4    # "j":I
    :cond_88
    return-void

    .line 168
    :cond_89
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_a5

    .line 169
    const/4 v3, 0x0

    .restart local v3    # "j":I
    :goto_94
    if-ge v3, v2, :cond_a4

    .line 170
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v5, v1, -0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v3

    double-to-float v4, v4

    aput v4, p3, v3

    .line 169
    add-int/lit8 v3, v3, 0x1

    goto :goto_94

    .line 172
    .end local v3    # "j":I
    :cond_a4
    return-void

    .line 176
    :cond_a5
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_a6
    add-int/lit8 v4, v1, -0x1

    if-ge v3, v4, :cond_117

    .line 177
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpl-double v4, p1, v4

    if-nez v4, :cond_c1

    .line 178
    const/4 v4, 0x0

    .restart local v4    # "j":I
    :goto_b3
    if-ge v4, v2, :cond_c1

    .line 179
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v5, v5, v3

    aget-wide v5, v5, v4

    double-to-float v5, v5

    aput v5, p3, v4

    .line 178
    add-int/lit8 v4, v4, 0x1

    goto :goto_b3

    .line 182
    .end local v4    # "j":I
    :cond_c1
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    cmpg-double v4, p1, v4

    if-gez v4, :cond_114

    .line 183
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v5, v3, 0x1

    aget-wide v4, v4, v5

    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double/2addr v4, v6

    .line 184
    .local v4, "h":D
    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v6, v6, v3

    sub-double v6, p1, v6

    div-double/2addr v6, v4

    .line 185
    .local v6, "x":D
    const/4 v8, 0x0

    move v14, v8

    .local v14, "j":I
    :goto_df
    if-ge v14, v2, :cond_113

    .line 186
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v8, v8, v3

    aget-wide v20, v8, v14

    .line 187
    .local v20, "y1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v22, v8, v14

    .line 188
    .local v22, "y2":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    aget-object v8, v8, v3

    aget-wide v24, v8, v14

    .line 189
    .local v24, "t1":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    add-int/lit8 v9, v3, 0x1

    aget-object v8, v8, v9

    aget-wide v26, v8, v14

    .line 190
    .local v26, "t2":D
    move-wide v8, v4

    move-wide v10, v6

    move-wide/from16 v12, v20

    move/from16 v28, v14

    .end local v14    # "j":I
    .local v28, "j":I
    move-wide/from16 v14, v22

    move-wide/from16 v16, v24

    move-wide/from16 v18, v26

    invoke-static/range {v8 .. v19}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->interpolate(DDDDDD)D

    move-result-wide v8

    double-to-float v8, v8

    aput v8, p3, v28

    .line 185
    .end local v20    # "y1":D
    .end local v22    # "y2":D
    .end local v24    # "t1":D
    .end local v26    # "t2":D
    add-int/lit8 v14, v28, 0x1

    .end local v28    # "j":I
    .restart local v14    # "j":I
    goto :goto_df

    .line 192
    .end local v14    # "j":I
    :cond_113
    return-void

    .line 176
    .end local v4    # "h":D
    .end local v6    # "x":D
    :cond_114
    add-int/lit8 v3, v3, 0x1

    goto :goto_a6

    .line 195
    .end local v3    # "i":I
    :cond_117
    return-void
.end method

.method public blacklist getSlope(DI)D
    .registers 33
    .param p1, "t"    # D
    .param p3, "j"    # I

    .line 277
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    array-length v1, v1

    .line 279
    .local v1, "n":I
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    const/4 v3, 0x0

    aget-wide v4, v2, v3

    cmpg-double v2, p1, v4

    if-gez v2, :cond_13

    .line 280
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v2, v2, v3

    .end local p1    # "t":D
    .local v2, "t":D
    goto :goto_26

    .line 281
    .end local v2    # "t":D
    .restart local p1    # "t":D
    :cond_13
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v3, v1, -0x1

    aget-wide v2, v2, v3

    cmpl-double v2, p1, v2

    if-ltz v2, :cond_24

    .line 282
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v3, v1, -0x1

    aget-wide v2, v2, v3

    .end local p1    # "t":D
    .restart local v2    # "t":D
    goto :goto_26

    .line 281
    .end local v2    # "t":D
    .restart local p1    # "t":D
    :cond_24
    move-wide/from16 v2, p1

    .line 284
    .end local p1    # "t":D
    .restart local v2    # "t":D
    :goto_26
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_27
    add-int/lit8 v5, v1, -0x1

    if-ge v4, v5, :cond_76

    .line 285
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v6, v4, 0x1

    aget-wide v5, v5, v6

    cmpg-double v5, v2, v5

    if-gtz v5, :cond_73

    .line 286
    iget-object v5, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v6, v4, 0x1

    aget-wide v5, v5, v6

    iget-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v7, v7, v4

    sub-double/2addr v5, v7

    .line 287
    .local v5, "h":D
    iget-object v7, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v7, v7, v4

    sub-double v7, v2, v7

    div-double/2addr v7, v5

    .line 288
    .local v7, "x":D
    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v9, v9, v4

    aget-wide v21, v9, p3

    .line 289
    .local v21, "y1":D
    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v10, v4, 0x1

    aget-object v9, v9, v10

    aget-wide v23, v9, p3

    .line 290
    .local v23, "y2":D
    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    aget-object v9, v9, v4

    aget-wide v25, v9, p3

    .line 291
    .local v25, "t1":D
    iget-object v9, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    add-int/lit8 v10, v4, 0x1

    aget-object v9, v9, v10

    aget-wide v27, v9, p3

    .line 292
    .local v27, "t2":D
    move-wide v9, v5

    move-wide v11, v7

    move-wide/from16 v13, v21

    move-wide/from16 v15, v23

    move-wide/from16 v17, v25

    move-wide/from16 v19, v27

    invoke-static/range {v9 .. v20}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->diff(DDDDDD)D

    move-result-wide v9

    div-double/2addr v9, v5

    return-wide v9

    .line 284
    .end local v5    # "h":D
    .end local v7    # "x":D
    .end local v21    # "y1":D
    .end local v23    # "y2":D
    .end local v25    # "t1":D
    .end local v27    # "t2":D
    :cond_73
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 295
    .end local v4    # "i":I
    :cond_76
    const-wide/16 v4, 0x0

    return-wide v4
.end method

.method public blacklist getSlope(D[D)V
    .registers 35
    .param p1, "t"    # D
    .param p3, "v"    # [D

    .line 245
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    array-length v1, v1

    .line 246
    .local v1, "n":I
    iget-object v2, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    const/4 v3, 0x0

    aget-object v2, v2, v3

    array-length v2, v2

    .line 247
    .local v2, "dim":I
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v4, v4, v3

    cmpg-double v4, p1, v4

    if-gtz v4, :cond_18

    .line 248
    iget-object v4, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v3, v4, v3

    .end local p1    # "t":D
    .local v3, "t":D
    goto :goto_2b

    .line 249
    .end local v3    # "t":D
    .restart local p1    # "t":D
    :cond_18
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    cmpl-double v3, p1, v3

    if-ltz v3, :cond_29

    .line 250
    iget-object v3, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v3, v3, v4

    .end local p1    # "t":D
    .restart local v3    # "t":D
    goto :goto_2b

    .line 249
    .end local v3    # "t":D
    .restart local p1    # "t":D
    :cond_29
    move-wide/from16 v3, p1

    .line 253
    .end local p1    # "t":D
    .restart local v3    # "t":D
    :goto_2b
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2c
    add-int/lit8 v6, v1, -0x1

    if-ge v5, v6, :cond_88

    .line 254
    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v7, v5, 0x1

    aget-wide v6, v6, v7

    cmpg-double v6, v3, v6

    if-gtz v6, :cond_85

    .line 255
    iget-object v6, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    add-int/lit8 v7, v5, 0x1

    aget-wide v6, v6, v7

    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v8, v8, v5

    sub-double/2addr v6, v8

    .line 256
    .local v6, "h":D
    iget-object v8, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    aget-wide v8, v8, v5

    sub-double v8, v3, v8

    div-double/2addr v8, v6

    .line 257
    .local v8, "x":D
    const/4 v10, 0x0

    move v14, v10

    .local v14, "j":I
    :goto_4e
    if-ge v14, v2, :cond_82

    .line 258
    iget-object v10, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    aget-object v10, v10, v5

    aget-wide v22, v10, v14

    .line 259
    .local v22, "y1":D
    iget-object v10, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mY:[[D

    add-int/lit8 v11, v5, 0x1

    aget-object v10, v10, v11

    aget-wide v24, v10, v14

    .line 260
    .local v24, "y2":D
    iget-object v10, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    aget-object v10, v10, v5

    aget-wide v26, v10, v14

    .line 261
    .local v26, "t1":D
    iget-object v10, v0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mTangent:[[D

    add-int/lit8 v11, v5, 0x1

    aget-object v10, v10, v11

    aget-wide v28, v10, v14

    .line 262
    .local v28, "t2":D
    move-wide v10, v6

    move-wide v12, v8

    move/from16 v30, v14

    .end local v14    # "j":I
    .local v30, "j":I
    move-wide/from16 v14, v22

    move-wide/from16 v16, v24

    move-wide/from16 v18, v26

    move-wide/from16 v20, v28

    invoke-static/range {v10 .. v21}, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->diff(DDDDDD)D

    move-result-wide v10

    div-double/2addr v10, v6

    aput-wide v10, p3, v30

    .line 257
    .end local v22    # "y1":D
    .end local v24    # "y2":D
    .end local v26    # "t1":D
    .end local v28    # "t2":D
    add-int/lit8 v14, v30, 0x1

    .end local v30    # "j":I
    .restart local v14    # "j":I
    goto :goto_4e

    :cond_82
    move/from16 v30, v14

    .line 264
    .end local v14    # "j":I
    goto :goto_88

    .line 253
    .end local v6    # "h":D
    .end local v8    # "x":D
    :cond_85
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    .line 267
    .end local v5    # "i":I
    :cond_88
    :goto_88
    return-void
.end method

.method public blacklist getTimePoints()[D
    .registers 2

    .line 299
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/utilities/easing/MonotonicCurveFit;->mT:[D

    return-object v0
.end method
