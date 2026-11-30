.class abstract Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
.super Landroid/net/http/internal/com/google/protobuf/ByteOutput;
.source "BinaryWriter.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Writer;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeHeapWriter;,
        Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeDirectWriter;,
        Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeHeapWriter;,
        Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeDirectWriter;
    }
.end annotation


# static fields
.field public static final blacklist DEFAULT_CHUNK_SIZE:I = 0x1000

.field private static final blacklist MAP_KEY_NUMBER:I = 0x1

.field private static final blacklist MAP_VALUE_NUMBER:I = 0x2


# instance fields
.field private final blacklist alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

.field final blacklist buffers:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist chunkSize:I

.field blacklist totalDoneBytes:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcomputeUInt64SizeNoTag(J)B
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->computeUInt64SizeNoTag(J)B

    move-result p0

    return p0
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V
    .registers 5
    .param p1, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p2, "chunkSize"    # I

    .line 123
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayDeque;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->buffers:Ljava/util/ArrayDeque;

    .line 124
    if-lez p2, :cond_1a

    .line 127
    const-string v0, "alloc"

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    .line 128
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->chunkSize:I

    .line 129
    return-void

    .line 125
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "chunkSize must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;ILandroid/net/http/internal/com/google/protobuf/BinaryWriter-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V

    return-void
.end method

.method private static blacklist computeUInt64SizeNoTag(J)B
    .registers 8
    .param p0, "value"    # J

    .line 871
    const-wide/16 v0, -0x80

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    .line 873
    const/4 v0, 0x1

    return v0

    .line 875
    :cond_b
    cmp-long v0, p0, v2

    if-gez v0, :cond_12

    .line 877
    const/16 v0, 0xa

    return v0

    .line 880
    :cond_12
    const/4 v0, 0x2

    .line 881
    .local v0, "n":B
    const-wide v4, -0x800000000L

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_23

    .line 883
    add-int/lit8 v1, v0, 0x4

    int-to-byte v0, v1

    .line 884
    const/16 v1, 0x1c

    ushr-long/2addr p0, v1

    .line 886
    :cond_23
    const-wide/32 v4, -0x200000

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_31

    .line 888
    add-int/lit8 v1, v0, 0x2

    int-to-byte v0, v1

    .line 889
    const/16 v1, 0xe

    ushr-long/2addr p0, v1

    .line 891
    :cond_31
    const-wide/16 v4, -0x4000

    and-long/2addr v4, p0

    cmp-long v1, v4, v2

    if-eqz v1, :cond_3b

    .line 893
    add-int/lit8 v1, v0, 0x1

    int-to-byte v0, v1

    .line 895
    :cond_3b
    return v0
.end method

.method static blacklist isUnsafeDirectSupported()Z
    .registers 1

    .line 97
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeDirectWriter;->-$$Nest$smisSupported()Z

    move-result v0

    return v0
.end method

.method static blacklist isUnsafeHeapSupported()Z
    .registers 1

    .line 93
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeHeapWriter;->isSupported()Z

    move-result v0

    return v0
.end method

.method public static blacklist newDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 2
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    .line 79
    const/16 v0, 0x1000

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 3
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 87
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->isUnsafeDirectSupported()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 88
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newUnsafeDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    goto :goto_f

    .line 89
    :cond_b
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newSafeDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    .line 87
    :goto_f
    return-object v0
.end method

.method public static blacklist newHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 2
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    .line 61
    const/16 v0, 0x1000

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 3
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 69
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->isUnsafeHeapSupported()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 70
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newUnsafeHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    goto :goto_f

    .line 71
    :cond_b
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->newSafeHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;

    move-result-object v0

    .line 69
    :goto_f
    return-object v0
.end method

.method static blacklist newSafeDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 3
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 112
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeDirectWriter;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeDirectWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V

    return-object v0
.end method

.method static blacklist newSafeHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 3
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 101
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeHeapWriter;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$SafeHeapWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V

    return-object v0
.end method

.method static blacklist newUnsafeDirectInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 4
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 116
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->isUnsafeDirectSupported()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 119
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeDirectWriter;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeDirectWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V

    return-object v0

    .line 117
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Unsafe operations not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist newUnsafeHeapInstance(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)Landroid/net/http/internal/com/google/protobuf/BinaryWriter;
    .registers 4
    .param p0, "alloc"    # Landroid/net/http/internal/com/google/protobuf/BufferAllocator;
    .param p1, "chunkSize"    # I

    .line 105
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->isUnsafeHeapSupported()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 108
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeHeapWriter;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$UnsafeHeapWriter;-><init>(Landroid/net/http/internal/com/google/protobuf/BufferAllocator;I)V

    return-object v0

    .line 106
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Unsafe operations not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist writeBoolList_Internal(ILandroid/net/http/internal/com/google/protobuf/BooleanArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 497
    if-eqz p3, :cond_2e

    .line 498
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 499
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 500
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_15
    if-ltz v1, :cond_21

    .line 501
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBool(Z)V

    .line 500
    add-int/lit8 v1, v1, -0x1

    goto :goto_15

    .line 503
    .end local v1    # "i":I
    :cond_21
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 504
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 505
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 506
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_40

    .line 507
    :cond_2e
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_34
    if-ltz v0, :cond_40

    .line 508
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBool(IZ)V

    .line 507
    add-int/lit8 v0, v0, -0x1

    goto :goto_34

    .line 511
    .end local v0    # "i":I
    :cond_40
    :goto_40
    return-void
.end method

.method private blacklist writeBoolList_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 479
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    if-eqz p3, :cond_34

    .line 480
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 481
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 482
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_15
    if-ltz v1, :cond_27

    .line 483
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBool(Z)V

    .line 482
    add-int/lit8 v1, v1, -0x1

    goto :goto_15

    .line 485
    .end local v1    # "i":I
    :cond_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 486
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 487
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 488
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4c

    .line 489
    :cond_34
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3a
    if-ltz v0, :cond_4c

    .line 490
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBool(IZ)V

    .line 489
    add-int/lit8 v0, v0, -0x1

    goto :goto_3a

    .line 493
    .end local v0    # "i":I
    :cond_4c
    :goto_4c
    return-void
.end method

.method private blacklist writeDoubleList_Internal(ILandroid/net/http/internal/com/google/protobuf/DoubleArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 445
    if-eqz p3, :cond_34

    .line 446
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 447
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 448
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_27

    .line 449
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(J)V

    .line 448
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 451
    .end local v1    # "i":I
    :cond_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 452
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 453
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 454
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_46

    .line 455
    :cond_34
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3a
    if-ltz v0, :cond_46

    .line 456
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeDouble(ID)V

    .line 455
    add-int/lit8 v0, v0, -0x1

    goto :goto_3a

    .line 459
    .end local v0    # "i":I
    :cond_46
    :goto_46
    return-void
.end method

.method private blacklist writeDoubleList_Internal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    if-eqz p3, :cond_3a

    .line 428
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 429
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 430
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_2d

    .line 431
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(J)V

    .line 430
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 433
    .end local v1    # "i":I
    :cond_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 434
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 435
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 436
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_52

    .line 437
    :cond_3a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_40
    if-ltz v0, :cond_52

    .line 438
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeDouble(ID)V

    .line 437
    add-int/lit8 v0, v0, -0x1

    goto :goto_40

    .line 441
    .end local v0    # "i":I
    :cond_52
    :goto_52
    return-void
.end method

.method private blacklist writeFixed32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    if-eqz p3, :cond_30

    .line 256
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 257
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 258
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 259
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(I)V

    .line 258
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 261
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 262
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 263
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 264
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 265
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 266
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(II)V

    .line 265
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 269
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeFixed32List_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_36

    .line 238
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 239
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 240
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 241
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(I)V

    .line 240
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 243
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 244
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 245
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 246
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 247
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 248
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(II)V

    .line 247
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 251
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeFixed64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    if-eqz p3, :cond_30

    .line 354
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 355
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 356
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 357
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(J)V

    .line 356
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 359
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 360
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 361
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 362
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 363
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 364
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(IJ)V

    .line 363
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 367
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeFixed64List_Internal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_36

    .line 336
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 337
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 338
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 339
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(J)V

    .line 338
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 341
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 342
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 343
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 344
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 345
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 346
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(IJ)V

    .line 345
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 349
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeFloatList_Internal(ILandroid/net/http/internal/com/google/protobuf/FloatArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 399
    if-eqz p3, :cond_34

    .line 400
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 401
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 402
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_27

    .line 403
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(I)V

    .line 402
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 405
    .end local v1    # "i":I
    :cond_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 406
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 407
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 408
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_46

    .line 409
    :cond_34
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3a
    if-ltz v0, :cond_46

    .line 410
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFloat(IF)V

    .line 409
    add-int/lit8 v0, v0, -0x1

    goto :goto_3a

    .line 413
    .end local v0    # "i":I
    :cond_46
    :goto_46
    return-void
.end method

.method private blacklist writeFloatList_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    if-eqz p3, :cond_3a

    .line 382
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 383
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 384
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_2d

    .line 385
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(I)V

    .line 384
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 387
    .end local v1    # "i":I
    :cond_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 388
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 389
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 390
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_52

    .line 391
    :cond_3a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_40
    if-ltz v0, :cond_52

    .line 392
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFloat(IF)V

    .line 391
    add-int/lit8 v0, v0, -0x1

    goto :goto_40

    .line 395
    .end local v0    # "i":I
    :cond_52
    :goto_52
    return-void
.end method

.method private blacklist writeInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    if-eqz p3, :cond_30

    .line 210
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 211
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 212
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 213
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32(I)V

    .line 212
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 215
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 216
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 217
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 218
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 219
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 220
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32(II)V

    .line 219
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 223
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeInt32List_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_36

    .line 192
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 193
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 194
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 195
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32(I)V

    .line 194
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 197
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 198
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 199
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 200
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 201
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 202
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32(II)V

    .line 201
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 205
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeLazyString(ILjava/lang/Object;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 528
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 529
    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeString(ILjava/lang/String;)V

    goto :goto_11

    .line 531
    :cond_b
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 533
    :goto_11
    return-void
.end method

.method static final blacklist writeMapEntryField(Landroid/net/http/internal/com/google/protobuf/Writer;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V
    .registers 7
    .param p0, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p1, "fieldNumber"    # I
    .param p2, "fieldType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p3, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 676
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_f4

    .line 735
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported map value type for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 726
    :pswitch_24
    instance-of v0, p3, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    if-eqz v0, :cond_34

    .line 727
    move-object v0, p3

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;->getNumber()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_f2

    .line 728
    :cond_34
    instance-of v0, p3, Ljava/lang/Integer;

    if-eqz v0, :cond_44

    .line 729
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_f2

    .line 731
    :cond_44
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unexpected type for enum in map."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 723
    :pswitch_4c
    move-object v0, p3

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 724
    goto/16 :goto_f2

    .line 720
    :pswitch_54
    invoke-interface {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;)V

    .line 721
    goto/16 :goto_f2

    .line 717
    :pswitch_59
    move-object v0, p3

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    .line 718
    goto/16 :goto_f2

    .line 714
    :pswitch_65
    move-object v0, p3

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    .line 715
    goto/16 :goto_f2

    .line 711
    :pswitch_71
    move-object v0, p3

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    .line 712
    goto/16 :goto_f2

    .line 708
    :pswitch_7d
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    .line 709
    goto :goto_f2

    .line 705
    :pswitch_88
    move-object v0, p3

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    .line 706
    goto :goto_f2

    .line 702
    :pswitch_8f
    move-object v0, p3

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    .line 703
    goto :goto_f2

    .line 699
    :pswitch_9a
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    .line 700
    goto :goto_f2

    .line 696
    :pswitch_a5
    move-object v0, p3

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    .line 697
    goto :goto_f2

    .line 693
    :pswitch_b0
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    .line 694
    goto :goto_f2

    .line 690
    :pswitch_bb
    move-object v0, p3

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    .line 691
    goto :goto_f2

    .line 687
    :pswitch_c6
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    .line 688
    goto :goto_f2

    .line 684
    :pswitch_d1
    move-object v0, p3

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    .line 685
    goto :goto_f2

    .line 681
    :pswitch_dc
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    .line 682
    goto :goto_f2

    .line 678
    :pswitch_e7
    move-object v0, p3

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    .line 679
    nop

    .line 737
    :goto_f2
    return-void

    nop

    :pswitch_data_f4
    .packed-switch 0x1
        :pswitch_e7
        :pswitch_dc
        :pswitch_d1
        :pswitch_c6
        :pswitch_bb
        :pswitch_b0
        :pswitch_a5
        :pswitch_9a
        :pswitch_8f
        :pswitch_88
        :pswitch_7d
        :pswitch_71
        :pswitch_65
        :pswitch_59
        :pswitch_54
        :pswitch_4c
        :pswitch_24
    .end packed-switch
.end method

.method private blacklist writeSInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 630
    if-eqz p3, :cond_30

    .line 631
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 632
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 633
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 634
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32(I)V

    .line 633
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 636
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 637
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 638
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 639
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 640
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 641
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32(II)V

    .line 640
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 644
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeSInt32List_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 612
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_36

    .line 613
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 614
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 615
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 616
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32(I)V

    .line 615
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 618
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 619
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 620
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 621
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 622
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 623
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32(II)V

    .line 622
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 626
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeSInt64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 759
    if-eqz p3, :cond_30

    .line 760
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 761
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 762
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 763
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64(J)V

    .line 762
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 765
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 766
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 767
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 768
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 769
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 770
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64(IJ)V

    .line 769
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 773
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeSInt64List_Internal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 741
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_36

    .line 742
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 743
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 744
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 745
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64(J)V

    .line 744
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 747
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 748
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 749
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 750
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 751
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 752
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64(IJ)V

    .line 751
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 755
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeUInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 572
    if-eqz p3, :cond_30

    .line 573
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 574
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 575
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 576
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 575
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 578
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 579
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 580
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 581
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 582
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 583
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt32(II)V

    .line 582
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 586
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeUInt32List_Internal(ILjava/util/List;Z)V
    .registers 7
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 554
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p3, :cond_36

    .line 555
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 556
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 557
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 558
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 557
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 560
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 561
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 562
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 563
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 564
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 565
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt32(II)V

    .line 564
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 568
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method

.method private blacklist writeUInt64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p2, "list"    # Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    if-eqz p3, :cond_30

    .line 308
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 309
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 310
    .local v0, "prevBytes":I
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_23

    .line 311
    invoke-virtual {p2, v1}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint64(J)V

    .line 310
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 313
    .end local v1    # "i":I
    :cond_23
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 314
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 315
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 316
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_42

    .line 317
    :cond_30
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_36
    if-ltz v0, :cond_42

    .line 318
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64(IJ)V

    .line 317
    add-int/lit8 v0, v0, -0x1

    goto :goto_36

    .line 321
    .end local v0    # "i":I
    :cond_42
    :goto_42
    return-void
.end method

.method private blacklist writeUInt64List_Internal(ILjava/util/List;Z)V
    .registers 8
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p3, :cond_36

    .line 290
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->requireSpace(I)V

    .line 291
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v0

    .line 292
    .local v0, "prevBytes":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_17
    if-ltz v1, :cond_29

    .line 293
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint64(J)V

    .line 292
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    .line 295
    .end local v1    # "i":I
    :cond_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v1

    sub-int/2addr v1, v0

    .line 296
    .local v1, "length":I
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 297
    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 298
    .end local v0    # "prevBytes":I
    .end local v1    # "length":I
    goto :goto_4e

    .line 299
    :cond_36
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_3c
    if-ltz v0, :cond_4e

    .line 300
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64(IJ)V

    .line 299
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 303
    .end local v0    # "i":I
    :cond_4e
    :goto_4e
    return-void
.end method


# virtual methods
.method public final blacklist complete()Ljava/util/Queue;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Queue<",
            "Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->finishCurrentBuffer()V

    .line 146
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->buffers:Ljava/util/ArrayDeque;

    return-object v0
.end method

.method public final blacklist fieldOrder()Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;
    .registers 2

    .line 133
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;->DESCENDING:Landroid/net/http/internal/com/google/protobuf/Writer$FieldOrder;

    return-object v0
.end method

.method abstract blacklist finishCurrentBuffer()V
.end method

.method public abstract blacklist getTotalBytesWritten()I
.end method

.method final blacklist newDirectBuffer()Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;
    .registers 3

    .line 828
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->chunkSize:I

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BufferAllocator;->allocateDirectBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;

    move-result-object v0

    return-object v0
.end method

.method final blacklist newDirectBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;
    .registers 4
    .param p1, "capacity"    # I

    .line 832
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->chunkSize:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BufferAllocator;->allocateDirectBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;

    move-result-object v0

    return-object v0
.end method

.method final blacklist newHeapBuffer()Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;
    .registers 3

    .line 820
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->chunkSize:I

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BufferAllocator;->allocateHeapBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;

    move-result-object v0

    return-object v0
.end method

.method final blacklist newHeapBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;
    .registers 4
    .param p1, "capacity"    # I

    .line 824
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->alloc:Landroid/net/http/internal/com/google/protobuf/BufferAllocator;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->chunkSize:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BufferAllocator;->allocateHeapBuffer(I)Landroid/net/http/internal/com/google/protobuf/AllocatedBuffer;

    move-result-object v0

    return-object v0
.end method

.method abstract blacklist requireSpace(I)V
.end method

.method abstract blacklist writeBool(Z)V
.end method

.method public final blacklist writeBoolList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 470
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    if-eqz v0, :cond_b

    .line 471
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBoolList_Internal(ILandroid/net/http/internal/com/google/protobuf/BooleanArrayList;Z)V

    goto :goto_e

    .line 473
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBoolList_Internal(ILjava/util/List;Z)V

    .line 475
    :goto_e
    return-void
.end method

.method public final blacklist writeBytesList(ILjava/util/List;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_14

    .line 538
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 537
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 540
    .end local v0    # "i":I
    :cond_14
    return-void
.end method

.method public final blacklist writeDouble(ID)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(IJ)V

    .line 172
    return-void
.end method

.method public final blacklist writeDoubleList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    if-eqz v0, :cond_b

    .line 419
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeDoubleList_Internal(ILandroid/net/http/internal/com/google/protobuf/DoubleArrayList;Z)V

    goto :goto_e

    .line 421
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeDoubleList_Internal(ILjava/util/List;Z)V

    .line 423
    :goto_e
    return-void
.end method

.method public final blacklist writeEnum(II)V
    .registers 3
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32(II)V

    .line 177
    return-void
.end method

.method public final blacklist writeEnumList(ILjava/util/List;Z)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 464
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32List(ILjava/util/List;Z)V

    .line 465
    return-void
.end method

.method abstract blacklist writeFixed32(I)V
.end method

.method public final blacklist writeFixed32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 229
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 231
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32List_Internal(ILjava/util/List;Z)V

    .line 233
    :goto_e
    return-void
.end method

.method abstract blacklist writeFixed64(J)V
.end method

.method public final blacklist writeFixed64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 326
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 327
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 329
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64List_Internal(ILjava/util/List;Z)V

    .line 331
    :goto_e
    return-void
.end method

.method public final blacklist writeFloat(IF)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(II)V

    .line 167
    return-void
.end method

.method public final blacklist writeFloatList(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 372
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    if-eqz v0, :cond_b

    .line 373
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFloatList_Internal(ILandroid/net/http/internal/com/google/protobuf/FloatArrayList;Z)V

    goto :goto_e

    .line 375
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFloatList_Internal(ILjava/util/List;Z)V

    .line 377
    :goto_e
    return-void
.end method

.method public final blacklist writeGroupList(ILjava/util/List;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 793
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_12

    .line 794
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeGroup(ILjava/lang/Object;)V

    .line 793
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 796
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method public final blacklist writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 802
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_12

    .line 803
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeGroup(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 802
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 805
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method abstract blacklist writeInt32(I)V
.end method

.method public final blacklist writeInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 183
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 185
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeInt32List_Internal(ILjava/util/List;Z)V

    .line 187
    :goto_e
    return-void
.end method

.method public final blacklist writeInt64(IJ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64(IJ)V

    .line 157
    return-void
.end method

.method public final blacklist writeInt64List(ILjava/util/List;Z)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64List(ILjava/util/List;Z)V

    .line 275
    return-void
.end method

.method public blacklist writeMap(ILandroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 11
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 663
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p3, "map":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 664
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v2

    .line 665
    .local v2, "prevBytes":I
    iget-object v3, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {p0, v5, v3, v4}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeMapEntryField(Landroid/net/http/internal/com/google/protobuf/Writer;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    .line 666
    iget-object v3, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x1

    invoke-static {p0, v6, v3, v4}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeMapEntryField(Landroid/net/http/internal/com/google/protobuf/Writer;ILandroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    .line 667
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->getTotalBytesWritten()I

    move-result v3

    sub-int/2addr v3, v2

    .line 668
    .local v3, "length":I
    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeVarint32(I)V

    .line 669
    invoke-virtual {p0, p1, v5}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 670
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    .end local v2    # "prevBytes":I
    .end local v3    # "length":I
    goto :goto_8

    .line 671
    :cond_38
    return-void
.end method

.method public final blacklist writeMessageList(ILjava/util/List;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 777
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_12

    .line 778
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeMessage(ILjava/lang/Object;)V

    .line 777
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 780
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method public final blacklist writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 785
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_12

    .line 786
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 785
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 788
    .end local v0    # "i":I
    :cond_12
    return-void
.end method

.method public final blacklist writeMessageSetItem(ILjava/lang/Object;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 809
    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 810
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    const/4 v2, 0x3

    if-eqz v0, :cond_11

    .line 811
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, v2, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto :goto_14

    .line 813
    :cond_11
    invoke-virtual {p0, v2, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeMessage(ILjava/lang/Object;)V

    .line 815
    :goto_14
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt32(II)V

    .line 816
    invoke-virtual {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeTag(II)V

    .line 817
    return-void
.end method

.method public final blacklist writeSFixed32(II)V
    .registers 3
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32(II)V

    .line 152
    return-void
.end method

.method public final blacklist writeSFixed32List(ILjava/util/List;Z)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 591
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed32List(ILjava/util/List;Z)V

    .line 592
    return-void
.end method

.method public final blacklist writeSFixed64(IJ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64(IJ)V

    .line 162
    return-void
.end method

.method public final blacklist writeSFixed64List(ILjava/util/List;Z)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 597
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeFixed64List(ILjava/util/List;Z)V

    .line 598
    return-void
.end method

.method abstract blacklist writeSInt32(I)V
.end method

.method public final blacklist writeSInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 603
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 604
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 606
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt32List_Internal(ILjava/util/List;Z)V

    .line 608
    :goto_e
    return-void
.end method

.method abstract blacklist writeSInt64(J)V
.end method

.method public final blacklist writeSInt64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 649
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 650
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 652
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeSInt64List_Internal(ILjava/util/List;Z)V

    .line 654
    :goto_e
    return-void
.end method

.method abstract blacklist writeString(Ljava/lang/String;)V
.end method

.method public final blacklist writeStringList(ILjava/util/List;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 515
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_1a

    .line 516
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 517
    .local v0, "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_d
    if-ltz v1, :cond_19

    .line 518
    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeLazyString(ILjava/lang/Object;)V

    .line 517
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 520
    .end local v0    # "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .end local v1    # "i":I
    :cond_19
    goto :goto_2e

    .line 521
    :cond_1a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_20
    if-ltz v0, :cond_2e

    .line 522
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeString(ILjava/lang/String;)V

    .line 521
    add-int/lit8 v0, v0, -0x1

    goto :goto_20

    .line 525
    .end local v0    # "i":I
    :cond_2e
    :goto_2e
    return-void
.end method

.method abstract blacklist writeTag(II)V
.end method

.method public final blacklist writeUInt32List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 545
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_b

    .line 546
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt32List_Internal(ILandroid/net/http/internal/com/google/protobuf/IntArrayList;Z)V

    goto :goto_e

    .line 548
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt32List_Internal(ILjava/util/List;Z)V

    .line 550
    :goto_e
    return-void
.end method

.method public final blacklist writeUInt64List(ILjava/util/List;Z)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_b

    .line 281
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64List_Internal(ILandroid/net/http/internal/com/google/protobuf/LongArrayList;Z)V

    goto :goto_e

    .line 283
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryWriter;->writeUInt64List_Internal(ILjava/util/List;Z)V

    .line 285
    :goto_e
    return-void
.end method

.method abstract blacklist writeVarint32(I)V
.end method

.method abstract blacklist writeVarint64(J)V
.end method
