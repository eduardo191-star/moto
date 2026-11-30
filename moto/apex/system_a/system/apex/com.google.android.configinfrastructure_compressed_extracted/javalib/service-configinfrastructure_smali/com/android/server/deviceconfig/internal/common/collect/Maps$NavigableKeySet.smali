.class Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;
.super Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;
.source "Maps.java"

# interfaces
.implements Ljava/util/NavigableSet;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NavigableKeySet"
.end annotation


# direct methods
.method constructor <init>(Ljava/util/NavigableMap;)V
    .registers 2

    .line 3956
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;-><init>(Ljava/util/SortedMap;)V

    return-void
.end method


# virtual methods
.method public ceiling(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 3979
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/NavigableMap;->ceilingKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public descendingIterator()Ljava/util/Iterator;
    .registers 1

    .line 4007
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->descendingSet()Ljava/util/NavigableSet;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public descendingSet()Ljava/util/NavigableSet;
    .registers 1

    .line 4002
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->descendingKeySet()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public floor(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 3973
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/NavigableMap;->floorKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public headSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 3

    .line 4026
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Ljava/util/NavigableMap;->headMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->navigableKeySet()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 3

    const/4 v0, 0x0

    .line 4031
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->headSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public higher(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 3985
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/NavigableMap;->higherKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public lower(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 3967
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/NavigableMap;->lowerKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic map()Ljava/util/Map;
    .registers 1

    .line 3952
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    return-object p0
.end method

.method map()Ljava/util/NavigableMap;
    .registers 1

    .line 3961
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map:Ljava/util/Map;

    check-cast p0, Ljava/util/NavigableMap;

    return-object p0
.end method

.method bridge synthetic map()Ljava/util/SortedMap;
    .registers 1

    .line 3952
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    return-object p0
.end method

.method public pollFirst()Ljava/lang/Object;
    .registers 1

    .line 3991
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->pollFirstEntry()Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public pollLast()Ljava/lang/Object;
    .registers 1

    .line 3997
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->pollLastEntry()Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 5

    .line 4016
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, p4}, Ljava/util/NavigableMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->navigableKeySet()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 4021
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public tailSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 3

    .line 4036
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->map()Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Ljava/util/NavigableMap;->tailMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/NavigableMap;->navigableKeySet()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 3

    const/4 v0, 0x1

    .line 4041
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$NavigableKeySet;->tailSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method
