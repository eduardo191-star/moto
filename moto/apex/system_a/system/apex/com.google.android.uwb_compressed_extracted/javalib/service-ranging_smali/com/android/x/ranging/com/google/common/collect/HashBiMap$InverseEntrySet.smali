.class Lcom/android/x/ranging/com/google/common/collect/HashBiMap$InverseEntrySet;
.super Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;
.source "HashBiMap.java"


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V
    .registers 2

    .line 1042
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 5

    .line 1047
    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    .line 1048
    check-cast p1, Ljava/util/Map$Entry;

    .line 1049
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 1050
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 1051
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {v2, v0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByValue(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_26

    .line 1052
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object p0, p0, v0

    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    return v1
.end method

.method bridge synthetic forEntry(I)Ljava/lang/Object;
    .registers 2

    .line 1039
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$InverseEntrySet;->forEntry(I)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method forEntry(I)Ljava/util/Map$Entry;
    .registers 3

    .line 1075
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;I)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 5

    .line 1059
    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_2e

    .line 1060
    check-cast p1, Ljava/util/Map$Entry;

    .line 1061
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 1062
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 1063
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/Hashing;->smearedHash(Ljava/lang/Object;)I

    move-result v1

    .line 1064
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {v2, v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByValue(Ljava/lang/Object;I)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2e

    .line 1065
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object v2, v2, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 1066
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->removeEntryValueHashKnown(II)V

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method
