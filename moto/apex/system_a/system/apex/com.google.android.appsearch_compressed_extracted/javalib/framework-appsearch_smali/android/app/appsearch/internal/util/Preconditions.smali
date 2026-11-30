.class public Landroid/app/appsearch/internal/util/Preconditions;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static blacklist checkArgument(Z)V
    .registers 1

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException()V

    .line 4
    .line 5
    .line 6
    :cond_5
    return-void
.end method

.method public static blacklist checkArgument(ZLjava/lang/Object;)V
    .registers 2

    if-nez p0, :cond_5

    .line 7
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static varargs blacklist checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_5

    .line 8
    invoke-static {p1, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static blacklist checkArgumentFinite(FLjava/lang/String;)F
    .registers 3

    .line 1
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_a

    .line 6
    .line 7
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return p0

    .line 11
    :cond_a
    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_13

    .line 16
    .line 17
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForInfinite(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :cond_13
    return p0
.end method

.method public static blacklist checkArgumentInRange(DDDLjava/lang/String;)D
    .registers 8

    .line 55
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 56
    invoke-static {p6}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    return-wide p0

    :cond_a
    cmpg-double v0, p0, p2

    if-gez v0, :cond_20

    .line 57
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    filled-new-array {p6, p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    .line 58
    const-string p3, "%s is out of range of [%f, %f] (too low)"

    invoke-static {p3, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    return-wide p0

    :cond_20
    cmpl-double v0, p0, p4

    if-lez v0, :cond_35

    .line 59
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    filled-new-array {p6, p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    .line 60
    const-string p3, "%s is out of range of [%f, %f] (too high)"

    invoke-static {p3, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_35
    return-wide p0
.end method

.method public static blacklist checkArgumentInRange(FFFLjava/lang/String;)F
    .registers 5

    .line 1
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_a

    .line 6
    .line 7
    invoke-static {p3}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return p0

    .line 11
    :cond_a
    cmpg-float v0, p0, p1

    .line 12
    .line 13
    if-gez v0, :cond_20

    .line 14
    .line 15
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    const-string p2, "%s is out of range of [%f, %f] (too low)"

    .line 28
    .line 29
    invoke-static {p2, p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return p0

    .line 33
    :cond_20
    cmpl-float v0, p0, p2

    .line 34
    .line 35
    if-lez v0, :cond_35

    .line 36
    .line 37
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    const-string p2, "%s is out of range of [%f, %f] (too high)"

    .line 50
    .line 51
    invoke-static {p2, p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    :cond_35
    return p0
.end method

.method public static blacklist checkArgumentInRange(IIILjava/lang/String;)I
    .registers 4

    if-ge p0, p1, :cond_14

    .line 61
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 62
    const-string p2, "%s is out of range of [%d, %d] (too low)"

    invoke-static {p2, p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    return p0

    :cond_14
    if-le p0, p2, :cond_27

    .line 63
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 64
    const-string p2, "%s is out of range of [%d, %d] (too high)"

    invoke-static {p2, p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_27
    return p0
.end method

.method public static blacklist checkArgumentInRange(JJJLjava/lang/String;)J
    .registers 8

    cmp-long v0, p0, p2

    if-gez v0, :cond_16

    .line 65
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {p6, p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    .line 66
    const-string p3, "%s is out of range of [%d, %d] (too low)"

    invoke-static {p3, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    return-wide p0

    :cond_16
    cmp-long v0, p0, p4

    if-lez v0, :cond_2b

    .line 67
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {p6, p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    .line 68
    const-string p3, "%s is out of range of [%d, %d] (too high)"

    invoke-static {p3, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    return-wide p0
.end method

.method public static blacklist checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Landroid/app/appsearch/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p0, p1}, Landroid/app/appsearch/internal/util/Preconditions;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_f

    .line 12
    .line 13
    invoke-static {p1, p0}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_f
    return-object p1
.end method

.method public static blacklist checkArgumentNonNegative(FLjava/lang/String;)F
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpg-float v0, p0, v0

    .line 3
    .line 4
    if-gez v0, :cond_8

    .line 5
    .line 6
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    :cond_8
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(I)I
    .registers 1

    if-gez p0, :cond_5

    .line 11
    invoke-static {}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException()V

    :cond_5
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(ILjava/lang/String;)I
    .registers 2

    if-gez p0, :cond_5

    .line 12
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    :cond_5
    return p0
.end method

.method public static blacklist checkArgumentNonnegative(J)J
    .registers 4

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p0, v0

    .line 4
    .line 5
    if-gez v0, :cond_9

    .line 6
    .line 7
    invoke-static {}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException()V

    .line 8
    .line 9
    .line 10
    :cond_9
    return-wide p0
.end method

.method public static blacklist checkArgumentNonnegative(JLjava/lang/String;)J
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_9

    .line 13
    invoke-static {p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    :cond_9
    return-wide p0
.end method

.method public static blacklist checkArgumentPositive(FLjava/lang/String;)F
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpg-float v0, p0, v0

    .line 3
    .line 4
    if-gtz v0, :cond_8

    .line 5
    .line 6
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    :cond_8
    return p0
.end method

.method public static blacklist checkArgumentPositive(ILjava/lang/String;)I
    .registers 2

    if-gtz p0, :cond_5

    .line 10
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;)V

    :cond_5
    return p0
.end method

.method public static blacklist checkArrayElementsInRange([FFFLjava/lang/String;)[F
    .registers 9

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p3}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    const/4 v0, 0x0

    .line 7
    :goto_6
    array-length v1, p0

    .line 8
    if-ge v0, v1, :cond_53

    .line 9
    .line 10
    aget v1, p0, v0

    .line 11
    .line 12
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-eqz v2, :cond_15

    .line 17
    .line 18
    invoke-static {p3, v0}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForNaN(Ljava/lang/String;I)V

    .line 19
    .line 20
    .line 21
    goto :goto_50

    .line 22
    :cond_15
    cmpg-float v2, v1, p1

    .line 23
    .line 24
    if-gez v2, :cond_33

    .line 25
    .line 26
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    filled-new-array {p3, v2, v1, v3, v4}, [Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v2, "%s[%d]: %f is out of range of [%f, %f] (too low)"

    .line 47
    .line 48
    invoke-static {v2, v1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto :goto_50

    .line 52
    :cond_33
    cmpl-float v2, v1, p2

    .line 53
    .line 54
    if-lez v2, :cond_50

    .line 55
    .line 56
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    filled-new-array {p3, v2, v1, v3, v4}, [Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    const-string v2, "%s[%d]: %f is out of range of [%f, %f] (too high)"

    .line 77
    .line 78
    invoke-static {v2, v1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    :cond_50
    :goto_50
    add-int/lit8 v0, v0, 0x1

    .line 82
    .line 83
    goto :goto_6

    .line 84
    :cond_53
    return-object p0
.end method

.method public static blacklist checkArrayElementsInRange([IIILjava/lang/String;)[I
    .registers 9

    if-nez p0, :cond_5

    .line 85
    invoke-static {p3}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    :cond_5
    const/4 v0, 0x0

    .line 86
    :goto_6
    array-length v1, p0

    if-ge v0, v1, :cond_45

    .line 87
    aget v1, p0, v0

    if-ge v1, p1, :cond_27

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p3, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 89
    const-string v2, "%s[%d]: %d is out of range of [%d, %d] (too low)"

    invoke-static {v2, v1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_42

    :cond_27
    if-le v1, p2, :cond_42

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p3, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 91
    const-string v2, "%s[%d]: %d is out of range of [%d, %d] (too high)"

    invoke-static {v2, v1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_42
    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_45
    return-object p0
.end method

.method public static blacklist checkArrayElementsNotNull([Ljava/lang/Object;Ljava/lang/String;)[Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;",
            "Ljava/lang/String;",
            ")[TT;"
        }
    .end annotation

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    const/4 v0, 0x0

    .line 7
    :goto_6
    array-length v1, p0

    .line 8
    if-ge v0, v1, :cond_1d

    .line 9
    .line 10
    aget-object v1, p0, v0

    .line 11
    .line 12
    if-nez v1, :cond_1a

    .line 13
    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    filled-new-array {p1, v1}, [Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    const-string v2, "%s[%d] must not be null"

    .line 23
    .line 24
    invoke-static {v2, v1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    .line 28
    .line 29
    goto :goto_6

    .line 30
    :cond_1d
    return-object p0
.end method

.method public static blacklist checkByteArrayNotEmpty([BLjava/lang/String;)[B
    .registers 3

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    array-length v0, p0

    .line 7
    if-nez v0, :cond_b

    .line 8
    .line 9
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :cond_b
    return-object p0
.end method

.method public static blacklist checkCallAuthorization(Z)V
    .registers 1

    .line 1
    if-nez p0, :cond_7

    .line 2
    .line 3
    const-string p0, "Calling identity is not authorized"

    .line 4
    .line 5
    invoke-static {p0}, Landroid/app/appsearch/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-void
.end method

.method public static blacklist checkCallAuthorization(ZLjava/lang/String;)V
    .registers 2

    if-nez p0, :cond_5

    .line 9
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public static varargs blacklist checkCallAuthorization(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_5

    .line 10
    invoke-static {p1, p2}, Landroid/app/appsearch/internal/util/Preconditions;->securityException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public static blacklist checkCallingUser(Z)V
    .registers 1

    .line 1
    if-nez p0, :cond_7

    .line 2
    .line 3
    const-string p0, "Calling user is not authorized"

    .line 4
    .line 5
    invoke-static {p0}, Landroid/app/appsearch/internal/util/Preconditions;->securityException(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-void
.end method

.method public static blacklist checkCollectionElementsNotNull(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 7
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

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-wide/16 v1, 0x0

    .line 11
    .line 12
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-eqz v3, :cond_28

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    if-nez v3, :cond_24

    .line 23
    .line 24
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    filled-new-array {p1, v3}, [Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v4, "%s[%d] must not be null"

    .line 33
    .line 34
    invoke-static {v4, v3}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    :cond_24
    const-wide/16 v3, 0x1

    .line 38
    .line 39
    add-long/2addr v1, v3

    .line 40
    goto :goto_b

    .line 41
    :cond_28
    return-object p0
.end method

.method public static blacklist checkCollectionNotEmpty(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 2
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

    .line 1
    invoke-static {p0, p1}, Landroid/app/appsearch/internal/util/Preconditions;->checkCollectionNotEmptyWithName(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static blacklist checkCollectionNotEmptyWithName(Ljava/util/Collection;Ljava/lang/String;)Ljava/util/Collection;
    .registers 3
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

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_e

    .line 11
    .line 12
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    return-object p0
.end method

.method public static blacklist checkFlagsArgument(II)I
    .registers 3

    .line 1
    and-int v0, p0, p1

    .line 2
    .line 3
    if-eq v0, p0, :cond_7

    .line 4
    .line 5
    invoke-static {p0, p1}, Landroid/app/appsearch/internal/util/Preconditions;->checkFlagsArgumentThrow(II)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return p0
.end method

.method private static blacklist checkFlagsArgumentThrow(II)V
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "Requested flags 0x"

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p0, ", but only 0x"

    .line 18
    .line 19
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string p0, " are allowed"

    .line 30
    .line 31
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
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

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException()V

    .line 4
    .line 5
    .line 6
    :cond_5
    return-object p0
.end method

.method public static blacklist checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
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

    if-nez p0, :cond_5

    .line 7
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerExceptionObj(Ljava/lang/Object;)V

    :cond_5
    return-object p0
.end method

.method public static varargs blacklist checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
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

    if-nez p0, :cond_5

    .line 8
    invoke-static {p1, p2}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-object p0
.end method

.method public static blacklist checkNotNullWithName(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->nullPointerException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    return-object p0
.end method

.method public static blacklist checkState(Z)V
    .registers 2

    const/4 v0, 0x0

    .line 7
    invoke-static {p0, v0}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    return-void
.end method

.method public static blacklist checkState(ZLjava/lang/String;)V
    .registers 2

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    :cond_5
    return-void
.end method

.method public static varargs blacklist checkState(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_5

    .line 8
    invoke-static {p1, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;[Ljava/lang/Object;)V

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

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    invoke-static {}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException()V

    .line 8
    .line 9
    .line 10
    :cond_9
    return-object p0
.end method

.method public static blacklist checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 11
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 12
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionObj(Ljava/lang/Object;)V

    :cond_9
    return-object p0
.end method

.method public static varargs blacklist checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .registers 4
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

    .line 13
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 14
    invoke-static {p1, p2}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_9
    return-object p0
.end method

.method public static blacklist checkStringNotEmptyWithName(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/CharSequence;",
            ">(TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    invoke-static {p1}, Landroid/app/appsearch/internal/util/Preconditions;->illegalArgumentExceptionForEmpty(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    :cond_9
    return-object p0
.end method

.method private static blacklist contains([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    move v1, v0

    .line 6
    :goto_5
    array-length v2, p0

    .line 7
    if-ge v1, v2, :cond_15

    .line 8
    .line 9
    aget-object v2, p0, v1

    .line 10
    .line 11
    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_12

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_12
    add-int/lit8 v1, v1, 0x1

    .line 20
    .line 21
    goto :goto_5

    .line 22
    :cond_15
    return v0
.end method

.method private static blacklist illegalArgumentException()V
    .registers 1

    .line 12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static blacklist illegalArgumentException(Ljava/lang/String;)V
    .registers 2

    .line 11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist illegalArgumentException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForEmpty(Ljava/lang/String;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, " must not be empty"

    .line 12
    .line 13
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForInfinite(Ljava/lang/String;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, " must not be infinite"

    .line 12
    .line 13
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForNaN(Ljava/lang/String;)V
    .registers 3

    .line 32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " must not be NaN"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForNaN(Ljava/lang/String;I)V
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, "["

    .line 12
    .line 13
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string p0, "] must not be NaN"

    .line 20
    .line 21
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw v0
.end method

.method private static blacklist illegalArgumentExceptionForUnsupportedValue(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, "is not supported "

    .line 12
    .line 13
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw v0
.end method

.method private static blacklist illegalArgumentExceptionObj(Ljava/lang/Object;)V
    .registers 2

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    throw v0
.end method

.method private static blacklist illegalStateException(Ljava/lang/String;)V
    .registers 2

    .line 11
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist illegalStateException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 2
    .line 3
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    throw v0
.end method

.method private static blacklist nullPointerException()V
    .registers 1

    const/4 v0, 0x0

    .line 24
    throw v0
.end method

.method private static blacklist nullPointerException(Ljava/lang/String;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/NullPointerException;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, " must not be null"

    .line 12
    .line 13
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw v0
.end method

.method private static varargs blacklist nullPointerException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 25
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist nullPointerExceptionObj(Ljava/lang/Object;)V
    .registers 2

    .line 1
    new-instance v0, Ljava/lang/NullPointerException;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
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

    .line 1
    if-nez p0, :cond_7

    .line 2
    .line 3
    const-string v0, "This operation requires that a RavenwoodRule be configured to accurately define the expected test environment"

    .line 4
    .line 5
    invoke-static {v0}, Landroid/app/appsearch/internal/util/Preconditions;->illegalStateException(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-object p0
.end method

.method private static blacklist securityException(Ljava/lang/String;)V
    .registers 2

    .line 11
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs blacklist securityException(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/SecurityException;

    .line 2
    .line 3
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    throw v0
.end method
