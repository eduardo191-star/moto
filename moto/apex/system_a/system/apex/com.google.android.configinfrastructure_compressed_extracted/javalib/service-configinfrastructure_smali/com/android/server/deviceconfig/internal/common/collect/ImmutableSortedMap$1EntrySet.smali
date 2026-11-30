.class Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMapEntrySet;
.source "ImmutableSortedMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->createEntrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "EntrySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMapEntrySet<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V
    .registers 2

    .line 849
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMapEntrySet;-><init>()V

    return-void
.end method


# virtual methods
.method createAsList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 2

    .line 857
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet$1;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;)V

    return-object v0
.end method

.method public iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
    .registers 1

    .line 852
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 849
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method map()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;
    .registers 1

    .line 887
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 896
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMapEntrySet;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
