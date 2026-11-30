.class final Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
.super Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;
.source "FloatArrayList.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;
.implements Ljava/util/RandomAccess;
.implements Landroid/net/http/internal/com/google/protobuf/PrimitiveNonBoxingCollection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<",
        "Ljava/lang/Float;",
        ">;",
        "Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;",
        "Ljava/util/RandomAccess;",
        "Landroid/net/http/internal/com/google/protobuf/PrimitiveNonBoxingCollection;"
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_ARRAY:[F

.field private static final blacklist EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/FloatArrayList;


# instance fields
.field private blacklist array:[F

.field private blacklist size:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 26
    const/4 v0, 0x0

    new-array v1, v0, [F

    sput-object v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_ARRAY:[F

    .line 28
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_ARRAY:[F

    invoke-direct {v1, v2, v0, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;-><init>([FIZ)V

    sput-object v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 4

    .line 45
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_ARRAY:[F

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;-><init>([FIZ)V

    .line 46
    return-void
.end method

.method private constructor blacklist <init>([FIZ)V
    .registers 4
    .param p1, "other"    # [F
    .param p2, "size"    # I
    .param p3, "isMutable"    # Z

    .line 52
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 53
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 54
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    .line 55
    return-void
.end method

.method private blacklist addFloat(IF)V
    .registers 8
    .param p1, "index"    # I
    .param p2, "element"    # F

    .line 189
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 190
    if-ltz p1, :cond_47

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-gt p1, v0, :cond_47

    .line 194
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v1, v1

    .line 198
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 194
    if-ge v0, v1, :cond_1d

    .line 196
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    add-int/lit8 v1, p1, 0x1

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int/2addr v3, p1

    invoke-static {v2, p1, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_36

    .line 198
    :cond_1d
    array-length v0, v2

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->growSize(I)I

    move-result v0

    .line 199
    .local v0, "length":I
    new-array v1, v0, [F

    .line 202
    .local v1, "newArray":[F
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 205
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    add-int/lit8 v3, p1, 0x1

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int/2addr v4, p1

    invoke-static {v2, p1, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 206
    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 209
    .end local v0    # "length":I
    .end local v1    # "newArray":[F
    :goto_36
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aput p2, v0, p1

    .line 210
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    .line 211
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    .line 212
    return-void

    .line 191
    :cond_47
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist emptyList()Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    .registers 1

    .line 31
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    return-object v0
.end method

.method private blacklist ensureIndexInRange(I)V
    .registers 4
    .param p1, "index"    # I

    .line 291
    if-ltz p1, :cond_7

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-ge p1, v0, :cond_7

    .line 294
    return-void

    .line 292
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->makeOutOfBoundsExceptionMessage(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist growSize(I)I
    .registers 3
    .param p0, "previousSize"    # I

    .line 281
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

    .line 297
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

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist add(ILjava/lang/Float;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Float;

    .line 169
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(IF)V

    .line 170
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
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->add(ILjava/lang/Float;)V

    return-void
.end method

.method public blacklist add(Ljava/lang/Float;)Z
    .registers 3
    .param p1, "element"    # Ljava/lang/Float;

    .line 163
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 164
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
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->add(Ljava/lang/Float;)Z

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
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation

    .line 216
    .local p1, "collection":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/lang/Float;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 218
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    if-nez v0, :cond_f

    .line 222
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->addAll(Ljava/util/Collection;)Z

    move-result v0

    return v0

    .line 225
    :cond_f
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    .line 226
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    iget v1, v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 227
    return v2

    .line 230
    :cond_18
    const v1, 0x7fffffff

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int/2addr v1, v3

    .line 231
    .local v1, "overflow":I
    iget v3, v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-lt v1, v3, :cond_48

    .line 236
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    iget v4, v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    add-int/2addr v3, v4

    .line 237
    .local v3, "newSize":I
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v4, v4

    if-le v3, v4, :cond_34

    .line 238
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v4

    iput-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 241
    :cond_34
    iget-object v4, v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    iget v7, v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    invoke-static {v4, v2, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 242
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    .line 243
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    .line 244
    return v4

    .line 233
    .end local v3    # "newSize":I
    :cond_48
    new-instance v2, Ljava/lang/OutOfMemoryError;

    invoke-direct {v2}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw v2
.end method

.method public blacklist addFloat(F)V
    .registers 7
    .param p1, "element"    # F

    .line 175
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 176
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v1, v1

    if-ne v0, v1, :cond_1d

    .line 177
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v0, v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->growSize(I)I

    move-result v0

    .line 178
    .local v0, "length":I
    new-array v1, v0, [F

    .line 180
    .local v1, "newArray":[F
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 181
    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 184
    .end local v0    # "length":I
    .end local v1    # "newArray":[F
    :cond_1d
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    aput p1, v0, v1

    .line 185
    return-void
.end method

.method public whitelist test-api contains(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "element"    # Ljava/lang/Object;

    .line 139
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->indexOf(Ljava/lang/Object;)I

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

    .line 262
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v0, v0

    if-gt p1, v0, :cond_6

    .line 263
    return-void

    .line 265
    :cond_6
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v0, v0

    if-nez v0, :cond_16

    .line 266
    const/16 v0, 0xa

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [F

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 267
    return-void

    .line 272
    :cond_16
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    array-length v0, v0

    .line 273
    .local v0, "n":I
    :goto_19
    if-ge v0, p1, :cond_20

    .line 274
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->growSize(I)I

    move-result v0

    goto :goto_19

    .line 276
    :cond_20
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 277
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 72
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 73
    return v0

    .line 75
    :cond_4
    instance-of v1, p1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    if-nez v1, :cond_d

    .line 76
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 78
    :cond_d
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    .line 79
    .local v1, "other":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    iget v3, v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    const/4 v4, 0x0

    if-eq v2, v3, :cond_18

    .line 80
    return v4

    .line 83
    :cond_18
    iget-object v2, v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    .line 84
    .local v2, "arr":[F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1b
    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-ge v3, v5, :cond_33

    .line 85
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v5, v5, v3

    invoke-static {v5}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v5

    aget v6, v2, v3

    invoke-static {v6}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v6

    if-eq v5, v6, :cond_30

    .line 86
    return v4

    .line 84
    :cond_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 90
    .end local v3    # "i":I
    :cond_33
    return v0
.end method

.method public blacklist get(I)Ljava/lang/Float;
    .registers 3
    .param p1, "index"    # I

    .line 113
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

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
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->get(I)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public blacklist getFloat(I)F
    .registers 3
    .param p1, "index"    # I

    .line 118
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIndexInRange(I)V

    .line 119
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v0, v0, p1

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 95
    const/4 v0, 0x1

    .line 96
    .local v0, "result":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-ge v1, v2, :cond_15

    .line 97
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v3, v3, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    add-int v0, v2, v3

    .line 96
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 99
    .end local v1    # "i":I
    :cond_15
    return v0
.end method

.method public whitelist test-api indexOf(Ljava/lang/Object;)I
    .registers 7
    .param p1, "element"    # Ljava/lang/Object;

    .line 124
    instance-of v0, p1, Ljava/lang/Float;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    .line 125
    return v1

    .line 127
    :cond_6
    move-object v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 128
    .local v0, "unboxedElement":F
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v2

    .line 129
    .local v2, "numElems":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_12
    if-ge v3, v2, :cond_20

    .line 130
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v4, v4, v3

    cmpl-float v4, v4, v0

    if-nez v4, :cond_1d

    .line 131
    return v3

    .line 129
    :cond_1d
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 134
    .end local v3    # "i":I
    :cond_20
    return v1
.end method

.method public blacklist mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;
    .registers 6
    .param p1, "capacity"    # I

    .line 104
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    if-lt p1, v0, :cond_18

    .line 107
    if-nez p1, :cond_9

    sget-object v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->EMPTY_ARRAY:[F

    goto :goto_f

    :cond_9
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    .line 108
    .local v0, "newArray":[F
    :goto_f
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;-><init>([FIZ)V

    return-object v1

    .line 105
    .end local v0    # "newArray":[F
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
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$FloatList;

    move-result-object p1

    return-object p1
.end method

.method public blacklist remove(I)Ljava/lang/Float;
    .registers 7
    .param p1, "index"    # I

    .line 249
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 250
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIndexInRange(I)V

    .line 251
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v0, v0, p1

    .line 252
    .local v0, "value":F
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_1e

    .line 253
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    add-int/lit8 v2, p1, 0x1

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int/2addr v4, p1

    add-int/lit8 v4, v4, -0x1

    invoke-static {v1, v2, v3, p1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 255
    :cond_1e
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    .line 256
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    .line 257
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    return-object v1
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
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->remove(I)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method protected whitelist test-api removeRange(II)V
    .registers 6
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I

    .line 59
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 60
    if-lt p2, p1, :cond_1d

    .line 64
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int/2addr v2, p2

    invoke-static {v0, p2, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    sub-int v1, p2, p1

    sub-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    .line 66
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->modCount:I

    .line 67
    return-void

    .line 61
    :cond_1d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "toIndex < fromIndex"

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist set(ILjava/lang/Float;)Ljava/lang/Float;
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Float;

    .line 149
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->setFloat(IF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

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
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->set(ILjava/lang/Float;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setFloat(IF)F
    .registers 5
    .param p1, "index"    # I
    .param p2, "element"    # F

    .line 154
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIsMutable()V

    .line 155
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureIndexInRange(I)V

    .line 156
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aget v0, v0, p1

    .line 157
    .local v0, "previousValue":F
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->array:[F

    aput p2, v1, p1

    .line 158
    return v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 144
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size:I

    return v0
.end method
