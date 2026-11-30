.class Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet;
.source "ImmutableSortedMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap;)V
    .registers 2

    .line 849
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet;-><init>()V

    return-void
.end method


# virtual methods
.method createAsList()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;
    .registers 2

    .line 857
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet$1;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet$1;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet;)V

    return-object v0
.end method

.method public iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;
    .registers 1

    .line 852
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->asList()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 849
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method map()Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 1

    .line 887
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap$1EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedMap;

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 896
    invoke-super {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMapEntrySet;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
