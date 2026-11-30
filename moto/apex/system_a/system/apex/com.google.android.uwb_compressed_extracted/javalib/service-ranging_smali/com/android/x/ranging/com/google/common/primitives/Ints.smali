.class public abstract Lcom/android/x/ranging/com/google/common/primitives/Ints;
.super Lcom/android/x/ranging/com/google/common/primitives/IntsMethodsForWeb;
.source "Ints.java"


# direct methods
.method public static saturatedCast(J)I
    .registers 4

    .line 0
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p0, v0

    if-lez v0, :cond_b

    const p0, 0x7fffffff

    return p0

    :cond_b
    const-wide/32 v0, -0x80000000

    cmp-long v0, p0, v0

    if-gez v0, :cond_15

    const/high16 p0, -0x80000000

    return p0

    :cond_15
    long-to-int p0, p0

    return p0
.end method

.method public static toArray(Ljava/util/Collection;)[I
    .registers 5

    .line 616
    invoke-interface {p0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    .line 617
    array-length v0, p0

    .line 618
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_1b

    .line 621
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1b
    return-object v1
.end method
