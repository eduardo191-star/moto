.class abstract Lcom/android/server/deviceconfig/internal/common/collect/SortedIterables;
.super Ljava/lang/Object;
.source "SortedIterables.java"


# direct methods
.method public static comparator(Ljava/util/SortedSet;)Ljava/util/Comparator;
    .registers 1

    .line 56
    invoke-interface {p0}, Ljava/util/SortedSet;->comparator()Ljava/util/Comparator;

    move-result-object p0

    if-nez p0, :cond_a

    .line 58
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object p0

    :cond_a
    return-object p0
.end method

.method public static hasSameComparator(Ljava/util/Comparator;Ljava/lang/Iterable;)Z
    .registers 3

    .line 39
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    instance-of v0, p1, Ljava/util/SortedSet;

    if-eqz v0, :cond_11

    .line 43
    check-cast p1, Ljava/util/SortedSet;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterables;->comparator(Ljava/util/SortedSet;)Ljava/util/Comparator;

    move-result-object p1

    goto :goto_1b

    .line 44
    :cond_11
    instance-of v0, p1, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterable;

    if-eqz v0, :cond_20

    .line 45
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterable;

    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterable;->comparator()Ljava/util/Comparator;

    move-result-object p1

    .line 49
    :goto_1b
    invoke-interface {p0, p1}, Ljava/util/Comparator;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method
