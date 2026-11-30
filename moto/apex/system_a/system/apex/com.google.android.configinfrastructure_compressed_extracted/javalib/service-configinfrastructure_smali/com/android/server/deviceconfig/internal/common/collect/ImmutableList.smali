.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;
.source "ImmutableList.java"

# interfaces
.implements Ljava/util/List;
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$Itr;,
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;,
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$ReverseImmutableList;,
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SerializedForm;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection<",
        "TE;>;",
        "Ljava/util/List<",
        "TE;>;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# static fields
.field private static final EMPTY_ITR:Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

.field private static final serialVersionUID:J = -0x35014542L


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 395
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$Itr;

    sget-object v1, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableList;->EMPTY:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$Itr;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->EMPTY_ITR:Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 367
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;-><init>()V

    return-void
.end method

.method static asImmutableList([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 2

    .line 356
    array-length v0, p0

    invoke-static {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->asImmutableList([Ljava/lang/Object;I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method static asImmutableList([Ljava/lang/Object;I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 3

    if-nez p1, :cond_7

    .line 362
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0

    .line 364
    :cond_7
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableList;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableList;-><init>([Ljava/lang/Object;I)V

    return-object v0
.end method

.method private static varargs construct([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 347
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ObjectArrays;->checkElementsNotNull([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->asImmutableList([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public static copyOf([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 2

    .line 292
    array-length v0, p0

    if-nez v0, :cond_8

    .line 293
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0

    .line 294
    :cond_8
    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->construct([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public static of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 88
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableList;->EMPTY:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-object v0
.end method

.method public static of(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 99
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->construct([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 716
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .registers 3

    .line 557
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 3

    .line 530
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 424
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method copyIntoArray([Ljava/lang/Object;I)I
    .registers 7

    .line 590
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_12

    add-int v2, p2, v1

    .line 592
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p1, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_12
    add-int/2addr p2, v0

    return p2
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 679
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Lists;->equalsImpl(Ljava/util/List;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 685
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_18

    mul-int/lit8 v1, v1, 0x1f

    .line 687
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v1, v3

    not-int v1, v1

    not-int v1, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_18
    return v1
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, -0x1

    return p0

    .line 414
    :cond_4
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Lists;->indexOfImpl(Ljava/util/List;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
    .registers 1

    .line 373
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->listIterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 60
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, -0x1

    return p0

    .line 419
    :cond_4
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Lists;->lastIndexOfImpl(Ljava/util/List;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public listIterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;
    .registers 2

    const/4 v0, 0x0

    .line 378
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->listIterator(I)Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;
    .registers 3

    .line 384
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkPositionIndex(II)I

    .line 385
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 386
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->EMPTY_ITR:Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    return-object p0

    .line 388
    :cond_10
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$Itr;

    invoke-direct {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$Itr;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;I)V

    return-object v0
.end method

.method public bridge synthetic listIterator()Ljava/util/ListIterator;
    .registers 1

    .line 60
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->listIterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic listIterator(I)Ljava/util/ListIterator;
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->listIterator(I)Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;

    move-result-object p0

    return-object p0
.end method

.method public final remove(I)Ljava/lang/Object;
    .registers 2

    .line 571
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public reverse()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 3

    .line 605
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_8

    return-object p0

    :cond_8
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$ReverseImmutableList;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$ReverseImmutableList;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V

    return-object v0
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 544
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 5

    .line 442
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkPositionIndexes(III)V

    sub-int v0, p2, p1

    .line 444
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    if-ne v0, v1, :cond_10

    return-object p0

    :cond_10
    if-nez v0, :cond_17

    .line 447
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0

    .line 449
    :cond_17
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->subListUnchecked(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    .line 60
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method subListUnchecked(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 4

    .line 458
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;

    sub-int/2addr p2, p1

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;II)V

    return-object v0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 2

    .line 723
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SerializedForm;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SerializedForm;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method
