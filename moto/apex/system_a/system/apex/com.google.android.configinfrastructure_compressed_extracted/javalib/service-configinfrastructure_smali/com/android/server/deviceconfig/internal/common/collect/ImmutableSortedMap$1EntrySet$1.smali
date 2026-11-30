.class Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.source "ImmutableSortedMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->createAsList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;)V
    .registers 2

    .line 857
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 857
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;->get(I)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/util/Map$Entry;
    .registers 4

    .line 860
    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;

    iget-object v1, v1, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    .line 861
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->access$200(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 871
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->size()I

    move-result p0

    return p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 880
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
