.class public final Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;
.super Ljava/lang/Object;
.source "progressionUtil.kt"


# direct methods
.method private static final differenceModulo(III)I
    .registers 5
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "c"    # I

    .line 21
    invoke-static {p0, p2}, Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;->mod(II)I

    move-result v0

    invoke-static {p1, p2}, Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;->mod(II)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0, p2}, Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;->mod(II)I

    move-result v0

    return v0
.end method

.method public static final getProgressionLastElement(III)I
    .registers 5
    .param p0, "start"    # I
    .param p1, "end"    # I
    .param p2, "step"    # I

    .line 45
    nop

    .line 46
    if-lez p2, :cond_d

    if-lt p0, p1, :cond_6

    goto :goto_12

    :cond_6
    invoke-static {p1, p0, p2}, Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;->differenceModulo(III)I

    move-result v0

    sub-int v0, p1, v0

    goto :goto_1a

    .line 47
    :cond_d
    if-gez p2, :cond_1b

    nop

    if-gt p0, p1, :cond_14

    .line 49
    :goto_12
    move v0, p1

    goto :goto_1a

    .line 47
    :cond_14
    neg-int v0, p2

    invoke-static {p0, p1, v0}, Lcom/android/server/permission/jarjar/kotlin/internal/ProgressionUtilKt;->differenceModulo(III)I

    move-result v0

    add-int/2addr v0, p1

    .line 49
    :goto_1a
    return v0

    .line 48
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Step is zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final mod(II)I
    .registers 4
    .param p0, "a"    # I
    .param p1, "b"    # I

    .line 10
    rem-int v0, p0, p1

    .line 11
    .local v0, "mod":I
    if-ltz v0, :cond_6

    move v1, v0

    goto :goto_8

    :cond_6
    add-int v1, v0, p1

    :goto_8
    return v1
.end method
