.class public Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;
.super Ljava/lang/Object;
.source "TricubicSplineInterpolatingFunction.java"

# interfaces
.implements Lorg/apache/commons/math/analysis/TrivariateRealFunction;


# static fields
.field private static final AINV:[[D


# instance fields
.field private final splines:[[[Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

.field private final xval:[D

.field private final yval:[D

.field private final zval:[D


# direct methods
.method static constructor <clinit>()V
    .registers 66

    .line 44
    const/16 v0, 0x40

    new-array v2, v0, [D

    move-object v1, v2

    fill-array-data v2, :array_1c0

    new-array v3, v0, [D

    move-object v2, v3

    fill-array-data v3, :array_2c4

    new-array v4, v0, [D

    move-object v3, v4

    fill-array-data v4, :array_3c8

    new-array v5, v0, [D

    move-object v4, v5

    fill-array-data v5, :array_4cc

    new-array v6, v0, [D

    move-object v5, v6

    fill-array-data v6, :array_5d0

    new-array v7, v0, [D

    move-object v6, v7

    fill-array-data v7, :array_6d4

    new-array v8, v0, [D

    move-object v7, v8

    fill-array-data v8, :array_7d8

    new-array v9, v0, [D

    move-object v8, v9

    fill-array-data v9, :array_8dc

    new-array v10, v0, [D

    move-object v9, v10

    fill-array-data v10, :array_9e0

    new-array v11, v0, [D

    move-object v10, v11

    fill-array-data v11, :array_ae4

    new-array v12, v0, [D

    move-object v11, v12

    fill-array-data v12, :array_be8

    new-array v13, v0, [D

    move-object v12, v13

    fill-array-data v13, :array_cec

    new-array v14, v0, [D

    move-object v13, v14

    fill-array-data v14, :array_df0

    new-array v15, v0, [D

    move-object v14, v15

    fill-array-data v15, :array_ef4

    new-array v15, v0, [D

    move-object/from16 v16, v15

    fill-array-data v16, :array_ff8

    move-object/from16 v65, v1

    new-array v1, v0, [D

    move-object/from16 v16, v1

    fill-array-data v1, :array_10fc

    new-array v1, v0, [D

    move-object/from16 v17, v1

    fill-array-data v1, :array_1200

    new-array v1, v0, [D

    move-object/from16 v18, v1

    fill-array-data v1, :array_1304

    new-array v1, v0, [D

    move-object/from16 v19, v1

    fill-array-data v1, :array_1408

    new-array v1, v0, [D

    move-object/from16 v20, v1

    fill-array-data v1, :array_150c

    new-array v1, v0, [D

    move-object/from16 v21, v1

    fill-array-data v1, :array_1610

    new-array v1, v0, [D

    move-object/from16 v22, v1

    fill-array-data v1, :array_1714

    new-array v1, v0, [D

    move-object/from16 v23, v1

    fill-array-data v1, :array_1818

    new-array v1, v0, [D

    move-object/from16 v24, v1

    fill-array-data v1, :array_191c

    new-array v1, v0, [D

    move-object/from16 v25, v1

    fill-array-data v1, :array_1a20

    new-array v1, v0, [D

    move-object/from16 v26, v1

    fill-array-data v1, :array_1b24

    new-array v1, v0, [D

    move-object/from16 v27, v1

    fill-array-data v1, :array_1c28

    new-array v1, v0, [D

    move-object/from16 v28, v1

    fill-array-data v1, :array_1d2c

    new-array v1, v0, [D

    move-object/from16 v29, v1

    fill-array-data v1, :array_1e30

    new-array v1, v0, [D

    move-object/from16 v30, v1

    fill-array-data v1, :array_1f34

    new-array v1, v0, [D

    move-object/from16 v31, v1

    fill-array-data v1, :array_2038

    new-array v1, v0, [D

    move-object/from16 v32, v1

    fill-array-data v1, :array_213c

    new-array v1, v0, [D

    move-object/from16 v33, v1

    fill-array-data v1, :array_2240

    new-array v1, v0, [D

    move-object/from16 v34, v1

    fill-array-data v1, :array_2344

    new-array v1, v0, [D

    move-object/from16 v35, v1

    fill-array-data v1, :array_2448

    new-array v1, v0, [D

    move-object/from16 v36, v1

    fill-array-data v1, :array_254c

    new-array v1, v0, [D

    move-object/from16 v37, v1

    fill-array-data v1, :array_2650

    new-array v1, v0, [D

    move-object/from16 v38, v1

    fill-array-data v1, :array_2754

    new-array v1, v0, [D

    move-object/from16 v39, v1

    fill-array-data v1, :array_2858

    new-array v1, v0, [D

    move-object/from16 v40, v1

    fill-array-data v1, :array_295c

    new-array v1, v0, [D

    move-object/from16 v41, v1

    fill-array-data v1, :array_2a60

    new-array v1, v0, [D

    move-object/from16 v42, v1

    fill-array-data v1, :array_2b64

    new-array v1, v0, [D

    move-object/from16 v43, v1

    fill-array-data v1, :array_2c68

    new-array v1, v0, [D

    move-object/from16 v44, v1

    fill-array-data v1, :array_2d6c

    new-array v1, v0, [D

    move-object/from16 v45, v1

    fill-array-data v1, :array_2e70

    new-array v1, v0, [D

    move-object/from16 v46, v1

    fill-array-data v1, :array_2f74

    new-array v1, v0, [D

    move-object/from16 v47, v1

    fill-array-data v1, :array_3078

    new-array v1, v0, [D

    move-object/from16 v48, v1

    fill-array-data v1, :array_317c

    new-array v1, v0, [D

    move-object/from16 v49, v1

    fill-array-data v1, :array_3280

    new-array v1, v0, [D

    move-object/from16 v50, v1

    fill-array-data v1, :array_3384

    new-array v1, v0, [D

    move-object/from16 v51, v1

    fill-array-data v1, :array_3488

    new-array v1, v0, [D

    move-object/from16 v52, v1

    fill-array-data v1, :array_358c

    new-array v1, v0, [D

    move-object/from16 v53, v1

    fill-array-data v1, :array_3690

    new-array v1, v0, [D

    move-object/from16 v54, v1

    fill-array-data v1, :array_3794

    new-array v1, v0, [D

    move-object/from16 v55, v1

    fill-array-data v1, :array_3898

    new-array v1, v0, [D

    move-object/from16 v56, v1

    fill-array-data v1, :array_399c

    new-array v1, v0, [D

    move-object/from16 v57, v1

    fill-array-data v1, :array_3aa0

    new-array v1, v0, [D

    move-object/from16 v58, v1

    fill-array-data v1, :array_3ba4

    new-array v1, v0, [D

    move-object/from16 v59, v1

    fill-array-data v1, :array_3ca8

    new-array v1, v0, [D

    move-object/from16 v60, v1

    fill-array-data v1, :array_3dac

    new-array v1, v0, [D

    move-object/from16 v61, v1

    fill-array-data v1, :array_3eb0

    new-array v1, v0, [D

    move-object/from16 v62, v1

    fill-array-data v1, :array_3fb4

    new-array v1, v0, [D

    move-object/from16 v63, v1

    fill-array-data v1, :array_40b8

    new-array v0, v0, [D

    move-object/from16 v64, v0

    fill-array-data v0, :array_41bc

    move-object/from16 v1, v65

    filled-new-array/range {v1 .. v64}, [[D

    move-result-object v0

    sput-object v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->AINV:[[D

    return-void

    nop

    :array_1c0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2c4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3c8
    .array-data 8
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_4cc
    .array-data 8
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_5d0
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_6d4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_7d8
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_8dc
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_9e0
    .array-data 8
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_ae4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_be8
    .array-data 8
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_cec
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_df0
    .array-data 8
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_ef4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_ff8
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_10fc
    .array-data 8
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1200
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1304
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1408
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_150c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1610
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1714
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1818
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_191c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1a20
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1b24
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1c28
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1d2c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1e30
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1f34
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2038
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_213c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2240
    .array-data 8
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2344
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2448
    .array-data 8
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        0x0
        0x0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_254c
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2650
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2754
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
    .end array-data

    :array_2858
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        0x0
        0x0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_295c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
    .end array-data

    :array_2a60
    .array-data 8
        0x4022000000000000L    # 9.0
        0x0
        -0x3fde000000000000L    # -9.0
        0x0
        -0x3fde000000000000L    # -9.0
        0x0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2b64
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4022000000000000L    # 9.0
        0x0
        -0x3fde000000000000L    # -9.0
        0x0
        -0x3fde000000000000L    # -9.0
        0x0
        0x4022000000000000L    # 9.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data

    :array_2c68
    .array-data 8
        -0x3fc5000000000000L    # -27.0
        0x403b000000000000L    # 27.0
        0x403b000000000000L    # 27.0
        -0x3fc5000000000000L    # -27.0
        0x403b000000000000L    # 27.0
        -0x3fc5000000000000L    # -27.0
        -0x3fc5000000000000L    # -27.0
        0x403b000000000000L    # 27.0
        -0x3fce000000000000L    # -18.0
        -0x3fde000000000000L    # -9.0
        0x4032000000000000L    # 18.0
        0x4022000000000000L    # 9.0
        0x4032000000000000L    # 18.0
        0x4022000000000000L    # 9.0
        -0x3fce000000000000L    # -18.0
        -0x3fde000000000000L    # -9.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
    .end array-data

    :array_2d6c
    .array-data 8
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4022000000000000L    # 9.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4022000000000000L    # 9.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
    .end array-data

    :array_2e70
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2f74
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
    .end array-data

    :array_3078
    .array-data 8
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x4020000000000000L    # 8.0
        0x4010000000000000L    # 4.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
    .end array-data

    :array_317c
    .array-data 8
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe0000000000000L    # -8.0
        0x4020000000000000L    # 8.0
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
    .end array-data

    :array_3280
    .array-data 8
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3384
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3488
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_358c
    .array-data 8
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3690
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3794
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
    .end array-data

    :array_3898
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x0
        0x0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
    .end array-data

    :array_399c
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_3aa0
    .array-data 8
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3ba4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        0x4018000000000000L    # 6.0
        0x0
        -0x3fe8000000000000L    # -6.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        -0x3ff8000000000000L    # -3.0
        0x0
        0x4008000000000000L    # 3.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4010000000000000L    # -1.0
        0x0
    .end array-data

    :array_3ca8
    .array-data 8
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4032000000000000L    # 18.0
        0x4032000000000000L    # 18.0
        -0x3fce000000000000L    # -18.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        -0x3fd8000000000000L    # -12.0
        -0x3fe8000000000000L    # -6.0
        0x4028000000000000L    # 12.0
        0x4018000000000000L    # 6.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4022000000000000L    # 9.0
        -0x3fde000000000000L    # -9.0
        -0x3fde000000000000L    # -9.0
        0x4022000000000000L    # 9.0
        0x4020000000000000L    # 8.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x4018000000000000L    # 6.0
        0x4008000000000000L    # 3.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff8000000000000L    # -3.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x3ff0000000000000L    # 1.0
    .end array-data

    :array_3dac
    .array-data 8
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe0000000000000L    # -8.0
        0x4020000000000000L    # 8.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        0x4008000000000000L    # 3.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4010000000000000L    # -1.0
    .end array-data

    :array_3eb0
    .array-data 8
        0x4010000000000000L    # 4.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3fb4
    .array-data 8
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        -0x3ff0000000000000L    # -4.0
        0x0
        0x4010000000000000L    # 4.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x4000000000000000L    # 2.0
        0x0
        -0x4000000000000000L    # -2.0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data

    :array_40b8
    .array-data 8
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fd8000000000000L    # -12.0
        -0x3fd8000000000000L    # -12.0
        0x4028000000000000L    # 12.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        0x4020000000000000L    # 8.0
        0x4010000000000000L    # 4.0
        0x4020000000000000L    # 8.0
        0x4010000000000000L    # 4.0
        -0x3fe0000000000000L    # -8.0
        -0x3ff0000000000000L    # -4.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3fe8000000000000L    # -6.0
        0x4018000000000000L    # 6.0
        0x4018000000000000L    # 6.0
        -0x3fe8000000000000L    # -6.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        -0x3ff0000000000000L    # -4.0
        -0x4000000000000000L    # -2.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x3ff8000000000000L    # -3.0
        0x4008000000000000L    # 3.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
    .end array-data

    :array_41bc
    .array-data 8
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        -0x3fe0000000000000L    # -8.0
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        0x4020000000000000L    # 8.0
        0x4020000000000000L    # 8.0
        -0x3fe0000000000000L    # -8.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4010000000000000L    # 4.0
        -0x3ff0000000000000L    # -4.0
        -0x3ff0000000000000L    # -4.0
        0x4010000000000000L    # 4.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x4000000000000000L    # 2.0
        -0x4000000000000000L    # -2.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
        0x3ff0000000000000L    # 1.0
    .end array-data
.end method

.method public constructor <init>([D[D[D[[[D[[[D[[[D[[[D[[[D[[[D[[[D[[[D)V
    .registers 166
    .param p1, "x"    # [D
    .param p2, "y"    # [D
    .param p3, "z"    # [D
    .param p4, "f"    # [[[D
    .param p5, "dFdX"    # [[[D
    .param p6, "dFdY"    # [[[D
    .param p7, "dFdZ"    # [[[D
    .param p8, "d2FdXdY"    # [[[D
    .param p9, "d2FdXdZ"    # [[[D
    .param p10, "d2FdYdZ"    # [[[D
    .param p11, "d3FdXdYdZ"    # [[[D

    .line 155
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 156
    move-object/from16 v14, p1

    array-length v15, v14

    .line 157
    .local v15, "xLen":I
    move-object/from16 v10, p2

    array-length v11, v10

    .line 158
    .local v11, "yLen":I
    array-length v13, v1

    .line 160
    .local v13, "zLen":I
    if-eqz v15, :cond_4fb

    if-eqz v11, :cond_4fb

    array-length v12, v1

    if-eqz v12, :cond_4fb

    array-length v12, v2

    if-eqz v12, :cond_4fb

    const/4 v12, 0x0

    aget-object v1, v2, v12

    array-length v1, v1

    if-eqz v1, :cond_4fb

    .line 163
    array-length v1, v2

    if-ne v15, v1, :cond_4f1

    .line 166
    array-length v1, v3

    if-ne v15, v1, :cond_4e7

    .line 169
    array-length v1, v4

    if-ne v15, v1, :cond_4dd

    .line 172
    array-length v1, v5

    if-ne v15, v1, :cond_4d3

    .line 175
    array-length v1, v6

    if-ne v15, v1, :cond_4c9

    .line 178
    array-length v1, v7

    if-ne v15, v1, :cond_4bf

    .line 181
    array-length v1, v8

    if-ne v15, v1, :cond_4b5

    .line 184
    array-length v1, v9

    if-ne v15, v1, :cond_4a8

    .line 188
    invoke-static/range {p1 .. p1}, Lorg/apache/commons/math/util/MathUtils;->checkOrder([D)V

    .line 189
    invoke-static/range {p2 .. p2}, Lorg/apache/commons/math/util/MathUtils;->checkOrder([D)V

    .line 190
    invoke-static/range {p3 .. p3}, Lorg/apache/commons/math/util/MathUtils;->checkOrder([D)V

    .line 192
    invoke-virtual/range {p1 .. p1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    .line 193
    invoke-virtual/range {p2 .. p2}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    .line 194
    invoke-virtual/range {p3 .. p3}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    .line 196
    const/4 v1, 0x1

    add-int/lit8 v12, v15, -0x1

    .line 197
    .local v12, "lastI":I
    add-int/lit8 v10, v11, -0x1

    .line 198
    .local v10, "lastJ":I
    add-int/lit8 v14, v13, -0x1

    .line 199
    .local v14, "lastK":I
    move/from16 v20, v15

    const/4 v1, 0x3

    .end local v15    # "xLen":I
    .local v20, "xLen":I
    new-array v15, v1, [I

    const/4 v1, 0x2

    aput v14, v15, v1

    const/4 v1, 0x1

    aput v10, v15, v1

    const/4 v1, 0x0

    aput v12, v15, v1

    const-class v1, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    invoke-static {v1, v15}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    iput-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->splines:[[[Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    .line 201
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_87
    if-ge v1, v12, :cond_4a6

    .line 202
    aget-object v15, v2, v1

    array-length v15, v15

    if-ne v15, v11, :cond_497

    .line 205
    aget-object v15, v3, v1

    array-length v15, v15

    if-ne v15, v11, :cond_488

    .line 208
    aget-object v15, v4, v1

    array-length v15, v15

    if-ne v15, v11, :cond_479

    .line 211
    aget-object v15, v5, v1

    array-length v15, v15

    if-ne v15, v11, :cond_46a

    .line 214
    aget-object v15, v6, v1

    array-length v15, v15

    if-ne v15, v11, :cond_45b

    .line 217
    aget-object v15, v7, v1

    array-length v15, v15

    if-ne v15, v11, :cond_44c

    .line 220
    aget-object v15, v8, v1

    array-length v15, v15

    if-ne v15, v11, :cond_43d

    .line 223
    aget-object v15, v9, v1

    array-length v15, v15

    if-ne v15, v11, :cond_42b

    .line 227
    const/4 v15, 0x1

    add-int/lit8 v21, v1, 0x1

    .line 228
    .local v21, "ip1":I
    const/4 v15, 0x0

    .local v15, "j":I
    :goto_b5
    if-ge v15, v10, :cond_415

    .line 229
    aget-object v22, v2, v1

    move/from16 v23, v10

    .end local v10    # "lastJ":I
    .local v23, "lastJ":I
    aget-object v10, v22, v15

    array-length v10, v10

    if-ne v10, v13, :cond_406

    .line 232
    aget-object v10, v3, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3fb

    .line 235
    aget-object v10, v4, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3f0

    .line 238
    aget-object v10, v5, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3e5

    .line 241
    aget-object v10, v6, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3da

    .line 244
    aget-object v10, v7, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3cf

    .line 247
    aget-object v10, v8, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3c4

    .line 250
    aget-object v10, v9, v1

    aget-object v10, v10, v15

    array-length v10, v10

    if-ne v10, v13, :cond_3b9

    .line 254
    const/4 v10, 0x1

    add-int/lit8 v22, v15, 0x1

    .line 255
    .local v22, "jp1":I
    const/16 v18, 0x0

    move/from16 v10, v18

    .local v10, "k":I
    :goto_f8
    if-ge v10, v14, :cond_3a5

    .line 256
    const/16 v18, 0x1

    add-int/lit8 v24, v10, 0x1

    .line 258
    .local v24, "kp1":I
    aget-object v25, v2, v1

    aget-object v25, v25, v15

    aget-wide v25, v25, v10

    aget-object v27, v2, v21

    aget-object v27, v27, v15

    aget-wide v27, v27, v10

    aget-object v29, v2, v1

    aget-object v29, v29, v22

    aget-wide v29, v29, v10

    aget-object v31, v2, v21

    aget-object v31, v31, v22

    aget-wide v31, v31, v10

    aget-object v33, v2, v1

    aget-object v33, v33, v15

    aget-wide v33, v33, v24

    aget-object v35, v2, v21

    aget-object v35, v35, v15

    aget-wide v35, v35, v24

    aget-object v37, v2, v1

    aget-object v37, v37, v22

    aget-wide v37, v37, v24

    aget-object v39, v2, v21

    aget-object v39, v39, v22

    aget-wide v39, v39, v24

    aget-object v41, v3, v1

    aget-object v41, v41, v15

    aget-wide v41, v41, v10

    aget-object v43, v3, v21

    aget-object v43, v43, v15

    aget-wide v43, v43, v10

    aget-object v45, v3, v1

    aget-object v45, v45, v22

    aget-wide v45, v45, v10

    aget-object v47, v3, v21

    aget-object v47, v47, v22

    aget-wide v47, v47, v10

    aget-object v49, v3, v1

    aget-object v49, v49, v15

    aget-wide v49, v49, v24

    aget-object v51, v3, v21

    aget-object v51, v51, v15

    aget-wide v51, v51, v24

    aget-object v53, v3, v1

    aget-object v53, v53, v22

    aget-wide v53, v53, v24

    aget-object v55, v3, v21

    aget-object v55, v55, v22

    aget-wide v55, v55, v24

    aget-object v57, v4, v1

    aget-object v57, v57, v15

    aget-wide v57, v57, v10

    aget-object v59, v4, v21

    aget-object v59, v59, v15

    aget-wide v59, v59, v10

    aget-object v61, v4, v1

    aget-object v61, v61, v22

    aget-wide v61, v61, v10

    aget-object v63, v4, v21

    aget-object v63, v63, v22

    aget-wide v63, v63, v10

    aget-object v65, v4, v1

    aget-object v65, v65, v15

    aget-wide v65, v65, v24

    aget-object v67, v4, v21

    aget-object v67, v67, v15

    aget-wide v67, v67, v24

    aget-object v69, v4, v1

    aget-object v69, v69, v22

    aget-wide v69, v69, v24

    aget-object v71, v4, v21

    aget-object v71, v71, v22

    aget-wide v71, v71, v24

    aget-object v73, v5, v1

    aget-object v73, v73, v15

    aget-wide v73, v73, v10

    aget-object v75, v5, v21

    aget-object v75, v75, v15

    aget-wide v75, v75, v10

    aget-object v77, v5, v1

    aget-object v77, v77, v22

    aget-wide v77, v77, v10

    aget-object v79, v5, v21

    aget-object v79, v79, v22

    aget-wide v79, v79, v10

    aget-object v81, v5, v1

    aget-object v81, v81, v15

    aget-wide v81, v81, v24

    aget-object v83, v5, v21

    aget-object v83, v83, v15

    aget-wide v83, v83, v24

    aget-object v85, v5, v1

    aget-object v85, v85, v22

    aget-wide v85, v85, v24

    aget-object v87, v5, v21

    aget-object v87, v87, v22

    aget-wide v87, v87, v24

    aget-object v89, v6, v1

    aget-object v89, v89, v15

    aget-wide v89, v89, v10

    aget-object v91, v6, v21

    aget-object v91, v91, v15

    aget-wide v91, v91, v10

    aget-object v93, v6, v1

    aget-object v93, v93, v22

    aget-wide v93, v93, v10

    aget-object v95, v6, v21

    aget-object v95, v95, v22

    aget-wide v95, v95, v10

    aget-object v97, v6, v1

    aget-object v97, v97, v15

    aget-wide v97, v97, v24

    aget-object v99, v6, v21

    aget-object v99, v99, v15

    aget-wide v99, v99, v24

    aget-object v101, v6, v1

    aget-object v101, v101, v22

    aget-wide v101, v101, v24

    aget-object v103, v6, v21

    aget-object v103, v103, v22

    aget-wide v103, v103, v24

    aget-object v105, v7, v1

    aget-object v105, v105, v15

    aget-wide v105, v105, v10

    aget-object v107, v7, v21

    aget-object v107, v107, v15

    aget-wide v107, v107, v10

    aget-object v109, v7, v1

    aget-object v109, v109, v22

    aget-wide v109, v109, v10

    aget-object v111, v7, v21

    aget-object v111, v111, v22

    aget-wide v111, v111, v10

    aget-object v113, v7, v1

    aget-object v113, v113, v15

    aget-wide v113, v113, v24

    aget-object v115, v7, v21

    aget-object v115, v115, v15

    aget-wide v115, v115, v24

    aget-object v117, v7, v1

    aget-object v117, v117, v22

    aget-wide v117, v117, v24

    aget-object v119, v7, v21

    aget-object v119, v119, v22

    aget-wide v119, v119, v24

    aget-object v121, v8, v1

    aget-object v121, v121, v15

    aget-wide v121, v121, v10

    aget-object v123, v8, v21

    aget-object v123, v123, v15

    aget-wide v123, v123, v10

    aget-object v125, v8, v1

    aget-object v125, v125, v22

    aget-wide v125, v125, v10

    aget-object v127, v8, v21

    aget-object v127, v127, v22

    aget-wide v127, v127, v10

    aget-object v129, v8, v1

    aget-object v129, v129, v15

    aget-wide v129, v129, v24

    aget-object v131, v8, v21

    aget-object v131, v131, v15

    aget-wide v131, v131, v24

    aget-object v133, v8, v1

    aget-object v133, v133, v22

    aget-wide v133, v133, v24

    aget-object v135, v8, v21

    aget-object v135, v135, v22

    aget-wide v135, v135, v24

    aget-object v137, v9, v1

    aget-object v137, v137, v15

    aget-wide v137, v137, v10

    aget-object v139, v9, v21

    aget-object v139, v139, v15

    aget-wide v139, v139, v10

    aget-object v141, v9, v1

    aget-object v141, v141, v22

    aget-wide v141, v141, v10

    aget-object v143, v9, v21

    aget-object v143, v143, v22

    aget-wide v143, v143, v10

    aget-object v145, v9, v1

    aget-object v145, v145, v15

    aget-wide v145, v145, v24

    aget-object v147, v9, v21

    aget-object v147, v147, v15

    aget-wide v147, v147, v24

    aget-object v149, v9, v1

    aget-object v149, v149, v22

    aget-wide v149, v149, v24

    aget-object v151, v9, v21

    aget-object v151, v151, v22

    aget-wide v151, v151, v24

    move/from16 v153, v12

    .end local v12    # "lastI":I
    .local v153, "lastI":I
    const/16 v12, 0x40

    new-array v12, v12, [D

    const/16 v19, 0x0

    aput-wide v25, v12, v19

    const/16 v18, 0x1

    aput-wide v27, v12, v18

    const/16 v16, 0x2

    aput-wide v29, v12, v16

    const/16 v17, 0x3

    aput-wide v31, v12, v17

    const/16 v25, 0x4

    aput-wide v33, v12, v25

    const/16 v25, 0x5

    aput-wide v35, v12, v25

    const/16 v25, 0x6

    aput-wide v37, v12, v25

    const/16 v25, 0x7

    aput-wide v39, v12, v25

    const/16 v25, 0x8

    aput-wide v41, v12, v25

    const/16 v25, 0x9

    aput-wide v43, v12, v25

    const/16 v25, 0xa

    aput-wide v45, v12, v25

    const/16 v25, 0xb

    aput-wide v47, v12, v25

    const/16 v25, 0xc

    aput-wide v49, v12, v25

    const/16 v25, 0xd

    aput-wide v51, v12, v25

    const/16 v25, 0xe

    aput-wide v53, v12, v25

    const/16 v25, 0xf

    aput-wide v55, v12, v25

    const/16 v25, 0x10

    aput-wide v57, v12, v25

    const/16 v25, 0x11

    aput-wide v59, v12, v25

    const/16 v25, 0x12

    aput-wide v61, v12, v25

    const/16 v25, 0x13

    aput-wide v63, v12, v25

    const/16 v25, 0x14

    aput-wide v65, v12, v25

    const/16 v25, 0x15

    aput-wide v67, v12, v25

    const/16 v25, 0x16

    aput-wide v69, v12, v25

    const/16 v25, 0x17

    aput-wide v71, v12, v25

    const/16 v25, 0x18

    aput-wide v73, v12, v25

    const/16 v25, 0x19

    aput-wide v75, v12, v25

    const/16 v25, 0x1a

    aput-wide v77, v12, v25

    const/16 v25, 0x1b

    aput-wide v79, v12, v25

    const/16 v25, 0x1c

    aput-wide v81, v12, v25

    const/16 v25, 0x1d

    aput-wide v83, v12, v25

    const/16 v25, 0x1e

    aput-wide v85, v12, v25

    const/16 v25, 0x1f

    aput-wide v87, v12, v25

    const/16 v25, 0x20

    aput-wide v89, v12, v25

    const/16 v25, 0x21

    aput-wide v91, v12, v25

    const/16 v25, 0x22

    aput-wide v93, v12, v25

    const/16 v25, 0x23

    aput-wide v95, v12, v25

    const/16 v25, 0x24

    aput-wide v97, v12, v25

    const/16 v25, 0x25

    aput-wide v99, v12, v25

    const/16 v25, 0x26

    aput-wide v101, v12, v25

    const/16 v25, 0x27

    aput-wide v103, v12, v25

    const/16 v25, 0x28

    aput-wide v105, v12, v25

    const/16 v25, 0x29

    aput-wide v107, v12, v25

    const/16 v25, 0x2a

    aput-wide v109, v12, v25

    const/16 v25, 0x2b

    aput-wide v111, v12, v25

    const/16 v25, 0x2c

    aput-wide v113, v12, v25

    const/16 v25, 0x2d

    aput-wide v115, v12, v25

    const/16 v25, 0x2e

    aput-wide v117, v12, v25

    const/16 v25, 0x2f

    aput-wide v119, v12, v25

    const/16 v25, 0x30

    aput-wide v121, v12, v25

    const/16 v25, 0x31

    aput-wide v123, v12, v25

    const/16 v25, 0x32

    aput-wide v125, v12, v25

    const/16 v25, 0x33

    aput-wide v127, v12, v25

    const/16 v25, 0x34

    aput-wide v129, v12, v25

    const/16 v25, 0x35

    aput-wide v131, v12, v25

    const/16 v25, 0x36

    aput-wide v133, v12, v25

    const/16 v25, 0x37

    aput-wide v135, v12, v25

    const/16 v25, 0x38

    aput-wide v137, v12, v25

    const/16 v25, 0x39

    aput-wide v139, v12, v25

    const/16 v25, 0x3a

    aput-wide v141, v12, v25

    const/16 v25, 0x3b

    aput-wide v143, v12, v25

    const/16 v25, 0x3c

    aput-wide v145, v12, v25

    const/16 v25, 0x3d

    aput-wide v147, v12, v25

    const/16 v25, 0x3e

    aput-wide v149, v12, v25

    const/16 v25, 0x3f

    aput-wide v151, v12, v25

    .line 300
    .local v12, "beta":[D
    move/from16 v25, v14

    .end local v14    # "lastK":I
    .local v25, "lastK":I
    iget-object v14, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->splines:[[[Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    aget-object v14, v14, v1

    aget-object v14, v14, v15

    move/from16 v26, v11

    .end local v11    # "yLen":I
    .local v26, "yLen":I
    new-instance v11, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    invoke-direct {v0, v12}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->computeSplineCoefficients([D)[D

    move-result-object v2

    invoke-direct {v11, v2}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;-><init>([D)V

    aput-object v11, v14, v10

    .line 255
    .end local v12    # "beta":[D
    .end local v24    # "kp1":I
    const/4 v2, 0x1

    add-int/2addr v10, v2

    move-object/from16 v2, p4

    move/from16 v14, v25

    move/from16 v11, v26

    move/from16 v12, v153

    goto/16 :goto_f8

    .end local v25    # "lastK":I
    .end local v26    # "yLen":I
    .end local v153    # "lastI":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    .restart local v14    # "lastK":I
    :cond_3a5
    move/from16 v26, v11

    move/from16 v153, v12

    move/from16 v25, v14

    const/4 v2, 0x1

    const/16 v16, 0x2

    const/16 v17, 0x3

    const/16 v19, 0x0

    .line 228
    .end local v10    # "k":I
    .end local v11    # "yLen":I
    .end local v12    # "lastI":I
    .end local v14    # "lastK":I
    .end local v22    # "jp1":I
    .restart local v25    # "lastK":I
    .restart local v26    # "yLen":I
    .restart local v153    # "lastI":I
    add-int/2addr v15, v2

    move-object/from16 v2, p4

    move/from16 v10, v23

    goto/16 :goto_b5

    .line 251
    .end local v25    # "lastK":I
    .end local v26    # "yLen":I
    .end local v153    # "lastI":I
    .restart local v11    # "yLen":I
    .restart local v12    # "lastI":I
    .restart local v14    # "lastK":I
    :cond_3b9
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v9, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 248
    :cond_3c4
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v8, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 245
    :cond_3cf
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v7, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 242
    :cond_3da
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v6, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 239
    :cond_3e5
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v5, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 236
    :cond_3f0
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v4, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 233
    :cond_3fb
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v10, v3, v1

    aget-object v10, v10, v15

    array-length v10, v10

    invoke-direct {v2, v10, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 230
    :cond_406
    move/from16 v26, v11

    .end local v11    # "yLen":I
    .restart local v26    # "yLen":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    move-object/from16 v10, p4

    aget-object v11, v10, v1

    aget-object v11, v11, v15

    array-length v11, v11

    invoke-direct {v2, v11, v13}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 228
    .end local v23    # "lastJ":I
    .end local v26    # "yLen":I
    .local v10, "lastJ":I
    .restart local v11    # "yLen":I
    :cond_415
    move/from16 v23, v10

    move/from16 v26, v11

    move/from16 v153, v12

    move/from16 v25, v14

    const/16 v16, 0x2

    const/16 v17, 0x3

    const/16 v19, 0x0

    move-object v10, v2

    .line 201
    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .end local v12    # "lastI":I
    .end local v14    # "lastK":I
    .end local v15    # "j":I
    .end local v21    # "ip1":I
    .restart local v23    # "lastJ":I
    .restart local v25    # "lastK":I
    .restart local v26    # "yLen":I
    .restart local v153    # "lastI":I
    const/4 v2, 0x1

    add-int/2addr v1, v2

    move-object v2, v10

    move/from16 v10, v23

    goto/16 :goto_87

    .line 224
    .end local v23    # "lastJ":I
    .end local v25    # "lastK":I
    .end local v26    # "yLen":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .restart local v12    # "lastI":I
    .restart local v14    # "lastK":I
    :cond_42b
    move/from16 v23, v10

    move/from16 v26, v11

    move/from16 v153, v12

    move-object v10, v2

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .end local v12    # "lastI":I
    .restart local v23    # "lastJ":I
    .restart local v26    # "yLen":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v9, v1

    array-length v11, v11

    move/from16 v12, v26

    .end local v26    # "yLen":I
    .local v12, "yLen":I
    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 221
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_43d
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v8, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 218
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_44c
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v7, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 215
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_45b
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v6, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 212
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_46a
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v5, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 209
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_479
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v4, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 206
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_488
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v3, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 203
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_497
    move/from16 v23, v10

    move/from16 v153, v12

    move-object v10, v2

    move v12, v11

    .end local v10    # "lastJ":I
    .end local v11    # "yLen":I
    .local v12, "yLen":I
    .restart local v23    # "lastJ":I
    .restart local v153    # "lastI":I
    new-instance v2, Lorg/apache/commons/math/exception/DimensionMismatchException;

    aget-object v11, v10, v1

    array-length v11, v11

    invoke-direct {v2, v11, v12}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 201
    .end local v23    # "lastJ":I
    .end local v153    # "lastI":I
    .restart local v10    # "lastJ":I
    .restart local v11    # "yLen":I
    .local v12, "lastI":I
    :cond_4a6
    nop

    .line 304
    .end local v1    # "i":I
    return-void

    .line 185
    .end local v10    # "lastJ":I
    .end local v12    # "lastI":I
    .end local v14    # "lastK":I
    .end local v20    # "xLen":I
    .local v15, "xLen":I
    :cond_4a8
    move-object v10, v2

    move v12, v11

    move/from16 v20, v15

    .end local v11    # "yLen":I
    .end local v15    # "xLen":I
    .local v12, "yLen":I
    .restart local v20    # "xLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v9

    move/from16 v11, v20

    .end local v20    # "xLen":I
    .local v11, "xLen":I
    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 182
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4b5
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v8

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 179
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4bf
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v7

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 176
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4c9
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v6

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 173
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4d3
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v5

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 170
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4dd
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v4

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 167
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4e7
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v3

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 164
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4f1
    move-object v10, v2

    move v12, v11

    move v11, v15

    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, v10

    invoke-direct {v1, v11, v2}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1

    .line 160
    .end local v12    # "yLen":I
    .local v11, "yLen":I
    .restart local v15    # "xLen":I
    :cond_4fb
    move-object v10, v2

    move v12, v11

    move v11, v15

    .line 161
    .end local v15    # "xLen":I
    .local v11, "xLen":I
    .restart local v12    # "yLen":I
    new-instance v1, Lorg/apache/commons/math/exception/NoDataException;

    invoke-direct {v1}, Lorg/apache/commons/math/exception/NoDataException;-><init>()V

    throw v1
.end method

.method private computeSplineCoefficients([D)[D
    .registers 14
    .param p1, "beta"    # [D

    .line 402
    const/16 v0, 0x40

    .line 403
    .local v0, "sz":I
    const/16 v1, 0x40

    new-array v2, v1, [D

    .line 405
    .local v2, "a":[D
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    if-ge v3, v1, :cond_21

    .line 406
    const-wide/16 v4, 0x0

    .line 407
    .local v4, "result":D
    sget-object v6, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->AINV:[[D

    aget-object v6, v6, v3

    .line 408
    .local v6, "row":[D
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_10
    if-ge v7, v1, :cond_1b

    .line 409
    aget-wide v8, v6, v7

    aget-wide v10, p1, v7

    mul-double/2addr v8, v10

    add-double/2addr v4, v8

    .line 408
    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    :cond_1b
    nop

    .line 411
    .end local v7    # "j":I
    aput-wide v4, v2, v3

    .line 405
    .end local v4    # "result":D
    .end local v6    # "row":[D
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_21
    nop

    .line 414
    .end local v3    # "i":I
    return-object v2
.end method

.method private searchIndex(D[D)I
    .registers 9
    .param p1, "c"    # D
    .param p3, "val"    # [D

    .line 338
    const/4 v0, 0x0

    aget-wide v0, p3, v0

    cmpg-double v0, p1, v0

    const/4 v1, -0x1

    if-gez v0, :cond_9

    .line 339
    return v1

    .line 342
    :cond_9
    array-length v0, p3

    .line 343
    .local v0, "max":I
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_b
    if-ge v2, v0, :cond_19

    .line 344
    aget-wide v3, p3, v2

    cmpg-double v3, p1, v3

    if-gtz v3, :cond_16

    .line 345
    add-int/lit8 v1, v2, -0x1

    return v1

    .line 343
    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_19
    nop

    .line 349
    .end local v2    # "i":I
    return v1
.end method


# virtual methods
.method public value(DDD)D
    .registers 28
    .param p1, "x"    # D
    .param p3, "y"    # D
    .param p5, "z"    # D

    .line 310
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    iget-object v7, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    invoke-direct {v0, v1, v2, v7}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->searchIndex(D[D)I

    move-result v7

    .line 311
    .local v7, "i":I
    const/4 v8, 0x0

    const/4 v9, -0x1

    if-eq v7, v9, :cond_a8

    .line 314
    iget-object v10, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    invoke-direct {v0, v3, v4, v10}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->searchIndex(D[D)I

    move-result v10

    .line 315
    .local v10, "j":I
    if-eq v10, v9, :cond_89

    .line 318
    iget-object v11, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    invoke-direct {v0, v5, v6, v11}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->searchIndex(D[D)I

    move-result v11

    .line 319
    .local v11, "k":I
    if-eq v11, v9, :cond_6a

    .line 323
    iget-object v8, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    aget-wide v8, v8, v7

    sub-double v8, v1, v8

    iget-object v12, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    add-int/lit8 v13, v7, 0x1

    aget-wide v12, v12, v13

    iget-object v14, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    aget-wide v14, v14, v7

    sub-double/2addr v12, v14

    div-double/2addr v8, v12

    .line 324
    .local v8, "xN":D
    iget-object v12, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    aget-wide v12, v12, v10

    sub-double v12, v3, v12

    iget-object v14, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    add-int/lit8 v15, v10, 0x1

    aget-wide v14, v14, v15

    iget-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    aget-wide v1, v1, v10

    sub-double/2addr v14, v1

    div-double/2addr v12, v14

    .line 325
    .local v12, "yN":D
    iget-object v1, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    aget-wide v1, v1, v11

    sub-double v1, v5, v1

    iget-object v14, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    add-int/lit8 v15, v11, 0x1

    aget-wide v14, v14, v15

    iget-object v3, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    aget-wide v3, v3, v11

    sub-double/2addr v14, v3

    div-double/2addr v1, v14

    .line 327
    .local v1, "zN":D
    iget-object v3, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->splines:[[[Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;

    aget-object v3, v3, v7

    aget-object v3, v3, v10

    aget-object v14, v3, v11

    move-wide v15, v8

    move-wide/from16 v17, v12

    move-wide/from16 v19, v1

    invoke-virtual/range {v14 .. v20}, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineFunction;->value(DDD)D

    move-result-wide v3

    return-wide v3

    .line 320
    .end local v1    # "zN":D
    .end local v8    # "xN":D
    .end local v12    # "yN":D
    :cond_6a
    new-instance v1, Lorg/apache/commons/math/exception/OutOfRangeException;

    invoke-static/range {p5 .. p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-object v3, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    aget-wide v3, v3, v8

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-object v4, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    iget-object v8, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->zval:[D

    array-length v8, v8

    add-int/lit8 v8, v8, -0x1

    aget-wide v8, v4, v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lorg/apache/commons/math/exception/OutOfRangeException;-><init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    throw v1

    .line 316
    .end local v11    # "k":I
    :cond_89
    new-instance v1, Lorg/apache/commons/math/exception/OutOfRangeException;

    invoke-static/range {p3 .. p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-object v3, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    aget-wide v3, v3, v8

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-object v4, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    iget-object v8, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->yval:[D

    array-length v8, v8

    add-int/lit8 v8, v8, -0x1

    aget-wide v8, v4, v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lorg/apache/commons/math/exception/OutOfRangeException;-><init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    throw v1

    .line 312
    .end local v10    # "j":I
    :cond_a8
    new-instance v1, Lorg/apache/commons/math/exception/OutOfRangeException;

    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-object v3, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    aget-wide v3, v3, v8

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-object v4, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    iget-object v8, v0, Lorg/apache/commons/math/analysis/interpolation/TricubicSplineInterpolatingFunction;->xval:[D

    array-length v8, v8

    add-int/lit8 v8, v8, -0x1

    aget-wide v8, v4, v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lorg/apache/commons/math/exception/OutOfRangeException;-><init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    throw v1
.end method
