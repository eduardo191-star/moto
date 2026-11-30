.class final Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SafeDirectNioEncoder"
.end annotation


# instance fields
.field private final blacklist buffer:Ljava/nio/ByteBuffer;

.field private final blacklist initialPosition:I

.field private final blacklist originalBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method constructor blacklist <init>(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 1509
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream-IA;)V

    .line 1510
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->originalBuffer:Ljava/nio/ByteBuffer;

    .line 1511
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1512
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->initialPosition:I

    .line 1513
    return-void
.end method

.method private blacklist encode(Ljava/lang/String;)V
    .registers 4
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1802
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    :try_end_5
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1805
    nop

    .line 1806
    return-void

    .line 1803
    :catch_7
    move-exception v0

    .line 1804
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public blacklist flush()V
    .registers 3

    .line 1787
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->originalBuffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 1788
    return-void
.end method

.method public blacklist getTotalBytesWritten()I
    .registers 3

    .line 1797
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->initialPosition:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist spaceLeft()I
    .registers 2

    .line 1792
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    return v0
.end method

.method public blacklist write(B)V
    .registers 7
    .param p1, "value"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1621
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_5
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1624
    nop

    .line 1625
    return-void

    .line 1622
    :catch_7
    move-exception v0

    .line 1623
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist write(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1731
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_5
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1734
    nop

    .line 1735
    return-void

    .line 1732
    :catch_7
    move-exception v0

    .line 1733
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist write([BII)V
    .registers 6
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1715
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_5
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_5} :catch_e
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1720
    nop

    .line 1721
    return-void

    .line 1718
    :catch_7
    move-exception v0

    .line 1719
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1716
    .end local v0    # "e":Ljava/nio/BufferOverflowException;
    :catch_e
    move-exception v0

    .line 1717
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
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

    .line 1552
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1553
    int-to-byte v0, p2

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write(B)V

    .line 1554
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

    .line 1570
    const/4 v0, 0x0

    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeByteArray(I[BII)V

    .line 1571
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

    .line 1577
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1578
    invoke-virtual {p0, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeByteArrayNoTag([BII)V

    .line 1579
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

    .line 1635
    invoke-virtual {p0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1636
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write([BII)V

    .line 1637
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

    .line 1583
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1584
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1585
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeRawBytes(Ljava/nio/ByteBuffer;)V

    .line 1586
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

    .line 1564
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1565
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1566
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

    .line 1629
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1630
    invoke-virtual {p1, p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 1631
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

    .line 1534
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1535
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeFixed32NoTag(I)V

    .line 1536
    return-void
.end method

.method public blacklist writeFixed32NoTag(I)V
    .registers 7
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1680
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    :try_end_5
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1683
    nop

    .line 1684
    return-void

    .line 1681
    :catch_7
    move-exception v0

    .line 1682
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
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

    .line 1546
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1547
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeFixed64NoTag(J)V

    .line 1548
    return-void
.end method

.method public blacklist writeFixed64NoTag(J)V
    .registers 8
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1706
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;
    :try_end_5
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1709
    nop

    .line 1710
    return-void

    .line 1707
    :catch_7
    move-exception v0

    .line 1708
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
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

    .line 1522
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1523
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeInt32NoTag(I)V

    .line 1524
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

    .line 1652
    if-ltz p1, :cond_6

    .line 1653
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    goto :goto_a

    .line 1656
    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt64NoTag(J)V

    .line 1658
    :goto_a
    return-void
.end method

.method public blacklist writeLazy(Ljava/nio/ByteBuffer;)V
    .registers 2
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1739
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 1740
    return-void
.end method

.method public blacklist writeLazy([BII)V
    .registers 4
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1725
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write([BII)V

    .line 1726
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

    .line 1590
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1591
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1592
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

    .line 1614
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1615
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 1616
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

    .line 1597
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1598
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32(II)V

    .line 1599
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1600
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1601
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

    .line 1641
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1642
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write([BII)V

    goto :goto_20

    .line 1644
    :cond_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1645
    .local v0, "duplicated":Ljava/nio/ByteBuffer;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    .line 1646
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 1648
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

    .line 1606
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1607
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32(II)V

    .line 1608
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1609
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1610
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

    .line 1558
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1559
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 1560
    return-void
.end method

.method public blacklist writeStringNoTag(Ljava/lang/String;)V
    .registers 9
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1744
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 1748
    .local v0, "startPos":I
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    .line 1749
    .local v1, "maxEncodedSize":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->computeUInt32SizeNoTag(I)I

    move-result v2

    .line 1750
    .local v2, "maxLengthVarIntSize":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->computeUInt32SizeNoTag(I)I

    move-result v3

    .line 1751
    .local v3, "minLengthVarIntSize":I
    if-ne v3, v2, :cond_3f

    .line 1754
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v3

    .line 1755
    .local v4, "startOfBytes":I
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5, v4}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 1758
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->encode(Ljava/lang/String;)V

    .line 1761
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 1762
    .local v5, "endOfBytes":I
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v6, v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 1763
    sub-int v6, v5, v4

    invoke-virtual {p0, v6}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1766
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v6, v5}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 1767
    .end local v4    # "startOfBytes":I
    .end local v5    # "endOfBytes":I
    goto :goto_5a

    .line 1768
    :cond_3f
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v4

    .line 1769
    .local v4, "length":I
    invoke-virtual {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1770
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->encode(Ljava/lang/String;)V
    :try_end_49
    .catch Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_6 .. :try_end_49} :catch_51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_49} :catch_4a

    goto :goto_5a

    .line 1778
    .end local v1    # "maxEncodedSize":I
    .end local v2    # "maxLengthVarIntSize":I
    .end local v3    # "minLengthVarIntSize":I
    .end local v4    # "length":I
    :catch_4a
    move-exception v1

    .line 1780
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v2, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 1772
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_51
    move-exception v1

    .line 1774
    .local v1, "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2, v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 1777
    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->inefficientWriteStringNoTag(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    .line 1781
    .end local v1    # "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    :goto_5a
    nop

    .line 1782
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

    .line 1517
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1518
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

    .line 1528
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1529
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1530
    return-void
.end method

.method public blacklist writeUInt32NoTag(I)V
    .registers 4
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1664
    nop

    :goto_1
    and-int/lit8 v0, p1, -0x80

    .line 1668
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1664
    if-nez v0, :cond_c

    .line 1665
    int-to-byte v0, p1

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1666
    return-void

    .line 1668
    :cond_c
    or-int/lit16 v0, p1, 0x80

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_12
    .catch Ljava/nio/BufferOverflowException; {:try_start_8 .. :try_end_12} :catch_15

    .line 1669
    ushr-int/lit8 p1, p1, 0x7

    goto :goto_1

    .line 1672
    :catch_15
    move-exception v0

    .line 1673
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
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

    .line 1540
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeTag(II)V

    .line 1541
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->writeUInt64NoTag(J)V

    .line 1542
    return-void
.end method

.method public blacklist writeUInt64NoTag(J)V
    .registers 7
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1690
    nop

    :goto_1
    const-wide/16 v0, -0x80

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    .line 1694
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$SafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1690
    if-nez v0, :cond_12

    .line 1691
    long-to-int v0, p1

    int-to-byte v0, v0

    :try_start_e
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1692
    return-void

    .line 1694
    :cond_12
    long-to-int v0, p1

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_19
    .catch Ljava/nio/BufferOverflowException; {:try_start_e .. :try_end_19} :catch_1c

    .line 1695
    const/4 v0, 0x7

    ushr-long/2addr p1, v0

    goto :goto_1

    .line 1698
    :catch_1c
    move-exception v0

    .line 1699
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
