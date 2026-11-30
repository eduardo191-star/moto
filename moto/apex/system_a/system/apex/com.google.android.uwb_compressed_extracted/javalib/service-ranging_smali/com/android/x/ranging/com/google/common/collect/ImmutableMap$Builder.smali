.class public Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
.super Ljava/lang/Object;
.source "ImmutableMap.java"


# instance fields
.field alternatingKeysAndValues:[Ljava/lang/Object;

.field duplicateKey:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder$DuplicateKey;

.field entriesUsed:Z

.field size:I

.field valueComparator:Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x4

    .line 451
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;-><init>(I)V

    return-void
.end method

.method constructor <init>(I)V
    .registers 2

    .line 455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-int/lit8 p1, p1, 0x2

    .line 456
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    const/4 p1, 0x0

    .line 457
    iput p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    .line 458
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    return-void
.end method

.method private build(Z)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 7

    if-eqz p1, :cond_c

    .line 562
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->duplicateKey:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder$DuplicateKey;

    if-nez v0, :cond_7

    goto :goto_c

    .line 563
    :cond_7
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder$DuplicateKey;->exception()Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    .line 575
    :cond_c
    :goto_c
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    .line 576
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->valueComparator:Ljava/util/Comparator;

    const/4 v2, 0x1

    if-nez v1, :cond_16

    .line 577
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    goto :goto_3b

    .line 579
    :cond_16
    iget-boolean v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    if-eqz v1, :cond_24

    .line 580
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    mul-int/lit8 v3, v0, 0x2

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    .line 582
    :cond_24
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    if-nez p1, :cond_36

    .line 586
    iget v3, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    invoke-direct {p0, v1, v3}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->lastEntryForEachKey([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    .line 587
    array-length v3, v1

    iget-object v4, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    array-length v4, v4

    if-ge v3, v4, :cond_36

    .line 588
    array-length v0, v1

    ushr-int/2addr v0, v2

    .line 591
    :cond_36
    iget-object v3, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->valueComparator:Ljava/util/Comparator;

    invoke-static {v1, v0, v3}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->sortEntries([Ljava/lang/Object;ILjava/util/Comparator;)V

    .line 593
    :goto_3b
    iput-boolean v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    .line 595
    invoke-static {v0, v1, p0}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;->create(I[Ljava/lang/Object;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;)Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;

    move-result-object v0

    if-eqz p1, :cond_4d

    .line 596
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->duplicateKey:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder$DuplicateKey;

    if-nez p0, :cond_48

    goto :goto_4d

    .line 597
    :cond_48
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder$DuplicateKey;->exception()Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_4d
    :goto_4d
    return-object v0
.end method

.method private ensureCapacity(I)V
    .registers 4

    mul-int/lit8 p1, p1, 0x2

    .line 462
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    array-length v1, v0

    if-le p1, v1, :cond_15

    .line 463
    array-length v1, v0

    .line 466
    invoke-static {v1, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;->expandedCapacity(II)I

    move-result p1

    .line 464
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    const/4 p1, 0x0

    .line 468
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->entriesUsed:Z

    :cond_15
    return-void
.end method

.method private lastEntryForEachKey([Ljava/lang/Object;I)[Ljava/lang/Object;
    .registers 9

    .line 672
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 673
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    add-int/lit8 v1, p2, -0x1

    :goto_c
    if-ltz v1, :cond_21

    mul-int/lit8 v2, v1, 0x2

    .line 675
    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 677
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_1e
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 680
    :cond_21
    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    return-object p1

    .line 683
    :cond_28
    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result p0

    sub-int p0, p2, p0

    mul-int/lit8 p0, p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    :goto_34
    mul-int/lit8 v3, p2, 0x2

    if-ge v1, v3, :cond_5a

    ushr-int/lit8 v3, v1, 0x1

    .line 685
    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_43

    add-int/lit8 v1, v1, 0x2

    goto :goto_34

    :cond_43
    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v4, v1, 0x1

    .line 688
    aget-object v5, p1, v1

    .line 689
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    aput-object v5, p0, v2

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v1, v1, 0x2

    .line 690
    aget-object v4, p1, v4

    .line 691
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    aput-object v4, p0, v3

    goto :goto_34

    :cond_5a
    return-object p0
.end method

.method static sortEntries([Ljava/lang/Object;ILjava/util/Comparator;)V
    .registers 9

    .line 654
    new-array v0, p1, [Ljava/util/Map$Entry;

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    if-ge v2, p1, :cond_1e

    mul-int/lit8 v3, v2, 0x2

    .line 657
    aget-object v4, p0, v3

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    .line 659
    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    new-instance v5, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {v5, v4, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 663
    :cond_1e
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/collect/Ordering;->from(Ljava/util/Comparator;)Lcom/android/x/ranging/com/google/common/collect/Ordering;

    move-result-object p2

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Maps;->valueFunction()Lcom/android/x/ranging/com/google/common/base/Function;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/android/x/ranging/com/google/common/collect/Ordering;->onResultOf(Lcom/android/x/ranging/com/google/common/base/Function;)Lcom/android/x/ranging/com/google/common/collect/Ordering;

    move-result-object p2

    .line 662
    invoke-static {v0, v1, p1, p2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    :goto_2d
    if-ge v1, p1, :cond_46

    mul-int/lit8 p2, v1, 0x2

    .line 665
    aget-object v2, v0, v1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p0, p2

    add-int/lit8 p2, p2, 0x1

    .line 666
    aget-object v2, v0, v1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p0, p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_46
    return-void
.end method


# virtual methods
.method public buildOrThrow()Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 2

    const/4 v0, 0x1

    .line 627
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->build(Z)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 6

    .line 479
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->ensureCapacity(I)V

    .line 480
    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 481
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->alternatingKeysAndValues:[Ljava/lang/Object;

    iget v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    mul-int/lit8 v2, v1, 0x2

    aput-object p1, v0, v2

    mul-int/lit8 p1, v1, 0x2

    add-int/lit8 p1, p1, 0x1

    .line 482
    aput-object p2, v0, p1

    add-int/lit8 v1, v1, 0x1

    .line 483
    iput v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    return-object p0
.end method

.method public put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 3

    .line 496
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;
    .registers 4

    .line 521
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_11

    .line 522
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->size:I

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->ensureCapacity(I)V

    .line 524
    :cond_11
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 525
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;->put(Ljava/util/Map$Entry;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$Builder;

    goto :goto_15

    :cond_25
    return-object p0
.end method
