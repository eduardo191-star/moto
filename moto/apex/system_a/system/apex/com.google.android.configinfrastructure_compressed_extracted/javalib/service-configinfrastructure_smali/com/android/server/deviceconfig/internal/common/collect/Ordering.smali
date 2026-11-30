.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
.super Ljava/lang/Object;
.source "Ordering.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/Ordering$ArbitraryOrdering;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 2

    .line 189
    instance-of v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    if-eqz v0, :cond_7

    .line 190
    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    return-object p0

    .line 191
    :cond_7
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 1

    .line 167
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/NaturalOrdering;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/NaturalOrdering;

    return-object v0
.end method


# virtual methods
.method public abstract compare(Ljava/lang/Object;Ljava/lang/Object;)I
.end method

.method public compound(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 3

    .line 487
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/CompoundOrdering;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/CompoundOrdering;-><init>(Ljava/util/Comparator;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public onResultOf(Lcom/android/server/deviceconfig/internal/common/base/Function;)Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 3

    .line 462
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;

    invoke-direct {v0, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;-><init>(Lcom/android/server/deviceconfig/internal/common/base/Function;Lcom/android/server/deviceconfig/internal/common/collect/Ordering;)V

    return-object v0
.end method

.method public reverse()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 2

    .line 414
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ReverseOrdering;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ReverseOrdering;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/Ordering;)V

    return-object v0
.end method

.method public sortedCopy(Ljava/lang/Iterable;)Ljava/util/List;
    .registers 2

    .line 868
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/Iterables;->toArray(Ljava/lang/Iterable;)[Ljava/lang/Object;

    move-result-object p1

    .line 869
    invoke-static {p1, p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 870
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Lists;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method
