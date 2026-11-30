.class final Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.source "RegularImmutableSortedSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet<",
        "TE;>;"
    }
.end annotation


# static fields
.field static final NATURAL_EMPTY_SET:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;


# instance fields
.field final transient elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 45
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 46
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v1

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->NATURAL_EMPTY_SET:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    return-void
.end method

.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V
    .registers 3

    .line 51
    invoke-direct {p0, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;-><init>(Ljava/util/Comparator;)V

    .line 52
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-void
.end method

.method private unsafeBinarySearch(Ljava/lang/Object;)I
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->unsafeComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {v0, p1, p0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 313
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-object p0
.end method

.method public ceiling(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x1

    .line 233
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->tailIndex(Ljava/lang/Object;Z)I

    move-result p1

    .line 234
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result v0

    if-ne p1, v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    :cond_d
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    .line 91
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->unsafeBinarySearch(Ljava/lang/Object;)I

    move-result p0
    :try_end_7
    .catch Ljava/lang/ClassCastException; {:try_start_3 .. :try_end_7} :catch_b

    if-ltz p0, :cond_b

    const/4 p0, 0x1

    return p0

    :catch_b
    :cond_b
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .registers 8

    .line 106
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterables;->hasSameComparator(Ljava/util/Comparator;Ljava/lang/Iterable;)Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_12

    goto :goto_4d

    .line 114
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object v0

    .line 116
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 119
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_22

    return v3

    .line 123
    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 124
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 127
    :cond_2a
    :goto_2a
    :try_start_2a
    invoke-virtual {p0, v4, v2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->unsafeCompare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    if-gez v5, :cond_3c

    .line 130
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_37

    return v3

    .line 133
    :cond_37
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    goto :goto_2a

    :cond_3c
    if-nez v5, :cond_4a

    .line 135
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_45

    return v1

    .line 138
    :cond_45
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2
    :try_end_49
    .catch Ljava/lang/NullPointerException; {:try_start_2a .. :try_end_49} :catch_4c
    .catch Ljava/lang/ClassCastException; {:try_start_2a .. :try_end_49} :catch_4c

    goto :goto_2a

    :cond_4a
    if-lez v5, :cond_2a

    :catch_4c
    return v3

    .line 107
    :cond_4d
    :goto_4d
    invoke-super {p0, p1}, Ljava/util/AbstractCollection;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method copyIntoArray([Ljava/lang/Object;I)I
    .registers 3

    .line 160
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->copyIntoArray([Ljava/lang/Object;I)I

    move-result p0

    return p0
.end method

.method createDescendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-static {v0}, Ljava/util/Collections;->reverseOrder(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v0

    .line 319
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 320
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    return-object p0

    .line 321
    :cond_11
    new-instance v1, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->reverse()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    return-object v1
.end method

.method public descendingIterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->reverse()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic descendingIterator()Ljava/util/Iterator;
    .registers 1

    .line 41
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->descendingIterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 168
    :cond_4
    instance-of v1, p1, Ljava/util/Set;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 172
    :cond_a
    check-cast p1, Ljava/util/Set;

    .line 173
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v3

    if-eq v1, v3, :cond_17

    return v2

    .line 175
    :cond_17
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    return v0

    .line 179
    :cond_1e
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-static {v1, p1}, Lcom/android/server/deviceconfig/internal/common/collect/SortedIterables;->hasSameComparator(Ljava/util/Comparator;Ljava/lang/Iterable;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 180
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 182
    :try_start_2a
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object v1

    .line 183
    :cond_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    .line 184
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 185
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_44

    .line 186
    invoke-virtual {p0, v3, v4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->unsafeCompare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3
    :try_end_42
    .catch Ljava/lang/ClassCastException; {:try_start_2a .. :try_end_42} :catch_46
    .catch Ljava/util/NoSuchElementException; {:try_start_2a .. :try_end_42} :catch_46

    if-eqz v3, :cond_2e

    :cond_44
    return v2

    :cond_45
    return v0

    :catch_46
    return v2

    .line 197
    :cond_47
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public first()Ljava/lang/Object;
    .registers 2

    .line 202
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 205
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 203
    :cond_e
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public floor(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x1

    .line 226
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->headIndex(Ljava/lang/Object;Z)I

    move-result p1

    sub-int/2addr p1, v0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 227
    :cond_b
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method getSubSet(II)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;
    .registers 5

    if-nez p1, :cond_9

    .line 287
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result v0

    if-ne p2, v0, :cond_9

    return-object p0

    :cond_9
    if-ge p1, p2, :cond_19

    .line 290
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    .line 291
    invoke-virtual {v1, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-direct {v0, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    return-object v0

    .line 293
    :cond_19
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method headIndex(Ljava/lang/Object;Z)I
    .registers 4

    .line 250
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {v0, p1, p0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0

    if-ltz p0, :cond_15

    if-eqz p2, :cond_14

    add-int/lit8 p0, p0, 0x1

    :cond_14
    return p0

    :cond_15
    not-int p0, p0

    return p0
.end method

.method headSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 4

    const/4 v0, 0x0

    .line 246
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->headIndex(Ljava/lang/Object;Z)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->getSubSet(II)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public higher(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 240
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->tailIndex(Ljava/lang/Object;Z)I

    move-result p1

    .line 241
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result v0

    if-ne p1, v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    :cond_d
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method indexOf(Ljava/lang/Object;)I
    .registers 4

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 304
    :cond_4
    :try_start_4
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->unsafeComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {v1, p1, p0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0
    :try_end_e
    .catch Ljava/lang/ClassCastException; {:try_start_4 .. :try_end_e} :catch_11

    if-ltz p0, :cond_11

    return p0

    :catch_11
    :cond_11
    return v0
.end method

.method internalArray()[Ljava/lang/Object;
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method internalArrayEnd()I
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArrayEnd()I

    move-result p0

    return p0
.end method

.method internalArrayStart()I
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArrayStart()I

    move-result p0

    return p0
.end method

.method public iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
    .registers 1

    .line 74
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 41
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public last()Ljava/lang/Object;
    .registers 2

    .line 210
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 213
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 211
    :cond_13
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public lower(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 219
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->headIndex(Ljava/lang/Object;Z)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 220
    :cond_c
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result p0

    return p0
.end method

.method subSetImpl(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 5

    .line 261
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->tailSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->headSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method tailIndex(Ljava/lang/Object;Z)I
    .registers 4

    .line 270
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->elements:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {v0, p1, p0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0

    if-ltz p0, :cond_16

    if-eqz p2, :cond_13

    return p0

    :cond_13
    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_16
    not-int p0, p0

    return p0
.end method

.method tailSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    .line 266
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->tailIndex(Ljava/lang/Object;Z)I

    move-result p1

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->getSubSet(II)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method unsafeComparator()Ljava/util/Comparator;
    .registers 1

    .line 283
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 330
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
