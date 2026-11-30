.class public Ljdk/internal/foreign/SegmentFactories;
.super Ljava/lang/Object;
.source "SegmentFactories.java"


# static fields
.field private static final blacklist MAX_MALLOC_ALIGN:J

.field private static final blacklist UNSAFE:Ljdk/internal/misc/Unsafe;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetUNSAFE()Ljdk/internal/misc/Unsafe;
    .registers 1

    .line 0
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 43
    sget v0, Ljdk/internal/misc/Unsafe;->ADDRESS_SIZE:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_8

    const-wide/16 v0, 0x8

    goto :goto_a

    :cond_8
    const-wide/16 v0, 0x10

    :goto_a
    sput-wide v0, Ljdk/internal/foreign/SegmentFactories;->MAX_MALLOC_ALIGN:J

    .line 45
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist allocateMemoryWrapper(J)J
    .registers 4
    .param p0, "size"    # J

    .line 256
    :try_start_0
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0, p0, p1}, Ljdk/internal/misc/Unsafe;->allocateMemory(J)J

    move-result-wide v0
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_6} :catch_7

    return-wide v0

    .line 257
    :catch_7
    move-exception v0

    .line 258
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/OutOfMemoryError;

    invoke-direct {v1}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw v1
.end method

.method private static blacklist allocateNativeInternal(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)J
    .registers 16
    .param p0, "byteSize"    # J
    .param p2, "byteAlignment"    # J
    .param p4, "sessionImpl"    # Ljdk/internal/foreign/MemorySessionImpl;
    .param p5, "shouldReserve"    # Z
    .param p6, "init"    # Z

    .line 184
    invoke-static {}, Ljdk/internal/foreign/SegmentFactories;->ensureInitialized()V

    .line 185
    invoke-static {p0, p1, p2, p3}, Ljdk/internal/foreign/Utils;->checkAllocationSizeAndAlign(JJ)V

    .line 186
    invoke-virtual {p4}, Ljdk/internal/foreign/MemorySessionImpl;->checkValidState()V

    .line 187
    invoke-static {}, Ljdk/internal/misc/VM;->isDirectMemoryPageAligned()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 188
    sget-object v0, Ljdk/internal/foreign/AbstractMemorySegmentImpl;->NIO_ACCESS:Ljdk/internal/access/JavaNioAccess;

    invoke-interface {v0}, Ljdk/internal/access/JavaNioAccess;->pageSize()I

    move-result v0

    int-to-long v0, v0

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 191
    :cond_1a
    if-eqz p6, :cond_23

    const-wide/16 v0, 0x8

    invoke-static {p0, p1, v0, v1}, Ljdk/internal/foreign/Utils;->alignUp(JJ)J

    move-result-wide v0

    goto :goto_24

    :cond_23
    move-wide v0, p0

    .line 193
    .local v0, "alignedSize":J
    :goto_24
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_58

    .line 198
    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 203
    sget-wide v2, Ljdk/internal/foreign/SegmentFactories;->MAX_MALLOC_ALIGN:J

    cmp-long v2, p2, v2

    if-lez v2, :cond_44

    .line 204
    add-long v2, v0, p2

    sget-wide v4, Ljdk/internal/foreign/SegmentFactories;->MAX_MALLOC_ALIGN:J

    sub-long/2addr v2, v4

    .line 212
    .local v2, "allocationSize":J
    invoke-static {v2, v3}, Ljdk/internal/foreign/SegmentFactories;->allocateMemoryWrapper(J)J

    move-result-wide v4

    .line 213
    .local v4, "allocationBase":J
    invoke-static {v4, v5, p2, p3}, Ljdk/internal/foreign/Utils;->alignUp(JJ)J

    move-result-wide v6

    .local v6, "result":J
    goto :goto_4a

    .line 215
    .end local v2    # "allocationSize":J
    .end local v4    # "allocationBase":J
    .end local v6    # "result":J
    :cond_44
    move-wide v2, v0

    .line 223
    .restart local v2    # "allocationSize":J
    invoke-static {v2, v3}, Ljdk/internal/foreign/SegmentFactories;->allocateMemoryWrapper(J)J

    move-result-wide v4

    .line 224
    .restart local v4    # "allocationBase":J
    move-wide v6, v4

    .line 227
    .restart local v6    # "result":J
    :goto_4a
    if-eqz p6, :cond_4f

    .line 228
    invoke-static {v6, v7, v0, v1}, Ljdk/internal/foreign/SegmentFactories;->initNativeMemory(JJ)V

    .line 230
    :cond_4f
    new-instance v8, Ljdk/internal/foreign/SegmentFactories$1;

    invoke-direct {v8, v4, v5}, Ljdk/internal/foreign/SegmentFactories$1;-><init>(J)V

    invoke-virtual {p4, v8}, Ljdk/internal/foreign/MemorySessionImpl;->addOrCleanupIfFail(Ljdk/internal/foreign/MemorySessionImpl$ResourceList$ResourceCleanup;)V

    .line 243
    return-wide v6

    .line 194
    .end local v2    # "allocationSize":J
    .end local v4    # "allocationBase":J
    .end local v6    # "result":J
    :cond_58
    new-instance v2, Ljava/lang/OutOfMemoryError;

    invoke-direct {v2}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw v2
.end method

.method public static blacklist allocateNativeSegment(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)Ljdk/internal/foreign/NativeMemorySegmentImpl;
    .registers 15
    .param p0, "byteSize"    # J
    .param p2, "byteAlignment"    # J
    .param p4, "sessionImpl"    # Ljdk/internal/foreign/MemorySessionImpl;
    .param p5, "shouldReserve"    # Z
    .param p6, "init"    # Z

    .line 178
    invoke-static/range {p0 .. p6}, Ljdk/internal/foreign/SegmentFactories;->allocateNativeInternal(JJLjdk/internal/foreign/MemorySessionImpl;ZZ)J

    move-result-wide v0

    .line 179
    move-wide v2, p2

    move v4, p5

    move v5, p6

    .end local p2    # "byteAlignment":J
    .end local p5    # "shouldReserve":Z
    .end local p6    # "init":Z
    .local v0, "address":J
    .local v2, "byteAlignment":J
    .local v4, "shouldReserve":Z
    .local v5, "init":Z
    move-object p6, p4

    move-wide p3, p0

    .end local p0    # "byteSize":J
    .end local p4    # "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    .local p3, "byteSize":J
    .local p6, "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    new-instance p0, Ljdk/internal/foreign/NativeMemorySegmentImpl;

    const/4 p5, 0x0

    move-wide p1, v0

    .end local v0    # "address":J
    .local p1, "address":J
    invoke-direct/range {p0 .. p6}, Ljdk/internal/foreign/NativeMemorySegmentImpl;-><init>(JJZLjdk/internal/foreign/MemorySessionImpl;)V

    move-object p5, p0

    move-wide v6, p3

    move-object p4, p6

    move-wide p2, p1

    move-wide p0, v6

    .end local p1    # "address":J
    .end local p3    # "byteSize":J
    .end local p6    # "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    .restart local p0    # "byteSize":J
    .local p2, "address":J
    .restart local p4    # "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    return-object p5
.end method

.method private static blacklist ensureInitialized()V
    .registers 1

    .line 292
    sget-object v0, Ljava/lang/foreign/MemorySegment;->NULL:Ljava/lang/foreign/MemorySegment;

    .line 293
    .local v0, "segment":Ljava/lang/foreign/MemorySegment;
    return-void
.end method

.method private static blacklist initNativeMemory(JJ)V
    .registers 10
    .param p0, "address"    # J
    .param p2, "byteSize"    # J

    .line 247
    const-wide/16 v0, 0x0

    .local v0, "i":J
    :goto_2
    cmp-long v2, v0, p2

    if-gez v2, :cond_11

    .line 250
    add-long v2, p0, v0

    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v4, v5}, Ljdk/internal/foreign/SegmentFactories;->putLongUnaligned(JJ)V

    .line 247
    const-wide/16 v2, 0x8

    add-long/2addr v0, v2

    goto :goto_2

    :cond_11
    nop

    .line 252
    .end local v0    # "i":J
    return-void
.end method

.method public static blacklist makeNativeSegmentUnchecked(JJ)Ljdk/internal/foreign/NativeMemorySegmentImpl;
    .registers 11
    .param p0, "min"    # J
    .param p2, "byteSize"    # J

    .line 76
    invoke-static {}, Ljdk/internal/foreign/SegmentFactories;->ensureInitialized()V

    .line 77
    new-instance v0, Ljdk/internal/foreign/NativeMemorySegmentImpl;

    const/4 v5, 0x0

    sget-object v6, Ljdk/internal/foreign/MemorySessionImpl;->GLOBAL_SESSION:Ljdk/internal/foreign/MemorySessionImpl;

    move-wide v1, p0

    move-wide v3, p2

    .end local p0    # "min":J
    .end local p2    # "byteSize":J
    .local v1, "min":J
    .local v3, "byteSize":J
    invoke-direct/range {v0 .. v6}, Ljdk/internal/foreign/NativeMemorySegmentImpl;-><init>(JJZLjdk/internal/foreign/MemorySessionImpl;)V

    return-object v0
.end method

.method public static blacklist makeNativeSegmentUnchecked(JJLjdk/internal/foreign/MemorySessionImpl;ZLjava/lang/Runnable;)Ljdk/internal/foreign/NativeMemorySegmentImpl;
    .registers 14
    .param p0, "min"    # J
    .param p2, "byteSize"    # J
    .param p4, "sessionImpl"    # Ljdk/internal/foreign/MemorySessionImpl;
    .param p5, "readOnly"    # Z
    .param p6, "action"    # Ljava/lang/Runnable;

    .line 54
    invoke-static {}, Ljdk/internal/foreign/SegmentFactories;->ensureInitialized()V

    .line 55
    if-nez p6, :cond_9

    .line 56
    invoke-virtual {p4}, Ljdk/internal/foreign/MemorySessionImpl;->checkValidState()V

    goto :goto_c

    .line 58
    :cond_9
    invoke-virtual {p4, p6}, Ljdk/internal/foreign/MemorySessionImpl;->addCloseAction(Ljava/lang/Runnable;)V

    .line 60
    :goto_c
    new-instance v0, Ljdk/internal/foreign/NativeMemorySegmentImpl;

    move-wide v1, p0

    move-wide v3, p2

    move-object v6, p4

    move v5, p5

    .end local p0    # "min":J
    .end local p2    # "byteSize":J
    .end local p4    # "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    .end local p5    # "readOnly":Z
    .local v1, "min":J
    .local v3, "byteSize":J
    .local v5, "readOnly":Z
    .local v6, "sessionImpl":Ljdk/internal/foreign/MemorySessionImpl;
    invoke-direct/range {v0 .. v6}, Ljdk/internal/foreign/NativeMemorySegmentImpl;-><init>(JJZLjdk/internal/foreign/MemorySessionImpl;)V

    return-object v0
.end method

.method public static blacklist putLongParts(JBBBBBBBB)V
    .registers 13
    .param p0, "offset"    # J
    .param p2, "i0"    # B
    .param p3, "i1"    # B
    .param p4, "i2"    # B
    .param p5, "i3"    # B
    .param p6, "i4"    # B
    .param p7, "i5"    # B
    .param p8, "i6"    # B
    .param p9, "i7"    # B

    .line 326
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x0

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p2}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 327
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x1

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p3}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 328
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x2

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p4}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 329
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x3

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p5}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 330
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x4

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p6}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 331
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x5

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p7}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 332
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x6

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p8}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 333
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x7

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p9}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 334
    return-void
.end method

.method public static blacklist putLongParts(JII)V
    .registers 7
    .param p0, "offset"    # J
    .param p2, "i0"    # I
    .param p3, "i1"    # I

    .line 342
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x0

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p2}, Ljdk/internal/misc/Unsafe;->putInt(JI)V

    .line 343
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x4

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p3}, Ljdk/internal/misc/Unsafe;->putInt(JI)V

    .line 344
    return-void
.end method

.method public static blacklist putLongParts(JSSSS)V
    .registers 9
    .param p0, "offset"    # J
    .param p2, "i0"    # S
    .param p3, "i1"    # S
    .param p4, "i2"    # S
    .param p5, "i3"    # S

    .line 336
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x0

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p2}, Ljdk/internal/misc/Unsafe;->putShort(JS)V

    .line 337
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x2

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p3}, Ljdk/internal/misc/Unsafe;->putShort(JS)V

    .line 338
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x4

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p4}, Ljdk/internal/misc/Unsafe;->putShort(JS)V

    .line 339
    sget-object v0, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-wide/16 v1, 0x6

    add-long/2addr v1, p0

    invoke-virtual {v0, v1, v2, p5}, Ljdk/internal/misc/Unsafe;->putShort(JS)V

    .line 340
    return-void
.end method

.method private static blacklist putLongUnaligned(JJ)V
    .registers 16
    .param p0, "offset"    # J
    .param p2, "x"    # J

    .line 297
    move-wide v10, p2

    const-wide/16 v2, 0x7

    and-long/2addr v2, p0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_10

    .line 298
    sget-object v2, Ljdk/internal/foreign/SegmentFactories;->UNSAFE:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2, p0, p1, p2, p3}, Ljdk/internal/misc/Unsafe;->putLong(JJ)V

    goto :goto_76

    .line 299
    :cond_10
    const-wide/16 v2, 0x3

    and-long/2addr v2, p0

    cmp-long v2, v2, v4

    const/16 v3, 0x20

    const/4 v6, 0x0

    if-nez v2, :cond_24

    .line 300
    shr-long v4, v10, v6

    long-to-int v2, v4

    ushr-long v3, v10, v3

    long-to-int v3, v3

    invoke-static {p0, p1, v2, v3}, Ljdk/internal/foreign/SegmentFactories;->putLongParts(JII)V

    goto :goto_76

    .line 303
    :cond_24
    const-wide/16 v7, 0x1

    and-long/2addr v7, p0

    cmp-long v2, v7, v4

    const/16 v4, 0x30

    const/16 v5, 0x10

    if-nez v2, :cond_48

    .line 304
    ushr-long v6, v10, v6

    long-to-int v2, v6

    int-to-short v2, v2

    ushr-long v5, v10, v5

    long-to-int v5, v5

    int-to-short v5, v5

    ushr-long v6, v10, v3

    long-to-int v3, v6

    int-to-short v3, v3

    ushr-long v6, v10, v4

    long-to-int v4, v6

    int-to-short v4, v4

    move v0, v4

    move v4, v3

    move v3, v5

    move v5, v0

    move-wide v0, p0

    invoke-static/range {v0 .. v5}, Ljdk/internal/foreign/SegmentFactories;->putLongParts(JSSSS)V

    goto :goto_76

    .line 310
    :cond_48
    ushr-long v0, v10, v6

    long-to-int v0, v0

    int-to-byte v2, v0

    const/16 v0, 0x8

    ushr-long v0, v10, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    ushr-long v5, v10, v5

    long-to-int v1, v5

    int-to-byte v1, v1

    const/16 v5, 0x18

    ushr-long v5, v10, v5

    long-to-int v5, v5

    int-to-byte v5, v5

    ushr-long v6, v10, v3

    long-to-int v3, v6

    int-to-byte v6, v3

    const/16 v3, 0x28

    ushr-long v7, v10, v3

    long-to-int v3, v7

    int-to-byte v7, v3

    ushr-long v3, v10, v4

    long-to-int v3, v3

    int-to-byte v8, v3

    const/16 v3, 0x38

    ushr-long v3, v10, v3

    long-to-int v3, v3

    int-to-byte v9, v3

    move v3, v0

    move v4, v1

    move-wide v0, p0

    invoke-static/range {v0 .. v9}, Ljdk/internal/foreign/SegmentFactories;->putLongParts(JBBBBBBBB)V

    .line 320
    :goto_76
    return-void
.end method
