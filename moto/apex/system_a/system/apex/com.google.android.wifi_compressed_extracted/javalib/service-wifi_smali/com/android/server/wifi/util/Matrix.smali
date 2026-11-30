.class public Lcom/android/server/wifi/util/Matrix;
.super Ljava/lang/Object;
.source "Matrix.java"


# instance fields
.field public final m:I

.field public final mem:[D

.field public final n:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    .line 35
    iput p2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    mul-int/2addr p1, p2

    .line 36
    new-array p1, p1, [D

    iput-object p1, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    return-void
.end method

.method public constructor <init>(I[D)V
    .registers 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    array-length v0, p2

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, p1

    iput v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    .line 50
    iput p1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    .line 51
    iput-object p2, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    .line 52
    array-length p0, p2

    mul-int/2addr v0, p1

    if-ne p0, v0, :cond_13

    return-void

    :cond_13
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lcom/android/server/wifi/util/Matrix;)V
    .registers 6

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iget v0, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    iput v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    .line 62
    iget v0, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    iput v0, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    .line 63
    iget-object v0, p1, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v0, v0

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    const/4 v0, 0x0

    .line 64
    :goto_13
    iget-object v1, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v2, v1

    if-ge v0, v2, :cond_21

    .line 65
    iget-object v2, p1, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v2, v2, v0

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_21
    return-void
.end method


# virtual methods
.method public dot(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 5

    .line 190
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/Matrix;->dot(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public dot(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 13

    .line 204
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p2, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v1, :cond_3b

    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v1, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v1, :cond_3b

    iget v0, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v1, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v0, v1, :cond_3b

    const/4 v0, 0x0

    move v1, v0

    .line 207
    :goto_14
    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v1, v2, :cond_3a

    move v2, v0

    .line 208
    :goto_19
    iget v3, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v2, v3, :cond_37

    const-wide/16 v3, 0x0

    move v5, v0

    .line 210
    :goto_20
    iget v6, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v5, v6, :cond_31

    .line 211
    invoke-virtual {p0, v1, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v6

    invoke-virtual {p1, v5, v2}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v8

    mul-double/2addr v6, v8

    add-double/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 213
    :cond_31
    invoke-virtual {p2, v1, v2, v3, v4}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_3a
    return-object p2

    .line 205
    :cond_3b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "shape error"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dotTranspose(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 5

    .line 330
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/Matrix;->dotTranspose(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public dotTranspose(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 13

    .line 344
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p2, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v1, :cond_3b

    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v1, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v0, v1, :cond_3b

    iget v0, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v0, v1, :cond_3b

    const/4 v0, 0x0

    move v1, v0

    .line 347
    :goto_14
    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v1, v2, :cond_3a

    move v2, v0

    .line 348
    :goto_19
    iget v3, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v2, v3, :cond_37

    const-wide/16 v3, 0x0

    move v5, v0

    .line 350
    :goto_20
    iget v6, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v5, v6, :cond_31

    .line 351
    invoke-virtual {p0, v1, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v6

    invoke-virtual {p1, v2, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v8

    mul-double/2addr v6, v8

    add-double/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 353
    :cond_31
    invoke-virtual {p2, v1, v2, v3, v4}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_3a
    return-object p2

    .line 345
    :cond_3b
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 365
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/util/Matrix;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 366
    :cond_a
    check-cast p1, Lcom/android/server/wifi/util/Matrix;

    .line 367
    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v3, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-eq v1, v3, :cond_13

    return v2

    .line 368
    :cond_13
    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v3, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    move v1, v2

    .line 369
    :goto_1b
    iget-object v3, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v4, v3

    if-ge v1, v4, :cond_2e

    .line 370
    aget-wide v3, v3, v1

    iget-object v5, p1, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v5, v5, v1

    cmpl-double v3, v3, v5

    if-eqz v3, :cond_2b

    return v2

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_2e
    return v0
.end method

.method public get(II)D
    .registers 4

    if-ltz p1, :cond_13

    .line 78
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge p1, v0, :cond_13

    if-ltz p2, :cond_13

    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge p2, v0, :cond_13

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    mul-int/2addr p1, v0

    add-int/2addr p1, p2

    aget-wide p0, p0, p1

    return-wide p0

    .line 78
    :cond_13
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public hashCode()I
    .registers 5

    .line 380
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    mul-int/lit8 v0, v0, 0x65

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    add-int/2addr v0, v1

    const/4 v1, 0x0

    .line 381
    :goto_8
    iget-object v2, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v3, v2

    if-ge v1, v3, :cond_19

    mul-int/lit8 v0, v0, 0x25

    .line 382
    aget-wide v2, v2, v1

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return v0
.end method

.method public inverse()Lcom/android/server/wifi/util/Matrix;
    .registers 5

    .line 254
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    new-instance v1, Lcom/android/server/wifi/util/Matrix;

    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v3, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    mul-int/lit8 v3, v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/util/Matrix;->inverse(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public inverse(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 16

    .line 267
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v0, v1, :cond_100

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v2, :cond_100

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v2, :cond_100

    iget v2, p2, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v2, :cond_100

    mul-int/lit8 v1, v1, 0x2

    iget v0, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v0, :cond_100

    const/4 v0, 0x0

    move v1, v0

    .line 271
    :goto_1a
    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    const-wide/16 v3, 0x0

    if-ge v1, v2, :cond_3e

    move v2, v0

    .line 272
    :goto_21
    iget v5, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v2, v5, :cond_3b

    .line 273
    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v5

    invoke-virtual {p2, v1, v2, v5, v6}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    .line 274
    iget v5, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    add-int/2addr v5, v2

    if-ne v1, v2, :cond_34

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    goto :goto_35

    :cond_34
    move-wide v6, v3

    :goto_35
    invoke-virtual {p2, v1, v5, v6, v7}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_3e
    move v1, v0

    .line 278
    :goto_3f
    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v1, v2, :cond_bf

    .line 280
    invoke-virtual {p2, v1, v1}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    add-int/lit8 v2, v1, 0x1

    move v8, v1

    move v7, v2

    .line 281
    :goto_4f
    iget v9, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v7, v9, :cond_64

    .line 282
    invoke-virtual {p2, v7, v1}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpl-double v11, v9, v5

    if-lez v11, :cond_61

    move v8, v7

    move-wide v5, v9

    :cond_61
    add-int/lit8 v7, v7, 0x1

    goto :goto_4f

    :cond_64
    if-eq v8, v1, :cond_7c

    move v5, v0

    .line 289
    :goto_67
    iget v6, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v5, v6, :cond_7c

    .line 290
    invoke-virtual {p2, v1, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v6

    .line 291
    invoke-virtual {p2, v8, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v9

    invoke-virtual {p2, v1, v5, v9, v10}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    .line 292
    invoke-virtual {p2, v8, v5, v6, v7}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_67

    .line 295
    :cond_7c
    invoke-virtual {p2, v1, v1}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v5

    cmpl-double v7, v5, v3

    if-eqz v7, :cond_b7

    move v7, v0

    .line 297
    :goto_85
    iget v8, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v7, v8, :cond_94

    .line 298
    invoke-virtual {p2, v1, v7}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v8

    div-double/2addr v8, v5

    invoke-virtual {p2, v1, v7, v8, v9}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_85

    :cond_94
    move v5, v2

    .line 300
    :goto_95
    iget v6, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v5, v6, :cond_b5

    .line 301
    invoke-virtual {p2, v5, v1}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v6

    move v8, v0

    .line 302
    :goto_9e
    iget v9, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v8, v9, :cond_b2

    .line 303
    invoke-virtual {p2, v5, v8}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v9

    invoke-virtual {p2, v1, v8}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v11

    mul-double/2addr v11, v6

    sub-double/2addr v9, v11

    invoke-virtual {p2, v5, v8, v9, v10}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_9e

    :cond_b2
    add-int/lit8 v5, v5, 0x1

    goto :goto_95

    :cond_b5
    move v1, v2

    goto :goto_3f

    .line 296
    :cond_b7
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "Singular matrix"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_bf
    add-int/lit8 v2, v2, -0x1

    :goto_c1
    if-ltz v2, :cond_e5

    move v1, v0

    :goto_c4
    if-ge v1, v2, :cond_e2

    .line 309
    invoke-virtual {p2, v1, v2}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v3

    move v5, v0

    .line 310
    :goto_cb
    iget v6, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v5, v6, :cond_df

    .line 311
    invoke-virtual {p2, v1, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v6

    invoke-virtual {p2, v2, v5}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v8

    mul-double/2addr v8, v3

    sub-double/2addr v6, v8

    invoke-virtual {p2, v1, v5, v6, v7}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_cb

    :cond_df
    add-int/lit8 v1, v1, 0x1

    goto :goto_c4

    :cond_e2
    add-int/lit8 v2, v2, -0x1

    goto :goto_c1

    :cond_e5
    move v1, v0

    .line 315
    :goto_e6
    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge v1, v2, :cond_ff

    move v2, v0

    .line 316
    :goto_eb
    iget v3, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge v2, v3, :cond_fc

    .line 317
    iget v3, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    add-int/2addr v3, v2

    invoke-virtual {p2, v1, v3}, Lcom/android/server/wifi/util/Matrix;->get(II)D

    move-result-wide v3

    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/android/server/wifi/util/Matrix;->put(IID)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_eb

    :cond_fc
    add-int/lit8 v1, v1, 0x1

    goto :goto_e6

    :cond_ff
    return-object p1

    .line 268
    :cond_100
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public minus(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 5

    .line 133
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/Matrix;->minus(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public minus(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 10

    .line 145
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v1, :cond_29

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v2, :cond_29

    iget v2, p2, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v2, :cond_29

    iget v0, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v0, :cond_29

    const/4 v0, 0x0

    .line 148
    :goto_15
    iget-object v1, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v2, v1

    if-ge v0, v2, :cond_28

    .line 149
    iget-object v2, p2, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v3, v1, v0

    iget-object v1, p1, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v5, v1, v0

    sub-double/2addr v3, v5

    aput-wide v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_28
    return-object p2

    .line 146
    :cond_29
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public plus(Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 5

    .line 103
    new-instance v0, Lcom/android/server/wifi/util/Matrix;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/Matrix;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/Matrix;->plus(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public plus(Lcom/android/server/wifi/util/Matrix;Lcom/android/server/wifi/util/Matrix;)Lcom/android/server/wifi/util/Matrix;
    .registers 10

    .line 116
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v1, p1, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v1, :cond_29

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    iget v2, p1, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v2, :cond_29

    iget v2, p2, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ne v0, v2, :cond_29

    iget v0, p2, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ne v1, v0, :cond_29

    const/4 v0, 0x0

    .line 119
    :goto_15
    iget-object v1, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v2, v1

    if-ge v0, v2, :cond_28

    .line 120
    iget-object v2, p2, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v3, v1, v0

    iget-object v1, p1, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v5, v1, v0

    add-double/2addr v3, v5

    aput-wide v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_28
    return-object p2

    .line 117
    :cond_29
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public put(IID)V
    .registers 6

    if-ltz p1, :cond_13

    .line 91
    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    if-ge p1, v0, :cond_13

    if-ltz p2, :cond_13

    iget v0, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    if-ge p2, v0, :cond_13

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    mul-int/2addr p1, v0

    add-int/2addr p1, p2

    aput-wide p3, p0, p1

    return-void

    .line 91
    :cond_13
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/util/Matrix;->n:I

    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 395
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 396
    :goto_12
    iget-object v2, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    array-length v2, v2

    if-ge v1, v2, :cond_31

    if-lez v1, :cond_27

    .line 397
    iget v2, p0, Lcom/android/server/wifi/util/Matrix;->m:I

    rem-int v2, v1, v2

    if-nez v2, :cond_22

    const-string v2, "; "

    goto :goto_24

    :cond_22
    const-string v2, ", "

    :goto_24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    :cond_27
    iget-object v2, p0, Lcom/android/server/wifi/util/Matrix;->mem:[D

    aget-wide v2, v2, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 400
    :cond_31
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
