.class final Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
.super Ljava/util/concurrent/CountedCompleter;
.source "ArrayPrefixHelpers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/ArrayPrefixHelpers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LongCumulateTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/CountedCompleter<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final whitelist serialVersionUID:J = -0x466ad3045ec06db1L


# instance fields
.field final blacklist array:[J

.field final blacklist fence:I

.field final blacklist function:Ljava/util/function/LongBinaryOperator;

.field final blacklist hi:I

.field blacklist in:J

.field blacklist left:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

.field final blacklist lo:I

.field final blacklist origin:I

.field blacklist out:J

.field blacklist right:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

.field final blacklist threshold:I


# direct methods
.method public constructor blacklist <init>(Ljava/util/ArrayPrefixHelpers$LongCumulateTask;Ljava/util/function/LongBinaryOperator;[JII)V
    .registers 9
    .param p1, "parent"    # Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .param p2, "function"    # Ljava/util/function/LongBinaryOperator;
    .param p3, "array"    # [J
    .param p4, "lo"    # I
    .param p5, "hi"    # I

    .line 275
    invoke-direct {p0, p1}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 276
    iput-object p2, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->function:Ljava/util/function/LongBinaryOperator;

    iput-object p3, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->array:[J

    .line 277
    iput p4, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->origin:I

    iput p4, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->lo:I

    iput p5, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->fence:I

    iput p5, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->hi:I

    .line 279
    nop

    .line 281
    sub-int v0, p5, p4

    .line 280
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->getCommonPoolParallelism()I

    move-result v1

    shl-int/lit8 v1, v1, 0x3

    div-int/2addr v0, v1

    move v1, v0

    .local v1, "p":I
    const/16 v2, 0x10

    if-gt v0, v2, :cond_1f

    .line 281
    goto :goto_20

    :cond_1f
    move v2, v1

    :goto_20
    iput v2, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->threshold:I

    .line 282
    return-void
.end method

.method constructor blacklist <init>(Ljava/util/ArrayPrefixHelpers$LongCumulateTask;Ljava/util/function/LongBinaryOperator;[JIIIII)V
    .registers 9
    .param p1, "parent"    # Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .param p2, "function"    # Ljava/util/function/LongBinaryOperator;
    .param p3, "array"    # [J
    .param p4, "origin"    # I
    .param p5, "fence"    # I
    .param p6, "threshold"    # I
    .param p7, "lo"    # I
    .param p8, "hi"    # I

    .line 288
    invoke-direct {p0, p1}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 289
    iput-object p2, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->function:Ljava/util/function/LongBinaryOperator;

    iput-object p3, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->array:[J

    .line 290
    iput p4, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->origin:I

    iput p5, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->fence:I

    .line 291
    iput p6, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->threshold:I

    .line 292
    iput p7, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->lo:I

    iput p8, p0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->hi:I

    .line 293
    return-void
.end method


# virtual methods
.method public final whitelist test-api compute()V
    .registers 23

    .line 298
    move-object/from16 v0, p0

    iget-object v1, v0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->function:Ljava/util/function/LongBinaryOperator;

    move-object v4, v1

    .local v4, "fn":Ljava/util/function/LongBinaryOperator;
    nop

    if-eqz v1, :cond_1fd

    iget-object v5, v0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->array:[J

    move-object v1, v5

    .local v5, "a":[J
    if-eqz v1, :cond_1fb

    .line 300
    iget v8, v0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->threshold:I

    .local v8, "th":I
    iget v6, v0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->origin:I

    .local v6, "org":I
    iget v7, v0, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->fence:I

    .line 301
    .local v7, "fnc":I
    move-object/from16 v1, p0

    move-object v3, v1

    .line 302
    .local v3, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_16
    iget v9, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->lo:I

    move v1, v9

    .local v1, "l":I
    if-ltz v9, :cond_1f4

    iget v10, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->hi:I

    move v2, v10

    .local v2, "h":I
    array-length v9, v5

    if-gt v10, v9, :cond_1ec

    .line 303
    sub-int v9, v2, v1

    const/4 v10, 0x1

    if-le v9, v8, :cond_b6

    .line 304
    iget-object v11, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->left:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    .local v11, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    iget-object v12, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->right:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    .line 305
    .local v12, "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-nez v11, :cond_47

    .line 306
    add-int v9, v1, v2

    ushr-int/2addr v9, v10

    .line 307
    .local v9, "mid":I
    move v10, v2

    .end local v2    # "h":I
    .local v10, "h":I
    new-instance v2, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    invoke-direct/range {v2 .. v10}, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;-><init>(Ljava/util/ArrayPrefixHelpers$LongCumulateTask;Ljava/util/function/LongBinaryOperator;[JIIIII)V

    move v13, v10

    .end local v10    # "h":I
    .local v13, "h":I
    iput-object v2, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->right:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move-object v12, v2

    move-object v14, v2

    .line 309
    .local v14, "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    new-instance v2, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move v10, v9

    move v9, v1

    .end local v1    # "l":I
    .local v9, "l":I
    .local v10, "mid":I
    invoke-direct/range {v2 .. v10}, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;-><init>(Ljava/util/ArrayPrefixHelpers$LongCumulateTask;Ljava/util/function/LongBinaryOperator;[JIIIII)V

    iput-object v2, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->left:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move-object v11, v2

    .line 311
    .end local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v10    # "mid":I
    .local v2, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    move-object v3, v2

    goto/16 :goto_ac

    .line 313
    .end local v9    # "l":I
    .end local v13    # "h":I
    .end local v14    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v1    # "l":I
    .local v2, "h":I
    .restart local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_47
    move v9, v1

    move v13, v2

    .end local v1    # "l":I
    .end local v2    # "h":I
    .restart local v9    # "l":I
    .restart local v13    # "h":I
    iget-wide v1, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->in:J

    .line 314
    .local v1, "pin":J
    iput-wide v1, v11, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->in:J

    .line 315
    const/4 v14, 0x0

    move-object v3, v14

    .line 316
    .restart local v14    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-eqz v12, :cond_7d

    .line 317
    move-object/from16 v16, v14

    .end local v14    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v16, "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    iget-wide v14, v11, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->out:J

    .line 318
    .local v14, "lout":J
    if-ne v9, v6, :cond_5d

    move/from16 v19, v10

    move-object/from16 v20, v11

    move-wide v10, v14

    goto :goto_67

    .line 319
    :cond_5d
    invoke-interface {v4, v1, v2, v14, v15}, Ljava/util/function/LongBinaryOperator;->applyAsLong(JJ)J

    move-result-wide v17

    move/from16 v19, v10

    move-object/from16 v20, v11

    move-wide/from16 v10, v17

    .end local v11    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v20, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_67
    iput-wide v10, v12, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->in:J

    .line 321
    :cond_69
    invoke-virtual {v12}, Ljava/util/concurrent/CountedCompleter;->getPendingCount()I

    move-result v10

    move v11, v10

    .local v11, "c":I
    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :cond_73

    .line 322
    goto :goto_83

    .line 323
    :cond_73
    or-int/lit8 v10, v11, 0x1

    invoke-virtual {v12, v11, v10}, Ljava/util/concurrent/CountedCompleter;->compareAndSetPendingCount(II)Z

    move-result v10

    if-eqz v10, :cond_69

    .line 324
    move-object v3, v12

    .line 325
    goto :goto_83

    .line 316
    .end local v16    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v20    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v11, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v14, "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_7d
    move/from16 v19, v10

    move-object/from16 v20, v11

    move-object/from16 v16, v14

    .line 330
    .end local v11    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v14    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v16    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v20    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_83
    invoke-virtual/range {v20 .. v20}, Ljava/util/concurrent/CountedCompleter;->getPendingCount()I

    move-result v10

    move v11, v10

    .local v11, "c":I
    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :cond_8f

    .line 331
    move-object/from16 v14, v20

    goto :goto_a0

    .line 332
    :cond_8f
    or-int/lit8 v10, v11, 0x1

    move-object/from16 v14, v20

    .end local v20    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v14, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    invoke-virtual {v14, v11, v10}, Ljava/util/concurrent/CountedCompleter;->compareAndSetPendingCount(II)Z

    move-result v10

    if-eqz v10, :cond_b3

    .line 333
    if-eqz v3, :cond_9e

    .line 334
    move-object v10, v3

    move-object/from16 v16, v10

    .line 335
    :cond_9e
    move-object v3, v14

    .line 336
    nop

    .line 339
    .end local v11    # "c":I
    :goto_a0
    if-nez v3, :cond_a9

    .line 340
    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    goto/16 :goto_1fa

    .line 339
    :cond_a9
    move-object v11, v14

    move-object/from16 v14, v16

    .line 342
    .end local v1    # "pin":J
    .end local v16    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v11, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v14, "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_ac
    if-eqz v14, :cond_b1

    .line 343
    invoke-virtual {v14}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    .line 344
    .end local v11    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v12    # "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v14    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_b1
    goto/16 :goto_16

    .line 332
    .restart local v1    # "pin":J
    .local v11, "c":I
    .restart local v12    # "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v14, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v16    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_b3
    move-object/from16 v20, v14

    goto :goto_83

    .line 303
    .end local v9    # "l":I
    .end local v11    # "c":I
    .end local v12    # "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v13    # "h":I
    .end local v14    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v16    # "f":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v1, "l":I
    .restart local v2    # "h":I
    :cond_b6
    move v9, v1

    move v13, v2

    move/from16 v19, v10

    .line 348
    .end local v1    # "l":I
    .end local v2    # "h":I
    .restart local v9    # "l":I
    .restart local v13    # "h":I
    :goto_ba
    invoke-virtual {v3}, Ljava/util/concurrent/CountedCompleter;->getPendingCount()I

    move-result v1

    move v2, v1

    .local v2, "b":I
    const/4 v10, 0x4

    and-int/2addr v1, v10

    if-eqz v1, :cond_ca

    .line 349
    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    goto/16 :goto_1fa

    .line 350
    :cond_ca
    and-int/lit8 v1, v2, 0x1

    const/4 v11, 0x2

    if-eqz v1, :cond_d1

    move v1, v10

    goto :goto_d6

    .line 351
    :cond_d1
    if-le v9, v6, :cond_d5

    move v1, v11

    goto :goto_d6

    :cond_d5
    const/4 v1, 0x6

    :goto_d6
    nop

    .line 352
    .local v1, "state":I
    or-int v12, v2, v1

    invoke-virtual {v3, v2, v12}, Ljava/util/concurrent/CountedCompleter;->compareAndSetPendingCount(II)Z

    move-result v12

    if-eqz v12, :cond_1e1

    .line 353
    nop

    .line 357
    .end local v2    # "b":I
    if-eq v1, v11, :cond_108

    .line 359
    if-ne v9, v6, :cond_e9

    .line 360
    aget-wide v14, v5, v6

    .line 361
    .local v14, "sum":J
    add-int/lit8 v2, v6, 0x1

    .local v2, "first":I
    goto :goto_ec

    .line 364
    .end local v2    # "first":I
    .end local v14    # "sum":J
    :cond_e9
    iget-wide v14, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->in:J

    .line 365
    .restart local v14    # "sum":J
    move v2, v9

    .line 367
    .restart local v2    # "first":I
    :goto_ec
    move v12, v2

    .local v12, "i":I
    :goto_ed
    if-ge v12, v13, :cond_103

    .line 368
    move/from16 v16, v10

    move/from16 v17, v11

    aget-wide v10, v5, v12

    invoke-interface {v4, v14, v15, v10, v11}, Ljava/util/function/LongBinaryOperator;->applyAsLong(JJ)J

    move-result-wide v10

    move-wide v14, v10

    aput-wide v10, v5, v12

    .line 367
    add-int/lit8 v12, v12, 0x1

    move/from16 v10, v16

    move/from16 v11, v17

    goto :goto_ed

    :cond_103
    move/from16 v16, v10

    move/from16 v17, v11

    .line 369
    .end local v2    # "first":I
    .end local v12    # "i":I
    goto :goto_122

    .line 370
    .end local v14    # "sum":J
    :cond_108
    move/from16 v16, v10

    move/from16 v17, v11

    if-ge v13, v7, :cond_120

    .line 371
    aget-wide v10, v5, v9

    .line 372
    .local v10, "sum":J
    add-int/lit8 v2, v9, 0x1

    move-wide v14, v10

    .end local v10    # "sum":J
    .local v2, "i":I
    .restart local v14    # "sum":J
    :goto_113
    if-ge v2, v13, :cond_11e

    .line 373
    aget-wide v10, v5, v2

    invoke-interface {v4, v14, v15, v10, v11}, Ljava/util/function/LongBinaryOperator;->applyAsLong(JJ)J

    move-result-wide v14

    .line 372
    add-int/lit8 v2, v2, 0x1

    goto :goto_113

    :cond_11e
    nop

    .end local v2    # "i":I
    goto :goto_122

    .line 376
    .end local v14    # "sum":J
    :cond_120
    iget-wide v14, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->in:J

    .line 377
    .restart local v14    # "sum":J
    :goto_122
    iput-wide v14, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->out:J

    .line 379
    :goto_124
    invoke-virtual {v3}, Ljava/util/concurrent/CountedCompleter;->getCompleter()Ljava/util/concurrent/CountedCompleter;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move-object v10, v2

    .local v10, "par":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-nez v2, :cond_146

    .line 380
    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_13d

    .line 381
    invoke-virtual {v3}, Ljava/util/concurrent/ForkJoinTask;->quietlyComplete()V

    move-object/from16 v20, v3

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    goto/16 :goto_1d2

    .line 380
    :cond_13d
    move-object/from16 v20, v3

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    goto/16 :goto_1d2

    .line 384
    :cond_146
    invoke-virtual {v10}, Ljava/util/concurrent/CountedCompleter;->getPendingCount()I

    move-result v2

    .line 385
    .local v2, "b":I
    and-int v11, v2, v1

    and-int/lit8 v11, v11, 0x4

    if-eqz v11, :cond_158

    .line 386
    move-object v3, v10

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    goto/16 :goto_1d8

    .line 387
    :cond_158
    and-int v11, v2, v1

    and-int/lit8 v11, v11, 0x2

    if-eqz v11, :cond_1c1

    .line 389
    iget-object v11, v10, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->left:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move-object v12, v11

    .local v12, "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-eqz v11, :cond_192

    iget-object v11, v10, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->right:Ljava/util/ArrayPrefixHelpers$LongCumulateTask;

    move-object/from16 v18, v11

    .local v18, "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-eqz v11, :cond_187

    .line 391
    move v11, v1

    .end local v1    # "state":I
    .local v11, "state":I
    iget-wide v0, v12, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->out:J

    .line 392
    .local v0, "lout":J
    move-object/from16 v20, v3

    move-object/from16 v3, v18

    move-object/from16 v18, v5

    .end local v5    # "a":[J
    .local v3, "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v18, "a":[J
    .local v20, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    iget v5, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->hi:I

    if-ne v5, v7, :cond_17b

    move/from16 v21, v7

    move v5, v8

    move-wide v7, v0

    goto :goto_184

    .line 393
    :cond_17b
    move/from16 v21, v7

    move v5, v8

    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .local v21, "fnc":I
    iget-wide v7, v3, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->out:J

    invoke-interface {v4, v0, v1, v7, v8}, Ljava/util/function/LongBinaryOperator;->applyAsLong(JJ)J

    move-result-wide v7

    :goto_184
    iput-wide v7, v10, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->out:J

    goto :goto_19a

    .line 389
    .end local v0    # "lout":J
    .end local v11    # "state":I
    .end local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v21    # "fnc":I
    .restart local v1    # "state":I
    .local v3, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    .local v18, "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_187
    move v11, v1

    move-object/from16 v20, v3

    move/from16 v21, v7

    move-object/from16 v3, v18

    move-object/from16 v18, v5

    move v5, v8

    .end local v1    # "state":I
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v3, "rt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v5, "th":I
    .restart local v11    # "state":I
    .local v18, "a":[J
    .restart local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v21    # "fnc":I
    goto :goto_19a

    .end local v11    # "state":I
    .end local v18    # "a":[J
    .end local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v21    # "fnc":I
    .restart local v1    # "state":I
    .local v3, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    :cond_192
    move v11, v1

    move-object/from16 v20, v3

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    .line 395
    .end local v1    # "state":I
    .end local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v11    # "state":I
    .restart local v18    # "a":[J
    .restart local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v21    # "fnc":I
    :goto_19a
    and-int/lit8 v0, v2, 0x1

    if-nez v0, :cond_1a5

    iget v0, v10, Ljava/util/ArrayPrefixHelpers$LongCumulateTask;->lo:I

    if-ne v0, v6, :cond_1a5

    .line 396
    move/from16 v0, v19

    goto :goto_1a6

    :cond_1a5
    const/4 v0, 0x0

    :goto_1a6
    nop

    .line 397
    .local v0, "refork":I
    or-int v1, v2, v11

    or-int/2addr v1, v0

    move v3, v1

    .local v3, "nextState":I
    if-eq v1, v2, :cond_1b8

    .line 398
    invoke-virtual {v10, v2, v3}, Ljava/util/concurrent/CountedCompleter;->compareAndSetPendingCount(II)Z

    move-result v1

    if-eqz v1, :cond_1b4

    goto :goto_1b8

    :cond_1b4
    move v1, v11

    move-object/from16 v3, v20

    goto :goto_1c0

    .line 399
    :cond_1b8
    :goto_1b8
    const/4 v1, 0x2

    .line 400
    .end local v11    # "state":I
    .restart local v1    # "state":I
    move-object v7, v10

    .line 401
    .end local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v7, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    if-eqz v0, :cond_1bf

    .line 402
    invoke-virtual {v10}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    .line 404
    .end local v0    # "refork":I
    .end local v3    # "nextState":I
    .end local v12    # "lt":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :cond_1bf
    move-object v3, v7

    .end local v7    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v3, "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_1c0
    goto :goto_1d8

    .line 405
    .end local v18    # "a":[J
    .end local v21    # "fnc":I
    .local v5, "a":[J
    .local v7, "fnc":I
    .restart local v8    # "th":I
    :cond_1c1
    move v11, v1

    move-object/from16 v20, v3

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    .end local v1    # "state":I
    .end local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v11    # "state":I
    .restart local v18    # "a":[J
    .restart local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v21    # "fnc":I
    or-int v0, v2, v11

    invoke-virtual {v10, v2, v0}, Ljava/util/concurrent/CountedCompleter;->compareAndSetPendingCount(II)Z

    move-result v0

    if-eqz v0, :cond_1d5

    .line 406
    nop

    .line 410
    .end local v2    # "b":I
    .end local v10    # "par":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v11    # "state":I
    .end local v13    # "h":I
    .end local v14    # "sum":J
    .end local v18    # "a":[J
    .end local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v21    # "fnc":I
    .restart local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    :goto_1d2
    move-object/from16 v3, v20

    .end local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v18    # "a":[J
    .restart local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v21    # "fnc":I
    goto :goto_1fa

    .line 405
    .restart local v2    # "b":I
    .restart local v10    # "par":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v11    # "state":I
    .restart local v13    # "h":I
    .restart local v14    # "sum":J
    :cond_1d5
    move v1, v11

    move-object/from16 v3, v20

    .line 407
    .end local v2    # "b":I
    .end local v11    # "state":I
    .end local v20    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .restart local v1    # "state":I
    .restart local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    :goto_1d8
    move-object/from16 v0, p0

    move v8, v5

    move-object/from16 v5, v18

    move/from16 v7, v21

    goto/16 :goto_124

    .line 352
    .end local v10    # "par":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v14    # "sum":J
    .end local v18    # "a":[J
    .end local v21    # "fnc":I
    .restart local v2    # "b":I
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    :cond_1e1
    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v18    # "a":[J
    .restart local v21    # "fnc":I
    move-object/from16 v0, p0

    move-object/from16 v5, v18

    goto/16 :goto_ba

    .line 302
    .end local v9    # "l":I
    .end local v13    # "h":I
    .end local v18    # "a":[J
    .end local v21    # "fnc":I
    .local v1, "l":I
    .local v2, "h":I
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    :cond_1ec
    move v9, v1

    move v13, v2

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    .end local v1    # "l":I
    .end local v2    # "h":I
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v9    # "l":I
    .restart local v13    # "h":I
    .restart local v18    # "a":[J
    .restart local v21    # "fnc":I
    goto :goto_1fa

    .end local v9    # "l":I
    .end local v13    # "h":I
    .end local v18    # "a":[J
    .end local v21    # "fnc":I
    .restart local v1    # "l":I
    .local v5, "a":[J
    .restart local v7    # "fnc":I
    .restart local v8    # "th":I
    :cond_1f4
    move v9, v1

    move-object/from16 v18, v5

    move/from16 v21, v7

    move v5, v8

    .line 410
    .end local v1    # "l":I
    .end local v7    # "fnc":I
    .end local v8    # "th":I
    .local v5, "th":I
    .restart local v9    # "l":I
    .restart local v18    # "a":[J
    .restart local v21    # "fnc":I
    :goto_1fa
    return-void

    .line 298
    .end local v3    # "t":Ljava/util/ArrayPrefixHelpers$LongCumulateTask;
    .end local v6    # "org":I
    .end local v9    # "l":I
    .end local v18    # "a":[J
    .end local v21    # "fnc":I
    .local v5, "a":[J
    :cond_1fb
    move-object/from16 v18, v5

    .line 299
    .end local v5    # "a":[J
    :cond_1fd
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method
