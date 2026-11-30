.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntryIterator;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$HashIterator;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "EntryIterator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V
    .registers 2

    .line 2722
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntryIterator;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$HashIterator;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 2722
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntryIterator;->next()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/util/Map$Entry;
    .registers 1

    .line 2726
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$HashIterator;->nextEntry()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WriteThroughEntry;

    move-result-object p0

    return-object p0
.end method
