.class public final Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;
.super Ljava/util/AbstractMap;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public entries:[Ljava/lang/Object;

.field public entriesSize:I

.field public isImmutable:Z

.field public volatile lazyEntrySet:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;

.field public overflowEntries:Ljava/util/Map;

.field public overflowEntriesDescending:Ljava/util/Map;


# direct methods
.method public static newFieldMap()Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/AbstractMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 7
    .line 8
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 9
    .line 10
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntriesDescending:Ljava/util/Map;

    .line 11
    .line 12
    return-object v0
.end method


# virtual methods
.method public final binarySearchInArray(Ljava/lang/Comparable;)I
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 2
    .line 3
    add-int/lit8 v1, v0, -0x1

    .line 4
    .line 5
    if-ltz v1, :cond_1b

    .line 6
    .line 7
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 8
    .line 9
    aget-object v2, v2, v1

    .line 10
    .line 11
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 12
    .line 13
    iget-object v2, v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 14
    .line 15
    invoke-interface {p1, v2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-lez v2, :cond_18

    .line 20
    .line 21
    add-int/lit8 v0, v0, 0x1

    .line 22
    .line 23
    :goto_16
    neg-int p0, v0

    .line 24
    return p0

    .line 25
    :cond_18
    if-nez v2, :cond_1b

    .line 26
    .line 27
    return v1

    .line 28
    :cond_1b
    const/4 v0, 0x0

    .line 29
    :goto_1c
    if-gt v0, v1, :cond_3b

    .line 30
    .line 31
    add-int v2, v0, v1

    .line 32
    .line 33
    div-int/lit8 v2, v2, 0x2

    .line 34
    .line 35
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 36
    .line 37
    aget-object v3, v3, v2

    .line 38
    .line 39
    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 40
    .line 41
    iget-object v3, v3, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 42
    .line 43
    invoke-interface {p1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-gez v3, :cond_34

    .line 48
    .line 49
    add-int/lit8 v2, v2, -0x1

    .line 50
    .line 51
    move v1, v2

    .line 52
    goto :goto_1c

    .line 53
    :cond_34
    if-lez v3, :cond_3a

    .line 54
    .line 55
    add-int/lit8 v2, v2, 0x1

    .line 56
    .line 57
    move v0, v2

    .line 58
    goto :goto_1c

    .line 59
    :cond_3a
    return v2

    .line 60
    :cond_3b
    add-int/lit8 v0, v0, 0x1

    .line 61
    .line 62
    goto :goto_16
.end method

.method public final checkMutable()V
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->isImmutable:Z

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 9
    .line 10
    .line 11
    throw p0
.end method

.method public final clear()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 5
    .line 6
    if-eqz v0, :cond_d

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 13
    .line 14
    :cond_d
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 15
    .line 16
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-nez v0, :cond_1a

    .line 21
    .line 22
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 23
    .line 24
    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 25
    .line 26
    .line 27
    :cond_1a
    return-void
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    check-cast p1, Ljava/lang/Comparable;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->binarySearchInArray(Ljava/lang/Comparable;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-gez v0, :cond_13

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 10
    .line 11
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_11

    .line 16
    .line 17
    goto :goto_13

    .line 18
    :cond_11
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    :goto_13
    const/4 p0, 0x1

    .line 21
    return p0
.end method

.method public final entrySet()Ljava/util/Set;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->lazyEntrySet:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->lazyEntrySet:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;

    .line 11
    .line 12
    :cond_b
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->lazyEntrySet:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;

    .line 13
    .line 14
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    .line 1
    if-ne p0, p1, :cond_3

    .line 2
    .line 3
    goto :goto_4f

    .line 4
    :cond_3
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 5
    .line 6
    if-nez v0, :cond_c

    .line 7
    .line 8
    invoke-super {p0, p1}, Ljava/util/AbstractMap;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :cond_c
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->size()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->size()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x0

    .line 24
    if-eq v0, v1, :cond_1a

    .line 25
    .line 26
    goto :goto_40

    .line 27
    :cond_1a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 28
    .line 29
    iget v3, p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 30
    .line 31
    if-eq v1, v3, :cond_2f

    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entrySet()Ljava/util/Set;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entrySet()Ljava/util/Set;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    check-cast p0, Ljava/util/AbstractSet;

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Ljava/util/AbstractSet;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    return p0

    .line 48
    :cond_2f
    move v3, v2

    .line 49
    :goto_30
    if-ge v3, v1, :cond_44

    .line 50
    .line 51
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {p1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    invoke-virtual {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    if-nez v4, :cond_41

    .line 64
    .line 65
    :goto_40
    return v2

    .line 66
    :cond_41
    add-int/lit8 v3, v3, 0x1

    .line 67
    .line 68
    goto :goto_30

    .line 69
    :cond_44
    if-eq v1, v0, :cond_4f

    .line 70
    .line 71
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 72
    .line 73
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 74
    .line 75
    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    return p0

    .line 80
    :cond_4f
    :goto_4f
    const/4 p0, 0x1

    .line 81
    return p0
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p1, Ljava/lang/Comparable;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->binarySearchInArray(Ljava/lang/Comparable;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-ltz v0, :cond_11

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 10
    .line 11
    aget-object p0, p0, v0

    .line 12
    .line 13
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 14
    .line 15
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 19
    .line 20
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method

.method public final getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 2
    .line 3
    if-ge p1, v0, :cond_b

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 6
    .line 7
    aget-object p0, p0, p1

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 13
    .line 14
    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public final getOverflowEntries()Ljava/lang/Iterable;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_b

    .line 8
    .line 9
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 13
    .line 14
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method

.method public final getOverflowEntriesMutable()Ljava/util/SortedMap;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_21

    .line 11
    .line 12
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 13
    .line 14
    instance-of v0, v0, Ljava/util/TreeMap;

    .line 15
    .line 16
    if-nez v0, :cond_21

    .line 17
    .line 18
    new-instance v0, Ljava/util/TreeMap;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 24
    .line 25
    move-object v1, v0

    .line 26
    check-cast v1, Ljava/util/TreeMap;

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/util/TreeMap;->descendingMap()Ljava/util/NavigableMap;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntriesDescending:Ljava/util/Map;

    .line 33
    .line 34
    :cond_21
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 35
    .line 36
    check-cast p0, Ljava/util/SortedMap;

    .line 37
    .line 38
    return-object p0
.end method

.method public final hashCode()I
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    move v2, v1

    .line 5
    :goto_4
    if-ge v1, v0, :cond_12

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 8
    .line 9
    aget-object v3, v3, v1

    .line 10
    .line 11
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    add-int/2addr v2, v3

    .line 16
    add-int/lit8 v1, v1, 0x1

    .line 17
    .line 18
    goto :goto_4

    .line 19
    :cond_12
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-lez v0, :cond_22

    .line 26
    .line 27
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 28
    .line 29
    invoke-interface {p0}, Ljava/util/Map;->hashCode()I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    add-int/2addr p0, v2

    .line 34
    return p0

    .line 35
    :cond_22
    return v2
.end method

.method public final put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->binarySearchInArray(Ljava/lang/Comparable;)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-ltz v0, :cond_14

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 11
    .line 12
    aget-object p0, p0, v0

    .line 13
    .line 14
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 15
    .line 16
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 22
    .line 23
    .line 24
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 25
    .line 26
    const/16 v2, 0x10

    .line 27
    .line 28
    if-nez v1, :cond_21

    .line 29
    .line 30
    new-array v1, v2, [Ljava/lang/Object;

    .line 31
    .line 32
    iput-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 33
    .line 34
    :cond_21
    add-int/lit8 v0, v0, 0x1

    .line 35
    .line 36
    neg-int v0, v0

    .line 37
    if-lt v0, v2, :cond_2f

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntriesMutable()Ljava/util/SortedMap;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-interface {p0, p1, p2}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    :cond_2f
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 49
    .line 50
    if-ne v1, v2, :cond_4a

    .line 51
    .line 52
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 53
    .line 54
    const/16 v3, 0xf

    .line 55
    .line 56
    aget-object v2, v2, v3

    .line 57
    .line 58
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 59
    .line 60
    add-int/lit8 v1, v1, -0x1

    .line 61
    .line 62
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 63
    .line 64
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntriesMutable()Ljava/util/SortedMap;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 69
    .line 70
    iget-object v2, v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 71
    .line 72
    invoke-interface {v1, v3, v2}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    :cond_4a
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 76
    .line 77
    add-int/lit8 v2, v0, 0x1

    .line 78
    .line 79
    array-length v3, v1

    .line 80
    sub-int/2addr v3, v0

    .line 81
    add-int/lit8 v3, v3, -0x1

    .line 82
    .line 83
    invoke-static {v1, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 84
    .line 85
    .line 86
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 87
    .line 88
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 89
    .line 90
    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;Ljava/lang/Comparable;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    aput-object v2, v1, v0

    .line 94
    .line 95
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 96
    .line 97
    add-int/lit8 p1, p1, 0x1

    .line 98
    .line 99
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 100
    .line 101
    const/4 p0, 0x0

    .line 102
    return-object p0
.end method

.method public final bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 103
    check-cast p1, Ljava/lang/Comparable;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 2
    .line 3
    .line 4
    check-cast p1, Ljava/lang/Comparable;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->binarySearchInArray(Ljava/lang/Comparable;)I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-ltz v0, :cond_10

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->removeArrayEntryAt(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :cond_10
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1a

    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0

    .line 27
    :cond_1a
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 28
    .line 29
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public final removeArrayEntryAt(I)Ljava/lang/Object;
    .registers 8

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 5
    .line 6
    aget-object v1, v0, p1

    .line 7
    .line 8
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 9
    .line 10
    iget-object v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 11
    .line 12
    add-int/lit8 v2, p1, 0x1

    .line 13
    .line 14
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 15
    .line 16
    sub-int/2addr v3, p1

    .line 17
    add-int/lit8 v3, v3, -0x1

    .line 18
    .line 19
    invoke-static {v0, v2, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    .line 21
    .line 22
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 23
    .line 24
    add-int/lit8 p1, p1, -0x1

    .line 25
    .line 26
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 27
    .line 28
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    if-nez p1, :cond_53

    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntriesMutable()Ljava/util/SortedMap;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-interface {p1}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 49
    .line 50
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 51
    .line 52
    new-instance v3, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 53
    .line 54
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    check-cast v4, Ljava/util/Map$Entry;

    .line 59
    .line 60
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    check-cast v5, Ljava/lang/Comparable;

    .line 65
    .line 66
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    invoke-direct {v3, p0, v5, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;Ljava/lang/Comparable;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    aput-object v3, v0, v2

    .line 74
    .line 75
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 76
    .line 77
    add-int/lit8 v0, v0, 0x1

    .line 78
    .line 79
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 80
    .line 81
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 82
    .line 83
    .line 84
    :cond_53
    return-object v1
.end method

.method public final size()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/Map;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    add-int/2addr p0, v0

    .line 10
    return p0
.end method
