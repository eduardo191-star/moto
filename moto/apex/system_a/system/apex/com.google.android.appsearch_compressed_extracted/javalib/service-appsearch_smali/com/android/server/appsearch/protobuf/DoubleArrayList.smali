.class public final Lcom/android/server/appsearch/protobuf/DoubleArrayList;
.super Lcom/android/server/appsearch/protobuf/AbstractProtobufList;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$DoubleList;
.implements Ljava/util/RandomAccess;
.implements Lcom/android/server/appsearch/protobuf/PrimitiveNonBoxingCollection;


# static fields
.field public static final EMPTY_ARRAY:[D

.field public static final EMPTY_LIST:Lcom/android/server/appsearch/protobuf/DoubleArrayList;


# instance fields
.field public array:[D

.field public size:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [D

    .line 3
    .line 4
    sput-object v1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    .line 5
    .line 6
    new-instance v2, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 7
    .line 8
    invoke-direct {v2, v1, v0, v0}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;-><init>([DIZ)V

    .line 9
    .line 10
    .line 11
    sput-object v2, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>([DIZ)V
    .registers 4

    .line 1
    invoke-direct {p0, p3}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .registers 9

    .line 1
    check-cast p2, Ljava/lang/Double;

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 8
    .line 9
    .line 10
    if-ltz p1, :cond_48

    .line 11
    .line 12
    iget p2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 13
    .line 14
    if-gt p1, p2, :cond_48

    .line 15
    .line 16
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 17
    .line 18
    array-length v3, v2

    .line 19
    const/4 v4, 0x1

    .line 20
    if-ge p2, v3, :cond_1c

    .line 21
    .line 22
    add-int/lit8 v3, p1, 0x1

    .line 23
    .line 24
    sub-int/2addr p2, p1

    .line 25
    invoke-static {v2, p1, v2, v3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    .line 27
    .line 28
    goto :goto_39

    .line 29
    :cond_1c
    array-length p2, v2

    .line 30
    const/4 v2, 0x2

    .line 31
    const/16 v3, 0xa

    .line 32
    .line 33
    const/4 v5, 0x3

    .line 34
    invoke-static {p2, v5, v2, v4, v3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    .line 35
    .line 36
    .line 37
    move-result p2

    .line 38
    new-array p2, p2, [D

    .line 39
    .line 40
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 41
    .line 42
    const/4 v3, 0x0

    .line 43
    invoke-static {v2, v3, p2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    .line 45
    .line 46
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 47
    .line 48
    add-int/lit8 v3, p1, 0x1

    .line 49
    .line 50
    iget v5, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 51
    .line 52
    sub-int/2addr v5, p1

    .line 53
    invoke-static {v2, p1, p2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 57
    .line 58
    :goto_39
    iget-object p2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 59
    .line 60
    aput-wide v0, p2, p1

    .line 61
    .line 62
    iget p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 63
    .line 64
    add-int/2addr p1, v4

    .line 65
    iput p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 66
    .line 67
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 68
    .line 69
    add-int/2addr p1, v4

    .line 70
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 71
    .line 72
    return-void

    .line 73
    :cond_48
    iget p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 74
    .line 75
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList$$ExternalSyntheticBUOutline0;->m(II)V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 4

    .line 79
    check-cast p1, Ljava/lang/Double;

    .line 80
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->addDouble(D)V

    const/4 p0, 0x1

    return p0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 7

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 5
    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    instance-of v0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 10
    .line 11
    if-nez v0, :cond_11

    .line 12
    .line 13
    invoke-super {p0, p1}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->addAll(Ljava/util/Collection;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    :cond_11
    check-cast p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    if-nez v0, :cond_19

    .line 24
    .line 25
    return v1

    .line 26
    :cond_19
    iget v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 27
    .line 28
    const v3, 0x7fffffff

    .line 29
    .line 30
    .line 31
    sub-int/2addr v3, v2

    .line 32
    if-lt v3, v0, :cond_41

    .line 33
    .line 34
    add-int/2addr v2, v0

    .line 35
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 36
    .line 37
    array-length v3, v0

    .line 38
    if-le v2, v3, :cond_2d

    .line 39
    .line 40
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([DI)[D

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iput-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 45
    .line 46
    :cond_2d
    iget-object v0, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 47
    .line 48
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 49
    .line 50
    iget v4, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 51
    .line 52
    iget p1, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 53
    .line 54
    invoke-static {v0, v1, v3, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    .line 56
    .line 57
    iput v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 58
    .line 59
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 60
    .line 61
    const/4 v0, 0x1

    .line 62
    add-int/2addr p1, v0

    .line 63
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 64
    .line 65
    return v0

    .line 66
    :cond_41
    new-instance p0, Ljava/lang/OutOfMemoryError;

    .line 67
    .line 68
    invoke-direct {p0}, Ljava/lang/OutOfMemoryError;-><init>()V

    .line 69
    .line 70
    .line 71
    throw p0
.end method

.method public final addDouble(D)V
    .registers 8

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 7
    .line 8
    array-length v2, v1

    .line 9
    if-ne v0, v2, :cond_20

    .line 10
    .line 11
    array-length v0, v1

    .line 12
    const/4 v1, 0x2

    .line 13
    const/16 v2, 0xa

    .line 14
    .line 15
    const/4 v3, 0x3

    .line 16
    const/4 v4, 0x1

    .line 17
    invoke-static {v0, v3, v1, v4, v2}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    new-array v0, v0, [D

    .line 22
    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 24
    .line 25
    iget v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 32
    .line 33
    :cond_20
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 34
    .line 35
    iget v1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 36
    .line 37
    add-int/lit8 v2, v1, 0x1

    .line 38
    .line 39
    iput v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 40
    .line 41
    aput-wide p1, v0, v1

    .line 42
    .line 43
    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->indexOf(Ljava/lang/Object;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 p1, -0x1

    .line 6
    if-eq p0, p1, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public final ensureIndexInRange$1(I)V
    .registers 3

    .line 1
    if-ltz p1, :cond_7

    .line 2
    .line 3
    iget v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 4
    .line 5
    if-ge p1, v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    iget p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 9
    .line 10
    invoke-static {p1, p0}, Lcom/android/server/appsearch/protobuf/IntArrayList$$ExternalSyntheticBUOutline0;->m(II)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 10

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 6
    .line 7
    if-nez v1, :cond_d

    .line 8
    .line 9
    invoke-super {p0, p1}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0

    .line 14
    :cond_d
    check-cast p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 15
    .line 16
    iget v1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 17
    .line 18
    iget v2, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    if-eq v1, v2, :cond_17

    .line 22
    .line 23
    return v3

    .line 24
    :cond_17
    iget-object p1, p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 25
    .line 26
    move v1, v3

    .line 27
    :goto_1a
    iget v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 28
    .line 29
    if-ge v1, v2, :cond_34

    .line 30
    .line 31
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 32
    .line 33
    aget-wide v4, v2, v1

    .line 34
    .line 35
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 36
    .line 37
    .line 38
    move-result-wide v4

    .line 39
    aget-wide v6, p1, v1

    .line 40
    .line 41
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 42
    .line 43
    .line 44
    move-result-wide v6

    .line 45
    cmp-long v2, v4, v6

    .line 46
    .line 47
    if-eqz v2, :cond_31

    .line 48
    .line 49
    return v3

    .line 50
    :cond_31
    add-int/lit8 v1, v1, 0x1

    .line 51
    .line 52
    goto :goto_1a

    .line 53
    :cond_34
    return v0
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->getDouble(I)D

    .line 2
    .line 3
    .line 4
    move-result-wide p0

    .line 5
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final getDouble(I)D
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 5
    .line 6
    aget-wide p0, p0, p1

    .line 7
    .line 8
    return-wide p0
.end method

.method public final hashCode()I
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_2
    iget v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 4
    .line 5
    if-ge v1, v2, :cond_18

    .line 6
    .line 7
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 8
    .line 9
    aget-wide v2, v2, v1

    .line 10
    .line 11
    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    mul-int/lit8 v0, v0, 0x1f

    .line 16
    .line 17
    invoke-static {v2, v3}, Lcom/android/server/appsearch/protobuf/Internal;->hashLong(J)I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    add-int/2addr v0, v2

    .line 22
    add-int/lit8 v1, v1, 0x1

    .line 23
    .line 24
    goto :goto_2

    .line 25
    :cond_18
    return v0
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .registers 8

    .line 1
    instance-of v0, p1, Ljava/lang/Double;

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-nez v0, :cond_6

    .line 5
    .line 6
    return v1

    .line 7
    :cond_6
    check-cast p1, Ljava/lang/Double;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    iget p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    :goto_f
    if-ge v0, p1, :cond_1d

    .line 17
    .line 18
    iget-object v4, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 19
    .line 20
    aget-wide v4, v4, v0

    .line 21
    .line 22
    cmpl-double v4, v4, v2

    .line 23
    .line 24
    if-nez v4, :cond_1a

    .line 25
    .line 26
    return v0

    .line 27
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    .line 28
    .line 29
    goto :goto_f

    .line 30
    :cond_1d
    return v1
.end method

.method public final mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/DoubleArrayList;
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 2
    .line 3
    if-lt p1, v0, :cond_18

    .line 4
    .line 5
    if-nez p1, :cond_9

    .line 6
    .line 7
    sget-object p1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    .line 8
    .line 9
    goto :goto_f

    .line 10
    :cond_9
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 11
    .line 12
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([DI)[D

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :goto_f
    new-instance v0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 17
    .line 18
    iget p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-direct {v0, p1, p0, v1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;-><init>([DIZ)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 26
    .line 27
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 28
    .line 29
    .line 30
    throw p0
.end method

.method public final bridge synthetic mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .registers 2

    .line 31
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    move-result-object p0

    return-object p0
.end method

.method public final remove(I)Ljava/lang/Object;
    .registers 7

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 8
    .line 9
    aget-wide v1, v0, p1

    .line 10
    .line 11
    iget v3, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 12
    .line 13
    add-int/lit8 v4, v3, -0x1

    .line 14
    .line 15
    if-ge p1, v4, :cond_18

    .line 16
    .line 17
    add-int/lit8 v4, p1, 0x1

    .line 18
    .line 19
    sub-int/2addr v3, p1

    .line 20
    add-int/lit8 v3, v3, -0x1

    .line 21
    .line 22
    invoke-static {v0, v4, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 23
    .line 24
    .line 25
    :cond_18
    iget p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 26
    .line 27
    add-int/lit8 p1, p1, -0x1

    .line 28
    .line 29
    iput p1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 30
    .line 31
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 32
    .line 33
    add-int/lit8 p1, p1, 0x1

    .line 34
    .line 35
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 36
    .line 37
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method public final removeRange(II)V
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 2
    .line 3
    .line 4
    if-lt p2, p1, :cond_1a

    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 7
    .line 8
    iget v1, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 9
    .line 10
    sub-int/2addr v1, p2

    .line 11
    invoke-static {v0, p2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 12
    .line 13
    .line 14
    iget v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 15
    .line 16
    sub-int/2addr p2, p1

    .line 17
    sub-int/2addr v0, p2

    .line 18
    iput v0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 19
    .line 20
    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 21
    .line 22
    add-int/lit8 p1, p1, 0x1

    .line 23
    .line 24
    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    .line 25
    .line 26
    return-void

    .line 27
    :cond_1a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 28
    .line 29
    const-string p1, "toIndex < fromIndex"

    .line 30
    .line 31
    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    throw p0
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 1
    check-cast p2, Ljava/lang/Double;

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->ensureIndexInRange$1(I)V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->array:[D

    .line 14
    .line 15
    aget-wide v2, p0, p1

    .line 16
    .line 17
    aput-wide v0, p0, p1

    .line 18
    .line 19
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public final size()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 2
    .line 3
    return p0
.end method
