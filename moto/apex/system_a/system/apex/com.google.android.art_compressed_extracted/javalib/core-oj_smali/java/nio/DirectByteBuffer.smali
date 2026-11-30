.class public Ljava/nio/DirectByteBuffer;
.super Ljava/nio/MappedByteBuffer;
.source "DirectByteBuffer.java"

# interfaces
.implements Lsun/nio/ch/DirectBuffer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/nio/DirectByteBuffer$MemoryRef;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field final greylist-max-o cleaner:Lsun/misc/Cleaner;

.field final greylist-max-o memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 41
    return-void
.end method

.method public constructor greylist-max-o test-api <init>(IJLjava/io/FileDescriptor;Ljava/lang/Runnable;Z)V
    .registers 14
    .param p1, "cap"    # I
    .param p2, "addr"    # J
    .param p4, "fd"    # Ljava/io/FileDescriptor;
    .param p5, "unmapper"    # Ljava/lang/Runnable;
    .param p6, "isReadOnly"    # Z

    .line 126
    const/4 v2, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x1

    move v4, p1

    move-object v0, p0

    move v3, p1

    move-object v5, p4

    .end local p1    # "cap":I
    .end local p4    # "fd":Ljava/io/FileDescriptor;
    .local v3, "cap":I
    .local v5, "fd":Ljava/io/FileDescriptor;
    invoke-direct/range {v0 .. v6}, Ljava/nio/MappedByteBuffer;-><init>(IIIILjava/io/FileDescriptor;Z)V

    .line 127
    iput-boolean p6, v0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    .line 128
    new-instance p1, Ljava/nio/DirectByteBuffer$MemoryRef;

    const/4 p4, 0x0

    invoke-direct {p1, p2, p3, p4}, Ljava/nio/DirectByteBuffer$MemoryRef;-><init>(JLjava/lang/Object;)V

    iput-object p1, v0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 129
    iput-wide p2, v0, Ljava/nio/Buffer;->address:J

    .line 130
    iget-object p1, v0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    invoke-static {p1, p5}, Lsun/misc/Cleaner;->create(Ljava/lang/Object;Ljava/lang/Runnable;)Lsun/misc/Cleaner;

    move-result-object p1

    iput-object p1, v0, Ljava/nio/DirectByteBuffer;->cleaner:Lsun/misc/Cleaner;

    .line 146
    return-void
.end method

.method constructor greylist-max-o <init>(ILjava/nio/DirectByteBuffer$MemoryRef;)V
    .registers 10
    .param p1, "capacity"    # I
    .param p2, "memoryRef"    # Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 102
    iget-object v5, p2, Ljava/nio/DirectByteBuffer$MemoryRef;->buffer:[B

    iget v6, p2, Ljava/nio/DirectByteBuffer$MemoryRef;->offset:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v4, p1

    move-object v0, p0

    move v3, p1

    .end local p1    # "capacity":I
    .local v3, "capacity":I
    invoke-direct/range {v0 .. v6}, Ljava/nio/MappedByteBuffer;-><init>(IIII[BI)V

    .line 105
    iput-object p2, v0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 106
    iget-wide v1, p2, Ljava/nio/DirectByteBuffer$MemoryRef;->allocatedAddress:J

    iget p1, p2, Ljava/nio/DirectByteBuffer$MemoryRef;->offset:I

    int-to-long v4, p1

    add-long/2addr v1, v4

    iput-wide v1, v0, Ljava/nio/Buffer;->address:J

    .line 107
    const/4 p1, 0x0

    iput-object p1, v0, Ljava/nio/DirectByteBuffer;->cleaner:Lsun/misc/Cleaner;

    .line 108
    const/4 p1, 0x0

    iput-boolean p1, v0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    .line 109
    return-void
.end method

.method private constructor greylist-max-r <init>(JI)V
    .registers 6
    .param p1, "addr"    # J
    .param p3, "cap"    # I

    .line 114
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p3, p3}, Ljava/nio/MappedByteBuffer;-><init>(IIII)V

    .line 115
    new-instance v0, Ljava/nio/DirectByteBuffer$MemoryRef;

    invoke-direct {v0, p1, p2, p0}, Ljava/nio/DirectByteBuffer$MemoryRef;-><init>(JLjava/lang/Object;)V

    iput-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 116
    iput-wide p1, p0, Ljava/nio/Buffer;->address:J

    .line 117
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/nio/DirectByteBuffer;->cleaner:Lsun/misc/Cleaner;

    .line 118
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIII)V
    .registers 15
    .param p1, "memoryRef"    # Ljava/nio/DirectByteBuffer$MemoryRef;
    .param p2, "mark"    # I
    .param p3, "pos"    # I
    .param p4, "lim"    # I
    .param p5, "cap"    # I
    .param p6, "off"    # I

    .line 154
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    .end local p1    # "memoryRef":Ljava/nio/DirectByteBuffer$MemoryRef;
    .end local p2    # "mark":I
    .end local p3    # "pos":I
    .end local p4    # "lim":I
    .end local p5    # "cap":I
    .end local p6    # "off":I
    .local v1, "memoryRef":Ljava/nio/DirectByteBuffer$MemoryRef;
    .local v2, "mark":I
    .local v3, "pos":I
    .local v4, "lim":I
    .local v5, "cap":I
    .local v6, "off":I
    invoke-direct/range {v0 .. v7}, Ljava/nio/DirectByteBuffer;-><init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V

    .line 155
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V
    .registers 15
    .param p1, "memoryRef"    # Ljava/nio/DirectByteBuffer$MemoryRef;
    .param p2, "mark"    # I
    .param p3, "pos"    # I
    .param p4, "lim"    # I
    .param p5, "cap"    # I
    .param p6, "off"    # I
    .param p7, "isReadOnly"    # Z

    .line 160
    iget-object v5, p1, Ljava/nio/DirectByteBuffer$MemoryRef;->buffer:[B

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v6, p6

    .end local p2    # "mark":I
    .end local p3    # "pos":I
    .end local p4    # "lim":I
    .end local p5    # "cap":I
    .end local p6    # "off":I
    .local v1, "mark":I
    .local v2, "pos":I
    .local v3, "lim":I
    .local v4, "cap":I
    .local v6, "off":I
    invoke-direct/range {v0 .. v6}, Ljava/nio/MappedByteBuffer;-><init>(IIII[BI)V

    .line 161
    iput-boolean p7, v0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    .line 162
    iput-object p1, v0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 163
    iget-wide p2, p1, Ljava/nio/DirectByteBuffer$MemoryRef;->allocatedAddress:J

    int-to-long p4, v6

    add-long/2addr p2, p4

    iput-wide p2, v0, Ljava/nio/Buffer;->address:J

    .line 164
    const/4 p2, 0x0

    iput-object p2, v0, Ljava/nio/DirectByteBuffer;->cleaner:Lsun/misc/Cleaner;

    .line 165
    return-void
.end method

.method private greylist-max-o get(J)B
    .registers 4
    .param p1, "a"    # J

    .line 252
    invoke-static {p1, p2}, Llibcore/io/Memory;->peekByte(J)B

    move-result v0

    return v0
.end method

.method private greylist-max-o getDouble(J)D
    .registers 7
    .param p1, "a"    # J

    .line 920
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Llibcore/io/Memory;->peekLong(JZ)J

    move-result-wide v0

    .line 921
    .local v0, "x":J
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    return-wide v2
.end method

.method private greylist-max-o getFloat(J)F
    .registers 5
    .param p1, "a"    # J

    .line 816
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Llibcore/io/Memory;->peekInt(JZ)I

    move-result v0

    .line 817
    .local v0, "x":I
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    return v1
.end method

.method private greylist-max-o getInt(J)I
    .registers 4
    .param p1, "a"    # J

    .line 612
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Llibcore/io/Memory;->peekInt(JZ)I

    move-result v0

    return v0
.end method

.method private greylist-max-o getLong(J)J
    .registers 5
    .param p1, "a"    # J

    .line 714
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Llibcore/io/Memory;->peekLong(JZ)J

    move-result-wide v0

    return-wide v0
.end method

.method private greylist-max-o getShort(J)S
    .registers 4
    .param p1, "a"    # J

    .line 510
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, v0}, Llibcore/io/Memory;->peekShort(JZ)S

    move-result v0

    return v0
.end method

.method private greylist-max-o ix(I)J
    .registers 6
    .param p1, "i"    # I

    .line 248
    iget-wide v0, p0, Ljava/nio/Buffer;->address:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private greylist-max-o put(JB)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "a"    # J
    .param p3, "x"    # B

    .line 303
    invoke-static {p1, p2, p3}, Llibcore/io/Memory;->pokeByte(JB)V

    .line 304
    return-object p0
.end method

.method private greylist-max-o putChar(JC)Ljava/nio/ByteBuffer;
    .registers 6
    .param p1, "a"    # J
    .param p3, "x"    # C

    .line 445
    int-to-short v0, p3

    iget-boolean v1, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, p2, v0, v1}, Llibcore/io/Memory;->pokeShort(JSZ)V

    .line 446
    return-object p0
.end method

.method private greylist-max-o putDouble(JD)Ljava/nio/ByteBuffer;
    .registers 8
    .param p1, "a"    # J
    .param p3, "x"    # D

    .line 958
    invoke-static {p3, p4}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    .line 959
    .local v0, "y":J
    iget-boolean v2, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {p1, p2, v0, v1, v2}, Llibcore/io/Memory;->pokeLong(JJZ)V

    .line 960
    return-object p0
.end method

.method private greylist-max-o putFloat(JF)Ljava/nio/ByteBuffer;
    .registers 6
    .param p1, "a"    # J
    .param p3, "x"    # F

    .line 854
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 855
    .local v0, "y":I
    iget-boolean v1, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, p2, v0, v1}, Llibcore/io/Memory;->pokeInt(JIZ)V

    .line 856
    return-object p0
.end method

.method private greylist-max-o putInt(JI)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "a"    # J
    .param p3, "x"    # I

    .line 649
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, p3, v0}, Llibcore/io/Memory;->pokeInt(JIZ)V

    .line 650
    return-object p0
.end method

.method private greylist-max-o putLong(JJ)Ljava/nio/ByteBuffer;
    .registers 6
    .param p1, "a"    # J
    .param p3, "x"    # J

    .line 751
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, p3, p4, v0}, Llibcore/io/Memory;->pokeLong(JJZ)V

    .line 752
    return-object p0
.end method

.method private greylist-max-o putShort(JS)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "a"    # J
    .param p3, "x"    # S

    .line 547
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, p2, p3, v0}, Llibcore/io/Memory;->pokeShort(JSZ)V

    .line 548
    return-object p0
.end method


# virtual methods
.method final greylist-max-o _get(I)B
    .registers 3
    .param p1, "i"    # I

    .line 395
    invoke-virtual {p0, p1}, Ljava/nio/DirectByteBuffer;->get(I)B

    move-result v0

    return v0
.end method

.method final greylist-max-o _put(IB)V
    .registers 3
    .param p1, "i"    # I
    .param p2, "b"    # B

    .line 401
    invoke-virtual {p0, p1, p2}, Ljava/nio/DirectByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 402
    return-void
.end method

.method public final blacklist test-api address()J
    .registers 3

    .line 244
    iget-wide v0, p0, Ljava/nio/Buffer;->address:J

    return-wide v0
.end method

.method public final whitelist test-api asCharBuffer()Ljava/nio/CharBuffer;
    .registers 11

    .line 492
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 495
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 496
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 497
    .local v0, "lim":I
    nop

    .line 498
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 499
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x1

    .line 500
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsCharBuffer;

    .line 506
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsCharBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 500
    return-object v1

    .line 493
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asDoubleBuffer()Ljava/nio/DoubleBuffer;
    .registers 11

    .line 1006
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 1009
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 1010
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 1011
    .local v0, "lim":I
    nop

    .line 1012
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 1014
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x3

    .line 1015
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsDoubleBuffer;

    .line 1021
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsDoubleBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 1015
    return-object v1

    .line 1007
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asFloatBuffer()Ljava/nio/FloatBuffer;
    .registers 11

    .line 902
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 905
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 906
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 907
    .local v0, "lim":I
    nop

    .line 908
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 909
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x2

    .line 910
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsFloatBuffer;

    .line 916
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsFloatBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 910
    return-object v1

    .line 903
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asIntBuffer()Ljava/nio/IntBuffer;
    .registers 11

    .line 696
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 699
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 700
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 701
    .local v0, "lim":I
    nop

    .line 702
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 703
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x2

    .line 704
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsIntBuffer;

    .line 710
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsIntBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 704
    return-object v1

    .line 697
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asLongBuffer()Ljava/nio/LongBuffer;
    .registers 11

    .line 798
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 801
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 802
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 803
    .local v0, "lim":I
    nop

    .line 804
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 805
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x3

    .line 806
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsLongBuffer;

    .line 812
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsLongBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 806
    return-object v1

    .line 799
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asReadOnlyBuffer()Ljava/nio/ByteBuffer;
    .registers 10

    .line 230
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_21

    .line 233
    new-instance v1, Ljava/nio/DirectByteBuffer;

    iget-object v2, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 234
    invoke-virtual {p0}, Ljava/nio/Buffer;->markValue()I

    move-result v3

    .line 235
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v4

    .line 236
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v5

    .line 237
    invoke-virtual {p0}, Ljava/nio/Buffer;->capacity()I

    move-result v6

    iget v7, p0, Ljava/nio/ByteBuffer;->offset:I

    const/4 v8, 0x1

    invoke-direct/range {v1 .. v8}, Ljava/nio/DirectByteBuffer;-><init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V

    .line 233
    return-object v1

    .line 231
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api asShortBuffer()Ljava/nio/ShortBuffer;
    .registers 11

    .line 594
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_26

    .line 597
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v7

    .line 598
    .local v7, "off":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 599
    .local v0, "lim":I
    nop

    .line 600
    if-gt v7, v0, :cond_14

    sub-int v1, v0, v7

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    move v9, v1

    .line 601
    .local v9, "rem":I
    shr-int/lit8 v5, v9, 0x1

    .line 602
    .local v5, "size":I
    new-instance v1, Ljava/nio/ByteBufferAsShortBuffer;

    .line 608
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, v5

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Ljava/nio/ByteBufferAsShortBuffer;-><init>(Ljava/nio/ByteBuffer;IIIIILjava/nio/ByteOrder;)V

    .line 602
    return-object v1

    .line 595
    .end local v0    # "lim":I
    .end local v5    # "size":I
    .end local v7    # "off":I
    .end local v9    # "rem":I
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final blacklist attachment()Ljava/lang/Object;
    .registers 2

    .line 170
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    return-object v0
.end method

.method blacklist base()Ljava/lang/Object;
    .registers 2

    .line 180
    const/4 v0, 0x0

    return-object v0
.end method

.method public final greylist cleaner()Lsun/misc/Cleaner;
    .registers 2

    .line 175
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->cleaner:Lsun/misc/Cleaner;

    return-object v0
.end method

.method public final whitelist test-api compact()Ljava/nio/ByteBuffer;
    .registers 9

    .line 365
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_3f

    .line 368
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_39

    .line 371
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 372
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 373
    .local v1, "lim":I
    nop

    .line 374
    if-gt v0, v1, :cond_18

    sub-int v2, v1, v0

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 375
    .local v2, "rem":I
    :goto_19
    iget-object v3, p0, Ljava/nio/ByteBuffer;->hb:[B

    iget v4, p0, Ljava/nio/Buffer;->position:I

    iget v5, p0, Ljava/nio/ByteBuffer;->offset:I

    add-int/2addr v4, v5

    iget-object v5, p0, Ljava/nio/ByteBuffer;->hb:[B

    iget v6, p0, Ljava/nio/ByteBuffer;->offset:I

    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result v7

    invoke-static {v3, v4, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 376
    invoke-virtual {p0, v2}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 377
    invoke-virtual {p0}, Ljava/nio/Buffer;->capacity()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/nio/MappedByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 378
    invoke-virtual {p0}, Ljava/nio/Buffer;->discardMark()V

    .line 379
    return-object p0

    .line 369
    .end local v0    # "pos":I
    .end local v1    # "lim":I
    .end local v2    # "rem":I
    :cond_39
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 366
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final bridge synthetic whitelist compact()Ljava/nio/MappedByteBuffer;
    .registers 2

    .line 0
    invoke-virtual {p0}, Ljava/nio/DirectByteBuffer;->compact()Ljava/nio/ByteBuffer;

    move-result-object v0

    check-cast v0, Ljava/nio/MappedByteBuffer;

    return-object v0
.end method

.method public bridge synthetic whitelist test-api duplicate()Ljava/nio/Buffer;
    .registers 2

    .line 41
    invoke-virtual {p0}, Ljava/nio/DirectByteBuffer;->duplicate()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api duplicate()Ljava/nio/ByteBuffer;
    .registers 2

    .line 41
    invoke-virtual {p0}, Ljava/nio/DirectByteBuffer;->duplicate()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist test-api duplicate()Ljava/nio/MappedByteBuffer;
    .registers 10

    .line 216
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isFreed:Z

    if-nez v0, :cond_22

    .line 219
    new-instance v1, Ljava/nio/DirectByteBuffer;

    iget-object v2, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    .line 220
    invoke-virtual {p0}, Ljava/nio/Buffer;->markValue()I

    move-result v3

    .line 221
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v4

    .line 222
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v5

    .line 223
    invoke-virtual {p0}, Ljava/nio/Buffer;->capacity()I

    move-result v6

    iget v7, p0, Ljava/nio/ByteBuffer;->offset:I

    iget-boolean v8, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    invoke-direct/range {v1 .. v8}, Ljava/nio/DirectByteBuffer;-><init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V

    .line 219
    return-object v1

    .line 217
    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer has been freed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api get()B
    .registers 3

    .line 257
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_13

    .line 260
    invoke-virtual {p0}, Ljava/nio/Buffer;->nextGetIndex()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->get(J)B

    move-result v0

    return v0

    .line 258
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api get(I)B
    .registers 4
    .param p1, "i"    # I

    .line 265
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_13

    .line 268
    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->checkIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->get(J)B

    move-result v0

    return v0

    .line 266
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api get(I[BII)Ljava/nio/ByteBuffer;
    .registers 7
    .param p1, "index"    # I
    .param p2, "dst"    # [B
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 292
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_19

    .line 295
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-static {p1, p4, v0}, Ljava/nio/Buffer;->checkBounds(III)V

    .line 296
    array-length v0, p2

    invoke-static {p3, p4, v0}, Ljava/nio/Buffer;->checkBounds(III)V

    .line 297
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-static {v0, v1, p2, p3, p4}, Llibcore/io/Memory;->peekByteArray(J[BII)V

    .line 299
    return-object p0

    .line 293
    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api get([BII)Ljava/nio/ByteBuffer;
    .registers 9
    .param p1, "dst"    # [B
    .param p2, "dstOffset"    # I
    .param p3, "length"    # I

    .line 274
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_2d

    .line 277
    array-length v0, p1

    invoke-static {p2, p3, v0}, Ljava/nio/Buffer;->checkBounds(III)V

    .line 278
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 279
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 280
    .local v1, "lim":I
    nop

    .line 281
    if-gt v0, v1, :cond_18

    sub-int v2, v1, v0

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 282
    .local v2, "rem":I
    :goto_19
    if-gt p3, v2, :cond_27

    .line 284
    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v3

    invoke-static {v3, v4, p1, p2, p3}, Llibcore/io/Memory;->peekByteArray(J[BII)V

    .line 286
    add-int v3, v0, p3

    iput v3, p0, Ljava/nio/Buffer;->position:I

    .line 287
    return-object p0

    .line 283
    :cond_27
    new-instance v3, Ljava/nio/BufferUnderflowException;

    invoke-direct {v3}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v3

    .line 275
    .end local v0    # "pos":I
    .end local v1    # "lim":I
    .end local v2    # "rem":I
    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getChar()C
    .registers 5

    .line 406
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_28

    .line 409
    iget v0, p0, Ljava/nio/Buffer;->position:I

    add-int/lit8 v0, v0, 0x2

    .line 410
    .local v0, "newPosition":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    if-gt v0, v1, :cond_22

    .line 413
    iget v1, p0, Ljava/nio/Buffer;->position:I

    invoke-direct {p0, v1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v3, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-static {v1, v2, v3}, Llibcore/io/Memory;->peekShort(JZ)S

    move-result v1

    int-to-char v1, v1

    .line 414
    .local v1, "x":C
    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 415
    return v1

    .line 411
    .end local v1    # "x":C
    :cond_22
    new-instance v1, Ljava/nio/BufferUnderflowException;

    invoke-direct {v1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v1

    .line 407
    .end local v0    # "newPosition":I
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getChar(I)C
    .registers 5
    .param p1, "i"    # I

    .line 420
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_18

    .line 423
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    .line 424
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    iget-boolean v2, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Llibcore/io/Memory;->peekShort(JZ)S

    move-result v0

    int-to-char v0, v0

    return v0

    .line 421
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o getCharUnchecked(I)C
    .registers 5
    .param p1, "i"    # I

    .line 429
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 432
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    iget-boolean v2, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Llibcore/io/Memory;->peekShort(JZ)S

    move-result v0

    int-to-char v0, v0

    return v0

    .line 430
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getDouble()D
    .registers 3

    .line 926
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 929
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextGetIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 927
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getDouble(I)D
    .registers 4
    .param p1, "i"    # I

    .line 934
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 937
    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 935
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o getDoubleUnchecked(I)D
    .registers 4
    .param p1, "i"    # I

    .line 942
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_f

    .line 945
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 943
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getFloat()F
    .registers 3

    .line 822
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 825
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextGetIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getFloat(J)F

    move-result v0

    return v0

    .line 823
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getFloat(I)F
    .registers 4
    .param p1, "i"    # I

    .line 830
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 833
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getFloat(J)F

    move-result v0

    return v0

    .line 831
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o getFloatUnchecked(I)F
    .registers 4
    .param p1, "i"    # I

    .line 838
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_f

    .line 841
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getFloat(J)F

    move-result v0

    return v0

    .line 839
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getInt()I
    .registers 3

    .line 617
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 620
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextGetIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getInt(J)I

    move-result v0

    return v0

    .line 618
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getInt(I)I
    .registers 4
    .param p1, "i"    # I

    .line 625
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 628
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getInt(J)I

    move-result v0

    return v0

    .line 626
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o getIntUnchecked(I)I
    .registers 4
    .param p1, "i"    # I

    .line 633
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_f

    .line 636
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getInt(J)I

    move-result v0

    return v0

    .line 634
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getLong()J
    .registers 3

    .line 719
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 722
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextGetIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getLong(J)J

    move-result-wide v0

    return-wide v0

    .line 720
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getLong(I)J
    .registers 4
    .param p1, "i"    # I

    .line 727
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 730
    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getLong(J)J

    move-result-wide v0

    return-wide v0

    .line 728
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o getLongUnchecked(I)J
    .registers 4
    .param p1, "i"    # I

    .line 735
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_f

    .line 738
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getLong(J)J

    move-result-wide v0

    return-wide v0

    .line 736
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getShort()S
    .registers 3

    .line 515
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 518
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextGetIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getShort(J)S

    move-result v0

    return v0

    .line 516
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api getShort(I)S
    .registers 4
    .param p1, "i"    # I

    .line 523
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_14

    .line 526
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getShort(J)S

    move-result v0

    return v0

    .line 524
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o getShortUnchecked(I)S
    .registers 4
    .param p1, "i"    # I

    .line 531
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_f

    .line 534
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/nio/DirectByteBuffer;->getShort(J)S

    move-result v0

    return v0

    .line 532
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o getUnchecked(I[CII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [C
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 437
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 440
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[C
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[C
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekCharArray(J[CIIZ)V

    .line 442
    return-void

    .line 438
    .end local v3    # "dst":[C
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[C
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[C
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[C
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o getUnchecked(I[DII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [D
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 950
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 953
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[D
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[D
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekDoubleArray(J[DIIZ)V

    .line 955
    return-void

    .line 951
    .end local v3    # "dst":[D
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[D
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[D
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[D
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o getUnchecked(I[FII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [F
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 846
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 849
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[F
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[F
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekFloatArray(J[FIIZ)V

    .line 851
    return-void

    .line 847
    .end local v3    # "dst":[F
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[F
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[F
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[F
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o getUnchecked(I[III)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [I
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 641
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 644
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[I
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[I
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekIntArray(J[IIIZ)V

    .line 646
    return-void

    .line 642
    .end local v3    # "dst":[I
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[I
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[I
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[I
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o getUnchecked(I[JII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [J
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 743
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 746
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[J
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[J
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekLongArray(J[JIIZ)V

    .line 748
    return-void

    .line 744
    .end local v3    # "dst":[J
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[J
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[J
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[J
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method greylist-max-o getUnchecked(I[SII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "dst"    # [S
    .param p3, "dstOffset"    # I
    .param p4, "length"    # I

    .line 539
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 542
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "dst":[S
    .end local p3    # "dstOffset":I
    .end local p4    # "length":I
    .local v3, "dst":[S
    .local v4, "dstOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->peekShortArray(J[SIIZ)V

    .line 544
    return-void

    .line 540
    .end local v3    # "dst":[S
    .end local v4    # "dstOffset":I
    .end local v5    # "length":I
    .restart local p2    # "dst":[S
    .restart local p3    # "dstOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "dst":[S
    .end local p3    # "dstOffset":I
    .restart local v3    # "dst":[S
    .restart local v4    # "dstOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final greylist-max-o isAccessible()Z
    .registers 2

    .line 1026
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    return v0
.end method

.method public final whitelist test-api isDirect()Z
    .registers 2

    .line 384
    const/4 v0, 0x1

    return v0
.end method

.method public final whitelist test-api isReadOnly()Z
    .registers 2

    .line 389
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    return v0
.end method

.method public final whitelist test-api put(B)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "x"    # B

    .line 317
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1c

    .line 320
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_16

    .line 323
    invoke-virtual {p0}, Ljava/nio/Buffer;->nextPutIndex()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Ljava/nio/DirectByteBuffer;->put(JB)Ljava/nio/ByteBuffer;

    .line 324
    return-object p0

    .line 321
    :cond_16
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 318
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api put(IB)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # B

    .line 329
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1c

    .line 332
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_16

    .line 335
    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->checkIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->put(JB)Ljava/nio/ByteBuffer;

    .line 336
    return-object p0

    .line 333
    :cond_16
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 330
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "src"    # Ljava/nio/ByteBuffer;

    .line 309
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_b

    .line 312
    invoke-super {p0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 310
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api put([BII)Ljava/nio/ByteBuffer;
    .registers 9
    .param p1, "src"    # [B
    .param p2, "srcOffset"    # I
    .param p3, "length"    # I

    .line 342
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_37

    .line 345
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_31

    .line 348
    array-length v0, p1

    invoke-static {p2, p3, v0}, Ljava/nio/Buffer;->checkBounds(III)V

    .line 349
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 350
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 351
    .local v1, "lim":I
    nop

    .line 352
    if-gt v0, v1, :cond_1c

    sub-int v2, v1, v0

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    .line 353
    .local v2, "rem":I
    :goto_1d
    if-gt p3, v2, :cond_2b

    .line 355
    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v3

    invoke-static {v3, v4, p1, p2, p3}, Llibcore/io/Memory;->pokeByteArray(J[BII)V

    .line 357
    add-int v3, v0, p3

    iput v3, p0, Ljava/nio/Buffer;->position:I

    .line 358
    return-object p0

    .line 354
    :cond_2b
    new-instance v3, Ljava/nio/BufferOverflowException;

    invoke-direct {v3}, Ljava/nio/BufferOverflowException;-><init>()V

    throw v3

    .line 346
    .end local v0    # "pos":I
    .end local v1    # "lim":I
    .end local v2    # "rem":I
    :cond_31
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 343
    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putChar(C)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "x"    # C

    .line 451
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 454
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 457
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Ljava/nio/DirectByteBuffer;->putChar(JC)Ljava/nio/ByteBuffer;

    .line 458
    return-object p0

    .line 455
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 452
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putChar(IC)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # C

    .line 463
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 466
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 469
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putChar(JC)Ljava/nio/ByteBuffer;

    .line 470
    return-object p0

    .line 467
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 464
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o putCharUnchecked(IC)V
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # C

    .line 475
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 478
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putChar(JC)Ljava/nio/ByteBuffer;

    .line 479
    return-void

    .line 476
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putDouble(D)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "x"    # D

    .line 965
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1e

    .line 968
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_18

    .line 971
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1, p2}, Ljava/nio/DirectByteBuffer;->putDouble(JD)Ljava/nio/ByteBuffer;

    .line 972
    return-object p0

    .line 969
    :cond_18
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 966
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putDouble(ID)Ljava/nio/ByteBuffer;
    .registers 6
    .param p1, "i"    # I
    .param p2, "x"    # D

    .line 977
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1e

    .line 980
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_18

    .line 983
    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2, p3}, Ljava/nio/DirectByteBuffer;->putDouble(JD)Ljava/nio/ByteBuffer;

    .line 984
    return-object p0

    .line 981
    :cond_18
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 978
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o putDoubleUnchecked(ID)V
    .registers 6
    .param p1, "i"    # I
    .param p2, "x"    # D

    .line 989
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 992
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2, p3}, Ljava/nio/DirectByteBuffer;->putDouble(JD)Ljava/nio/ByteBuffer;

    .line 993
    return-void

    .line 990
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putFloat(F)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "x"    # F

    .line 861
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 864
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 867
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Ljava/nio/DirectByteBuffer;->putFloat(JF)Ljava/nio/ByteBuffer;

    .line 868
    return-object p0

    .line 865
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 862
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putFloat(IF)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # F

    .line 873
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 876
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 879
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putFloat(JF)Ljava/nio/ByteBuffer;

    .line 880
    return-object p0

    .line 877
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 874
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o putFloatUnchecked(IF)V
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # F

    .line 885
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 888
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putFloat(JF)Ljava/nio/ByteBuffer;

    .line 889
    return-void

    .line 886
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putInt(I)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "x"    # I

    .line 655
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 658
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 661
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Ljava/nio/DirectByteBuffer;->putInt(JI)Ljava/nio/ByteBuffer;

    .line 662
    return-object p0

    .line 659
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 656
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putInt(II)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # I

    .line 667
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 670
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 673
    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putInt(JI)Ljava/nio/ByteBuffer;

    .line 674
    return-object p0

    .line 671
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 668
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o putIntUnchecked(II)V
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # I

    .line 679
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 682
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putInt(JI)Ljava/nio/ByteBuffer;

    .line 683
    return-void

    .line 680
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putLong(IJ)Ljava/nio/ByteBuffer;
    .registers 6
    .param p1, "i"    # I
    .param p2, "x"    # J

    .line 769
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1e

    .line 772
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_18

    .line 775
    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2, p3}, Ljava/nio/DirectByteBuffer;->putLong(JJ)Ljava/nio/ByteBuffer;

    .line 776
    return-object p0

    .line 773
    :cond_18
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 770
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putLong(J)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "x"    # J

    .line 757
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1e

    .line 760
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_18

    .line 763
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1, p2}, Ljava/nio/DirectByteBuffer;->putLong(JJ)Ljava/nio/ByteBuffer;

    .line 764
    return-object p0

    .line 761
    :cond_18
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 758
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o putLongUnchecked(IJ)V
    .registers 6
    .param p1, "i"    # I
    .param p2, "x"    # J

    .line 781
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 784
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2, p3}, Ljava/nio/DirectByteBuffer;->putLong(JJ)Ljava/nio/ByteBuffer;

    .line 785
    return-void

    .line 782
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putShort(IS)Ljava/nio/ByteBuffer;
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # S

    .line 565
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 568
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 571
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Ljava/nio/Buffer;->checkIndex(II)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putShort(JS)Ljava/nio/ByteBuffer;

    .line 572
    return-object p0

    .line 569
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 566
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api putShort(S)Ljava/nio/ByteBuffer;
    .registers 4
    .param p1, "x"    # S

    .line 553
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1d

    .line 556
    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    if-nez v0, :cond_17

    .line 559
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->nextPutIndex(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Ljava/nio/DirectByteBuffer;->putShort(JS)Ljava/nio/ByteBuffer;

    .line 560
    return-object p0

    .line 557
    :cond_17
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0

    .line 554
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o putShortUnchecked(IS)V
    .registers 5
    .param p1, "i"    # I
    .param p2, "x"    # S

    .line 577
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_e

    .line 580
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p2}, Ljava/nio/DirectByteBuffer;->putShort(JS)Ljava/nio/ByteBuffer;

    .line 581
    return-void

    .line 578
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o putUnchecked(I[CII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [C
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 483
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 486
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[C
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[C
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeCharArray(J[CIIZ)V

    .line 488
    return-void

    .line 484
    .end local v3    # "src":[C
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[C
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[C
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[C
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o putUnchecked(I[DII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [D
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 997
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 1000
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[D
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[D
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeDoubleArray(J[DIIZ)V

    .line 1002
    return-void

    .line 998
    .end local v3    # "src":[D
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[D
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[D
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[D
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o putUnchecked(I[FII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [F
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 893
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 896
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[F
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[F
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeFloatArray(J[FIIZ)V

    .line 898
    return-void

    .line 894
    .end local v3    # "src":[F
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[F
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[F
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[F
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o putUnchecked(I[III)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [I
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 687
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 690
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[I
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[I
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeIntArray(J[IIIZ)V

    .line 692
    return-void

    .line 688
    .end local v3    # "src":[I
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[I
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[I
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[I
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method final greylist-max-o putUnchecked(I[JII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [J
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 789
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 792
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[J
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[J
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeLongArray(J[JIIZ)V

    .line 794
    return-void

    .line 790
    .end local v3    # "src":[J
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[J
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[J
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[J
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method greylist-max-o putUnchecked(I[SII)V
    .registers 12
    .param p1, "pos"    # I
    .param p2, "src"    # [S
    .param p3, "srcOffset"    # I
    .param p4, "length"    # I

    .line 585
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_15

    .line 588
    invoke-direct {p0, p1}, Ljava/nio/DirectByteBuffer;->ix(I)J

    move-result-wide v1

    iget-boolean v0, p0, Ljava/nio/ByteBuffer;->nativeByteOrder:Z

    xor-int/lit8 v6, v0, 0x1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .end local p2    # "src":[S
    .end local p3    # "srcOffset":I
    .end local p4    # "length":I
    .local v3, "src":[S
    .local v4, "srcOffset":I
    .local v5, "length":I
    invoke-static/range {v1 .. v6}, Llibcore/io/Memory;->pokeShortArray(J[SIIZ)V

    .line 590
    return-void

    .line 586
    .end local v3    # "src":[S
    .end local v4    # "srcOffset":I
    .end local v5    # "length":I
    .restart local p2    # "src":[S
    .restart local p3    # "srcOffset":I
    .restart local p4    # "length":I
    :cond_15
    move-object v3, p2

    move v4, p3

    .end local p2    # "src":[S
    .end local p3    # "srcOffset":I
    .restart local v3    # "src":[S
    .restart local v4    # "srcOffset":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "buffer is inaccessible"

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final greylist-max-o test-api setAccessible(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 1031
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iput-boolean p1, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    .line 1032
    return-void
.end method

.method public bridge synthetic whitelist test-api slice()Ljava/nio/Buffer;
    .registers 2

    .line 41
    invoke-virtual {p0}, Ljava/nio/DirectByteBuffer;->slice()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api slice(II)Ljava/nio/Buffer;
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

    .line 41
    invoke-virtual {p0, p1, p2}, Ljava/nio/DirectByteBuffer;->slice(II)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic whitelist test-api slice()Ljava/nio/ByteBuffer;
    .registers 2

    .line 41
    invoke-virtual {p0}, Ljava/nio/DirectByteBuffer;->slice()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api slice(II)Ljava/nio/ByteBuffer;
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

    .line 41
    invoke-virtual {p0, p1, p2}, Ljava/nio/DirectByteBuffer;->slice(II)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public final blacklist test-api slice()Ljava/nio/MappedByteBuffer;
    .registers 12

    .line 185
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_28

    .line 188
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 189
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 190
    .local v1, "lim":I
    nop

    .line 191
    if-gt v0, v1, :cond_14

    sub-int v2, v1, v0

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    move v7, v2

    .line 192
    .local v7, "rem":I
    iget v2, p0, Ljava/nio/ByteBuffer;->offset:I

    add-int v9, v0, v2

    .line 193
    .local v9, "off":I
    nop

    .line 194
    new-instance v3, Ljava/nio/DirectByteBuffer;

    iget-object v4, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    const/4 v6, 0x0

    iget-boolean v10, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    const/4 v5, -0x1

    move v8, v7

    invoke-direct/range {v3 .. v10}, Ljava/nio/DirectByteBuffer;-><init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V

    return-object v3

    .line 186
    .end local v0    # "pos":I
    .end local v1    # "lim":I
    .end local v7    # "rem":I
    .end local v9    # "off":I
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "buffer is inaccessible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api slice(II)Ljava/nio/MappedByteBuffer;
    .registers 12
    .param p1, "index"    # I
    .param p2, "length"    # I

    .line 199
    iget-object v0, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget-boolean v0, v0, Ljava/nio/DirectByteBuffer$MemoryRef;->isAccessible:Z

    if-eqz v0, :cond_1f

    .line 202
    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-static {p1, p2, v0}, Ljava/util/Objects;->checkFromIndexSize(III)I

    .line 203
    new-instance v1, Ljava/nio/DirectByteBuffer;

    iget-object v2, p0, Ljava/nio/DirectByteBuffer;->memoryRef:Ljava/nio/DirectByteBuffer$MemoryRef;

    iget v0, p0, Ljava/nio/ByteBuffer;->offset:I

    add-int v7, p1, v0

    iget-boolean v8, p0, Ljava/nio/ByteBuffer;->isReadOnly:Z

    const/4 v3, -0x1

    const/4 v4, 0x0

    move v6, p2

    move v5, p2

    .end local p2    # "length":I
    .local v5, "length":I
    invoke-direct/range {v1 .. v8}, Ljava/nio/DirectByteBuffer;-><init>(Ljava/nio/DirectByteBuffer$MemoryRef;IIIIIZ)V

    return-object v1

    .line 200
    .end local v5    # "length":I
    .restart local p2    # "length":I
    :cond_1f
    move v5, p2

    .end local p2    # "length":I
    .restart local v5    # "length":I
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "buffer is inaccessible"

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
