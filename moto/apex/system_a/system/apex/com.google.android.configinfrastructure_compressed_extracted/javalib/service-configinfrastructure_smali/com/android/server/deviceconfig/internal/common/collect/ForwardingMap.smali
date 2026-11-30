.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;
.super Lcom/android/server/deviceconfig/internal/common/collect/ForwardingObject;
.source "ForwardingMap.java"

# interfaces
.implements Ljava/util/Map;


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingObject;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 88
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    .line 93
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 2

    .line 98
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected abstract delegate()Ljava/util/Map;
.end method

.method public entrySet()Ljava/util/Set;
    .registers 1

    .line 131
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-eq p1, p0, :cond_f

    .line 136
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 104
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 141
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->hashCode()I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 76
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public keySet()Ljava/util/Set;
    .registers 1

    .line 121
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 111
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .registers 2

    .line 116
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 83
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 71
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method protected standardToString()Ljava/lang/String;
    .registers 1

    .line 304
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->toStringImpl(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Collection;
    .registers 1

    .line 126
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ForwardingMap;->delegate()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method
