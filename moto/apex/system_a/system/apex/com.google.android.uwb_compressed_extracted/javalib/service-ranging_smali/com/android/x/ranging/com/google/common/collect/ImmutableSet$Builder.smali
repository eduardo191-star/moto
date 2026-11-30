.class public Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;
.source "ImmutableSet.java"


# instance fields
.field private hashCode:I

.field hashTable:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x4

    .line 469
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;-><init>(I)V

    return-void
.end method

.method private addDeduping(Ljava/lang/Object;)V
    .registers 7

    .line 524
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 526
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    .line 527
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/Hashing;->smear(I)I

    move-result v2

    :goto_12
    and-int/2addr v2, v0

    .line 529
    iget-object v3, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    aget-object v4, v3, v2

    if-nez v4, :cond_24

    .line 531
    aput-object p1, v3, v2

    .line 532
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashCode:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashCode:I

    .line 533
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;

    return-void

    .line 535
    :cond_24
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    return-void

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_12
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;
    .registers 2

    .line 460
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;
    .registers 4

    .line 491
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    if-eqz v0, :cond_16

    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->chooseTableSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    array-length v1, v1

    if-gt v0, v1, :cond_16

    .line 493
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->addDeduping(Ljava/lang/Object;)V

    return-object p0

    :cond_16
    const/4 v0, 0x0

    .line 496
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    .line 497
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;

    return-object p0
.end method

.method public varargs add([Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;
    .registers 5

    .line 513
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    if-eqz v0, :cond_11

    .line 514
    array-length v0, p1

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_10

    aget-object v2, p1, v1

    .line 515
    invoke-virtual {p0, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_10
    return-object p0

    .line 518
    :cond_11
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->add([Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;

    return-object p0
.end method

.method public addAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;
    .registers 3

    .line 552
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    if-eqz v0, :cond_1a

    .line 554
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 555
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto :goto_b

    :cond_19
    return-object p0

    .line 558
    :cond_1a
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->addAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;

    return-object p0
.end method

.method public build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 10

    .line 601
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    if-eqz v0, :cond_58

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4b

    .line 612
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    if-eqz v2, :cond_37

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->chooseTableSize(I)I

    move-result v0

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    array-length v2, v2

    if-ne v0, v2, :cond_37

    .line 615
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    array-length v2, v2

    # invokes: Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->shouldTrim(II)Z
    invoke-static {v0, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->access$000(II)Z

    move-result v0

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    if-eqz v0, :cond_27

    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    :cond_27
    move-object v4, v2

    .line 616
    new-instance v3, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableSet;

    iget v5, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashCode:I

    iget-object v6, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    array-length v0, v6

    add-int/lit8 v7, v0, -0x1

    iget v8, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-direct/range {v3 .. v8}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableSet;-><init>([Ljava/lang/Object;I[Ljava/lang/Object;II)V

    goto :goto_45

    .line 620
    :cond_37
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    # invokes: Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->construct(I[Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    invoke-static {v0, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->access$100(I[Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v3

    .line 623
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    iput v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    .line 625
    :goto_45
    iput-boolean v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->forceCopy:Z

    const/4 v0, 0x0

    .line 626
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    return-object v3

    .line 609
    :cond_4b
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0

    .line 603
    :cond_58
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method combine(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;
    .registers 4

    .line 584
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->hashTable:[Ljava/lang/Object;

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    .line 585
    :goto_5
    iget v1, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    if-ge v0, v1, :cond_16

    .line 587
    iget-object v1, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_16
    return-object p0

    .line 590
    :cond_17
    iget-object v0, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    iget p1, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-virtual {p0, v0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->addAll([Ljava/lang/Object;I)V

    return-object p0
.end method
