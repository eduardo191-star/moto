.class public final Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;
.super Lcom/android/server/permission/jarjar/kotlin/collections/IntIterator;
.source "ProgressionIterators.kt"


# instance fields
.field private final finalElement:I

.field private hasNext:Z

.field private next:I

.field private final step:I


# direct methods
.method public constructor <init>(III)V
    .registers 7
    .param p1, "first"    # I
    .param p2, "last"    # I
    .param p3, "step"    # I

    .line 38
    invoke-direct {p0}, Lcom/android/server/permission/jarjar/kotlin/collections/IntIterator;-><init>()V

    iput p3, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->step:I

    .line 39
    iput p2, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->finalElement:I

    .line 40
    iget v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->step:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_11

    if-gt p1, p2, :cond_14

    :goto_f
    move v1, v2

    goto :goto_14

    :cond_11
    if-lt p1, p2, :cond_14

    goto :goto_f

    :cond_14
    :goto_14
    iput-boolean v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->hasNext:Z

    .line 41
    iget-boolean v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->hasNext:Z

    if-eqz v0, :cond_1c

    move v0, p1

    goto :goto_1e

    :cond_1c
    iget v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->finalElement:I

    :goto_1e
    iput v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->next:I

    .line 38
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->hasNext:Z

    return v0
.end method

.method public nextInt()I
    .registers 4

    .line 46
    iget v0, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->next:I

    .line 47
    .local v0, "value":I
    iget v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->finalElement:I

    if-ne v0, v1, :cond_14

    .line 48
    iget-boolean v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->hasNext:Z

    if-eqz v1, :cond_e

    .line 49
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->hasNext:Z

    goto :goto_1b

    .line 48
    :cond_e
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    .line 52
    :cond_14
    iget v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->next:I

    iget v2, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->step:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/android/server/permission/jarjar/kotlin/ranges/IntProgressionIterator;->next:I

    .line 54
    :goto_1b
    return v0
.end method
