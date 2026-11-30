.class abstract Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "AbstractBufferedEncoder"
.end annotation


# instance fields
.field final blacklist buffer:[B

.field final blacklist limit:I

.field blacklist position:I

.field blacklist totalBytesWritten:I


# direct methods
.method constructor blacklist <init>(I)V
    .registers 4
    .param p1, "bufferSize"    # I

    .line 2178
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream-IA;)V

    .line 2179
    if-ltz p1, :cond_16

    .line 2186
    const/16 v0, 0x14

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    .line 2187
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    array-length v0, v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    .line 2188
    return-void

    .line 2180
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bufferSize must be >= 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method final blacklist buffer(B)V
    .registers 4
    .param p1, "value"    # B

    .line 2207
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2208
    .local v0, "position":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    aput-byte p1, v1, v0

    .line 2210
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2211
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2212
    return-void
.end method

.method final blacklist bufferFixed32NoTag(I)V
    .registers 6
    .param p1, "value"    # I

    .line 2306
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2307
    .local v0, "position":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "position":I
    .local v2, "position":I
    int-to-byte v3, p1

    aput-byte v3, v1, v0

    .line 2308
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .local v1, "position":I
    shr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 2309
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "position":I
    .restart local v2    # "position":I
    shr-int/lit8 v3, p1, 0x10

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    .line 2310
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .restart local v1    # "position":I
    shr-int/lit8 v3, p1, 0x18

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 2311
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2312
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2313
    return-void
.end method

.method final blacklist bufferFixed64NoTag(J)V
    .registers 9
    .param p1, "value"    # J

    .line 2320
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2321
    .local v0, "position":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "position":I
    .local v2, "position":I
    long-to-int v3, p1

    int-to-byte v3, v3

    aput-byte v3, v1, v0

    .line 2322
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .local v1, "position":I
    const/16 v3, 0x8

    shr-long v4, p1, v3

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    .line 2323
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "position":I
    .restart local v2    # "position":I
    const/16 v4, 0x10

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 2324
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .restart local v1    # "position":I
    const/16 v4, 0x18

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    .line 2325
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "position":I
    .restart local v2    # "position":I
    const/16 v4, 0x20

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 2326
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .restart local v1    # "position":I
    const/16 v4, 0x28

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    .line 2327
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v2, v1, 0x1

    .end local v1    # "position":I
    .restart local v2    # "position":I
    const/16 v4, 0x30

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 2328
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    add-int/lit8 v1, v2, 0x1

    .end local v2    # "position":I
    .restart local v1    # "position":I
    const/16 v4, 0x38

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    .line 2329
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2330
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr v0, v3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2331
    return-void
.end method

.method final blacklist bufferInt32NoTag(I)V
    .registers 4
    .param p1, "value"    # I

    .line 2227
    if-ltz p1, :cond_6

    .line 2228
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    goto :goto_a

    .line 2231
    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt64NoTag(J)V

    .line 2233
    :goto_a
    return-void
.end method

.method final blacklist bufferTag(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "wireType"    # I

    .line 2219
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    .line 2220
    return-void
.end method

.method final blacklist bufferUInt32NoTag(I)V
    .registers 8
    .param p1, "value"    # I

    .line 2240
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->-$$Nest$sfgetHAS_UNSAFE_ARRAY_OPERATIONS()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 2241
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v0, v0

    .line 2243
    .local v0, "originalPos":J
    :goto_9
    and-int/lit8 v2, p1, -0x80

    .line 2247
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    .line 2243
    if-nez v2, :cond_27

    .line 2244
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v4, v2

    int-to-byte v2, p1

    invoke-static {v3, v4, v5, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 2245
    nop

    .line 2251
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v2, v2

    sub-long/2addr v2, v0

    long-to-int v2, v2

    .line 2252
    .local v2, "delta":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr v3, v2

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2253
    .end local v0    # "originalPos":J
    .end local v2    # "delta":I
    nop

    .line 2266
    return-void

    .line 2247
    .restart local v0    # "originalPos":J
    :cond_27
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v4, v2

    or-int/lit16 v2, p1, 0x80

    int-to-byte v2, v2

    invoke-static {v3, v4, v5, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 2248
    ushr-int/lit8 p1, p1, 0x7

    goto :goto_9

    .line 2255
    .end local v0    # "originalPos":J
    :cond_37
    :goto_37
    and-int/lit8 v0, p1, -0x80

    .line 2260
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    .line 2255
    if-nez v0, :cond_4d

    .line 2256
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-byte v2, p1

    aput-byte v2, v1, v0

    .line 2257
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2258
    return-void

    .line 2260
    :cond_4d
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    or-int/lit16 v2, p1, 0x80

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 2261
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2262
    ushr-int/lit8 p1, p1, 0x7

    goto :goto_37
.end method

.method final blacklist bufferUInt64NoTag(J)V
    .registers 14
    .param p1, "value"    # J

    .line 2273
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->-$$Nest$sfgetHAS_UNSAFE_ARRAY_OPERATIONS()Z

    move-result v0

    const/4 v1, 0x7

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x80

    if-eqz v0, :cond_3f

    .line 2274
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v6, v0

    .line 2276
    .local v6, "originalPos":J
    :goto_e
    and-long v8, p1, v4

    cmp-long v0, v8, v2

    .line 2280
    iget-object v8, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    .line 2276
    if-nez v0, :cond_2f

    .line 2277
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v0, v0

    long-to-int v2, p1

    int-to-byte v2, v2

    invoke-static {v8, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 2278
    nop

    .line 2284
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v0, v0

    sub-long/2addr v0, v6

    long-to-int v0, v0

    .line 2285
    .local v0, "delta":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2286
    .end local v0    # "delta":I
    .end local v6    # "originalPos":J
    nop

    .line 2299
    return-void

    .line 2280
    .restart local v6    # "originalPos":J
    :cond_2f
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v9, v0, 0x1

    iput v9, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    int-to-long v9, v0

    long-to-int v0, p1

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-static {v8, v9, v10, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 2281
    ushr-long/2addr p1, v1

    goto :goto_e

    .line 2288
    .end local v6    # "originalPos":J
    :cond_3f
    :goto_3f
    and-long v6, p1, v4

    cmp-long v0, v6, v2

    .line 2293
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    .line 2288
    if-nez v0, :cond_58

    .line 2289
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    long-to-int v1, p1

    int-to-byte v1, v1

    aput-byte v1, v6, v0

    .line 2290
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2291
    return-void

    .line 2293
    :cond_58
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    long-to-int v7, p1

    or-int/lit16 v7, v7, 0x80

    int-to-byte v7, v7

    aput-byte v7, v6, v0

    .line 2294
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2295
    ushr-long/2addr p1, v1

    goto :goto_3f
.end method

.method public final blacklist getTotalBytesWritten()I
    .registers 2

    .line 2199
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    return v0
.end method

.method public final blacklist spaceLeft()I
    .registers 3

    .line 2192
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "spaceLeft() can only be called on CodedOutputStreams that are writing to a flat array or ByteBuffer."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
