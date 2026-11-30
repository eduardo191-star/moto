.class public final Landroid/view/MotionEvent$PointerCoords;
.super Ljava/lang/Object;
.source "MotionEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/MotionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PointerCoords"
.end annotation


# static fields
.field private static final greylist-max-o INITIAL_PACKED_AXIS_VALUES:I = 0x8


# instance fields
.field public blacklist isResampled:Z

.field private greylist mPackedAxisBits:J

.field private greylist mPackedAxisValues:[F

.field public whitelist orientation:F

.field public whitelist pressure:F

.field public blacklist relativeX:F

.field public blacklist relativeY:F

.field public whitelist size:F

.field public whitelist toolMajor:F

.field public whitelist toolMinor:F

.field public whitelist touchMajor:F

.field public whitelist touchMinor:F

.field public whitelist x:F

.field public whitelist y:F


# direct methods
.method public constructor whitelist <init>()V
    .registers 1

    .line 4307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4308
    return-void
.end method

.method public constructor whitelist <init>(Landroid/view/MotionEvent$PointerCoords;)V
    .registers 2
    .param p1, "other"    # Landroid/view/MotionEvent$PointerCoords;

    .line 4316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4317
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent$PointerCoords;->copyFrom(Landroid/view/MotionEvent$PointerCoords;)V

    .line 4318
    return-void
.end method

.method public static greylist createArray(I)[Landroid/view/MotionEvent$PointerCoords;
    .registers 4
    .param p0, "size"    # I

    .line 4323
    new-array v0, p0, [Landroid/view/MotionEvent$PointerCoords;

    .line 4324
    .local v0, "array":[Landroid/view/MotionEvent$PointerCoords;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    if-ge v1, p0, :cond_f

    .line 4325
    new-instance v2, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    aput-object v2, v0, v1

    .line 4324
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 4327
    .end local v1    # "i":I
    :cond_f
    return-object v0
.end method


# virtual methods
.method public whitelist clear()V
    .registers 3

    .line 4475
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4477
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 4478
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 4479
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 4480
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->size:F

    .line 4481
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    .line 4482
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    .line 4483
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 4484
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 4485
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 4486
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->relativeX:F

    .line 4487
    iput v0, p0, Landroid/view/MotionEvent$PointerCoords;->relativeY:F

    .line 4488
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/MotionEvent$PointerCoords;->isResampled:Z

    .line 4489
    return-void
.end method

.method public whitelist copyFrom(Landroid/view/MotionEvent$PointerCoords;)V
    .registers 8
    .param p1, "other"    # Landroid/view/MotionEvent$PointerCoords;

    .line 4497
    iget-wide v0, p1, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4498
    .local v0, "bits":J
    iput-wide v0, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4499
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_20

    .line 4500
    iget-object v2, p1, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    .line 4501
    .local v2, "otherValues":[F
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    .line 4502
    .local v3, "count":I
    iget-object v4, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    .line 4503
    .local v4, "values":[F
    if-eqz v4, :cond_17

    array-length v5, v4

    if-le v3, v5, :cond_1c

    .line 4504
    :cond_17
    array-length v5, v2

    new-array v4, v5, [F

    .line 4505
    iput-object v4, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    .line 4507
    :cond_1c
    const/4 v5, 0x0

    invoke-static {v2, v5, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4510
    .end local v2    # "otherValues":[F
    .end local v3    # "count":I
    .end local v4    # "values":[F
    :cond_20
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->x:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 4511
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->y:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 4512
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 4513
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->size:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->size:F

    .line 4514
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    .line 4515
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    .line 4516
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 4517
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 4518
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 4519
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->relativeX:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->relativeX:F

    .line 4520
    iget v2, p1, Landroid/view/MotionEvent$PointerCoords;->relativeY:F

    iput v2, p0, Landroid/view/MotionEvent$PointerCoords;->relativeY:F

    .line 4521
    iget-boolean v2, p1, Landroid/view/MotionEvent$PointerCoords;->isResampled:Z

    iput-boolean v2, p0, Landroid/view/MotionEvent$PointerCoords;->isResampled:Z

    .line 4522
    return-void
.end method

.method public whitelist getAxisValue(I)F
    .registers 10
    .param p1, "axis"    # I

    .line 4534
    sparse-switch p1, :sswitch_data_50

    .line 4558
    if-ltz p1, :cond_47

    const/16 v0, 0x3f

    if-gt p1, v0, :cond_47

    .line 4561
    iget-wide v0, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4562
    .local v0, "bits":J
    const-wide/high16 v2, -0x8000000000000000L

    ushr-long/2addr v2, p1

    .line 4563
    .local v2, "axisBit":J
    and-long v4, v0, v2

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_39

    .line 4564
    const/4 v4, 0x0

    return v4

    .line 4556
    .end local v0    # "bits":J
    .end local v2    # "axisBit":J
    :sswitch_18
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->relativeY:F

    return v0

    .line 4554
    :sswitch_1b
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->relativeX:F

    return v0

    .line 4552
    :sswitch_1e
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    return v0

    .line 4550
    :sswitch_21
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    return v0

    .line 4548
    :sswitch_24
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    return v0

    .line 4546
    :sswitch_27
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    return v0

    .line 4544
    :sswitch_2a
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    return v0

    .line 4542
    :sswitch_2d
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->size:F

    return v0

    .line 4540
    :sswitch_30
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    return v0

    .line 4538
    :sswitch_33
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->y:F

    return v0

    .line 4536
    :sswitch_36
    iget v0, p0, Landroid/view/MotionEvent$PointerCoords;->x:F

    return v0

    .line 4566
    .restart local v0    # "bits":J
    .restart local v2    # "axisBit":J
    :cond_39
    const-wide/16 v4, -0x1

    ushr-long/2addr v4, p1

    not-long v4, v4

    and-long/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v4

    .line 4567
    .local v4, "index":I
    iget-object v5, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    aget v5, v5, v4

    return v5

    .line 4559
    .end local v0    # "bits":J
    .end local v2    # "axisBit":J
    .end local v4    # "index":I
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Axis out of range."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_50
    .sparse-switch
        0x0 -> :sswitch_36
        0x1 -> :sswitch_33
        0x2 -> :sswitch_30
        0x3 -> :sswitch_2d
        0x4 -> :sswitch_2a
        0x5 -> :sswitch_27
        0x6 -> :sswitch_24
        0x7 -> :sswitch_21
        0x8 -> :sswitch_1e
        0x1b -> :sswitch_1b
        0x1c -> :sswitch_18
    .end sparse-switch
.end method

.method public whitelist isResampled()Z
    .registers 2

    .line 4467
    iget-boolean v0, p0, Landroid/view/MotionEvent$PointerCoords;->isResampled:Z

    return v0
.end method

.method public whitelist setAxisValue(IF)V
    .registers 13
    .param p1, "axis"    # I
    .param p2, "value"    # F

    .line 4582
    sparse-switch p1, :sswitch_data_7e

    .line 4617
    if-ltz p1, :cond_75

    const/16 v0, 0x3f

    if-gt p1, v0, :cond_75

    .line 4620
    iget-wide v0, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4621
    .local v0, "bits":J
    const-wide/high16 v2, -0x8000000000000000L

    ushr-long/2addr v2, p1

    .line 4622
    .local v2, "axisBit":J
    const-wide/16 v4, -0x1

    ushr-long/2addr v4, p1

    not-long v4, v4

    and-long/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v4

    .line 4623
    .local v4, "index":I
    iget-object v5, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    .line 4624
    .local v5, "values":[F
    and-long v6, v0, v2

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_72

    .line 4625
    if-nez v5, :cond_4b

    .line 4626
    const/16 v6, 0x8

    new-array v5, v6, [F

    .line 4627
    iput-object v5, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    goto :goto_6e

    .line 4614
    .end local v0    # "bits":J
    .end local v2    # "axisBit":J
    .end local v4    # "index":I
    .end local v5    # "values":[F
    :sswitch_2a
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->relativeY:F

    .line 4615
    goto :goto_74

    .line 4611
    :sswitch_2d
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->relativeX:F

    .line 4612
    goto :goto_74

    .line 4608
    :sswitch_30
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 4609
    goto :goto_74

    .line 4605
    :sswitch_33
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 4606
    goto :goto_74

    .line 4602
    :sswitch_36
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 4603
    goto :goto_74

    .line 4599
    :sswitch_39
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    .line 4600
    goto :goto_74

    .line 4596
    :sswitch_3c
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    .line 4597
    goto :goto_74

    .line 4593
    :sswitch_3f
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->size:F

    .line 4594
    goto :goto_74

    .line 4590
    :sswitch_42
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 4591
    goto :goto_74

    .line 4587
    :sswitch_45
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 4588
    goto :goto_74

    .line 4584
    :sswitch_48
    iput p2, p0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 4585
    goto :goto_74

    .line 4629
    .restart local v0    # "bits":J
    .restart local v2    # "axisBit":J
    .restart local v4    # "index":I
    .restart local v5    # "values":[F
    :cond_4b
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v6

    .line 4630
    .local v6, "count":I
    array-length v7, v5

    if-ge v6, v7, :cond_5c

    .line 4631
    if-eq v4, v6, :cond_6e

    .line 4632
    add-int/lit8 v7, v4, 0x1

    sub-int v8, v6, v4

    invoke-static {v5, v4, v5, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_6e

    .line 4636
    :cond_5c
    mul-int/lit8 v7, v6, 0x2

    new-array v7, v7, [F

    .line 4637
    .local v7, "newValues":[F
    const/4 v8, 0x0

    invoke-static {v5, v8, v7, v8, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4638
    add-int/lit8 v8, v4, 0x1

    sub-int v9, v6, v4

    invoke-static {v5, v4, v7, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4640
    move-object v5, v7

    .line 4641
    iput-object v5, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisValues:[F

    .line 4644
    .end local v6    # "count":I
    .end local v7    # "newValues":[F
    :cond_6e
    :goto_6e
    or-long v6, v0, v2

    iput-wide v6, p0, Landroid/view/MotionEvent$PointerCoords;->mPackedAxisBits:J

    .line 4646
    :cond_72
    aput p2, v5, v4

    .line 4649
    .end local v0    # "bits":J
    .end local v2    # "axisBit":J
    .end local v4    # "index":I
    .end local v5    # "values":[F
    :goto_74
    return-void

    .line 4618
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Axis out of range."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_7e
    .sparse-switch
        0x0 -> :sswitch_48
        0x1 -> :sswitch_45
        0x2 -> :sswitch_42
        0x3 -> :sswitch_3f
        0x4 -> :sswitch_3c
        0x5 -> :sswitch_39
        0x6 -> :sswitch_36
        0x7 -> :sswitch_33
        0x8 -> :sswitch_30
        0x1b -> :sswitch_2d
        0x1c -> :sswitch_2a
    .end sparse-switch
.end method
