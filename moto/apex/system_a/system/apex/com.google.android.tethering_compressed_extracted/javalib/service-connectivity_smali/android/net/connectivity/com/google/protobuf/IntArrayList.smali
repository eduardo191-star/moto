.class final Landroid/net/connectivity/com/google/protobuf/IntArrayList;
.super Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;
.source "IntArrayList.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$IntList;
.implements Ljava/util/RandomAccess;
.implements Landroid/net/connectivity/com/google/protobuf/PrimitiveNonBoxingCollection;


# static fields
.field private static final EMPTY_ARRAY:[I

.field private static final EMPTY_LIST:Landroid/net/connectivity/com/google/protobuf/IntArrayList;


# instance fields
.field private array:[I

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x0

    .line 26
    new-array v1, v0, [I

    sput-object v1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->EMPTY_ARRAY:[I

    .line 28
    new-instance v2, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    invoke-direct {v2, v1, v0, v0}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;-><init>([IIZ)V

    sput-object v2, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->EMPTY_LIST:Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    return-void
.end method

.method private constructor <init>([IIZ)V
    .registers 4

    .line 52
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 53
    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    .line 54
    iput p2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    return-void
.end method

.method private addInt(II)V
    .registers 7

    .line 199
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    if-ltz p1, :cond_3f

    .line 200
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    if-gt p1, v0, :cond_3f

    .line 204
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    array-length v2, v1

    if-ge v0, v2, :cond_15

    add-int/lit8 v2, p1, 0x1

    sub-int/2addr v0, p1

    .line 206
    invoke-static {v1, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2e

    .line 208
    :cond_15
    array-length v0, v1

    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->growSize(I)I

    move-result v0

    .line 209
    new-array v0, v0, [I

    .line 212
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 215
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    add-int/lit8 v2, p1, 0x1

    iget v3, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    sub-int/2addr v3, p1

    invoke-static {v1, p1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 216
    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    .line 219
    :goto_2e
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aput p2, v0, p1

    .line 220
    iget p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    .line 221
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return-void

    .line 201
    :cond_3f
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static emptyList()Landroid/net/connectivity/com/google/protobuf/IntArrayList;
    .registers 1

    .line 31
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->EMPTY_LIST:Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    return-object v0
.end method

.method private ensureIndexInRange(I)V
    .registers 3

    if-ltz p1, :cond_7

    .line 301
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    if-ge p1, v0, :cond_7

    return-void

    .line 302
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static growSize(I)I
    .registers 2

    mul-int/lit8 p0, p0, 0x3

    .line 291
    div-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x1

    const/16 v0, 0xa

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;
    .registers 4

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Index:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Size:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(ILjava/lang/Integer;)V
    .registers 3

    .line 179
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->addInt(II)V

    return-void
.end method

.method public bridge synthetic add(ILjava/lang/Object;)V
    .registers 3

    .line 23
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->add(ILjava/lang/Integer;)V

    return-void
.end method

.method public add(Ljava/lang/Integer;)Z
    .registers 2

    .line 173
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->addInt(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .registers 2

    .line 23
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->add(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 7

    .line 226
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 228
    invoke-static {p1}, Landroid/net/connectivity/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    instance-of v0, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    if-nez v0, :cond_f

    .line 232
    invoke-super {p0, p1}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    .line 235
    :cond_f
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    .line 236
    iget v0, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    const/4 v1, 0x0

    if-nez v0, :cond_17

    return v1

    .line 240
    :cond_17
    iget v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    const v3, 0x7fffffff

    sub-int/2addr v3, v2

    if-lt v3, v0, :cond_3f

    add-int/2addr v2, v0

    .line 247
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    array-length v3, v0

    if-le v2, v3, :cond_2b

    .line 248
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    .line 251
    :cond_2b
    iget-object v0, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    iget-object v3, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    iget v4, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    iget p1, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    invoke-static {v0, v1, v3, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 252
    iput v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    .line 253
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return v0

    .line 243
    :cond_3f
    new-instance p0, Ljava/lang/OutOfMemoryError;

    invoke-direct {p0}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p0
.end method

.method public addInt(I)V
    .registers 6

    .line 185
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 186
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    array-length v2, v1

    if-ne v0, v2, :cond_1b

    .line 187
    array-length v0, v1

    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->growSize(I)I

    move-result v0

    .line 188
    new-array v0, v0, [I

    .line 190
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    iget v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 191
    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    .line 194
    :cond_1b
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    iget v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    aput p1, v0, v1

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 149
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method ensureCapacity(I)V
    .registers 4

    .line 272
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    array-length v1, v0

    if-gt p1, v1, :cond_6

    return-void

    .line 275
    :cond_6
    array-length v1, v0

    if-nez v1, :cond_14

    const/16 v0, 0xa

    .line 276
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    return-void

    .line 282
    :cond_14
    array-length v0, v0

    :goto_15
    if-ge v0, p1, :cond_1c

    .line 284
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->growSize(I)I

    move-result v0

    goto :goto_15

    .line 286
    :cond_1c
    iget-object p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 85
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    if-nez v1, :cond_d

    .line 86
    invoke-super {p0, p1}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 88
    :cond_d
    check-cast p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    .line 89
    iget v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    iget v2, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_17

    return v3

    .line 93
    :cond_17
    iget-object p1, p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    move v1, v3

    .line 94
    :goto_1a
    iget v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    if-ge v1, v2, :cond_2a

    .line 95
    iget-object v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget v2, v2, v1

    aget v4, p1, v1

    if-eq v2, v4, :cond_27

    return v3

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_2a
    return v0
.end method

.method public get(I)Ljava/lang/Integer;
    .registers 2

    .line 123
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->get(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getInt(I)I
    .registers 2

    .line 128
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->ensureIndexInRange(I)V

    .line 129
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget p0, p0, p1

    return p0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 106
    :goto_2
    iget v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    if-ge v1, v2, :cond_10

    mul-int/lit8 v0, v0, 0x1f

    .line 107
    iget-object v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 6

    .line 134
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 137
    :cond_6
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 138
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_1d

    .line 140
    iget-object v3, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget v3, v3, v2

    if-ne v3, p1, :cond_1a

    return v2

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1d
    return v1
.end method

.method public mutableCopyWithCapacity(I)Landroid/net/connectivity/com/google/protobuf/Internal$IntList;
    .registers 4

    .line 114
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    if-lt p1, v0, :cond_18

    if-nez p1, :cond_9

    .line 117
    sget-object p1, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->EMPTY_ARRAY:[I

    goto :goto_f

    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    .line 118
    :goto_f
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;

    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;-><init>([IIZ)V

    return-object v0

    .line 115
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public bridge synthetic mutableCopyWithCapacity(I)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->mutableCopyWithCapacity(I)Landroid/net/connectivity/com/google/protobuf/Internal$IntList;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Ljava/lang/Integer;
    .registers 6

    .line 259
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 260
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->ensureIndexInRange(I)V

    .line 261
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget v1, v0, p1

    .line 262
    iget v2, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    add-int/lit8 v3, v2, -0x1

    if-ge p1, v3, :cond_18

    add-int/lit8 v3, p1, 0x1

    sub-int/2addr v2, p1

    add-int/lit8 v2, v2, -0x1

    .line 263
    invoke-static {v0, v3, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 265
    :cond_18
    iget p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    .line 266
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 267
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->remove(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method protected removeRange(II)V
    .registers 5

    .line 69
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    if-lt p2, p1, :cond_1a

    .line 74
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    iget v1, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    sub-int/2addr v1, p2

    invoke-static {v0, p2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 75
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    sub-int/2addr p2, p1

    sub-int/2addr v0, p2

    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    .line 76
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return-void

    .line 71
    :cond_1a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "toIndex < fromIndex"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public set(ILjava/lang/Integer;)Ljava/lang/Integer;
    .registers 3

    .line 159
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->setInt(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 23
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->set(ILjava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public setInt(II)I
    .registers 4

    .line 164
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 165
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->ensureIndexInRange(I)V

    .line 166
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->array:[I

    aget v0, p0, p1

    .line 167
    aput p2, p0, p1

    return v0
.end method

.method public size()I
    .registers 1

    .line 154
    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/IntArrayList;->size:I

    return p0
.end method
