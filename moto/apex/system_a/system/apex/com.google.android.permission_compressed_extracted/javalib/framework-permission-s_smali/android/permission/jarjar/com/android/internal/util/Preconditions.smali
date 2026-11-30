.class public Landroid/permission/jarjar/com/android/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "Preconditions.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist checkArgument(Z)V
    .registers 1
    .param p0, "expression"    # Z

    .line 48
    if-nez p0, :cond_5

    .line 49
    invoke-static {}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException()V

    .line 51
    :cond_5
    return-void
.end method

.method public static blacklist checkArgument(ZLjava/lang/Object;)V
    .registers 2
    .param p0, "expression"    # Z
    .param p1, "errorMessage"    # Ljava/lang/Object;

    .line 64
    if-nez p0, :cond_5

    .line 65
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    .line 67
    :cond_5
    return-void
.end method

.method public static varargs blacklist checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3
    .param p0, "expression"    # Z
    .param p1, "messageTemplate"    # Ljava/lang/String;
    .param p2, "messageArgs"    # [Ljava/lang/Object;

    .line 83
    if-nez p0, :cond_5

    .line 84
    invoke-static {p1, p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 86
    :cond_5
    return-void
.end method

.method public static blacklist checkArgumentFinite(FLjava/lang/String;)F
    .registers 3
    .param p0, "value"    # F
    .param p1, "valueName"    # Ljava/lang/String;

    .line 481
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 482
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    goto :goto_13

    .line 483
    :cond_a
    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 484
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForInfinite(Ljava/lang/String;)V

    .line 487
    :cond_13
    :goto_13
    return p0
.end method

.method public static blacklist checkArgumentInRange(DDDLjava/lang/String;)D
    .registers 9
    .param p0, "value"    # D
    .param p2, "lower"    # D
    .param p4, "upper"    # D
    .param p6, "valueName"    # Ljava/lang/String;

    .line 533
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 534
    invoke-static {p6}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    goto :goto_37

    .line 535
    :cond_a
    cmpg-double v0, p0, p2

    if-gez v0, :cond_21

    .line 536
    nop

    .line 537
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {p6, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 536
    const-string v1, "%s is out of range of [%f, %f] (too low)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_37

    .line 538
    :cond_21
    cmpl-double v0, p0, p4

    if-lez v0, :cond_37

    .line 539
    nop

    .line 540
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {p6, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 539
    const-string v1, "%s is out of range of [%f, %f] (too high)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 543
    :cond_37
    :goto_37
    return-wide p0
.end method

.method public static blacklist checkArgumentInRange(FFFLjava/lang/String;)F
    .registers 6
    .param p0, "value"    # F
    .param p1, "lower"    # F
    .param p2, "upper"    # F
    .param p3, "valueName"    # Ljava/lang/String;

    .line 505
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 506
    invoke-static {p3}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    goto :goto_37

    .line 507
    :cond_a
    cmpg-float v0, p0, p1

    if-gez v0, :cond_21

    .line 508
    nop

    .line 509
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {p3, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 508
    const-string v1, "%s is out of range of [%f, %f] (too low)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_37

    .line 510
    :cond_21
    cmpl-float v0, p0, p2

    if-lez v0, :cond_37

    .line 511
    nop

    .line 512
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {p3, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 511
    const-string v1, "%s is out of range of [%f, %f] (too high)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 515
    :cond_37
    :goto_37
    return p0
.end method

.method public static blacklist checkArgumentInRange(IIILjava/lang/String;)I
    .registers 6
    .param p0, "value"    # I
    .param p1, "lower"    # I
    .param p2, "upper"    # I
    .param p3, "valueName"    # Ljava/lang/String;

    .line 558
    if-ge p0, p1, :cond_15

    .line 559
    nop

    .line 560
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p3, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 559
    const-string v1, "%s is out of range of [%d, %d] (too low)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    .line 561
    :cond_15
    if-le p0, p2, :cond_29

    .line 562
    nop

    .line 563
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p3, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 562
    const-string v1, "%s is out of range of [%d, %d] (too high)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 566
    :cond_29
    :goto_29
    return p0
.end method

.method public static blacklist checkArgumentInRange(JJJLjava/lang/String;)J
    .registers 9
    .param p0, "value"    # J
    .param p2, "lower"    # J
    .param p4, "upper"    # J
    .param p6, "valueName"    # Ljava/lang/String;

    .line 580
    cmp-long v0, p0, p2

    if-gez v0, :cond_17

    .line 581
    nop

    .line 582
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {p6, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 581
    const-string v1, "%s is out of range of [%d, %d] (too low)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2d

    .line 583
    :cond_17
    cmp-long v0, p0, p4

    if-lez v0, :cond_2d

    .line 584
    nop

    .line 585
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {p6, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 584
    const-string v1, "%s is out of range of [%d, %d] (too high)"

    invoke-static {v1, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 588
    :cond_2d
    :goto_2d
    return-wide p0
.end method

.method public static blacklist checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "supportedValues"    # [Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .line 712
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 713
    invoke-static {p0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 715
    invoke-static {p0, p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 716
    invoke-static {p1, p0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V

    .line 718
    :cond_f
    return-object p1
.end method

.method public static blacklist checkArgumentNonNegative(FLjava/lang/String;)F
    .registers 3
    .param p0, "value"    # F
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 446
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_8

    .line 447
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 450
    :cond_8
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(I)I
    .registers 1
    .param p0, "value"    # I

    .line 383
    if-gez p0, :cond_5

    .line 384
    invoke-static {}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException()V

    .line 387
    :cond_5
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(ILjava/lang/String;)I
    .registers 2
    .param p0, "value"    # I
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 368
    if-gez p0, :cond_5

    .line 369
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 372
    :cond_5
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(J)J
    .registers 4
    .param p0, "value"    # J

    .line 398
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_9

    .line 399
    invoke-static {}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException()V

    .line 402
    :cond_9
    return-wide p0
.end method

.method public static blacklist checkArgumentNonnegative(JLjava/lang/String;)J
    .registers 5
    .param p0, "value"    # J
    .param p2, "errorMessage"    # Ljava/lang/String;

    .line 414
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_9

    .line 415
    invoke-static {p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 418
    :cond_9
    return-wide p0
.end method

.method public static blacklist checkArgumentPositive(FLjava/lang/String;)F
    .registers 3
    .param p0, "value"    # F
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 462
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    .line 463
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 466
    :cond_8
    return p0
.end method

.method public static blacklist checkArgumentPositive(ILjava/lang/String;)I
    .registers 2
    .param p0, "value"    # I
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 430
    if-gtz p0, :cond_5

    .line 431
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 434
    :cond_5
    return p0
.end method

.method public static blacklist checkArrayElementsInRange([FFFLjava/lang/String;)[F
    .registers 10
    .param p0, "value"    # [F
    .param p1, "lower"    # F
    .param p2, "upper"    # F
    .param p3, "valueName"    # Ljava/lang/String;

    .line 749
    if-nez p0, :cond_5

    .line 750
    invoke-static {p3}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 753
    :cond_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    array-length v1, p0

    if-ge v0, v1, :cond_55

    .line 754
    aget v1, p0, v0

    .line 756
    .local v1, "v":F
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 757
    invoke-static {p3, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;I)V

    goto :goto_52

    .line 758
    :cond_15
    cmpg-float v2, v1, p1

    if-gez v2, :cond_34

    .line 759
    nop

    .line 761
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {p3, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 759
    const-string v3, "%s[%d]: %f is out of range of [%f, %f] (too low)"

    invoke-static {v3, v2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_52

    .line 762
    :cond_34
    cmpl-float v2, v1, p2

    if-lez v2, :cond_52

    .line 763
    nop

    .line 765
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {p3, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 763
    const-string v3, "%s[%d]: %f is out of range of [%f, %f] (too high)"

    invoke-static {v3, v2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 753
    .end local v1    # "v":F
    :cond_52
    :goto_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 769
    .end local v0    # "i":I
    :cond_55
    return-object p0
.end method

.method public static blacklist checkArrayElementsInRange([IIILjava/lang/String;)[I
    .registers 10
    .param p0, "value"    # [I
    .param p1, "lower"    # I
    .param p2, "upper"    # I
    .param p3, "valueName"    # Ljava/lang/String;

    .line 785
    if-nez p0, :cond_5

    .line 786
    invoke-static {p3}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 789
    :cond_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    array-length v1, p0

    if-ge v0, v1, :cond_47

    .line 790
    aget v1, p0, v0

    .line 792
    .local v1, "v":I
    if-ge v1, p1, :cond_28

    .line 793
    nop

    .line 795
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {p3, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 793
    const-string v3, "%s[%d]: %d is out of range of [%d, %d] (too low)"

    invoke-static {v3, v2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_44

    .line 796
    :cond_28
    if-le v1, p2, :cond_44

    .line 797
    nop

    .line 799
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {p3, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 797
    const-string v3, "%s[%d]: %d is out of range of [%d, %d] (too high)"

    invoke-static {v3, v2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 789
    .end local v1    # "v":I
    :cond_44
    :goto_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 803
    .end local v0    # "i":I
    :cond_47
    return-object p0
.end method

.method public static blacklist checkArrayElementsNotNull([Ljava/lang/Object;Ljava/lang/String;)[Ljava/lang/Object;
    .registers 5
    .param p1, "valueName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;",
            "Ljava/lang/String;",
            ")[TT;"
        }
    .end annotation

    .line 600
    .local p0, "value":[Ljava/lang/Object;, "[TT;"
    if-nez p0, :cond_5

    .line 601
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 604
    :cond_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    array-length v1, p0

    if-ge v0, v1, :cond_1d

    .line 605
    aget-object v1, p0, v0

    if-nez v1, :cond_1a

    .line 606
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s[%d] must not be null"

    invoke-static {v2, v1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 604
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 610
    .end local v0    # "i":I
    :cond_1d
    return-object p0
.end method

.method public static blacklist checkByteArrayNotEmpty([BLjava/lang/String;)[B
    .registers 3
    .param p0, "value"    # [B
    .param p1, "valueName"    # Ljava/lang/String;

    .line 691
    if-nez p0, :cond_5

    .line 692
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 694
    :cond_5
    array-length v0, p0

    if-nez v0, :cond_b

    .line 695
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 697
    :cond_b
    return-object p0
.end method

.method public static blacklist checkCallAuthorization(Z)V
    .registers 2
    .param p0, "expression"    # Z

    .line 293
    if-nez p0, :cond_7

    .line 294
    const-string v0, "Calling identity is not authorized"

    invoke-static {v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    .line 296
    :cond_7
    return-void
.end method

.method public static blacklist checkCallAuthorization(ZLjava/lang/String;)V
    .registers 2
    .param p0, "expression"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 307
    if-nez p0, :cond_5

    .line 308
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    .line 310
    :cond_5
    return-void
.end method

.method public static varargs blacklist checkCallAuthorization(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3
    .param p0, "expression"    # Z
    .param p1, "messageTemplate"    # Ljava/lang/String;
    .param p2, "messageArgs"    # [Ljava/lang/Object;

    .line 327
    if-nez p0, :cond_5

    .line 328
    invoke-static {p1, p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->securityException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 330
    :cond_5
    return-void
.end method

.method public static blacklist checkCallingUser(Z)V
    .registers 2
    .param p0, "expression"    # Z

    .line 340
    if-nez p0, :cond_7

    .line 341
    const-string v0, "Calling user is not authorized"

    invoke-static {v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    .line 343
    :cond_7
    return-void
.end method

.method public static blacklist checkCollectionElementsNotNull(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 8
    .param p1, "valueName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "TT;>;T:",
            "Ljava/lang/Object;",
            ">(TC;",
            "Ljava/lang/String;",
            ")TC;"
        }
    .end annotation

    .line 624
    .local p0, "value":Ljava/util/Collection;, "TC;"
    if-nez p0, :cond_5

    .line 625
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 628
    :cond_5
    const-wide/16 v0, 0x0

    .line 629
    .local v0, "ctr":J
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 630
    .local v3, "elem":Ljava/lang/Object;, "TT;"
    if-nez v3, :cond_24

    .line 631
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {p1, v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%s[%d] must not be null"

    invoke-static {v5, v4}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 633
    :cond_24
    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    .line 634
    .end local v3    # "elem":Ljava/lang/Object;, "TT;"
    goto :goto_b

    .line 636
    :cond_28
    return-object p0
.end method

.method public static blacklist checkCollectionNotEmpty(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 3
    .param p1, "valueName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 677
    .local p0, "value":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    invoke-static {p0, p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->checkCollectionNotEmptyWithName(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist checkCollectionNotEmptyWithName(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 3
    .param p1, "valueName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "TT;>;"
        }
    .end annotation

    .line 651
    .local p0, "value":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    if-nez p0, :cond_5

    .line 652
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 654
    :cond_5
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 655
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 657
    :cond_e
    return-object p0
.end method

.method public static blacklist checkFlagsArgument(II)I
    .registers 3
    .param p0, "requestedFlags"    # I
    .param p1, "allowedFlags"    # I

    .line 351
    and-int v0, p0, p1

    if-eq v0, p0, :cond_7

    .line 352
    invoke-static {p0, p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->checkFlagsArgumentThrow(II)V

    .line 355
    :cond_7
    return p0
.end method

.method private static blacklist checkFlagsArgumentThrow(II)V
    .registers 5
    .param p0, "requestedFlags"    # I
    .param p1, "allowedFlags"    # I

    .line 871
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested flags 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 873
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", but only 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 875
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " are allowed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 172
    .local p0, "reference":Ljava/lang/Object;, "TT;"
    if-nez p0, :cond_5

    .line 173
    invoke-static {}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException()V

    .line 175
    :cond_5
    return-object p0
.end method

.method public static blacklist checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p1, "errorMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 192
    .local p0, "reference":Ljava/lang/Object;, "TT;"
    if-nez p0, :cond_5

    .line 193
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerExceptionObj(Ljava/lang/Object;)V

    .line 195
    :cond_5
    return-object p0
.end method

.method public static varargs blacklist checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "messageTemplate"    # Ljava/lang/String;
    .param p2, "messageArgs"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 211
    .local p0, "reference":Ljava/lang/Object;, "TT;"
    if-nez p0, :cond_5

    .line 212
    invoke-static {p1, p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 214
    :cond_5
    return-object p0
.end method

.method public static blacklist checkNotNullWithName(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 231
    .local p0, "reference":Ljava/lang/Object;, "TT;"
    if-nez p0, :cond_5

    .line 232
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 234
    :cond_5
    return-object p0
.end method

.method public static blacklist checkState(Z)V
    .registers 2
    .param p0, "expression"    # Z

    .line 246
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 247
    return-void
.end method

.method public static blacklist checkState(ZLjava/lang/String;)V
    .registers 2
    .param p0, "expression"    # Z
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 260
    if-nez p0, :cond_5

    .line 261
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    .line 263
    :cond_5
    return-void
.end method

.method public static varargs blacklist checkState(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3
    .param p0, "expression"    # Z
    .param p1, "messageTemplate"    # Ljava/lang/String;
    .param p2, "messageArgs"    # [Ljava/lang/Object;

    .line 280
    if-nez p0, :cond_5

    .line 281
    invoke-static {p1, p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 283
    :cond_5
    return-void
.end method

.method public static blacklist checkStringNotEmpty(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 96
    .local p0, "string":Ljava/lang/CharSequence;, "TT;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 97
    invoke-static {}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException()V

    .line 99
    :cond_9
    return-object p0
.end method

.method public static blacklist checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;
    .registers 3
    .param p1, "errorMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 117
    .local p0, "string":Ljava/lang/CharSequence;, "TT;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 118
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    .line 120
    :cond_9
    return-object p0
.end method

.method public static varargs blacklist checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .registers 4
    .param p1, "messageTemplate"    # Ljava/lang/String;
    .param p2, "messageArgs"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 138
    .local p0, "string":Ljava/lang/CharSequence;, "TT;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 139
    invoke-static {p1, p2}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    :cond_9
    return-object p0
.end method

.method public static blacklist checkStringNotEmptyWithName(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 155
    .local p0, "value":Ljava/lang/CharSequence;, "TT;"
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 156
    invoke-static {p1}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 158
    :cond_9
    return-object p0
.end method

.method private static blacklist contains([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p0, "values"    # [Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .line 722
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 723
    return v0

    .line 725
    :cond_4
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    array-length v2, p0

    if-ge v1, v2, :cond_15

    .line 726
    aget-object v2, p0, v1

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 727
    const/4 v0, 0x1

    return v0

    .line 725
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 730
    .end local v1    # "i":I
    :cond_15
    return v0
.end method

.method private static blacklist illegalArgumentException()V
    .registers 1

    .line 830
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static blacklist illegalArgumentException(Ljava/lang/String;)V
    .registers 2
    .param p0, "message"    # Ljava/lang/String;

    .line 856
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4
    .param p0, "messageTemplate"    # Ljava/lang/String;
    .param p1, "messageArgs"    # [Ljava/lang/Object;

    .line 867
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForEmpty(Ljava/lang/String;)V
    .registers 4
    .param p0, "valueName"    # Ljava/lang/String;

    .line 834
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " must not be empty"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForInfinite(Ljava/lang/String;)V
    .registers 4
    .param p0, "valueName"    # Ljava/lang/String;

    .line 846
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " must not be infinite"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForNaN(Ljava/lang/String;)V
    .registers 4
    .param p0, "valueName"    # Ljava/lang/String;

    .line 838
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " must not be NaN"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForNaN(Ljava/lang/String;I)V
    .registers 5
    .param p0, "valueName"    # Ljava/lang/String;
    .param p1, "index"    # I

    .line 842
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] must not be NaN"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 5
    .param p0, "value"    # Ljava/lang/String;
    .param p1, "supportedValues"    # [Ljava/lang/String;

    .line 851
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "is not supported "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 852
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionObj(Ljava/lang/Object;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/Object;

    .line 860
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalStateException(Ljava/lang/String;)V
    .registers 2
    .param p0, "message"    # Ljava/lang/String;

    .line 880
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist illegalStateException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4
    .param p0, "messageTemplate"    # Ljava/lang/String;
    .param p1, "messageArgs"    # [Ljava/lang/Object;

    .line 887
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist nullPointerException()V
    .registers 1

    .line 891
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method private static blacklist nullPointerException(Ljava/lang/String;)V
    .registers 4
    .param p0, "variableName"    # Ljava/lang/String;

    .line 895
    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " must not be null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4
    .param p0, "messageTemplate"    # Ljava/lang/String;
    .param p1, "messageArgs"    # [Ljava/lang/Object;

    .line 906
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist nullPointerExceptionObj(Ljava/lang/Object;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/Object;

    .line 899
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist requireNonNullViaRavenwoodRule(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 811
    .local p0, "t":Ljava/lang/Object;, "TT;"
    if-nez p0, :cond_7

    .line 812
    const-string v0, "This operation requires that a RavenwoodRule be configured to accurately define the expected test environment"

    invoke-static {v0}, Landroid/permission/jarjar/com/android/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    .line 816
    :cond_7
    return-object p0
.end method

.method private static blacklist securityException(Ljava/lang/String;)V
    .registers 2
    .param p0, "message"    # Ljava/lang/String;

    .line 910
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist securityException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4
    .param p0, "messageTemplate"    # Ljava/lang/String;
    .param p1, "messageArgs"    # [Ljava/lang/Object;

    .line 917
    new-instance v0, Ljava/lang/SecurityException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
