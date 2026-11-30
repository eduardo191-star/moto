.class public Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;
.super Ljava/lang/Object;
.source "ImmutableRangeSet.java"


# instance fields
.field private final ranges:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 762
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 763
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public add(Lcom/android/x/ranging/com/google/common/collect/Range;)Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;
    .registers 4

    .line 776
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/common/collect/Range;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "range must not be empty, but was %s"

    invoke-static {v0, v1, p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 777
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;
    .registers 3

    .line 800
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/ranging/com/google/common/collect/Range;

    .line 801
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->add(Lcom/android/x/ranging/com/google/common/collect/Range;)Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;

    goto :goto_4

    :cond_14
    return-object p0
.end method

.method public build()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;
    .registers 6

    .line 818
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    .line 819
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;-><init>(I)V

    .line 820
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Range;->rangeLexOrdering()Lcom/android/x/ranging/com/google/common/collect/Ordering;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 821
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/Iterators;->peekingIterator(Ljava/util/Iterator;)Lcom/android/x/ranging/com/google/common/collect/PeekingIterator;

    move-result-object p0

    .line 822
    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    .line 823
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/PeekingIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/ranging/com/google/common/collect/Range;

    .line 824
    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 825
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/PeekingIterator;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/ranging/com/google/common/collect/Range;

    .line 826
    invoke-virtual {v1, v2}, Lcom/android/x/ranging/com/google/common/collect/Range;->isConnected(Lcom/android/x/ranging/com/google/common/collect/Range;)Z

    move-result v3

    if-eqz v3, :cond_54

    .line 828
    invoke-virtual {v1, v2}, Lcom/android/x/ranging/com/google/common/collect/Range;->intersection(Lcom/android/x/ranging/com/google/common/collect/Range;)Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/x/ranging/com/google/common/collect/Range;->isEmpty()Z

    move-result v3

    const-string v4, "Overlapping ranges not permitted but found %s overlapping %s"

    .line 827
    invoke-static {v3, v4, v1, v2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 832
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/PeekingIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {v1, v2}, Lcom/android/x/ranging/com/google/common/collect/Range;->span(Lcom/android/x/ranging/com/google/common/collect/Range;)Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v1

    goto :goto_2a

    .line 837
    :cond_54
    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;

    goto :goto_1e

    .line 839
    :cond_58
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p0

    .line 840
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 841
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    move-result-object p0

    return-object p0

    .line 842
    :cond_67
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_83

    .line 843
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/Iterables;->getOnlyElement(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Range;->all()Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/Range;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 844
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->all()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    move-result-object p0

    return-object p0

    .line 846
    :cond_83
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V

    return-object v0
.end method

.method combine(Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;)Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;
    .registers 2

    .line 808
    iget-object p1, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->ranges:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;->addAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;

    return-object p0
.end method
