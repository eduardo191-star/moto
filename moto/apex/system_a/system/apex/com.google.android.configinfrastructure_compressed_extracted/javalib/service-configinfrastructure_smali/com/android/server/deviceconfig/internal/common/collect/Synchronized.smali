.class abstract Lcom/android/server/deviceconfig/internal/common/collect/Synchronized;
.super Ljava/lang/Object;
.source "Synchronized.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedCollection;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedSet;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedSortedSet;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedMap;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedSortedMap;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableSet;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableMap;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedObject;
    }
.end annotation


# direct methods
.method static synthetic access$500(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;
    .registers 2

    .line 70
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized;->collection(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/util/Map$Entry;Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 2

    .line 70
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized;->nullableSynchronizedEntry(Ljava/util/Map$Entry;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static collection(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;
    .registers 4

    .line 115
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedCollection;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedCollection;-><init>(Ljava/util/Collection;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$1;)V

    return-object v0
.end method

.method static map(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "TK;TV;>;"
        }
    .end annotation

    .line 999
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedMap;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedMap;-><init>(Ljava/util/Map;Ljava/lang/Object;)V

    return-object v0
.end method

.method static navigableMap(Ljava/util/NavigableMap;Ljava/lang/Object;)Ljava/util/NavigableMap;
    .registers 3

    .line 1460
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableMap;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableMap;-><init>(Ljava/util/NavigableMap;Ljava/lang/Object;)V

    return-object v0
.end method

.method static navigableSet(Ljava/util/NavigableSet;Ljava/lang/Object;)Ljava/util/NavigableSet;
    .registers 3

    .line 1443
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableSet;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedNavigableSet;-><init>(Ljava/util/NavigableSet;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static nullableSynchronizedEntry(Ljava/util/Map$Entry;Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1663
    :cond_4
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedEntry;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedEntry;-><init>(Ljava/util/Map$Entry;Ljava/lang/Object;)V

    return-object v0
.end method

.method static set(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Set<",
            "TE;>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation

    .line 226
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedSet;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Synchronized$SynchronizedSet;-><init>(Ljava/util/Set;Ljava/lang/Object;)V

    return-object v0
.end method
