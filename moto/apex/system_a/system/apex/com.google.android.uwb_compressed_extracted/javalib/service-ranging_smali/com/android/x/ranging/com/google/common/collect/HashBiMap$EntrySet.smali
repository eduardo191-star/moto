.class final Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;
.super Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;
.source "HashBiMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V
    .registers 2

    .line 838
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    .line 839
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 5

    .line 844
    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    .line 845
    check-cast p1, Ljava/util/Map$Entry;

    .line 846
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 847
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 848
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {v2, v0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByKey(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_26

    .line 849
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    return v1
.end method

.method bridge synthetic forEntry(I)Ljava/lang/Object;
    .registers 2

    .line 837
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->forEntry(I)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method forEntry(I)Ljava/util/Map$Entry;
    .registers 3

    .line 873
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;I)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 5

    .line 857
    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_2e

    .line 858
    check-cast p1, Ljava/util/Map$Entry;

    .line 859
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 860
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 861
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/Hashing;->smearedHash(Ljava/lang/Object;)I

    move-result v1

    .line 862
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {v2, v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByKey(Ljava/lang/Object;I)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2e

    .line 863
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object v2, v2, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-static {p1, v2}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 864
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntrySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->removeEntryKeyHashKnown(II)V

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method
