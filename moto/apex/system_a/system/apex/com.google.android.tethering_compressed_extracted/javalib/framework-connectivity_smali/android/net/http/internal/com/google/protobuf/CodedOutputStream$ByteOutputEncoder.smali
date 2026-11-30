.class final Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ByteOutputEncoder"
.end annotation


# instance fields
.field private final blacklist out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ByteOutput;I)V
    .registers 5
    .param p1, "out"    # Landroid/net/http/internal/com/google/protobuf/ByteOutput;
    .param p2, "bufferSize"    # I

    .line 2343
    invoke-direct {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;-><init>(I)V

    .line 2344
    if-eqz p1, :cond_8

    .line 2347
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    .line 2348
    return-void

    .line 2345
    :cond_8
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "out"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist doFlush()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2631
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;->write([BII)V

    .line 2632
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2633
    return-void
.end method

.method private blacklist flushIfNotAvailable(I)V
    .registers 4
    .param p1, "requiredSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2625
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    sub-int/2addr v0, v1

    if-ge v0, p1, :cond_a

    .line 2626
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->doFlush()V

    .line 2628
    :cond_a
    return-void
.end method


# virtual methods
.method public blacklist flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2588
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    if-lez v0, :cond_7

    .line 2590
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->doFlush()V

    .line 2592
    :cond_7
    return-void
.end method

.method public blacklist write(B)V
    .registers 4
    .param p1, "value"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2484
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->limit:I

    if-ne v0, v1, :cond_9

    .line 2485
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->doFlush()V

    .line 2488
    :cond_9
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->buffer(B)V

    .line 2489
    return-void
.end method

.method public blacklist write(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2610
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flush()V

    .line 2611
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 2612
    .local v0, "length":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;->write(Ljava/nio/ByteBuffer;)V

    .line 2613
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2614
    return-void
.end method

.method public blacklist write([BII)V
    .registers 5
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2596
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flush()V

    .line 2597
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;->write([BII)V

    .line 2598
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v0, p3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2599
    return-void
.end method

.method public blacklist writeBool(IZ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2392
    const/16 v0, 0xb

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2393
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2394
    int-to-byte v0, p2

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->buffer(B)V

    .line 2395
    return-void
.end method

.method public blacklist writeByteArray(I[B)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2411
    const/4 v0, 0x0

    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeByteArray(I[BII)V

    .line 2412
    return-void
.end method

.method public blacklist writeByteArray(I[BII)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2418
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2419
    invoke-virtual {p0, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeByteArrayNoTag([BII)V

    .line 2420
    return-void
.end method

.method public blacklist writeByteArrayNoTag([BII)V
    .registers 4
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2437
    invoke-virtual {p0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2438
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->write([BII)V

    .line 2439
    return-void
.end method

.method public blacklist writeByteBuffer(ILjava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2424
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2425
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2426
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeRawBytes(Ljava/nio/ByteBuffer;)V

    .line 2427
    return-void
.end method

.method public blacklist writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2405
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2406
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 2407
    return-void
.end method

.method public blacklist writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2431
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2432
    invoke-virtual {p1, p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 2433
    return-void
.end method

.method public blacklist writeFixed32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2371
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2372
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2373
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferFixed32NoTag(I)V

    .line 2374
    return-void
.end method

.method public blacklist writeFixed32NoTag(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2509
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2510
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferFixed32NoTag(I)V

    .line 2511
    return-void
.end method

.method public blacklist writeFixed64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2385
    const/16 v0, 0x12

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2386
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2387
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferFixed64NoTag(J)V

    .line 2388
    return-void
.end method

.method public blacklist writeFixed64NoTag(J)V
    .registers 4
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2521
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2522
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferFixed64NoTag(J)V

    .line 2523
    return-void
.end method

.method public blacklist writeInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2357
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2358
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2359
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferInt32NoTag(I)V

    .line 2360
    return-void
.end method

.method public blacklist writeInt32NoTag(I)V
    .registers 4
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2493
    if-ltz p1, :cond_6

    .line 2494
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    goto :goto_a

    .line 2497
    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt64NoTag(J)V

    .line 2499
    :goto_a
    return-void
.end method

.method public blacklist writeLazy(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2618
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flush()V

    .line 2619
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 2620
    .local v0, "length":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;->writeLazy(Ljava/nio/ByteBuffer;)V

    .line 2621
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2622
    return-void
.end method

.method public blacklist writeLazy([BII)V
    .registers 5
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2603
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flush()V

    .line 2604
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->out:Landroid/net/http/internal/com/google/protobuf/ByteOutput;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteOutput;->writeLazy([BII)V

    .line 2605
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v0, p3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2606
    return-void
.end method

.method public blacklist writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2454
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2455
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 2456
    return-void
.end method

.method public blacklist writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2478
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2479
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 2480
    return-void
.end method

.method public blacklist writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2461
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2462
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32(II)V

    .line 2463
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 2464
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2465
    return-void
.end method

.method public blacklist writeRawBytes(Ljava/nio/ByteBuffer;)V
    .registers 5
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2443
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2444
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->write([BII)V

    goto :goto_20

    .line 2446
    :cond_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 2447
    .local v0, "duplicated":Ljava/nio/ByteBuffer;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    .line 2448
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 2450
    .end local v0    # "duplicated":Ljava/nio/ByteBuffer;
    :goto_20
    return-void
.end method

.method public blacklist writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2470
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2471
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32(II)V

    .line 2472
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 2473
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2474
    return-void
.end method

.method public blacklist writeString(ILjava/lang/String;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2399
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeTag(II)V

    .line 2400
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 2401
    return-void
.end method

.method public blacklist writeStringNoTag(Ljava/lang/String;)V
    .registers 10
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2529
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    .line 2530
    .local v0, "maxLength":I
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->computeUInt32SizeNoTag(I)I

    move-result v1

    .line 2534
    .local v1, "maxLengthVarIntSize":I
    add-int v2, v1, v0

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->limit:I

    if-le v2, v3, :cond_1e

    .line 2539
    new-array v2, v0, [B

    .line 2540
    .local v2, "encodedBytes":[B
    const/4 v3, 0x0

    invoke-static {p1, v2, v3, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v4

    .line 2541
    .local v4, "actualLength":I
    invoke-virtual {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2542
    invoke-virtual {p0, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeLazy([BII)V

    .line 2543
    return-void

    .line 2547
    .end local v2    # "encodedBytes":[B
    .end local v4    # "actualLength":I
    :cond_1e
    add-int v2, v1, v0

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->limit:I

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    sub-int/2addr v3, v4

    if-le v2, v3, :cond_2a

    .line 2549
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->doFlush()V

    .line 2552
    :cond_2a
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2556
    .local v2, "oldPosition":I
    :try_start_2c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->computeUInt32SizeNoTag(I)I

    move-result v3

    .line 2558
    .local v3, "minLengthVarIntSize":I
    if-ne v3, v1, :cond_57

    .line 2559
    add-int v4, v2, v3

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2560
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->buffer:[B

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->limit:I

    iget v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    sub-int/2addr v6, v7

    invoke-static {p1, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v4

    .line 2563
    .local v4, "newPosition":I
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2564
    sub-int v5, v4, v2

    sub-int/2addr v5, v3

    .line 2565
    .local v5, "length":I
    invoke-virtual {p0, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt32NoTag(I)V

    .line 2566
    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2567
    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v6, v5

    iput v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2568
    .end local v4    # "newPosition":I
    .end local v5    # "length":I
    goto :goto_83

    .line 2569
    :cond_57
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v4

    .line 2570
    .local v4, "length":I
    invoke-virtual {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt32NoTag(I)V

    .line 2571
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->buffer:[B

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    invoke-static {p1, v5, v6, v4}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v5

    iput v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2572
    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    add-int/2addr v5, v4

    iput v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I
    :try_end_6d
    .catch Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_2c .. :try_end_6d} :catch_75
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2c .. :try_end_6d} :catch_6e

    goto :goto_83

    .line 2581
    .end local v3    # "minLengthVarIntSize":I
    .end local v4    # "length":I
    :catch_6e
    move-exception v3

    .line 2582
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v4, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v4

    .line 2574
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    :catch_75
    move-exception v3

    .line 2576
    .local v3, "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    sub-int/2addr v5, v2

    sub-int/2addr v4, v5

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->totalBytesWritten:I

    .line 2577
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->position:I

    .line 2580
    invoke-virtual {p0, p1, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->inefficientWriteStringNoTag(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    .line 2583
    .end local v3    # "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    :goto_83
    nop

    .line 2584
    return-void
.end method

.method public blacklist writeTag(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "wireType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2352
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->writeUInt32NoTag(I)V

    .line 2353
    return-void
.end method

.method public blacklist writeUInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2364
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2365
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2366
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt32NoTag(I)V

    .line 2367
    return-void
.end method

.method public blacklist writeUInt32NoTag(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2503
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2504
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt32NoTag(I)V

    .line 2505
    return-void
.end method

.method public blacklist writeUInt64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2378
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2379
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferTag(II)V

    .line 2380
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt64NoTag(J)V

    .line 2381
    return-void
.end method

.method public blacklist writeUInt64NoTag(J)V
    .registers 4
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2515
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->flushIfNotAvailable(I)V

    .line 2516
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ByteOutputEncoder;->bufferUInt64NoTag(J)V

    .line 2517
    return-void
.end method
