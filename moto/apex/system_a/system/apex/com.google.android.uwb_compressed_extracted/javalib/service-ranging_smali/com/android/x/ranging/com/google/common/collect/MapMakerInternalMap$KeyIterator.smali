.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$KeyIterator;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;
.source "MapMakerInternalMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;)V
    .registers 2

    .line 2659
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$KeyIterator;->this$0:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;

    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;-><init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;)V

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Object;
    .registers 1

    .line 2663
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$HashIterator;->nextEntry()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WriteThroughEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WriteThroughEntry;->getKey()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
