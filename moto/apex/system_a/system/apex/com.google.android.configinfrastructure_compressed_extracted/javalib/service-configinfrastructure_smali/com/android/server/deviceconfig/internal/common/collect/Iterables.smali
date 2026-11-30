.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/Iterables;
.super Ljava/lang/Object;
.source "Iterables.java"


# direct methods
.method private static castOrCopyToCollection(Ljava/lang/Iterable;)Ljava/util/Collection;
    .registers 2

    .line 357
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_7

    .line 358
    check-cast p0, Ljava/util/Collection;

    return-object p0

    .line 359
    :cond_7
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Lists;->newArrayList(Ljava/util/Iterator;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static toArray(Ljava/lang/Iterable;)[Ljava/lang/Object;
    .registers 1

    .line 347
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Iterables;->castOrCopyToCollection(Ljava/lang/Iterable;)Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
