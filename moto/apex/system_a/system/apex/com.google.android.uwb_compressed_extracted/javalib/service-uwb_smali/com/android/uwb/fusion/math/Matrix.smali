.class public Lcom/android/uwb/fusion/math/Matrix;
.super Ljava/lang/Object;
.source "Matrix.java"


# static fields
.field private static final IDENTITY_DATA:[F


# instance fields
.field public final data:[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 33
    new-array v0, v0, [F

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/uwb/fusion/math/Matrix;->IDENTITY_DATA:[F

    return-void

    :array_a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>([F)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 41
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    .line 50
    invoke-direct {p0, p1}, Lcom/android/uwb/fusion/math/Matrix;->set([F)V

    return-void
.end method

.method private set([F)V
    .registers 4

    .line 54
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_c

    .line 58
    iget-object p0, p0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v0, 0x0

    invoke-static {p1, v0, p0, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 55
    :cond_c
    const-string p0, "Cannot set Matrix, invalid data."

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    .line 317
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 322
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v4, 0x1

    aget v2, v2, v4

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v5, 0x2

    aget v2, v2, v5

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v6, 0x3

    aget v2, v2, v6

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v7, 0x4

    aget v2, v2, v7

    .line 323
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v8, 0x5

    aget v2, v2, v8

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v9, 0x6

    aget v2, v2, v9

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/4 v10, 0x7

    aget v2, v2, v10

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v11, 0x8

    aget v2, v2, v11

    .line 324
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v12, 0x9

    aget v2, v2, v12

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v13, 0xa

    aget v2, v2, v13

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v14, 0xb

    aget v2, v2, v14

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v15, 0xc

    aget v2, v2, v15

    .line 325
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v16, 0xd

    aget v2, v2, v16

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    iget-object v2, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v17, 0xe

    aget v2, v2, v17

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    iget-object v0, v0, Lcom/android/uwb/fusion/math/Matrix;->data:[F

    const/16 v2, 0xf

    aget v0, v0, v2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v18

    filled-new-array/range {v3 .. v18}, [Ljava/lang/Object;

    move-result-object v0

    .line 317
    const-string v2, "% 5.1f, % 5.1f, % 5.1f, % 5.1f / % 5.1f, % 5.1f, % 5.1f, % 5.1f / % 5.1f, % 5.1f, % 5.1f, % 5.1f / % 5.1f, % 5.1f, % 5.1f, % 5.1f"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
