.class public Landroid/provider/internal/aconfig/storage/android/util/LongArray;
.super Ljava/lang/Object;
.source "LongArray.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final blacklist MIN_CAPACITY_INCREMENT:I = 0xc


# instance fields
.field private blacklist mSize:I

.field private blacklist mValues:[J


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 42
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/provider/internal/aconfig/storage/android/util/LongArray;-><init>(I)V

    .line 43
    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 3
    .param p1, "initialCapacity"    # I

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    if-nez p1, :cond_a

    .line 48
    sget-object v0, Landroid/provider/internal/aconfig/storage/android/util/EmptyArray;->LONG:[J

    iput-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    goto :goto_10

    .line 50
    :cond_a
    invoke-static {p1}, Landroid/provider/internal/aconfig/storage/com/android/internal/util/configinfrastructure/ArrayUtils;->newUnpaddedLongArray(I)[J

    move-result-object v0

    iput-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    .line 52
    :goto_10
    const/4 v0, 0x0

    iput v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    .line 53
    return-void
.end method

.method private blacklist ensureCapacity(I)V
    .registers 9
    .param p1, "count"    # I

    .line 83
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    .line 84
    .local v0, "currentSize":I
    add-int v1, v0, p1

    .line 85
    .local v1, "minCapacity":I
    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    array-length v2, v2

    if-lt v1, v2, :cond_24

    .line 86
    nop

    .line 88
    const/4 v2, 0x6

    if-ge v0, v2, :cond_10

    .line 89
    const/16 v2, 0xc

    goto :goto_12

    .line 90
    :cond_10
    shr-int/lit8 v2, v0, 0x1

    :goto_12
    add-int/2addr v2, v0

    .line 91
    .local v2, "targetCap":I
    if-le v2, v1, :cond_17

    move v3, v2

    goto :goto_18

    :cond_17
    move v3, v1

    .line 92
    .local v3, "newCapacity":I
    :goto_18
    invoke-static {v3}, Landroid/provider/internal/aconfig/storage/com/android/internal/util/configinfrastructure/ArrayUtils;->newUnpaddedLongArray(I)[J

    move-result-object v4

    .line 93
    .local v4, "newValues":[J
    iget-object v5, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    const/4 v6, 0x0

    invoke-static {v5, v6, v4, v6, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 94
    iput-object v4, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    .line 96
    .end local v2    # "targetCap":I
    .end local v3    # "newCapacity":I
    .end local v4    # "newValues":[J
    :cond_24
    return-void
.end method


# virtual methods
.method public blacklist add(IJ)V
    .registers 8
    .param p1, "index"    # I
    .param p2, "value"    # J

    .line 68
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->ensureCapacity(I)V

    .line 69
    iget v1, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    sub-int/2addr v1, p1

    .line 70
    .local v1, "rightSegment":I
    iget v2, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    .line 71
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    invoke-static {v0, p1}, Landroid/provider/internal/aconfig/storage/com/android/internal/util/configinfrastructure/ArrayUtils;->checkBounds(II)V

    .line 73
    if-eqz v1, :cond_1c

    .line 75
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    add-int/lit8 v3, p1, 0x1

    invoke-static {v0, p1, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 78
    :cond_1c
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    aput-wide p2, v0, p1

    .line 79
    return-void
.end method

.method public blacklist add(J)V
    .registers 4
    .param p1, "value"    # J

    .line 57
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    invoke-virtual {p0, v0, p1, p2}, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->add(IJ)V

    .line 58
    return-void
.end method

.method public blacklist clear()V
    .registers 2

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    .line 101
    return-void
.end method

.method public blacklist clone()Landroid/provider/internal/aconfig/storage/android/util/LongArray;
    .registers 3

    .line 105
    const/4 v0, 0x0

    .line 107
    .local v0, "clone":Landroid/provider/internal/aconfig/storage/android/util/LongArray;
    :try_start_1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/provider/internal/aconfig/storage/android/util/LongArray;

    move-object v0, v1

    .line 108
    iget-object v1, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    invoke-virtual {v1}, [J->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    iput-object v1, v0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J
    :try_end_12
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_1 .. :try_end_12} :catch_13

    .line 111
    goto :goto_14

    .line 109
    :catch_13
    move-exception v1

    .line 112
    :goto_14
    return-object v0
.end method

.method public bridge synthetic whitelist test-api clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->clone()Landroid/provider/internal/aconfig/storage/android/util/LongArray;

    move-result-object v0

    return-object v0
.end method

.method public blacklist get(I)J
    .registers 4
    .param p1, "index"    # I

    .line 118
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    invoke-static {v0, p1}, Landroid/provider/internal/aconfig/storage/com/android/internal/util/configinfrastructure/ArrayUtils;->checkBounds(II)V

    .line 119
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method public blacklist set(IJ)V
    .registers 5
    .param p1, "index"    # I
    .param p2, "value"    # J

    .line 124
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    invoke-static {v0, p1}, Landroid/provider/internal/aconfig/storage/com/android/internal/util/configinfrastructure/ArrayUtils;->checkBounds(II)V

    .line 125
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mValues:[J

    aput-wide p2, v0, p1

    .line 126
    return-void
.end method

.method public blacklist size()I
    .registers 2

    .line 131
    iget v0, p0, Landroid/provider/internal/aconfig/storage/android/util/LongArray;->mSize:I

    return v0
.end method
