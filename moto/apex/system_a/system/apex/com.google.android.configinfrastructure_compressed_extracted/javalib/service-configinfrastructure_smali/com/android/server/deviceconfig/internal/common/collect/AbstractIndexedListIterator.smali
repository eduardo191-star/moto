.class abstract Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;
.super Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;
.source "AbstractIndexedListIterator.java"


# instance fields
.field private position:I

.field private final size:I


# direct methods
.method protected constructor <init>(II)V
    .registers 3

    .line 65
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableListIterator;-><init>()V

    .line 66
    invoke-static {p2, p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkPositionIndex(II)I

    .line 67
    iput p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->size:I

    .line 68
    iput p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    return-void
.end method


# virtual methods
.method protected abstract get(I)Ljava/lang/Object;
.end method

.method public final hasNext()Z
    .registers 2

    .line 73
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->size:I

    if-ge v0, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public final hasPrevious()Z
    .registers 1

    .line 92
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    if-lez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3

    .line 79
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 82
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 80
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final nextIndex()I
    .registers 1

    .line 87
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    return p0
.end method

.method public final previous()Ljava/lang/Object;
    .registers 2

    .line 98
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 101
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 99
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final previousIndex()I
    .registers 1

    .line 106
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIndexedListIterator;->position:I

    add-int/lit8 p0, p0, -0x1

    return p0
.end method
