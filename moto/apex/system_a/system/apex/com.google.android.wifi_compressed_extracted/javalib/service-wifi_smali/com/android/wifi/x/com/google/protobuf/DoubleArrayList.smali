.class final Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;
.super Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;
.source "DoubleArrayList.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;
.implements Ljava/util/RandomAccess;
.implements Lcom/android/wifi/x/com/google/protobuf/PrimitiveNonBoxingCollection;


# static fields
.field private static final EMPTY_ARRAY:[D

.field private static final EMPTY_LIST:Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;


# instance fields
.field private array:[D

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x0

    .line 26
    new-array v1, v0, [D

    sput-object v1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    .line 28
    new-instance v2, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    invoke-direct {v2, v1, v0, v0}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;-><init>([DIZ)V

    sput-object v2, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->EMPTY_LIST:Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    return-void
.end method

.method private constructor <init>([DIZ)V
    .registers 4

    .line 52
    invoke-direct {p0, p3}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 53
    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    .line 54
    iput p2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    return-void
.end method

.method private addDouble(ID)V
    .registers 8

    .line 200
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    if-ltz p1, :cond_3f

    .line 201
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    if-gt p1, v0, :cond_3f

    .line 205
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v2, v1

    if-ge v0, v2, :cond_15

    add-int/lit8 v2, p1, 0x1

    sub-int/2addr v0, p1

    .line 207
    invoke-static {v1, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2e

    .line 209
    :cond_15
    array-length v0, v1

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    .line 210
    new-array v0, v0, [D

    .line 213
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 216
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    add-int/lit8 v2, p1, 0x1

    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v3, p1

    invoke-static {v1, p1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 217
    iput-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    .line 220
    :goto_2e
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aput-wide p2, v0, p1

    .line 221
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    .line 222
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return-void

    .line 202
    :cond_3f
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static emptyList()Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;
    .registers 1

    .line 31
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->EMPTY_LIST:Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    return-object v0
.end method

.method private ensureIndexInRange(I)V
    .registers 3

    if-ltz p1, :cond_7

    .line 302
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    if-ge p1, v0, :cond_7

    return-void

    .line 303
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static growSize(I)I
    .registers 2

    mul-int/lit8 p0, p0, 0x3

    .line 292
    div-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x1

    const/16 v0, 0xa

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;
    .registers 4

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Index:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Size:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(ILjava/lang/Double;)V
    .registers 5

    .line 180
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->addDouble(ID)V

    return-void
.end method

.method public bridge synthetic add(ILjava/lang/Object;)V
    .registers 3

    .line 23
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->add(ILjava/lang/Double;)V

    return-void
.end method

.method public add(Ljava/lang/Double;)Z
    .registers 4

    .line 174
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .registers 2

    .line 23
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->add(Ljava/lang/Double;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 7

    .line 227
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 229
    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    if-nez v0, :cond_f

    .line 233
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    .line 236
    :cond_f
    check-cast p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    .line 237
    iget v0, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v1, 0x0

    if-nez v0, :cond_17

    return v1

    .line 241
    :cond_17
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    const v3, 0x7fffffff

    sub-int/2addr v3, v2

    if-lt v3, v0, :cond_3f

    add-int/2addr v2, v0

    .line 248
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v3, v0

    if-le v2, v3, :cond_2b

    .line 249
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    .line 252
    :cond_2b
    iget-object v0, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    iget-object v3, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    iget v4, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    iget p1, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    invoke-static {v0, v1, v3, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 253
    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    .line 254
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return v0

    .line 244
    :cond_3f
    new-instance p0, Ljava/lang/OutOfMemoryError;

    invoke-direct {p0}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p0
.end method

.method public addDouble(D)V
    .registers 7

    .line 186
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 187
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v2, v1

    if-ne v0, v2, :cond_1b

    .line 188
    array-length v0, v1

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    .line 189
    new-array v0, v0, [D

    .line 191
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 192
    iput-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    .line 195
    :cond_1b
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 150
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->indexOf(Ljava/lang/Object;)I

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

    .line 273
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v1, v0

    if-gt p1, v1, :cond_6

    return-void

    .line 276
    :cond_6
    array-length v1, v0

    if-nez v1, :cond_14

    const/16 v0, 0xa

    .line 277
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [D

    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    return-void

    .line 283
    :cond_14
    array-length v0, v0

    :goto_15
    if-ge v0, p1, :cond_1c

    .line 285
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    goto :goto_15

    .line 287
    :cond_1c
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 10

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 85
    :cond_4
    instance-of v1, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    if-nez v1, :cond_d

    .line 86
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 88
    :cond_d
    check-cast p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    .line 89
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    iget v2, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_17

    return v3

    .line 93
    :cond_17
    iget-object p1, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    move v1, v3

    .line 94
    :goto_1a
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    if-ge v1, v2, :cond_34

    .line 95
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v4, v2, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    aget-wide v6, p1, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-eqz v2, :cond_31

    return v3

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_34
    return v0
.end method

.method public get(I)Ljava/lang/Double;
    .registers 2

    .line 124
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->get(I)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public getDouble(I)D
    .registers 2

    .line 129
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 130
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide p0, p0, p1

    return-wide p0
.end method

.method public hashCode()I
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 106
    :goto_2
    iget v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    if-ge v1, v2, :cond_18

    .line 107
    iget-object v2, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v2, v2, v1

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    mul-int/lit8 v0, v0, 0x1f

    .line 108
    invoke-static {v2, v3}, Lcom/android/wifi/x/com/google/protobuf/Internal;->hashLong(J)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_18
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 8

    .line 135
    instance-of v0, p1, Ljava/lang/Double;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 138
    :cond_6
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 139
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_11
    if-ge v0, p1, :cond_1f

    .line 141
    iget-object v4, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v4, v4, v0

    cmpl-double v4, v4, v2

    if-nez v4, :cond_1c

    return v0

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_1f
    return v1
.end method

.method public mutableCopyWithCapacity(I)Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;
    .registers 4

    .line 115
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    if-lt p1, v0, :cond_18

    if-nez p1, :cond_9

    .line 118
    sget-object p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    goto :goto_f

    :cond_9
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object p1

    .line 119
    :goto_f
    new-instance v0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;-><init>([DIZ)V

    return-object v0

    .line 116
    :cond_18
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic mutableCopyWithCapacity(I)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->mutableCopyWithCapacity(I)Lcom/android/wifi/x/com/google/protobuf/Internal$DoubleList;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Ljava/lang/Double;
    .registers 7

    .line 260
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 261
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 262
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v1, v0, p1

    .line 263
    iget v3, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v4, v3, -0x1

    if-ge p1, v4, :cond_18

    add-int/lit8 v4, p1, 0x1

    sub-int/2addr v3, p1

    add-int/lit8 v3, v3, -0x1

    .line 264
    invoke-static {v0, v4, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 266
    :cond_18
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    .line 267
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 268
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .registers 2

    .line 23
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->remove(I)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method protected removeRange(II)V
    .registers 5

    .line 69
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    if-lt p2, p1, :cond_1a

    .line 74
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v1, p2

    invoke-static {v0, p2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 75
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr p2, p1

    sub-int/2addr v0, p2

    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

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

.method public set(ILjava/lang/Double;)Ljava/lang/Double;
    .registers 5

    .line 160
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->setDouble(ID)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 23
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->set(ILjava/lang/Double;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public setDouble(ID)D
    .registers 6

    .line 165
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 166
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 167
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v0, p0, p1

    .line 168
    aput-wide p2, p0, p1

    return-wide v0
.end method

.method public size()I
    .registers 1

    .line 155
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->size:I

    return p0
.end method
