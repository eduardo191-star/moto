.class public final Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
.source "ImmutableBiMap.java"


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 368
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;-><init>(I)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 1

    .line 459
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->buildOrThrow()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    return-object p0
.end method

.method public buildOrThrow()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 4

    .line 473
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    if-nez v0, :cond_9

    .line 474
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    return-object p0

    .line 476
    :cond_9
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->valueComparator:Ljava/util/Comparator;

    if-eqz v1, :cond_24

    .line 477
    iget-boolean v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    if-eqz v1, :cond_1b

    .line 478
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    .line 480
    :cond_1b
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    iget v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->valueComparator:Ljava/util/Comparator;

    invoke-static {v0, v1, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->sortEntries([Ljava/lang/Object;ILjava/util/Comparator;)V

    :cond_24
    const/4 v0, 0x1

    .line 482
    iput-boolean v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    .line 483
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    invoke-direct {v0, v1, p0}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;-><init>([Ljava/lang/Object;I)V

    return-object v0
.end method

.method public bridge synthetic buildOrThrow()Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 1

    .line 358
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->buildOrThrow()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;
    .registers 3

    .line 378
    invoke-super {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;

    return-object p0
.end method

.method public put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;
    .registers 2

    .line 391
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;

    return-object p0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 3

    .line 358
    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 2

    .line 358
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;
    .registers 2

    .line 418
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->putAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;

    return-object p0
.end method
