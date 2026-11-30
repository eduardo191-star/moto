.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
.source "ImmutableSortedSet.java"

# interfaces
.implements Ljava/util/NavigableSet;
.implements Lcom/android/server/deviceconfig/internal/common/collect/SortedIterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;,
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$SerializedForm;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet<",
        "TE;>;",
        "Ljava/util/NavigableSet<",
        "TE;>;",
        "Lcom/android/server/deviceconfig/internal/common/collect/SortedIterable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0xdecafL


# instance fields
.field final transient comparator:Ljava/util/Comparator;

.field transient descendingSet:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;


# direct methods
.method constructor <init>(Ljava/util/Comparator;)V
    .registers 2

    .line 557
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;-><init>()V

    .line 558
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    return-void
.end method

.method static varargs construct(Ljava/util/Comparator;I[Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 7

    if-nez p1, :cond_7

    .line 367
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    return-object p0

    .line 369
    :cond_7
    invoke-static {p2, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ObjectArrays;->checkElementsNotNull([Ljava/lang/Object;I)[Ljava/lang/Object;

    const/4 v0, 0x0

    .line 370
    invoke-static {p2, v0, p1, p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    const/4 v0, 0x1

    move v1, v0

    :goto_10
    if-ge v0, p1, :cond_26

    .line 373
    aget-object v2, p2, v0

    add-int/lit8 v3, v1, -0x1

    .line 374
    aget-object v3, p2, v3

    .line 375
    invoke-interface {p0, v2, v3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-eqz v3, :cond_23

    add-int/lit8 v3, v1, 0x1

    .line 376
    aput-object v2, p2, v1

    move v1, v3

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_26
    const/4 v0, 0x0

    .line 379
    invoke-static {p2, v1, p1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 380
    array-length p1, p2

    div-int/lit8 p1, p1, 0x2

    if-ge v1, p1, :cond_33

    .line 383
    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    .line 385
    :cond_33
    new-instance p1, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 386
    invoke-static {p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->asImmutableList([Ljava/lang/Object;I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    return-object p1
.end method

.method static emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;
    .registers 3

    .line 83
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 85
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->NATURAL_EMPTY_SET:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    return-object p0

    .line 89
    :cond_d
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 787
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static unsafeCompare(Ljava/util/Comparator;Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 552
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public comparator()Ljava/util/Comparator;
    .registers 1

    .line 568
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    return-object p0
.end method

.method abstract createDescendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.end method

.method public descendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 2

    .line 739
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    if-nez v0, :cond_c

    .line 741
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->createDescendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    .line 742
    iput-object p0, v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    :cond_c
    return-object v0
.end method

.method public bridge synthetic descendingSet()Ljava/util/NavigableSet;
    .registers 1

    .line 61
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public abstract first()Ljava/lang/Object;
.end method

.method public headSet(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    const/4 v0, 0x0

    .line 586
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->headSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public headSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    .line 592
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->headSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic headSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 3

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->headSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->headSet(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method abstract headSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.end method

.method public abstract last()Ljava/lang/Object;
.end method

.method public final pollFirst()Ljava/lang/Object;
    .registers 1

    .line 709
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final pollLast()Ljava/lang/Object;
    .registers 1

    .line 726
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public subSet(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 609
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 6

    .line 617
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 618
    invoke-static {p3}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 619
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-interface {v0, p1, p3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkArgument(Z)V

    .line 620
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->subSetImpl(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 5

    .line 61
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 3

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->subSet(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method abstract subSetImpl(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.end method

.method public tailSet(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    const/4 v0, 0x1

    .line 635
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->tailSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public tailSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 3

    .line 641
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->tailSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic tailSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .registers 3

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->tailSet(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->tailSet(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method abstract tailSetImpl(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.end method

.method unsafeCompare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 543
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->unsafeCompare(Ljava/util/Comparator;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 3

    .line 793
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$SerializedForm;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator:Ljava/util/Comparator;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$SerializedForm;-><init>(Ljava/util/Comparator;[Ljava/lang/Object;)V

    return-object v0
.end method
