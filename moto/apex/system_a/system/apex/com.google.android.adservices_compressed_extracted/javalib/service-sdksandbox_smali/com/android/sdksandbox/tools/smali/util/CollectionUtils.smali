.class public abstract Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;
.super Ljava/lang/Object;
.source "CollectionUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$NaturalOrdering;,
        Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;
    }
.end annotation


# direct methods
.method public static compareAsIterable(Ljava/util/Comparator;Ljava/lang/Iterable;Ljava/lang/Iterable;)I
    .registers 5

    .line 82
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 83
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 85
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1a

    const/4 p0, 0x1

    return p0

    .line 88
    :cond_1a
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 89
    invoke-interface {p0, v0, v1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_8

    return v0

    .line 92
    :cond_25
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, -0x1

    return p0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method public static compareAsList(Ljava/util/Collection;Ljava/util/Collection;)I
    .registers 4

    .line 69
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 71
    :cond_f
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 72
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    .line 73
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_17

    return v0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method public static compareAsSet(Ljava/util/Collection;Ljava/util/Collection;)I
    .registers 4

    .line 198
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 201
    :cond_f
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;->toNaturalSortedSet(Ljava/util/Collection;)Ljava/util/SortedSet;

    .line 202
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;->toNaturalSortedSet(Ljava/util/Collection;)Ljava/util/SortedSet;

    .line 204
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 205
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    .line 206
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_1d

    return v0

    :cond_36
    const/4 p0, 0x0

    return p0
.end method

.method public static isNaturalSortedSet(Ljava/lang/Iterable;)Z
    .registers 3

    .line 141
    instance-of v0, p0, Ljava/util/SortedSet;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 142
    check-cast p0, Ljava/util/SortedSet;

    .line 143
    invoke-interface {p0}, Ljava/util/SortedSet;->comparator()Ljava/util/Comparator;

    move-result-object p0

    if-eqz p0, :cond_17

    .line 144
    sget-object v0, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$NaturalOrdering;->INSTANCE:Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$NaturalOrdering;

    invoke-interface {p0, v0}, Ljava/util/Comparator;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    goto :goto_17

    :cond_16
    return v1

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0

    :cond_19
    return v1
.end method

.method private static toNaturalSortedSet(Ljava/util/Collection;)Ljava/util/SortedSet;
    .registers 2

    .line 164
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;->isNaturalSortedSet(Ljava/lang/Iterable;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 165
    check-cast p0, Ljava/util/SortedSet;

    return-object p0

    .line 167
    :cond_9
    sget-object v0, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$NaturalOrdering;->INSTANCE:Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$NaturalOrdering;

    invoke-interface {p0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->of(Ljava/util/Comparator;[Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;

    move-result-object p0

    .line 168
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSortedSet(Ljava/util/SortedSet;)Ljava/util/SortedSet;

    move-result-object p0

    return-object p0
.end method

.method public static usingToStringOrdering()Ljava/util/Comparator;
    .registers 1

    .line 237
    sget-object v0, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;->INSTANCE:Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;

    return-object v0
.end method
