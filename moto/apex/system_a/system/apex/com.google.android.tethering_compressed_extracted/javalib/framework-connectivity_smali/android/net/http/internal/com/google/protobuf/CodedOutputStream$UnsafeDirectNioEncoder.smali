.class final Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UnsafeDirectNioEncoder"
.end annotation


# instance fields
.field private final blacklist address:J

.field private final blacklist buffer:Ljava/nio/ByteBuffer;

.field private final blacklist initialPosition:J

.field private final blacklist limit:J

.field private final blacklist oneVarintLimit:J

.field private final blacklist originalBuffer:Ljava/nio/ByteBuffer;

.field private blacklist position:J


# direct methods
.method constructor blacklist <init>(Ljava/nio/ByteBuffer;)V
    .registers 6
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 1822
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream-IA;)V

    .line 1823
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->originalBuffer:Ljava/nio/ByteBuffer;

    .line 1824
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1825
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->address:J

    .line 1826
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->address:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->initialPosition:J

    .line 1827
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->address:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    .line 1828
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    const-wide/16 v2, 0xa

    sub-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->oneVarintLimit:J

    .line 1829
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->initialPosition:J

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 1830
    return-void
.end method

.method private blacklist bufferPos(J)I
    .registers 5
    .param p1, "pos"    # J

    .line 2167
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->address:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    return v0
.end method

.method static blacklist isSupported()Z
    .registers 1

    .line 1833
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->hasUnsafeByteBufferOperations()Z

    move-result v0

    return v0
.end method

.method private blacklist repositionBuffer(J)V
    .registers 5
    .param p1, "pos"    # J

    .line 2163
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->bufferPos(J)I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 2164
    return-void
.end method


# virtual methods
.method public blacklist flush()V
    .registers 4

    .line 2149
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->originalBuffer:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->bufferPos(J)I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 2150
    return-void
.end method

.method public blacklist getTotalBytesWritten()I
    .registers 5

    .line 2159
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->initialPosition:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public blacklist spaceLeft()I
    .registers 5

    .line 2154
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public blacklist write(B)V
    .registers 12
    .param p1, "value"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1938
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    .line 1941
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-static {v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 1942
    return-void

    .line 1939
    :cond_13
    new-instance v4, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    const/4 v9, 0x1

    invoke-direct/range {v4 .. v9}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(JJI)V

    throw v4
.end method

.method public blacklist write(Ljava/nio/ByteBuffer;)V
    .registers 7
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2085
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 2086
    .local v0, "length":I
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->repositionBuffer(J)V

    .line 2087
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 2088
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J
    :try_end_14
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_14} :catch_16

    .line 2091
    .end local v0    # "length":I
    nop

    .line 2092
    return-void

    .line 2089
    :catch_16
    move-exception v0

    .line 2090
    .local v0, "e":Ljava/nio/BufferOverflowException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist write([BII)V
    .registers 12
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2062
    if-eqz p1, :cond_25

    if-ltz p2, :cond_25

    if-ltz p3, :cond_25

    array-length v0, p1

    sub-int/2addr v0, p3

    if-lt v0, p2, :cond_25

    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    int-to-long v2, p3

    sub-long/2addr v0, v2

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_16

    move-object v1, p1

    goto :goto_26

    .line 2073
    :cond_16
    int-to-long v2, p2

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    int-to-long v6, p3

    move-object v1, p1

    .end local p1    # "value":[B
    .local v1, "value":[B
    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory([BJJJ)V

    .line 2074
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    int-to-long v4, p3

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2075
    return-void

    .line 2062
    .end local v1    # "value":[B
    .restart local p1    # "value":[B
    :cond_25
    move-object v1, p1

    .line 2067
    .end local p1    # "value":[B
    .restart local v1    # "value":[B
    :goto_26
    if-nez v1, :cond_30

    .line 2068
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "value"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2070
    :cond_30
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    move v7, p3

    .end local p3    # "length":I
    .local v7, "length":I
    invoke-direct/range {v2 .. v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(JJI)V

    throw v2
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

    .line 1873
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1874
    int-to-byte v0, p2

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write(B)V

    .line 1875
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

    .line 1891
    const/4 v0, 0x0

    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeByteArray(I[BII)V

    .line 1892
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

    .line 1897
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1898
    invoke-virtual {p0, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeByteArrayNoTag([BII)V

    .line 1899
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

    .line 1952
    invoke-virtual {p0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1953
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write([BII)V

    .line 1954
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

    .line 1903
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1904
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1905
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeRawBytes(Ljava/nio/ByteBuffer;)V

    .line 1906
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

    .line 1885
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1886
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1887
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

    .line 1946
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1947
    invoke-virtual {p1, p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 1948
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

    .line 1855
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1856
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeFixed32NoTag(I)V

    .line 1857
    return-void
.end method

.method public blacklist writeFixed32NoTag(I)V
    .registers 10
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2012
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->bufferPos(J)I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_b} :catch_14

    .line 2015
    nop

    .line 2016
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2017
    return-void

    .line 2013
    :catch_14
    move-exception v0

    move-object v7, v0

    .line 2014
    .local v7, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    const/4 v6, 0x4

    invoke-direct/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(JJILjava/lang/Throwable;)V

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

    .line 1867
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1868
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeFixed64NoTag(J)V

    .line 1869
    return-void
.end method

.method public blacklist writeFixed64NoTag(J)V
    .registers 11
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2053
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->bufferPos(J)I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;
    :try_end_b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_b} :catch_14

    .line 2056
    nop

    .line 2057
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    const-wide/16 v2, 0x8

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2058
    return-void

    .line 2054
    :catch_14
    move-exception v0

    move-object v7, v0

    .line 2055
    .local v7, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    const/16 v6, 0x8

    invoke-direct/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(JJILjava/lang/Throwable;)V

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

    .line 1843
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1844
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeInt32NoTag(I)V

    .line 1845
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

    .line 1969
    if-ltz p1, :cond_6

    .line 1970
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    goto :goto_a

    .line 1973
    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt64NoTag(J)V

    .line 1975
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

    .line 2096
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 2097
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

    .line 2079
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write([BII)V

    .line 2080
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

    .line 1910
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1911
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1912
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

    .line 1932
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1933
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 1934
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

    .line 1916
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1917
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32(II)V

    .line 1918
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1919
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1920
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

    .line 1958
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1959
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write([BII)V

    goto :goto_20

    .line 1961
    :cond_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1962
    .local v0, "duplicated":Ljava/nio/ByteBuffer;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    .line 1963
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 1965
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

    .line 1924
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1925
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32(II)V

    .line 1926
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1927
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1928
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

    .line 1879
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1880
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 1881
    return-void
.end method

.method public blacklist writeStringNoTag(Ljava/lang/String;)V
    .registers 13
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2101
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2105
    .local v0, "prevPos":J
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    .line 2106
    .local v2, "maxEncodedSize":I
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->computeUInt32SizeNoTag(I)I

    move-result v3

    .line 2107
    .local v3, "maxLengthVarIntSize":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->computeUInt32SizeNoTag(I)I

    move-result v4

    .line 2108
    .local v4, "minLengthVarIntSize":I
    if-ne v4, v3, :cond_38

    .line 2111
    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v5, v6}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->bufferPos(J)I

    move-result v5

    add-int/2addr v5, v4

    .line 2112
    .local v5, "stringStart":I
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v6, v5}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 2115
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p1, v6}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 2118
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    sub-int/2addr v6, v5

    .line 2119
    .local v6, "length":I
    invoke-virtual {p0, v6}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 2120
    iget-wide v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    int-to-long v9, v6

    add-long/2addr v7, v9

    iput-wide v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2121
    .end local v5    # "stringStart":I
    .end local v6    # "length":I
    goto :goto_69

    .line 2123
    :cond_38
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v5

    .line 2124
    .local v5, "length":I
    invoke-virtual {p0, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 2127
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v6, v7}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->repositionBuffer(J)V

    .line 2128
    iget-object v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p1, v6}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 2129
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    int-to-long v8, v5

    add-long/2addr v6, v8

    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J
    :try_end_4f
    .catch Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_2 .. :try_end_4f} :catch_5e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_4f} :catch_57
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_4f} :catch_50

    goto :goto_69

    .line 2141
    .end local v2    # "maxEncodedSize":I
    .end local v3    # "maxLengthVarIntSize":I
    .end local v4    # "minLengthVarIntSize":I
    .end local v5    # "length":I
    :catch_50
    move-exception v2

    .line 2142
    .local v2, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v3, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 2138
    .end local v2    # "e":Ljava/lang/IndexOutOfBoundsException;
    :catch_57
    move-exception v2

    .line 2140
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v3, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 2131
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    :catch_5e
    move-exception v2

    .line 2133
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2134
    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    invoke-direct {p0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->repositionBuffer(J)V

    .line 2137
    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->inefficientWriteStringNoTag(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    .line 2143
    .end local v2    # "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    :goto_69
    nop

    .line 2144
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

    .line 1838
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1839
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

    .line 1849
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1850
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt32NoTag(I)V

    .line 1851
    return-void
.end method

.method public blacklist writeUInt32NoTag(I)V
    .registers 9
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1979
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 1980
    .local v0, "position":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->oneVarintLimit:J

    cmp-long v2, v0, v2

    const-wide/16 v3, 0x1

    if-gtz v2, :cond_20

    .line 1983
    :goto_a
    and-int/lit8 v2, p1, -0x80

    if-nez v2, :cond_14

    .line 1984
    add-long/2addr v3, v0

    .end local v0    # "position":J
    .local v3, "position":J
    int-to-byte v2, p1

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 1985
    goto :goto_30

    .line 1987
    .end local v3    # "position":J
    .restart local v0    # "position":J
    :cond_14
    add-long v5, v0, v3

    .end local v0    # "position":J
    .local v5, "position":J
    or-int/lit16 v2, p1, 0x80

    int-to-byte v2, v2

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 1988
    ushr-int/lit8 p1, p1, 0x7

    move-wide v0, v5

    goto :goto_a

    .line 1993
    .end local v5    # "position":J
    .restart local v0    # "position":J
    :cond_20
    :goto_20
    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    cmp-long v2, v0, v5

    if-gez v2, :cond_3f

    .line 1997
    and-int/lit8 v2, p1, -0x80

    if-nez v2, :cond_33

    .line 1998
    add-long/2addr v3, v0

    .end local v0    # "position":J
    .restart local v3    # "position":J
    int-to-byte v2, p1

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 1999
    nop

    .line 2006
    :goto_30
    iput-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2007
    return-void

    .line 2001
    .end local v3    # "position":J
    .restart local v0    # "position":J
    :cond_33
    add-long v5, v0, v3

    .end local v0    # "position":J
    .restart local v5    # "position":J
    or-int/lit16 v2, p1, 0x80

    int-to-byte v2, v2

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 2002
    ushr-int/lit8 p1, p1, 0x7

    move-wide v0, v5

    goto :goto_20

    .line 1994
    .end local v5    # "position":J
    .restart local v0    # "position":J
    :cond_3f
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 1995
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Pos: %d, limit: %d, len: %d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;)V

    throw v2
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

    .line 1861
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeTag(II)V

    .line 1862
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->writeUInt64NoTag(J)V

    .line 1863
    return-void
.end method

.method public blacklist writeUInt64NoTag(J)V
    .registers 20
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2021
    move-object/from16 v0, p0

    iget-wide v1, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2022
    .local v1, "position":J
    iget-wide v3, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->oneVarintLimit:J

    cmp-long v3, v1, v3

    const/4 v4, 0x7

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x80

    const-wide/16 v9, 0x1

    if-gtz v3, :cond_2d

    move-wide v11, v1

    move-wide/from16 v1, p1

    .line 2025
    .end local p1    # "value":J
    .local v1, "value":J
    .local v11, "position":J
    :goto_14
    and-long v13, v1, v7

    cmp-long v3, v13, v5

    if-nez v3, :cond_21

    .line 2026
    add-long/2addr v9, v11

    .end local v11    # "position":J
    .local v9, "position":J
    long-to-int v3, v1

    int-to-byte v3, v3

    invoke-static {v11, v12, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 2027
    goto :goto_43

    .line 2029
    .end local v9    # "position":J
    .restart local v11    # "position":J
    :cond_21
    add-long v13, v11, v9

    .end local v11    # "position":J
    .local v13, "position":J
    long-to-int v3, v1

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    invoke-static {v11, v12, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 2030
    ushr-long/2addr v1, v4

    move-wide v11, v13

    goto :goto_14

    .line 2022
    .end local v13    # "position":J
    .local v1, "position":J
    .restart local p1    # "value":J
    :cond_2d
    move-wide v12, v1

    move-wide/from16 v1, p1

    .line 2035
    .end local p1    # "value":J
    .local v1, "value":J
    .local v12, "position":J
    :goto_30
    iget-wide v14, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    cmp-long v3, v12, v14

    if-gez v3, :cond_52

    .line 2038
    and-long v14, v1, v7

    cmp-long v3, v14, v5

    if-nez v3, :cond_46

    .line 2039
    add-long/2addr v9, v12

    .end local v12    # "position":J
    .restart local v9    # "position":J
    long-to-int v3, v1

    int-to-byte v3, v3

    invoke-static {v12, v13, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 2040
    nop

    .line 2047
    :goto_43
    iput-wide v9, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->position:J

    .line 2048
    return-void

    .line 2042
    .end local v9    # "position":J
    .restart local v12    # "position":J
    :cond_46
    add-long v14, v12, v9

    .end local v12    # "position":J
    .local v14, "position":J
    long-to-int v3, v1

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    invoke-static {v12, v13, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte(JB)V

    .line 2043
    ushr-long/2addr v1, v4

    move-wide v12, v14

    goto :goto_30

    .line 2036
    .end local v14    # "position":J
    .restart local v12    # "position":J
    :cond_52
    new-instance v11, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget-wide v14, v0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$UnsafeDirectNioEncoder;->limit:J

    const/16 v16, 0x1

    invoke-direct/range {v11 .. v16}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(JJI)V

    throw v11
.end method
