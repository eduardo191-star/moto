.class final Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
.super Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;
.source "DoubleArrayList.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;
.implements Ljava/util/RandomAccess;
.implements Landroid/net/http/internal/com/google/protobuf/PrimitiveNonBoxingCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<",
        "Ljava/lang/Double;",
        ">;",
        "Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;",
        "Ljava/util/RandomAccess;",
        "Landroid/net/http/internal/com/google/protobuf/PrimitiveNonBoxingCollection;"
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_ARRAY:[D

.field private static final blacklist EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;


# instance fields
.field private blacklist array:[D

.field private blacklist size:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 26
    const/4 v0, 0x0

    new-array v1, v0, [D

    sput-object v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    .line 28
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    invoke-direct {v1, v2, v0, v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;-><init>([DIZ)V

    sput-object v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 4

    .line 45
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;-><init>([DIZ)V

    .line 46
    return-void
.end method

.method private constructor blacklist <init>([DIZ)V
    .registers 4
    .param p1, "other"    # [D
    .param p2, "size"    # I
    .param p3, "isMutable"    # Z

    .line 52
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 53
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 54
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    .line 55
    return-void
.end method

.method private blacklist addDouble(ID)V
    .registers 9
    .param p1, "index"    # I
    .param p2, "element"    # D

    .line 190
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 191
    if-ltz p1, :cond_47

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-gt p1, v0, :cond_47

    .line 195
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v1, v1

    .line 199
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 195
    if-ge v0, v1, :cond_1d

    .line 197
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    add-int/lit8 v1, p1, 0x1

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v3, p1

    invoke-static {v2, p1, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_36

    .line 199
    :cond_1d
    array-length v0, v2

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    .line 200
    .local v0, "length":I
    new-array v1, v0, [D

    .line 203
    .local v1, "newArray":[D
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 206
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    add-int/lit8 v3, p1, 0x1

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v4, p1

    invoke-static {v2, p1, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 207
    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 210
    .end local v0    # "length":I
    .end local v1    # "newArray":[D
    :goto_36
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aput-wide p2, v0, p1

    .line 211
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    .line 212
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    .line 213
    return-void

    .line 192
    :cond_47
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist emptyList()Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    .registers 1

    .line 31
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    return-object v0
.end method

.method private blacklist ensureIndexInRange(I)V
    .registers 4
    .param p1, "index"    # I

    .line 292
    if-ltz p1, :cond_7

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-ge p1, v0, :cond_7

    .line 295
    return-void

    .line 293
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist growSize(I)I
    .registers 3
    .param p0, "previousSize"    # I

    .line 282
    mul-int/lit8 v0, p0, 0x3

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private blacklist makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;
    .registers 4
    .param p1, "index"    # I

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Index:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist add(ILjava/lang/Double;)V
    .registers 5
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Double;

    .line 170
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(ID)V

    .line 171
    return-void
.end method

.method public bridge synthetic whitelist test-api add(ILjava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->add(ILjava/lang/Double;)V

    return-void
.end method

.method public blacklist add(Ljava/lang/Double;)Z
    .registers 4
    .param p1, "element"    # Ljava/lang/Double;

    .line 164
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 165
    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic whitelist test-api add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->add(Ljava/lang/Double;)Z

    move-result p1

    return p1
.end method

.method public whitelist test-api addAll(Ljava/util/Collection;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Double;",
            ">;)Z"
        }
    .end annotation

    .line 217
    .local p1, "collection":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/lang/Double;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 219
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    if-nez v0, :cond_f

    .line 223
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->addAll(Ljava/util/Collection;)Z

    move-result v0

    return v0

    .line 226
    :cond_f
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    .line 227
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    iget v1, v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 228
    return v2

    .line 231
    :cond_18
    const v1, 0x7fffffff

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v1, v3

    .line 232
    .local v1, "overflow":I
    iget v3, v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-lt v1, v3, :cond_48

    .line 237
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    iget v4, v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    add-int/2addr v3, v4

    .line 238
    .local v3, "newSize":I
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v4, v4

    if-le v3, v4, :cond_34

    .line 239
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v4

    iput-object v4, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 242
    :cond_34
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    iget v7, v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    invoke-static {v4, v2, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 243
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    .line 244
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    .line 245
    return v4

    .line 234
    .end local v3    # "newSize":I
    :cond_48
    new-instance v2, Ljava/lang/OutOfMemoryError;

    invoke-direct {v2}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw v2
.end method

.method public blacklist addDouble(D)V
    .registers 8
    .param p1, "element"    # D

    .line 176
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 177
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v1, v1

    if-ne v0, v1, :cond_1d

    .line 178
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v0, v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    .line 179
    .local v0, "length":I
    new-array v1, v0, [D

    .line 181
    .local v1, "newArray":[D
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 182
    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 185
    .end local v0    # "length":I
    .end local v1    # "newArray":[D
    :cond_1d
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    aput-wide p1, v0, v1

    .line 186
    return-void
.end method

.method public whitelist test-api contains(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "element"    # Ljava/lang/Object;

    .line 140
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method blacklist ensureCapacity(I)V
    .registers 4
    .param p1, "minCapacity"    # I

    .line 263
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v0, v0

    if-gt p1, v0, :cond_6

    .line 264
    return-void

    .line 266
    :cond_6
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v0, v0

    if-nez v0, :cond_16

    .line 267
    const/16 v0, 0xa

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [D

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 268
    return-void

    .line 273
    :cond_16
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    array-length v0, v0

    .line 274
    .local v0, "n":I
    :goto_19
    if-ge v0, p1, :cond_20

    .line 275
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->growSize(I)I

    move-result v0

    goto :goto_19

    .line 277
    :cond_20
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 278
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 11
    .param p1, "o"    # Ljava/lang/Object;

    .line 72
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 73
    return v0

    .line 75
    :cond_4
    instance-of v1, p1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    if-nez v1, :cond_d

    .line 76
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 78
    :cond_d
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    .line 79
    .local v1, "other":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v4, 0x0

    if-eq v2, v3, :cond_18

    .line 80
    return v4

    .line 83
    :cond_18
    iget-object v2, v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    .line 84
    .local v2, "arr":[D
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1b
    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-ge v3, v5, :cond_35

    .line 85
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v5, v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v5

    aget-wide v7, v2, v3

    invoke-static {v7, v8}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_32

    .line 86
    return v4

    .line 84
    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 90
    .end local v3    # "i":I
    :cond_35
    return v0
.end method

.method public blacklist get(I)Ljava/lang/Double;
    .registers 4
    .param p1, "index"    # I

    .line 114
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api get(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->get(I)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public blacklist getDouble(I)D
    .registers 4
    .param p1, "index"    # I

    .line 119
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 120
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 7

    .line 95
    const/4 v0, 0x1

    .line 96
    .local v0, "result":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-ge v1, v2, :cond_19

    .line 97
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v2, v2, v1

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    .line 98
    .local v2, "bits":J
    mul-int/lit8 v4, v0, 0x1f

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/Internal;->hashLong(J)I

    move-result v5

    add-int v0, v4, v5

    .line 96
    .end local v2    # "bits":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 100
    .end local v1    # "i":I
    :cond_19
    return v0
.end method

.method public whitelist test-api indexOf(Ljava/lang/Object;)I
    .registers 9
    .param p1, "element"    # Ljava/lang/Object;

    .line 125
    instance-of v0, p1, Ljava/lang/Double;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    .line 126
    return v1

    .line 128
    :cond_6
    move-object v0, p1

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 129
    .local v2, "unboxedElement":D
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v0

    .line 130
    .local v0, "numElems":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_12
    if-ge v4, v0, :cond_20

    .line 131
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v5, v5, v4

    cmpl-double v5, v5, v2

    if-nez v5, :cond_1d

    .line 132
    return v4

    .line 130
    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 135
    .end local v4    # "i":I
    :cond_20
    return v1
.end method

.method public blacklist mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;
    .registers 6
    .param p1, "capacity"    # I

    .line 105
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    if-lt p1, v0, :cond_18

    .line 108
    if-nez p1, :cond_9

    sget-object v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->EMPTY_ARRAY:[D

    goto :goto_f

    :cond_9
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v0

    .line 109
    .local v0, "newArray":[D
    :goto_f
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;-><init>([DIZ)V

    return-object v1

    .line 106
    .end local v0    # "newArray":[D
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public bridge synthetic blacklist mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$DoubleList;

    move-result-object p1

    return-object p1
.end method

.method public blacklist remove(I)Ljava/lang/Double;
    .registers 8
    .param p1, "index"    # I

    .line 250
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 251
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 252
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v0, v0, p1

    .line 253
    .local v0, "value":D
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v2, v2, -0x1

    if-ge p1, v2, :cond_1e

    .line 254
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    add-int/lit8 v3, p1, 0x1

    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v5, p1

    add-int/lit8 v5, v5, -0x1

    invoke-static {v2, v3, v4, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 256
    :cond_1e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    .line 257
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    .line 258
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    return-object v2
.end method

.method public bridge synthetic whitelist test-api remove(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->remove(I)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method protected whitelist test-api removeRange(II)V
    .registers 6
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I

    .line 59
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 60
    if-lt p2, p1, :cond_1d

    .line 64
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int/2addr v2, p2

    invoke-static {v0, p2, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    sub-int v1, p2, p1

    sub-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    .line 66
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->modCount:I

    .line 67
    return-void

    .line 61
    :cond_1d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "toIndex < fromIndex"

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist set(ILjava/lang/Double;)Ljava/lang/Double;
    .registers 5
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Double;

    .line 150
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->setDouble(ID)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 23
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->set(ILjava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDouble(ID)D
    .registers 7
    .param p1, "index"    # I
    .param p2, "element"    # D

    .line 155
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIsMutable()V

    .line 156
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureIndexInRange(I)V

    .line 157
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aget-wide v0, v0, p1

    .line 158
    .local v0, "previousValue":D
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->array:[D

    aput-wide p2, v2, p1

    .line 159
    return-wide v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 145
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size:I

    return v0
.end method
