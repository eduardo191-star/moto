.class public Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;
.super Ljava/lang/Object;
.source "ArraySortedSet.java"

# interfaces
.implements Ljava/util/SortedSet;


# instance fields
.field private final arr:[Ljava/lang/Object;

.field private final comparator:Ljava/util/Comparator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    const-class v0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;

    return-void
.end method

.method private constructor <init>(Ljava/util/Comparator;[Ljava/lang/Object;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->comparator:Ljava/util/Comparator;

    .line 52
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    return-void
.end method

.method public static of(Ljava/util/Comparator;[Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;
    .registers 3

    .line 63
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;-><init>(Ljava/util/Comparator;[Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .registers 2

    .line 122
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 2

    .line 142
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public clear()V
    .registers 1

    .line 157
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public comparator()Ljava/util/Comparator;
    .registers 1

    .line 162
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->comparator:Ljava/util/Comparator;

    return-object p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 3

    .line 96
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->comparator:Ljava/util/Comparator;

    invoke-static {v0, p1, p0}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0

    if-ltz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .registers 3

    .line 132
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 133
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 212
    :cond_4
    instance-of v1, p1, Ljava/util/SortedSet;

    if-eqz v1, :cond_21

    .line 213
    check-cast p1, Ljava/util/SortedSet;

    .line 214
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v1, v1

    invoke-interface {p1}, Ljava/util/SortedSet;->size()I

    move-result v2

    if-eq v1, v2, :cond_14

    return v0

    .line 217
    :cond_14
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/IteratorUtils;->elementsEqual(Ljava/util/Iterator;Ljava/util/Iterator;)Z

    move-result p0

    return p0

    .line 219
    :cond_21
    instance-of v1, p1, Ljava/util/Set;

    if-eqz v1, :cond_36

    .line 220
    check-cast p1, Ljava/util/Set;

    .line 221
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v1, v1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-eq v1, v2, :cond_31

    return v0

    .line 224
    :cond_31
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    :cond_36
    return v0
.end method

.method public first()Ljava/lang/Object;
    .registers 2

    .line 183
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    if-eqz v0, :cond_9

    const/4 v0, 0x0

    .line 186
    aget-object p0, p0, v0

    return-object p0

    .line 184
    :cond_9
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public hashCode()I
    .registers 5

    .line 201
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v1, v0, :cond_11

    aget-object v3, p0, v1

    .line 202
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    return v2
.end method

.method public headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 2

    .line 172
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length p0, p0

    if-lez p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 102
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public last()Ljava/lang/Object;
    .registers 2

    .line 192
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    if-eqz v0, :cond_b

    .line 195
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    return-object p0

    .line 193
    :cond_b
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 2

    .line 127
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .registers 2

    .line 152
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .registers 2

    .line 147
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public size()I
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length p0, p0

    return p0
.end method

.method public subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 3

    .line 167
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .registers 2

    .line 177
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public toArray()[Ljava/lang/Object;
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    return-object p0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 4

    .line 113
    array-length v0, p1

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v1, p0

    if-gt v0, v1, :cond_c

    .line 114
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    .line 117
    :cond_c
    array-length p1, p0

    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
