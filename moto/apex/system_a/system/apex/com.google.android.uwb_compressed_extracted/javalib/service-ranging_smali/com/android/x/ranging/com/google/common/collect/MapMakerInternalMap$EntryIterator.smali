.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$EntryIterator;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;
.source "MapMakerInternalMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;)V
    .registers 2

    .line 2722
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$EntryIterator;->this$0:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;

    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;-><init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 2722
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$EntryIterator;->next()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/util/Map$Entry;
    .registers 1

    .line 2726
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;->nextEntry()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WriteThroughEntry;

    move-result-object p0

    return-object p0
.end method
