.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;
.super Ljava/util/AbstractCollection;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Values"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V
    .registers 2

    .line 2765
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 2789
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 2784
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 2779
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 2769
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$ValueIterator;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$ValueIterator;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 2774
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->size()I

    move-result p0

    return p0
.end method
