.class public abstract Lcom/android/permission/util/CollectionUtils;
.super Ljava/lang/Object;
.source "CollectionUtils.java"


# direct methods
.method public static firstOrNull(Ljava/util/List;)Ljava/lang/Object;
    .registers 2

    .line 40
    invoke-static {p0}, Lcom/android/permission/util/CollectionUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isEmpty(Ljava/util/Collection;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 50
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static size(Ljava/util/Map;)I
    .registers 1

    if-eqz p0, :cond_7

    .line 70
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
